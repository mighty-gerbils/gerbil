# Process replacement

## Overview

`:std/os/exec` exposes the vector forms of the POSIX exec family. A successful
call replaces the entire process, retaining its PID, and never returns. A failed
call raises `OSError` with the native errno.

Use `execvp` to find a command on the search path and `execv` when you already
know the executable path. To resume the caller after the command finishes,
[launch a child process](process.md).

```scheme
(import :std/os/exec)
```

### Ownership

These are raw process operations. The caller must finish application cleanup
before replacement. All other threads disappear on success. File descriptors
without close-on-exec remain open; the operating system also preserves process
state such as the working directory and signal mask according to exec semantics.

The wrappers suspend Gambit's heartbeat timer immediately around exec. POSIX
preserves that timer while resetting its caught signal handler, which otherwise
can kill the replacement with SIGVTALRM/SIGALRM. Failed exec or FFI argument
conversion restores the previous enabled or disabled heartbeat interval.

`argv` is a list of strings **including argv[0]**. `envp` is the complete
environment as a list of `NAME=value` strings. Gambit's UTF-8 FFI converts these
lists and rejects embedded NUL. Error messages identify the executable or
descriptor, without including argument or environment contents.

```scheme nocheck
(execve "/bin/sh" '("sh" "-c" "echo hello") '("PATH=/usr/bin:/bin"))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`dup2`](#dup2) | Duplicate a file descriptor onto a specified descriptor number. |
| [`execv`](#execv) | Replace the process using the inherited environment. |
| [`execve`](#execve) | Replace the process with an explicit environment. |
| [`execvp`](#execvp) | Search `PATH` for the executable and inherit the environment. |
| [`execvpe`](#execvpe) | Search `PATH` and supply an explicit environment on Linux. |
| [`fexecve`](#fexecve) | Execute a file by descriptor on Linux. |
| [`setsid`](#setsid) | Move this process to a new session without a terminal. |

## Reference

### Procedures

#### dup2

```scheme def
(def (dup2 (fd     : :fixnum)
           (target : :fixnum))
  => :void)
```

`(dup2 fd target)` makes the descriptor `target` refer to the same open file as
`fd`, closing what it referred to before. The duplicate has no close-on-exec
flag, so a replacement inherits it. Gambit's ports keep using the descriptor
number, so redirecting 1 or 2 also redirects its console output.

Related helpers in `:std/os/file`: `chdir(path)` and `fchdir(fd)` change the native
process directory (unlike Gambit's thread-local `current-directory`), returning
zero or raising `OSError`. `file-accessible?(path, mode)` uses POSIX `access` with
`F_OK`, `R_OK`, `W_OK`, or `X_OK`; this checks real-ID permissions and cannot
guarantee a subsequent operation succeeds. `open-file-device` accepts
`noatime: #f` to omit Linux O_NOATIME when opening files/directories owned by
another user. The default remains true; other platforms ignore the option.

#### execv

```scheme def
(def (execv (path : :string)
            (argv : (List :string)))
  => :void)
```

`(execv path argv)` replaces the process using the executable path and inherited
native environment. It does not search PATH.

#### execve

```scheme def
(def (execve (path : :string)
             (argv : (List :string))
             (envp : (List :string)))
  => :void)
```

`(execve path argv envp)` uses an explicit executable path and environment.

#### execvp

```scheme def
(def (execvp (file : :string)
             (argv : (List :string)))
  => :void)
```

`(execvp file argv)` searches the calling process's PATH when `file` has no slash,
using the inherited environment and libc's execvp behavior.

#### execvpe

```scheme def
(def (execvpe (file : :string) (argv : (List :string)) (envp : (List :string))) => :void)
```

`(execvpe file argv envp)` supplies the new environment but searches the **calling
process's** PATH, not PATH in `envp`. Available on Linux.

#### fexecve

```scheme def
(def (fexecve (fd : :fixnum) (argv : (List :string)) (envp : (List :string))) => :void)
```

`(fexecve fd argv envp)` executes the file referred to by an open descriptor.
Available on Linux. A close-on-exec descriptor works for binary executables;
interpreter scripts can fail because their interpreter needs the descriptor.

#### setsid

```scheme def
(def (setsid) => :fixnum)
```

`(setsid)` makes this process the leader of a new session and a new process
group, and returns its ID. The session has no terminal, so the process gets no
SIGHUP when the terminal closes or the command that started it ends, and no
SIGINT from Ctrl-C. A server that should outlive its command calls it. It raises
`OSError` with EPERM when the process already leads a process group, such as a
command started from an interactive shell; a child of it can call `setsid`.
