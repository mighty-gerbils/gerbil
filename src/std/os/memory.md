# Available Memory

## Overview

`:std/os/memory` reports a byte-count snapshot for resource planning on Linux,
Darwin/macOS, FreeBSD, OpenBSD, NetBSD and DragonFly BSD. It contains no
application-specific budget policy. Native VM statistics are platform-specific
estimates, not a universal equivalent of Linux's `MemAvailable`.

For example, sample available memory before choosing a batch size and leave
room for other processes. The value can change between sampling and
allocation.

```scheme
(import :std/os/memory)
```

### Linux

On Linux, detection reads `MemAvailable` from `/proc/meminfo`, not `MemTotal` or
`MemFree`. Kernel `kB` values are converted to bytes using 1024. It then reads
`/proc/self/cgroup` and `/proc/self/mountinfo` to locate the memory hierarchy.
For every visible ancestor, the result is clamped to `max(0, limit - usage)`.
All byte arithmetic uses exact integers, including values beyond fixnum range.

- Cgroup v2 uses `memory.max` and `memory.current`; `max` is unlimited. The actual
  hierarchy root has no limit file and adds no clamp. A namespace root can expose
  these files, in which case its limit is included, also when walking ancestors.
  Only a missing root limit file is optional; access failures still propagate.
- Cgroup v1 uses `memory.limit_in_bytes` and `memory.usage_in_bytes`, requiring
  `memory.use_hierarchy = 1` at every visited level, including the root.
- On hybrid systems, a v1 memory-controller membership takes precedence over
  the unified v2 membership.
- A mount exposing the full hierarchy (mount root `/`) is required. Subtree-only
  mounts, escaped paths, noncanonical paths, absent memberships, missing
  `MemAvailable`, and missing or malformed required counters raise errors.
- There is no fallback to total physical memory or a guessed capacity.

The cgroup calculation is deliberately conservative: charged reclaimable pages
are not added back to headroom, and swap capacity is not counted. A process that
reads and writes many files fills its cgroup with page cache, so little seems to
be left. With `reclaimable?`, the file pages in `memory.stat` don't count as used. Reads are not
atomic; another process can consume memory immediately after the snapshot.

**Namespace limitation:** a cgroup namespace can conceal ancestor limits even
when its visible mount root is `/`. This API cannot discover those hidden limits
and cannot promise globally effective availability in that situation. Callers
requiring a known budget must obtain one from their deployment configuration.
Likewise, memory reservations, resource-limit policies and hard RSS enforcement
are outside this API.

### Darwin And BSD

The native backend queries Mach or `sysctl`, without running shell commands or
parsing localized utility output. Native dispatch uses the C target's predefined
platform macros, including `__DragonFly__`; it does not depend on a Scheme
`dragonfly` feature being registered.

| Platform | Source | Page-count estimate |
| --- | --- | --- |
| Darwin/macOS | `host_statistics64(HOST_VM_INFO64)` and `host_page_size` | Free plus purgeable pages. |
| FreeBSD | `vm.stats.vm.v_free_count`, `v_inactive_count`, `v_free_reserved`, `v_page_size` | Free plus inactive, minus reserved pages. |
| OpenBSD | `sysctl(CTL_VM, VM_UVMEXP)`, `struct uvmexp` | Free plus inactive, minus `reserve_kernel`. |
| NetBSD | `sysctl(CTL_VM, VM_UVMEXP2)`, `struct uvmexp_sysctl` | Free plus inactive, minus `reserve_kernel`. |
| DragonFly BSD | `sysctlbyname("vm.vmstats")`, `struct vmstats` | Free plus cache pages, minus reserved pages. |

Reserve subtraction saturates at zero. Counts are multiplied by the reported
page size, not an assumed 4096-byte page. Darwin's free counter already includes
speculative pages, so those are not added again. The acquired Mach host port is
deallocated on both successful and failed queries. Darwin inactive and compressed
pages are not counted; purgeable contents may be discarded by the kernel.

BSD inactive pages are reclamation candidates, not guaranteed immediately reusable
pages: they can require writeback or swap and can become active again. This is an
estimate, particularly under memory pressure or on swapless systems. NetBSD uses
the longstanding inactive counter rather than relying on newer `fileclean` fields.
DragonFly's cache queue contains clean reusable candidates; inactive pages are
not additionally counted there. FreeBSD laundry, ZFS ARC and other kernel caches
are not added. Swap capacity is never added to physical-memory availability.

Native results describe the system visible to these APIs, not per-process or
per-jail headroom. They do not account for `RLIMIT_AS`, FreeBSD jail/RCTL policies
or other deployment-specific quotas. Supply an explicit application budget when
these restrictions matter. Access restrictions cause an error rather than a
total-RAM fallback. FreeBSD's separate scalar queries are not atomic; all systems'
results can become stale immediately.

The C boundary validates returned structure/counter lengths, signed counters and
positive page size. It widens before arithmetic and rejects results exceeding
`INT64_MAX` with `EOVERFLOW`, rather than wrapping or returning a truncated fixnum.
Zero is a successful result. ABI-short responses and invalid counters produce
`EIO`. Native syscall errors preserve errno; Mach failures map to `EIO` because
Mach return codes are not errno values. Other platforms report `ENOSYS`.
The Scheme wrapper retries `EINTR` and raises `OSError` for native failures.

### Platform counters


- [Darwin VM statistics](https://github.com/apple-oss-distributions/xnu/blob/main/osfmk/mach/vm_statistics.h)
- [FreeBSD VM counters](https://github.com/freebsd/freebsd-src/blob/main/sys/vm/vm_meter.c)
- [OpenBSD UVM statistics](https://github.com/openbsd/src/blob/master/sys/uvm/uvmexp.h)
- [NetBSD UVM statistics](https://github.com/NetBSD/src/blob/trunk/sys/uvm/uvm_extern.h)
- [DragonFly VM statistics](https://github.com/DragonFlyBSD/DragonFlyBSD/blob/master/sys/sys/vmmeter.h)

## Exports

| Export | Description |
| --- | --- |
| [`available-memory`](#available-memory-1) | Platform available-memory estimate; includes visible Linux cgroup headroom. |

## Reference

### Procedures

#### available-memory

```scheme def
(def (available-memory (reclaimable? : :boolean := #f))
  => :integer)
```

Return a nonnegative exact byte count, possibly zero. `reclaimable?` leaves the
page cache out of the usage of Linux cgroups; it has no effect elsewhere. Every call probes anew;
callers may retain a snapshot for their own configuration lifetime. Unsupported
Linux layouts and malformed accounting raise `IOError`; underlying file-access
exceptions propagate unchanged. Darwin/BSD errors and unsupported native platforms
raise `OSError`. The function allocates no lasting resources, closes each input
file after reading it, and releases acquired Mach rights before returning.
