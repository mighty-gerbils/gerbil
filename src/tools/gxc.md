# gxc — Compiler

```text
gerbil compile [options] file ...
gxc [options] file ...
```

By default `gxc` compiles library modules for the native runtime and
installs the results under `$GERBIL_PATH/lib`. Use `-exe` for a program
with a `main` procedure. For a project with a build script, use
[gerbil build](gxpkg.md#build).

If `hello.ss` imports `./util`, put the compiled library on the load path
when compiling the program. The `-d` option only sets the output directory.

```sh
gxc -d lib util.ss
GERBIL_LOADPATH="$PWD/lib${GERBIL_LOADPATH:+:$GERBIL_LOADPATH}" gxc -exe -o hello hello.ss
./hello
```

The same compilation from Scheme, for example in a REPL or a build tool,
uses the [compiler driver](../gerbil/compiler/driver.md). Unlike `gxc`, the
driver only runs `gsc` when `invoke-gsc:` is true. As `gxc -exe` does, compile
the program's module before linking the executable:

```scheme nocheck
(import :gerbil/compiler)
(compile-module "util.ss" [output-dir: "lib" invoke-gsc: #t])
(add-load-path! "lib")
(compile-module "hello.ss" [output-dir: "lib"])
(compile-exe "hello.ss" [output-dir: "lib" output-file: "hello" invoke-gsc: #t])
```

## JavaScript

With `-target js`, a module is compiled to Gambit Scheme for JavaScript, as with
`-S`, without native objects (`.o1`). To get JavaScript, make a program with
`-exe`. For a web application, [gerbil-loader](../gerbil/js/gerbil-loader/README.md)
compiles the modules.

With `-target js`, `-exe` makes one JavaScript file with the program, the
modules it uses and the runtime. It runs in Node.js:

```sh
gxc -target js -exe -o hello.js hello.ss
./hello.js
```

Without `-o`, the file has the name of the module and the extension `.js`.
This needs a Gerbil that was configured with `--enable-targets=js`.
Node.js runs it as a CommonJS module. In a package with `"type": "module"`,
use the extension `.cjs`, as in `-o hello.cjs`.

Compile the program's own modules for the same target. They go to
`$GERBIL_PATH/lib/js`, which is on the load path for this target:

```sh
gxc -target js util.ss
gxc -target js -exe -o hello.js hello.ss
```

With `-d`, use a directory other than that of the native modules, as both
have the same file names. Put it in `GERBIL_LOADPATH` for the program.

The options for the C compiler and linker, such as `-static`, `-cc-options`
and `-ld-options`, have no effect here. A module that needs a C library,
such as one that uses `:std/ffi`, can't be compiled for JavaScript. Neither
can a program in `#lang :javascript`, as its runtime library is only built for C.

## Linking standard library overlays

Both `gxc -exe` and `gxc -exe -full-program-optimization` allow new
`:std/` modules. Gerbil reserves `:gerbil` and rejects replacements for
installed `:std/` modules at link time. A local interface or static file
can conflict with a module already used by compiled callers. Remove the
conflicting entry from the build output or load path and rebuild the
affected packages. See [Reserved names and standard library overlays](../guide/module-system.md#reserved-names-and-standard-library-overlays)
for a compatibility package example and the risks of unchecked calls.

## Output and target

| Option | Effect |
| --- | --- |
| `-d dir` | Write compiled modules to this library directory. The default is `$GERBIL_PATH/lib`, or `$GERBIL_PATH/lib/js` for `-target js`. |
| `-exe` | Build an executable. |
| `-o file` | Name the executable or build result. |
| `-static` | Link external library dependencies statically. |
| `-target C`, `-target js` | Select the native C backend (default) or the [JavaScript backend](../gerbil/js/README.md). |
| `-l lang`, `--lang lang` | Select the prelude language. |
| `-deps` | Write the dependency graph for the supplied modules. |
| `-s` | Keep intermediate Scheme source. |
| `-S` | Stop before invoking Gambit's compiler. Modules for `-target js` always do. |

## Optimization and diagnostics

Both optimization levels verify types. Use `-O0` when investigating a
difference in generated code. For example, compile with `-O0 -S` and
then `-O1 -S` to inspect the two versions of the intermediate Scheme.
See [Type semantics](../guide/type-semantics.md) for examples of what
the compiler proves.

| Option | Effect |
| --- | --- |
| `-O0` | Disable Gerbil optimizations. |
| `-O1`, `-O` | Enable Gerbil optimizations (default). |
| `-no-fast-call` | Call other modules' procedures through their checked entry. See [Reloading compiled callers](#reloading-compiled-callers). |
| `-full-program-optimization` | Compile the executable and its dependencies together in Gambit. See [Choosing a link strategy](../dev/optimizing.md#choosing-a-link-strategy). |
| `-portable-fixnums` | Use fixnum bounds common to 32- and 64-bit targets. |
| `-portable` | Use portable fixnum bounds and leave host placement to Gambit. |
| `-fixpoint-budget n` | Allow this many refinement rounds before widening (default 32). |
| `-inference-budget n` | Limit fact comparisons per search (default 16384). |
| `-Wgroup`, `-Wno-group` | Enable or disable a warning group. |
| `-Werror` | Treat enabled warnings as errors. |
| `-g` | Compile with debug symbols. |
| `-V` | Show compilation steps. Lowercase `-v` prints the version. |

The groups `constructor`, `specializer`, `traversal`, `fixpoint` and `inference` are
enabled by default. For example, `-Werror -Wno-traversal` makes warnings
fatal while allowing implicit traversals without a diagnostic.

### Warning pragmas

Use `declare` to change the warning policy in source. For example, an
imported initializer can fill the inherited slots of a subclass even
though the compiler cannot see those writes.

```scheme
(defmethod {:init! Packet}
  (lambda (self payload)
    (declare (pragma -Wno-constructor))
    (initialize-header! self)
    (set! self.payload payload)))
```

Here the exception applies only to this initializer. A proven missing
write is still a compilation error. See
[Constructor analysis](../gerbil/core/objects.md#constructor-analysis) for the
distinction between an error and an inconclusive check.

A top-level pragma applies to its module. An internal declaration
overrides the enclosing settings inside its body. The last setting for
each option wins. The initial settings come from the command line.
Use `-Werror` or `-Wno-error` to change the severity of enabled warnings.
Set budget warnings at module scope since inference can run across
definitions.

```scheme
(declare (pragma -Werror -Wno-traversal))
```

Only `gxc` consumes the pragma. Other clauses in the same declaration
still reach the backend.

## Reloading compiled callers

With optimization, a call to another module's procedure whose arity the
compiler knows becomes `##fast-call`, which jumps to the procedure's
entry without checking the argument count. If `reload!` then replaces
that procedure, the compiled caller still jumps the same way into the
new one. When the new procedure comes from source, the process can
crash, even if the arity is unchanged.

For a development build that you reload from the REPL, turn the fast
call off. The setting applies to the code a module is compiled into, so
it is the compiled *callers* that must be built without it. A build does
not recompile a module that is up to date when the setting changes.
Start from a clean build:

```bash nocheck
gerbil clean
export GERBIL_BUILD_NO_FAST_CALL=1
gerbil build
```

Only the exact value `1` disables fast calls. An unset, empty or zero value
keeps the default. Keep the variable set for later development builds.
`gerbil build` passes it to its compiler processes. To switch back, unset it and do
another clean build. A module compiled by hand takes `-no-fast-call`:

```bash nocheck
gxc -no-fast-call -O app/server.ss
```

Disabling fast calls can slow programs down significantly, particularly
code with frequent calls across modules. The other optimizations stay
on. Use it only for development builds.

The flag removes the assumption of a fixed procedure entry that makes a
reloaded procedure crash its compiled callers (#1584). It does not make
other compiled code current. Code inlined from another module stays as
it was compiled, and changing a procedure's signature still requires
rebuilding its callers.

## Backend options

Use `-cc-options '...'` and `-ld-options '...'` to pass a string of
options to the C compiler and linker respectively. `-gsc-flag flag`
passes one flag to Gambit, and `-gsc-option option value` passes an
option with an argument. Run `gxc -h` for the installed compiler's options.
