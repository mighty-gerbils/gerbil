# Filesystem service

## Overview

`:std/ensemble/svc/sys/fs` provides named filesystem roots and capability-authorized
one-shot uploads and downloads. The Server starts it with `new-fs-params`; callers
use the borrowed `FS` facade returned by `new-fs-client`.

A client addresses a file by its configured root and a path within that root.
The same client code can work with different directory layouts on two Servers
that publish the same root names.

```scheme
(import :std/ensemble/svc/sys/fs)
```

### Roots and shared storage

The default writable root is `share`, backed by `<server-home>/share/` through
[`server-share-path`](../../server/config.md#server-share-path). Provisioning creates
this directory. Other services can use the helper without configuration, or resolve
a subdirectory with `(path-expand "artifacts" (server-share-path))`. Service working
directories remain their own directories beneath `svc/`.

Each FSRootConfig supplies a public name, a local directory, and a read-only flag.
A false directory selects the shared Server directory at service initialization;
explicit relative directories resolve against the FS service directory. Absolute
configured directories are supported. Root names must be nonempty and distinct.
Writable roots are created as needed; read-only roots must already exist. Remote
callers see names and modes, not backing paths, and cannot configure new roots.

Client paths use `/` separators relative to the named root. Empty paths denote the
root for listing/stat. Absolute paths, empty components, `.` and `..`, and components
beginning with the reserved staging prefix `.fs-upload-` are rejected. Other names
are literal: `~` is an ordinary character and is never expanded. Parent
components must be directories, not symlinks. Downloads and replacement uploads
require regular files. Stat/list can report symlinks; deletion removes the link
itself and never follows it. Special files are not downloadable or upload targets.

These checks constrain remote requests; they are not a sandbox against adversarial
concurrent OS namespace changes. Other services sharing a root must coordinate
mutation of its directories and files. FS reservations coordinate FS uploads and
FS mutation requests only. No new filesystem FFI or core changes are introduced.

### Uploads, downloads, and limits

`put-file` reserves a destination and returns a `DataTransfer`. Pass that ticket and
a source Reader to [`send-data!`](../proto/data.md#send-data). Reception is incremental,
optionally compressed with zlib, and must match the declared decoded size exactly.
Strict compression EOF validation rejects unfinished streams. Uploads stage in a
private randomly named file in the destination directory, with owner-only permissions.
After successful reception and Writer close, `rename-file` atomically replaces or
creates the destination. Success is returned only after publication. Failure removes
staging and preserves the previous destination. This does not promise crash durability
or exactly-once publication if the completion response is lost.

Concurrent uploads to the same destination are rejected. Deleting that destination
or an ancestor is also rejected while the reservation is pending or active, including
through another root naming the same canonical directory. Parent directories must
already exist. The listing omits staging files; remote paths cannot access them.

`get-file` returns metadata and a ticket for `open-data-reader`. The opened source
remains owned until delivery, expiry, or cancellation. The download is bounded to
the size observed when preparing it, so an appended file does not extend the transfer.
A separately coordinated writer can still change its contents or truncate it; this
is an open-file snapshot of lifetime, not an immutable content snapshot.

Defaults: a 300-second TTL, 16 concurrent transfers, 1 GiB decoded upload size, and
10,000 directory entries. Zero disables each count/size limit; TTL must be a positive
fixnum. Directory enumeration stops with an explicit error when its limit is exceeded,
without silently truncating the result. Each transfer's grant expiry also bounds its
accepted stream. No automatic retry, range/resume, or directory archive is provided.

### Lifecycle and logging

The Server adds Logger as a prerequisite. Readiness follows root initialization.
The service uses typed actor messages, `defcall-actor`, actor-control status/shutdown,
and the existing Supervisor restart semantics. Configuration and wire records use
`defobject-untaint`. Each accepted stream runs in Host's handler actor; FS adds no
worker pool or alternate transport.

Shutdown stops request admission, removes unclaimed handlers, aborts accepted streams,
and waits for owned cleanup and active handler threads. Pending uploads discard
staging. Successfully published files and directories survive stop/restart. Root
lookup, filesystem operations, and transfer reservations stay in the control actor;
a small mutex on each transfer arbitrates cancellation against Host admission.
Request errors become actor error replies. Transfer failures are logged and contained.

The logger name is `/ensemble/svc/sys/fs`. INFO records service start/stop; DEBUG
records offered/started/completed/expired transfers and successful mutations;
VERBOSE records request dispatch. Rejected requests log details at DEBUG, stream
failures at WARN, and fatal service errors at ERROR. Exception fields use `exception:`.
No capability tokens or file contents are logged. This is a source logger integrated
with the Logger service's sinks, not an independently owned log file.

## Exports

| Binding | Purpose |
| --- | --- |
| [`FS`](fs/interface.md#fs) | Manage files under named Server roots. |
| [`FSRoot`](fs/interface.md#fsroot), [`FSEntry`](fs/interface.md#fsentry), [`FSDownload`](fs/interface.md#fsdownload), [`FSStatus`](fs/interface.md#fsstatus) | Inspect roots, directory entries, download tickets and service status. |
| [`FSRootConfig`](fs/interface.md#fsrootconfig), [`FSConfig`](fs/interface.md#fsconfig) | Configure shared roots and transfer limits. |
| [`actor:/sys/fs`](fs/interface.md#names), [`proto:/sys/fs`](fs/interface.md#names) | Identify the file service actor and its request protocol. |
| [`fs-limit?`](fs/interface.md#configuration-contracts), [`fs-ttl?`](fs/interface.md#configuration-contracts) | Check transfer limits and ticket lifetimes. |
| [`new-fs-client`](#new-fs-client) | Create a client for the file service. |
| [`new-fs-params`](#new-fs-params) | Build the supervised actor parameters for the file service. |

## Reference

### Procedures

#### new-fs-client

```scheme def
(def (new-fs-client (peer : Peer)
                    timeout: (timeout : :real := default-reply-timeout))
  => FS)
```

`new-fs-client` constructs a borrowed
actor facade. A Handle uses the current ActorHost and ordinary capability checks.
The timeout applies to control RPCs; transfer deadlines come from their tickets.
The facade owns no service or storage resources.

#### new-fs-params

```scheme def
(def (new-fs-params (config :? FSConfig := #f)
                    directory: (directory : :string := (service-directory actor:/sys/fs)))
  => ActorParams)
```

Returns the supervised actor specification for `/sys/fs/v0`. A missing or false
config uses FSConfig defaults, so this constructor can be supplied directly to the
Server's system service list:

```scheme
(new-server home passphrase
  system: [(cons actor:/sys/fs new-fs-params)])
```

The Server supplies Host, Server-home, and service-directory context on every
incarnation. Outside Server, the caller must provide Host context and either an
ambient Server home for the default shared root or explicitly configured root paths.
