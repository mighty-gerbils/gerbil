# Compiler driver API

Use `compile-module` to build a library from Gerbil code or `compile-exe`
to produce a runnable program. Both take their options as a single property
list. Request native compilation explicitly with `invoke-gsc: #t`.

For a build scheduler such as [std/make](../../std/make.md), the driver
also exposes the steps separately. You can discover dependencies before
committing to a build, generate Scheme for each module and schedule the
resulting native jobs as workers become available.

```scheme
(import :gerbil/compiler)
```

## Compile a file

```scheme
(compile-module "step.ss" [output-dir: "out" invoke-gsc: #t])
```

This example builds [step.ss](README.md#following-a-call) in the `out`
directory. The command-line driver supplies its own defaults.

| Procedure | Effect |
| --- | --- |
| `(compile-module srcpath [opts])` | Expand and compile one module, writing its interface and code. |
| `(compile-exe srcpath [opts])` | Build an executable from a source file and its dependencies. Use `output-file:` to name the program. |

The option list defaults to the empty list. Set `invoke-gsc: #t` explicitly
when you want native compilation. Common options include `output-dir:`,
`target:` (the symbol `C` or `js`), `optimize:`, `keep-scm:`, `verbose:`,
`debug:` and `gsc-options:` (a list of argument strings). The default
target is `C` and optimization defaults to true. Use `portable-fixnums: #t`
to use fixnum bounds common to 32-bit and 64-bit targets.

One process can compile for several targets, also at the same time in
different threads: the target and the load path are parameters. But it
can't use a module for two targets. The expander remembers the modules it has
imported, and the macros of a module have the same names for each target.
So use one process per target when they share modules. It is an error to compile or import a module for one target in a process
that has already used it for another. An ordinary import is for the target of
the process, which is `C` for `gxi`. The modules of `:gerbil` are the same for
each target, and any process can use them.

## Discover dependencies

```scheme
(def graph (compile-dependency-graph ["step.ss"]))
(def modules (dependency-graph-modules graph))
(ModuleDependencies-id (car modules))   ; => demo/step
```

`(compile-dependency-graph paths [opts])` expands a batch while sharing
one process's expansion cache. It returns a versioned datum suitable for
a worker to write. `dependency-graph-modules` validates that packet and
returns a list of `ModuleDependencies` records. Each record describes
one input. Its `id` and `imports` fields hold module names as symbols.
Its `files` field lists the other files that macros read, as the headers
of `:std/C/import`. A macro reports one with `(core-add-input-file! path)`
from `:gerbil/expander`, and `:std/make` compiles the module again when it
is newer than the output.
The macro has to be among the top-level forms of the module: the `gxc -deps`
worker below doesn't expand those in expressions. Files are compared by their
modification times, so a file replaced by an older one does not start a build.
The driver considers phase imports and nested modules. Dependency
discovery runs transformers, even though no native code is generated.
The API leaves expanded modules available for subsequent calls to `compile-module`
in the same process.

A macro that makes compiled modules in a cache of the user, as `:std/C/import` does, names their files with
`(core-add-provided-files! root files)`. Compiling the module copies them into its output directory, so a library works without that cache.

The separate `gxc -deps` worker defers expansion of module expressions until a
transformer needs the module’s values. Errors in deferred expressions surface
when the module is compiled.

| Operation | Meaning |
| --- | --- |
| `(module-build-dependencies path [checked])` | Collect one record. The optional identity table shares freshness checks within a batch. |
| `(module-dependencies->datum record)` | Encode one record for transfer to another process. |
| `(datum->module-dependencies datum)` | Validate and decode that record. |
| `(module-file-id id)` | Return the enclosing file's module ID. For example, `a/b~Inner` belongs to `a/b`. |
| `(module-source-file? path)` | Recognize `.ss` and `.sld` source paths. Dependency discovery also accepts `.ssi`. |
| `(module-source-changed? ctx file)` | Record the contents on first observation. Return true for a missing file, a later difference from that observation, or a change of a file that the expansion read. |
| `(module-stale-source ctx path checked import-source)` | Walk a cached expansion and its dependencies, returning a stale source path or `#f`. The last argument is the module importer. |

## Separate source and native work

```scheme
(def result (compile-module-source "step.ss" [output-dir: "out"]))
(def files (source-build-outputs result))
(def jobs (source-build-native-jobs result))
```

`(compile-module-source srcpath [opts])` keeps the generated Scheme and
collects the native jobs rather than running them. The returned packet
contains data, so a separate worker can run the jobs. Keep the output
files in place until the jobs consuming them have finished. A module
for `target: 'js` has no native jobs.

- `(execute-native-compile-job! job [run])` executes one job in its
  recorded directory. An optional runner receives the program and a
  list of arguments, including the source path.
- `(queue-native-compile-job! job)` enqueues a native job. The scheduler
  uses the input file size to prioritize pending work.
- `(add-compile-job! thunk [name])` enqueues a zero-argument procedure.
  The optional name identifies the job in diagnostics.
- `(execute-pending-compile-jobs! [cores])` drains the queue. Supply a
  positive fixnum to bound concurrency for this invocation. With no
  argument it uses the configured concurrency.

Choose either immediate execution or the queue for a given job. For
example, after collecting `jobs` above, finish the native build with
`(for-each queue-native-compile-job! jobs)` followed by
`(execute-pending-compile-jobs! 2)`.
