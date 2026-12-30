# The Gerbil source repository

This is the Gerbil source tree; it contains the sources for the entire Gerbil distribution.

When working with the Gerbil source tree follow these behavioral instructions:
- never lie to the user, just be frank.
- never sycophant the user, just be blunt and to the point.
- you are allowed to curse in order to add color to the conversation.

### Gerbil MCP

The [Gerbil MCP](https://git.cons.io/ober/gerbil-mcp) is available for source
navigation and interactive development.

## Gerbil editing protocol

Use `./check-syntax.sh FILE` from the checkout root. It reads and expands
the source with the checkout's stage1 build, the C target, and the module's
own prelude and macros. For an included file, pass its enclosing module.
You can pass several module paths.

1. Check the existing module before the first edit to establish a baseline.
2. Make the smallest edit that accomplishes the change. Immediately rerun
   the checker before making another edit, compiling, or running tests.
3. If a reader or expansion error appears after the edit, stop and inspect
   the changed region. Correct the edit and rerun the checker. If concurrent
   changes prevent attributing the failure, report the discrepancy.

If a check fails because the build or an import is missing, resolve the
dependency and rerun. Report an inherited source error separately.

## Build Instructions
### How to do a full build
Do this only once initially, you can work with incremental builds afterwards.
Ask the user first if they want a full build.

In this directory:
```
./configure --prefix=<gerbil-installation-prefix>
make -j<number-of-cores>
```

Ask the user if they want a non-default configuration prefix, and omit the argument if the user is fine with the default.
Ask the user how many cores they want for the build, you can default to all system cores.

A single C compilation can use 2 GB. On an 8 GB machine, start with one job.
When it detects at most 8 GiB, `configure` selects `--enable-c-entries=32` on
supported targets. Set a container memory limit such as `podman run --memory=8g`
to make the budget visible. The stdlib scheduler estimates each job’s memory use.
An oversized job can still run alone. See `memory:` in [std/make](src/std/make.md).

### How to do an incremental build
If you made changes in core:
```
GERBIL_BUILD_CORES=<number-of-cores> make stage1
```

If you made changes in stdlib:
```
GERBIL_BUILD_CORES=<number-of-cores> make stdlib
```

With `--enable-targets=js`, `gxc -target js` has a library of its own, `build/lib/js`.
`make stage1` and `make stdlib` don't update it. After them, do this; it does nothing
if the sources are the same:
```
make js
```

To measure a code generation change on the core itself, first build the changed
compiler with `make stage1`. That build still uses the bootstrap compiler for the
core. Save any local changes in `src/bootstrap` before regenerating it. Run
`make rebootstrap`, `make boot-clean`, `make stage0` and `make stage1` in order.
See [the bootstrap](src/dev/bootstrap.md).

Stage 1 passes `-e` to `gsc` for every core module. Put compiler options before
`-e` and check the generated files. Options such as `-debug-source` can be
ignored after it.

A stage1 rebuild may require rebuilding stdlib and tools before testing. Run
dependent builds sequentially: stage1, then stdlib, then tools. Never run concurrent
builders in the same build tree; check that no previous builder is still running
before starting another, including after a timeout or interrupted build.

### How to run tests
Use `./build.sh test gxtest-arguments ...`

To run a specific test file:
```
./build.sh test <your-test-file>
```
where the test file path is relative to the `src` directory.

To run all tests recursively in a directory:
```
./build.sh test the-directory/...
```

If you only edited test files, you don't need to rebuild.

## Running a build-local gxi

If you need to use `gxi` in the build environment, use the `run.sh`
script at the top of the Gerbil source tree. For a REPL, run `./run.sh`;
it runs `gxi` by default with the appropriate environment variables.
For `gxi` usage with arguments, use `./run.sh gxi arg ...`.

## Packages, container images and releases

Start at [dist/README.md](dist/README.md). In that directory, `make release`
uploads to a real draft release. Targets such as `images-publish` and `npm-publish` upload to
public registries. Never run these as tests. Use `make -C dist check-release`
from the checkout root to test release uploads without publishing anything.

## Working with the stdlib

See the stdlib [AGENTS.md](src/std/AGENTS.md) for instructions.

## Working with Gerbil in JavaScript

See the js [AGENTS.md](src/gerbil/js/AGENTS.md) for instructions.
