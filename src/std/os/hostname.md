# Host identification

Read the system hostname or combine it with the numeric host ID to
label the machine. Each procedure caches its result in the current
process on first use.

A distributed job can include the hostname and process ID in each diagnostic.
This makes it possible to group messages by machine even when two workers
happen to have the same process ID.

```scheme
(import :std/os/hostname)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`hostid`](#hostid) | Read the host identifier. |
| [`hostname`](#hostname) | Read the host name. |

## Reference

### Procedures

#### hostid

```scheme def
(def (hostid)
  => :string)
```

Join the cached hostname, `+` and the decimal system host ID. Later calls reuse the result.

#### hostname

```scheme def
(def (hostname)
  => :string)
```

Read the system hostname on the first call and cache the resulting string.
If the system call fails or fills the buffer without a terminating zero,
`hostname` raises an `IOError`. A later call retries the lookup.

## JavaScript

`hostname` needs a host that has `process.getBuiltinModule('os')`, such as Node 22.3 or
later, and is an error elsewhere, as in a browser. `hostid` is always an error, as
JavaScript has no host ID.
