# Build Tool

## Overview

Describe a project as a set of build targets. `make` discovers module
dependencies, rebuilds stale targets and can compile independent modules
in parallel. See [Building a project](../dev/build.md) for a complete build script.

```scheme
(import :std/make)
```

In a project's `build.ss`, pass `make` a [list of targets](#target-specifications)
followed by keyword arguments for the [build settings](#build-settings).
For source that needs the macros in `_gambit#.scm`, use the
[include-gambit-sharp](#include-gambit-sharp) helper.

With parallel source compilation, each ready Gerbil module runs in a fresh
compiler process. Make compiles a provider’s native artifacts before releasing any targets
that import it. Gerbil does not support dependencies on foreign code during
macro expansion. Native jobs for independent leaf
modules run after the source workers finish. A failed build prints the
directory containing the worker logs and marks unfinished targets for retry.

A trivial wrapper is available for simple projects, in the `:std/build-script` library,
exporting a macro `defbuild-script`.
The macro takes a *build-spec* first followed by keyword settings,
and defines a function `main` in the context of the current file.
The function `main`, when invoked with the argument `"compile"` or with no arguments,
will compile the project in the current directory:
The Gerbil `load-path` will be augmented with the current directory while compiling
(by passing a `srcdir:` parameter to `make`), while
the prefix from a `gerbil.pkg` file in the current directory (if defined) will be used
(by passing a `prefix:` parameter to `make`).

### Target specifications

The *build-spec* passed to `make` or to `defbuild-script` is
a list of individual target specifications.
Each target specification can be:

  - A string, which specifies a Scheme module.
    The `".ss"` extension is automatically added if no extension is specified.
    Dependencies will be automatically detected.

  - A list of the form `(gxc: file (plist ...) opts ...)` or just `(gxc: file opts ...)`,
    where (a) the file is a string as above, (b) the optional plist allows to specify
    extra build options, and (c) the remainder of the options are passed to `gsc`
    while compiling the file. The only supported extra build options so far are:
    (1) `extra-inputs:` followed by a list of extra inputs, e.g. files that are `include`'d
    or otherwise `read` at build-time, and (2) `foreground:` followed by a boolean
    (default `#f`, so only useful value `#t`) that forces the Gerbil compilation to happen
    in the foreground, e.g. because it requires side-effects to the Gerbil compiler
    not available when invoking `gxc` but already done before calling `make`,
    such as having loaded `~~lib/_gambc#.scm` at syntax-expansion time.
    The `"-ld-options"` among the options are also recorded in the module's
    `.ldd` file under the library's `static` directory. An executable that
    links the module, in this package or in another one that depends on it,
    gets those options without repeating them.

  - A list of the form `(gsc: file (plist ...) opts ...)` or just `(gsc: file opts ...)`,
    which compiles a raw Gambit Scheme file directly with `gsc`.
    As for `gxc:` above, (a) the file is a string as above, (b) the optional plist allows to specify
    extra build options, and (c) the remainder of the options are passed to `gsc`
    while compiling the file. The only supported extra build option so far is:
    `extra-inputs:` followed by a list of extra inputs, e.g. files that are `include`'d
    or otherwise `read` at build-time.
    Such a target is useful for FFI and other low-level interactions with the Gambit runtime.

  - A list of the form `(static-include: file)` where the file is a C file
    (or C++, if Gambit was compiled in C++) that will be compiled into the application.

    Place `gsc:`, `static-include:` and `copy:` inputs immediately before the
    Gerbil module that uses them. The builder groups these inputs with the
    following `gxc:` target, which may also be written as a module name.
    The compiler generates both the `.ssi` and the `.ssxi`. Losing either
    file triggers an incremental rebuild of the module.

  - A list of the form `(exe: file opts ...)` where the file is a Gerbil Scheme module source file
    (with the `".ss"` extension automatically added by default) that exports a function `main`.
    The file will be compiled by `gxc` with the provided options into an executable binary, that,
    when invoked, calls the `main` function with a single argument, the list of command-line parameters
    (excluding the `argv[0]` command location).

  - A list of the form `(static-exe: file opts ...)` which is similar to the `exe:` case above,
    except that the executable will be fully statically linked.

  - A list of the form `(optimized-exe: file opts ..)` which is similar to `exe:` above, but
    builds the executable with full program optimization. Note that you may have to pass
    library dependencies expclitly in this case, using `"-ld-options" "-lyourlib" ...` in the
    options.

  - A list of thhe form `(optimized-static-exe: file opts ...)` which is similar to
    `optimized-exe:` above, except that it use fully static linkage for the executable
    binary.

  - A list of the form `(copy: file)` which specifies a file that will be copied
    to the Gerbil library path. It can be a precompiled C object, Scheme file, data file, etc.,
    that your library uses and needs be present wherever your library is installed.

### Build Settings

Use these keyword arguments with `make` or the [`defbuild-script` macro](build-script.md).

  - `srcdir:` specifies the top directory under which to find the source code
    for your project, such that if you specify a target `"foo/bar"` or `"foo/bar.ss"`
    then it will refer to a file `"foo/bar.ss"` under this directory.
    This argument is mandatory when calling `make`, and is the only mandatory settings argument.
    However, this argument is prohibited when using the `defbuild-script` macro,
    since the macro uses `(path-normalize (path-directory (this-source-file)))`
    to automatically extract this directory from the current `./build.ss` file containing it
    and pass it to `make` (and you cannot override it).
    You may use the same trick in your `./build.ss` if for some reason you don't use that macro.
    (The trick is similar to `$(realpath "$(dirname "${BASH_SOURCE[0]}")")` in *bash*
    or `$(realpath "$(dirname "$0")")` in *zsh*).

  - `prefix:` specifies a prefix to the path of your Gerbil modules.
    This prefix will affect how your modules are named and where they will be installed
    within your *libdir*. Thus, a prefix of `legs` means that a file `"foo/bar.ss"`
    will be compiled into a module `legs/foo/bar` that you can import with `(import :legs/foo/bar)`
    and that will be installed under your *libdir* as a bunch of files starting with the prefix
    `legs/foo/bar`. The default, `#f`, means that a prefix will be extracted from the the `package:`
    value in the `gerbil.pkg` file in the `srcdir`, if it is defined and a symbol,
    and otherwise no prefix at all (all module names must then be fully-qualified).

  - `libdir:` specifies the directory under which compiled library files will be installed.
    If left unspecified, the default `#f` designates
    the shell value of `$GERBIL_PATH/lib` if the according environment variable is defined,
    or else your `~/.gerbil/lib/` directory.

    When the shell can find `flock` or `lockf`, `make` and `make-clean` take an
    exclusive lock on `libdir/.make/lock`. A second invocation targeting the
    same library directory fails immediately. The lock is released when the
    coordinator finishes or exits, including after an interruption. After
    forcibly terminating a build coordinator, wait for its compiler workers to
    exit before cleaning or rebuilding in the same library directory. Leave the
    lock file in place between builds. Hosts without either utility build
    without locking. Independent compiler invocations and different library
    directories sharing a `bindir:` or `build-deps:` are outside this lock.

  - `bindir:` specifies the directory under which compiled executable files will be installed.
    If left unspecified, the default `#f` designates
    the shell value of `$GERBIL_PATH/bin/` if the according environment variable is defined,
    or else your `~/.gerbil/bin/` directory.

  - `force:` specifies a boolean that if true forces the recompilation
    of every target in the current build. If for some reason a subtle change
    causes the build system to incorrectly believe some targets are up-to-date
    when they are not, you can use `force: #t` to force a complete rebuild.
    Note that usually, this means that you failed to specify a dependency
    (for instance, by using `(include ...)` and not specifying the file
    in a `dep:` argument to a `(gxc: ...)` target).
    It may also be a bug in Gerbil, in which case, please report it.

  - `optimize:` specifies a boolean that if true tells Gerbil to optimize the code some more,
    which should result in faster code, at the cost of compilation taking more time.
    The default is `#t`.

  - `debug:` specifies one of `#f`, `env` or `src`, and controls how much debugging information
    Gerbil will include in the compiled file. The default is `env`.
    With `#f` Gerbil drops all debug information;
    with `env` it keeps a lot of information about the variables;
    with `src` it additionally keeps around the expanded source code in the compiled output.
    Each level makes debugging easier at the cost of larger output, and larger compilation time.
    In production, you probably want `#f` or maybe `env` if operators can sometimes debug there;
    for development, you probably want `src` for libraries you don't compile often,
    and `env` for code you compile over and over.
    Be sure to properly quote the symbol when passing it as argument to a function, as in
    `(make build-spec debug: 'src)`.

  - `static-debug:` specifies the same thing as `debug:` but for the statically linked objects
    that will be used to build static executables. The default is `#f`.

  - `verbose:` specifies a boolean or a real number.
    The default `#f` should print a minimal amount of information,
    mostly telling you which module is bein compiled and that's all.
    If any value but `#f`, some extra messages may be printed.
    If it is a number, even more messages may be printed (try up to 8 or 9).

  - `build-deps:` specifies the path to a file, by default under *srcdir*,
    that will store a cache of which files were built at what time from what dependencies,
    which can somewhat accelerate the build.
    If you have multiple projects in the same directory,
    i.e. invocations of `defbuild-script` or `make` with different `build-spec` arguments,
    then you need to have these invocations specify distinct `build-deps:` arguments
    to avoid clashes; otherwise projects will overwrite each other's cache.

  - `parallelize:` specifies the number of multiprocessor cores that Gerbil will attempt
    to use while compiling code. If it's a number _n_ no less than 2, then
    Gerbil will spawn as many as _n_ subprocesses to compile. If it's `0` or less,
    then Gerbil will not spawn processes to compile files from Gerbil `.ss`
    to Gambit `.scm` but compile them in the current image.
    It will still spawn processes for Gambit compilation as such.
    If it's `1`, then Gerbil will spawn a subprocess for the Gerbil compilation steps
    as well as for the Gambit compilation step, but only one process at a time.
    If it's `#t` (the default), then the environment variable `GERBIL_BUILD_CORES` is consulted,
    and used as above if it's an integer (represented as a decimal string).
    Otherwise (including if it's `#f`), then no parallelism is used, same as `0`.
    Note how the default behavior is to compile in parallel according to a specified number of cores,
    but that the default behavior's default number of cores is `0`, which disables parallelism.
    An older release of Gerbil (v0.16) did use `(##cpu-count)` by default, but this was disabled
    and the current behavior is to default to `0` because parallelism has
    known failure modes with rough edges when you try to compile on a machine with a lot of cores
    but not a lot of memory. `memory:` now keeps the jobs within the memory, but
    parallelism is still disabled by default. To use all cores:
    `export GERBIL_BUILD_CORES="$(gsi -e '(display (##cpu-count)) (newline)')"`

  - `memory:` limits the memory of the jobs that run at the same time. The default,
    `#t`, uses what is available when the first job starts: on Linux the available
    memory within the limits of the cgroup, elsewhere the memory of the machine.
    If that can't be determined, there is no limit; `verbose: 1` shows it.
    A number is a limit in bytes, and `#f` is no limit. It is a limit on estimates:
    650 MB for a source job, and for a native job 200 MB and 2 KB for each byte
    of its generated Scheme code. The next job waits until it fits, or until no
    other is running, so a job larger than the limit runs alone. With `#t` on Linux
    it must also fit in the memory that is free at that moment, less a reserve of a
    fifth of the limit, as some jobs need more than their estimate. Swap doesn't
    count. The limit doesn't cover dependency discovery, or native jobs of source
    compiled in the coordinator.

  - `processes:` controls whether a positive `parallelize:` count uses separate
    Gerbil source compiler processes. The default is `#t`. Set it to `#f` for
    code that needs the build script’s compiler state. Native compilation still
    follows the worker limit. `GERBIL_GXC` selects the worker executable and
    defaults to `~~bin/gxc`.
  - `dependency-processes:` controls where make discovers module imports,
    including implicit preludes and imports in nested and phased modules.
    The default, `#f`, uses the coordinator. Use `#t` to expand the graph in
    one child, `'module` for one child per module, or `'package` to batch by
    source directory. The last two modes run up to `parallelize:` children.
    Source compilation and dependency discovery can be configured independently.
    When discovery reuses a coordinator expansion, a change to a previously
    observed file in the module’s `extra-inputs:` stops the build before workers
    start. With isolated discovery, the same check applies if the coordinator
    compiles that module (for example, with `parallelize: 0` or `foreground: #t`).
    Before compiling a cached expansion, the coordinator also checks the source
    files it observed for the module, its imports, and its prelude. If one
    changed, make names the file and asks you to restart the build in a fresh
    process. Rewriting the same contents passes this check.
    List files that can introduce imports, such as an `include`, in `extra-inputs:`.
    If a module was already expanded before the first discovery, make has no
    record of its source or included files at expansion time. Start a fresh
    build process to pick up edits made in that interval.

To inspect the graph without compiling, run `gxc -deps file.ss other.ss`.
The command writes one Scheme datum to stdout. Use `-o path` to write it to a
file. Each module record contains its identifier and its direct dependency IDs.

## Exports

| Binding | Purpose |
| --- | --- |
| [`cppflags`](#cppflags), [`ldflags`](#ldflags), [`append-options`](#append-options) | Assemble compiler and linker flags. |
| [`env-cppflags`](#env-cppflags), [`env-ldflags`](#env-ldflags) | Read the build environment. |
| [`include-gambit-sharp`](#include-gambit-sharp), [`enable-shared?`](#enable-shared) | Inspect the host configuration. |
| [`make`](#make), [`make-clean`](#make-clean) | Build or clean a target specification. |
| [`pkg-config-libs`](#pkg-config-libs), [`pkg-config-cflags`](#pkg-config-cflags) | Collect flags for several libraries. |
| [`shell-config`](#shell-config), [`pkg-config`](#pkg-config) | Run a configuration command. |

## Reference

### Procedures

#### append-options

```scheme def
(def (append-options . opts)
  => :string)
```

`(append-options string ...)` joins the nonempty strings with spaces.

#### cppflags

```scheme def
(def (cppflags (lib : :string)
               (flags : :string))
  => :string)
```

`(cppflags lib fallback)` queries compiler flags and uses `CPPFLAGS`
and the fallback on failure.

#### enable-shared?

```scheme def
(def (enable-shared?)
  => (Maybe :pair))
```

`enable-shared?` returns the matching list tail if the configure
command contains `--enable-shared`, or `#f` otherwise.

#### env-cppflags

```scheme def
(def (env-cppflags)
  => :procedure)
```

`env-cppflags` returns a procedure that prepends the current `CPPFLAGS`
to a string of compiler flags. If the variable is unset, it returns `identity`.

#### env-ldflags

```scheme def
(def (env-ldflags)
  => :procedure)
```

`(env-ldflags)` does the same for `LDFLAGS` and linker flags.

#### include-gambit-sharp

```scheme def
(def (include-gambit-sharp)
  => List)
```

`include-gambit-sharp` returns a list of Gambit command-line arguments
to include `_gambit#.scm` from the installation or active build prefix.
An SMP build also sets the corresponding conditional expansion feature.

#### ldflags

```scheme def
(def (ldflags (lib : :string)
              (flags : :string))
  => :string)
```

`(ldflags lib fallback)` gets linker flags from `pkg-config`. If the
query fails, it prepends the environment's linker flags to `fallback`.

#### make

```scheme def
(def (make buildspec . rest))
```

`make` builds targets whose inputs changed.
Settings are keyword arguments. The build uses a lock in the library directory.

#### make-clean

```scheme def
(def (make-clean . args))
```

`make-clean` removes build products for the
specified targets. Supply the same output directories as for `make`.

#### pkg-config

```scheme def
(def (pkg-config (lib : :string) . args))
```

`pkg-config` runs `pkg-config --silence-errors` with the
library name and supplied arguments through `shell-config`.

#### pkg-config-cflags

```scheme def
(def (pkg-config-cflags . libs)
  => :string)
```

`(pkg-config-cflags lib ...)` collects `--cflags` output in the same order.

#### pkg-config-libs

```scheme def
(def (pkg-config-libs . libs)
  => :string)
```

`(pkg-config-libs lib ...)` collects `--libs` output for each library
and joins the results with spaces.

#### shell-config

```scheme def
(def (shell-config (cmd : :string) . args))
```

`shell-config` runs a command with the given arguments,
raises on a nonzero exit status and reads one line of standard output.
