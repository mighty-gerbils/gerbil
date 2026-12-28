# Process identifiers

## Overview

Use `getpid` to identify the process shared by all its Gerbil threads.
Use `getppid` to identify its current parent, which can change during
the lifetime of the process.

Include the process ID in logs when several workers run on the same host.
Include a thread name as well if you need to distinguish concurrent requests
inside a worker.

```scheme
(import :std/os/pid)
```

### The current process

```scheme
(positive? (getpid))   ; => #t
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`getpid`](#getpid) | Identify this process. |
| [`getppid`](#getppid) | Identify the current parent. |

## Reference

### Procedures

#### getpid

```scheme def
(def (getpid) => :integer)
```

Return the process ID from the C `getpid` call. All Gerbil threads in the
process see the same ID. The call cannot fail.

#### getppid

```scheme def
(def (getppid) => :integer)
```

Return the parent process ID from the C `getppid` call. It can change if the
original parent exits and the process is reparented. The call cannot fail.
