# Contributing to Gerbil

Gerbil is a growing open source project, your contributions are welcome and appreciated!

## LLM Assistance

Before we start, let's get the elephant out of the room:
*LLM assistance is perfectly acceptable, even encouraged*.
Simple as that, it is late 2026 now and leading models (open and
closed) are pretty good at Gerbil. We use them too.

Nonetheless, you are still expected to understand and own code you
submit. It should be clean, concise, and follow idiomatic gerbil
conventions. It must be easy to read and understand for humans; we
still have to maintain it.

Finally, when submitting a PR please disclose LLM assistance and the
model you used.

## Getting Started

To get started contributing to Gerbil, follow the
[Installation Guide](https://cons.io/guide/#installation)
to acquire the source code, install dependencies, and compile the system.
You'll need [git](https://git-scm.com/).

You may also install Gerbil from your package manager of choice, but the source code and
dependencies to modify and later test changes are still required.

Gerbil development is managed using
[git.cons.io](https://git.cons.io/mighty-gerbils/gerbil),
our own self-hosted [gitea](https://about.gitea.com/) server.
Pull requests (or "PRs") are the primary way to submit changes.
Start by forking the repository, and make your changes, then
[submit a pull request](https://docs.gitea.com/usage/pull-request).
You may have to register a new account, and
ask on our [gitter](https://gitter.im/gerbil-scheme/community)
for it to be given suitable privileges,
before you may submit your first PR.

If you don't wish to use our gitea server, patches may be accepted via
the [gerbil-users](https://groups.google.com/a/hackzen.org/g/gerbil-users) mailing list
as well.

### Branching

When working directly on the `mighty-gerbils/gerbil` repo (or others in the
`mighty-gerbils` namespace), please follow the following conventions for naming
branches:

- use a `doc-` prefix for documentation changes (ex. `doc-contributing`)
- use a `feat-` prefix for new features (ex. `feat-lsp`)
- use a `bug-` prefix for bug fixes (ex. `bug-compile-error-on-uninitialized-value`
- use a `core-` prefix for core compiler changes (ex. `core-union-types`)

## Contributing Documentation

Documentation work is a fantastic way to get started with contributing to Gerbil! If you
don't know where to start, there may be [issues marked with the `documentation`
label](https://git.cons.io/mighty-gerbils/gerbil/issues?q=is%3Aissue+is%3Aopen+doc+label%3Adocumentation)
that could be a good place to look. As of now, there are many areas of the Gerbil
codebase that do not have adequate documentation. The Gerbil Core team is actively
working to improve this, but help is always appreciated.

### Organization of Gerbil Documentation

The documentation at [cons.io](https://cons.io) is written in Markdown under
[`src/`](src/). The generator and browser app live in [`doc/`](doc/).

- The [Guide](src/guide/intro.md) introduces the language and its tools.
  Set the reading order in [`doc/nav.ss`](doc/nav.ss). Unlisted chapters
  follow the ordered ones alphabetically.
- The [Tutorials](src/tutorial/README.md) walk through working programs.
  Keep each tutorial with the code it explains under `src/tutorial/`.
- The [Reference](src/reference.md) covers the language, libraries and
  [development tools](src/dev/README.md). Place a module's page beside its
  source. For example, `src/std/format.md` documents `:std/format`.
  Use a directory's `README.md` for an overview.

Link to other Markdown files using relative paths, including the `.md`
extension. The generator rewrites links to published pages. To keep an
existing URL when moving a page, record its id in `doc/nav.ss`. Internal
development logs belong in `src/notes/`, which is excluded from publication.

### Previewing Changes

From the root of a built checkout, run the following commands for a static
preview at <http://127.0.0.1:5190/>. Check the generator output for duplicate
page ids and broken links.

```sh
make doc-pages
python3 -m http.server --bind 127.0.0.1 --directory build/doc 5190
```

For the interactive site, first [build the JavaScript packages](src/gerbil/js/README.md#build)
with Node.js and pnpm. Run `make doc` in place of `make doc-pages` above.
It builds the app and includes the browser REPL when `build-js/repl` is present.
Only `GERBIL_JS_REPL=yes src/gerbil/js/build.sh` makes that.

### Style Guide

We don't quite yet have a fixed style for Gerbil docs, but please try to remain
consistent with other docs in a similar category.

## Contributing to the Standard Library

Gerbil aims to have an extensive "batteries included" standard library. That being said,
not every new feature/module may get included. If there are questions, please reach out
in the [Matrix room](https://matrix.to/#/#gerbil-scheme-core:gitter.im) or [mailing
list](https://groups.google.com/a/hackzen.org/g/gerbil-users) for guidance or feedback.
Most often, if a module or package is decided to not be included in the stdlib, it will
be added to the [directory](https://git.cons.io/mighty-gerbils/gerbil-directory) instead.
Do not let this discourage from making contributions! The Gerbil ecosystem benefits
greatly from community library support!

**Contributions to the standard library should always be accompanied with corresponding
documentation.** Pull requests that do not include documentation may not be approved and
merged.

### Organization of the Standard Library

The standard library is located under `src/std`.

The `:std/make` build tool is used to compile the standard library, therefore new
modules must be included in the top level
[`build-spec.ss`](https://git.cons.io/mighty-gerbils/gerbil/blob/master/src/std/build-spec.ss)
for the stdlib, located at `src/std/build-spec.ss`.

Modules that provide types and an interface generally follow the following convention:

Source files for the module are stored in a folder with the intended name for the
module. A file is created at the same level as the folder with the same name with the
`.ss` suffix. This file is responsible for importing and re-exporting the API and/or
interfaces of the module.

Interfaces that are exported by a module are defined in a `interface.ss` file.

Public API symbols are defined in an `api.ss`.

Other source files may exist in this folder at the authors discretion, but should
generally not be imported by other modules.

An example of this structure can be observed with the S3 module:

- Module reexport: [`s3.ss`](https://git.cons.io/mighty-gerbils/gerbil/blob/master/src/std/net/s3.ss)
- Client API: [`client.ss`](https://git.cons.io/mighty-gerbils/gerbil/blob/master/src/std/net/s3/client.ss)
- Interface: [`interface.ss`](https://git.cons.io/mighty-gerbils/gerbil/blob/master/src/std/net/s3/interface.ss)

### Testing

New code should be tested to the best extent possible. Tests for a particular file
should live next to that file with a `-test` suffix applied to the name. If a test
covers an entire module, the module name with the `-test` suffix should be used instead.

For example, tests covering the `:std/net/websocket` module live in
`src/std/net/websocket/websocket-test.ss` and the tests for
`src/std/net/websocket/socket.ss` live in `src/std/net/websocket/socket-test.ss`.

#### Executing Test on the Standard Library

Executing tests on the standard library is slightly different than in other modules, as
it is not possible use a local tree directly. The process is documented in the [Hacking
on the Standard Library](https://cons.io/reference/dev/test.html) guide.

To execute all tests before submitting a pr, run `make check` from the root of the
repository. Alternatively, `./build.sh env gerbil test ./...` may be used.

## Style Guide

Gerbil code generally uses 2-space indents, though the syntax is very flexible. There is
no formalized style guide (yet), but do try to follow the style of other code in the
project whenever possible.

## Contributing to Gerbil Core

Gerbil's bootstrapping process is documented
[here.](https://cons.io/reference/dev/bootstrap.html) Contributions to the core are
welcome, but may be subject to more scrutiny than other changes: it's the heart of
Gerbil after all.

Changes to the core prelude, runtime, compiler, or expander require rebootstrapping. The
process (and a lot of context and background) is documented in [The Gerbil
Bootstrap](https://cons.io/reference/dev/bootstrap.html#recompiling-the-bootstrap).

Gerbil's core lives in `src/gerbil`.
