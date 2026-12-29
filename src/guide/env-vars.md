# Environment variables

## GERBIL_PATH

The workspace holds libraries, executables, and package sources. Its
default is `~/.gerbil`. From a directory containing `gerbil.pkg`, project
commands such as `gerbil build` use `.gerbil` under that directory unless
you set `GERBIL_PATH` explicitly.

To run another command in the project environment, use `gerbil env`.
For instance, `gerbil env gxi` picks up the libraries you just built.
The following expressions are useful when diagnosing a mismatched
installation or a stale import.

```scheme
(gerbil-home)                         ; installation
(gerbil-path)                         ; workspace
(load-path)                           ; module search order
```

By default `gxc` writes compiled libraries to `$GERBIL_PATH/lib`.
`:std/make` also places executables in `$GERBIL_PATH/bin`.

## GERBIL_LOADPATH

At startup an installed runtime searches the following directories
in order.

1. Entries in `GERBIL_LOADPATH`, from left to right, separated by colons.
   Empty entries are ignored.
2. The workspace's `lib` directory.
3. The installation's `lib` directory.

For example, to try a library from a second checkout ahead of the
installed version, run

```sh
GERBIL_LOADPATH="$PWD/.gerbil/lib${GERBIL_LOADPATH:+:$GERBIL_LOADPATH}" gxi
```

In a running session, `add-load-path!` prepends directories.
Changing the path doesn't replace modules already loaded into the process.
See [Reload](./shell.md#reload).

The Gerbil source tree's `./run.sh` sets up a separate build environment.
It points `GERBIL_LOADPATH` at the build library and omits the user
workspace from the default search path.

## GERBIL_BUILD_CORES

For a project built with `:std/make` set the job count in the environment.

```sh
GERBIL_BUILD_CORES=6 gerbil build
```

With the default settings, an unset variable or zero runs Gerbil
compilation in the builder. A positive count lets it run compiler
processes, even if the limit is one. A build script can specify its
own count with `parallelize:`.

For the Gerbil distribution itself, `make -j6` passes the job count to
the build. An explicit setting such as `GERBIL_BUILD_CORES=6 make stdlib`
also works.

## Compiler tools

| Variable | Purpose |
| --- | --- |
| `GERBIL_GXC` | Gerbil compiler invoked by the build system |
| `GERBIL_GSC` | Gambit compiler used to generate native code |
| `GERBIL_GCC` | C compiler driver for linking; defaults to the compiler Gambit was configured with, else `gcc` |
| `GERBIL_AR` | Archiver for static libraries |

If you override a compiler, keep the generated code, headers and runtime
libraries compatible. In particular, use the Gambit compiler that was
built with your Gerbil installation.

## GERBIL_PKG_GIT_USER

When this variable is set the [package manager](./package-manager.md)
clones repositories over SSH as `git@host`. Otherwise it uses HTTPS.

## GERBIL_PKG_STORE

The directory where the package manager keeps the repository of each
package that it downloads. Its default is `~/.gerbil/store`. See
[the package store](./package-manager.md#the-package-store), and
[isolated installs](./package-manager.md#isolated-installs) for a project
with a store of its own.

## GERBIL_TAGS_FORMAT

`gerbil tags` uses `emacs` by default. Set `GERBIL_TAGS_FORMAT=vim`
for vi-style tags or choose the format for one invocation with
`gerbil tags -t vim -o tags`.
