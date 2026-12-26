# Packages and dependencies

The package manager is available as `gerbil pkg` or `gxpkg`. A package
name identifies a repository, for example `git.cons.io/mighty-gerbils/gerbil-utils`.
An import names a module. A single repository can provide many modules
and their names needn't resemble the repository URL.

## A project and its dependencies

Run these commands in the directory containing `gerbil.pkg`.
[Getting started](./getting-started.md) shows how to create a project.

```sh
gerbil deps
gerbil deps add git.cons.io/mighty-gerbils/gerbil-utils
gerbil deps install
gerbil build
```

The first command lists declared dependencies. `add` records a repository
in `gerbil.pkg`, and `install` fetches and builds the recorded dependencies.
Commit the package file with your code. On another machine, run
`gerbil deps install` followed by `gerbil build`.

`gerbil deps update` updates dependencies. `gerbil deps remove name` removes
a declaration. Uninstalling an installed package is a separate operation.

### The lock file

`gerbil deps install` records the commit of each package, and of the packages
that those need, in `gerbil.lock`. Commit this file too. Another machine then
gets the same sources, even when a branch or a tag has moved since.

| Command | Commits used |
| --- | --- |
| `gerbil deps install` | Those in `gerbil.lock`. After a change to `depend:`, new ones for what changed. |
| `gerbil deps install --frozen` | Those in `gerbil.lock`. It is an error if the file is missing or out of date. Use this in CI. |
| `gerbil deps update` | The newest ones for each dependency's branch or tag. |
| `gerbil deps update name` | The newest one for `name`. The others stay. |
| `gerbil deps update name@tag` | Those of `tag`, which is also recorded in `gerbil.pkg`. |

A [linked](#work-on-a-dependency) package is used as it is. While one is
linked, the lock file isn't changed, as others don't have your copy. Unlink it
and run `gerbil deps install` to record new versions.

A package whose files you changed under `.gerbil/pkg` causes a warning, and an
error with `--frozen`. Deleted files are always an error. In both cases your
changes stay as they are.

### When packages want different versions

A project has one version of each package, because all packages share the
module namespace. A version in the project's own `gerbil.pkg` always wins.
Otherwise the greatest version tag is used. A dependency without a tag accepts
any version. Other tags and branches can't be compared, so the first one found
is used. Only the versions in use count, not what a replaced version asked for.

A package that doesn't get the version it asked for causes a warning, such as

```text
*** WARNING example.org/util: using v2 for example.org/b, but example.org/a wants v1
```

Everything is built from source against the version used, so that a real
incompatibility usually shows as a build error or a failing test. Add
`example.org/util@v1` to your project to choose another version, or use
`--strict` to make each difference an error.

## The package manifest

A `gerbil.pkg` file marks the root of a package. It contains a single
property list. For example, this project uses the v0.19 Gerbil APIs and
pins its LMDB dependency to a Git tag.

```scheme
(package: example
 prelude: :gerbil/base
 gerbil: (from: "0.19")
 depend: ("git.cons.io/mighty-gerbils/gerbil-lmdb@v0.19"))
```

| Key | Meaning |
| --- | --- |
| `package:` | Prefix for library names. With `package: example`, `db.ss` defines `:example/db`. Omit it for an empty prefix. |
| `prelude:` | Default language for the package's modules. A source file may select its own prelude. |
| `namespace:` | Override the namespace used for runtime bindings. Usually best left to the expander. |
| `depend:` | List of repository names as strings. Append `@tag` to select a Git tag. |
| `build:` | Path to the build script for the installed package, relative to its root. Defaults to `"build.ss"`. Use `build.ss` for builds in the current directory. |
| `gerbil:` | Supported Gerbil releases. Omit it for packages that declare no restriction. |

See [how Gerbil derives library names](./module-system.md#how-gerbilpkg-determines-a-library-name)
for the relationship between the package prefix and the directory tree.

### Choosing a Gerbil release range

Use `from:` for the first supported release and `before:` for the first
unsupported one. Either bound may be omitted. For example, a maintenance
branch for the v0.18 series can declare

```scheme
(package: example gerbil: (from: "0.18" before: "0.19"))
```

A library that needs a fix introduced in v0.19.1 can use
`gerbil: (from: "0.19.1")`. A library that works only with releases
older than v0.19 can use `gerbil: (before: "0.19")`.
Versions are compared numerically. A missing patch number means zero.
The leading `v` is optional. A Gerbil development build such as
`v0.19-dev-42-gabc123` counts as `0.19.0`.

Starting with v0.19, `gxpkg` checks the manifest of the selected checkout
before installing its dependencies or running its build script. If the
check fails, the checkout may already have changed. Select a compatible
tag and retry. Running `gxi build.ss` directly bypasses this check.

## Work on a dependency

If you have the dependency checked out next to your project, link it
into the workspace in place of installing it from the network.

```sh
pkg=git.cons.io/mighty-gerbils/gerbil-utils
gerbil pkg link "$pkg" "$PWD/../gerbil-utils"
gerbil pkg build "$pkg"
gerbil pkg list
```

A link points to your working tree. Changes to a module still require
a build. Use `gerbil pkg unlink "$pkg"` to remove the link.

## Manage a workspace

`gerbil pkg list` shows the packages in the active workspace. This
is usually the project's `.gerbil` directory when run at the project
root. To inspect your global workspace from the same directory, use
`gerbil pkg list -g` or `gerbil pkg list --global-env`. An explicit
[`GERBIL_PATH`](./env-vars.md#gerbil_path) takes precedence.

| Command | Operation |
| --- | --- |
| `gerbil pkg install name` | Fetch and build a package |
| `gerbil pkg update name` | Update an installed package |
| `gerbil pkg build name` | Rebuild one installed or linked package |
| `gerbil pkg build all` | Rebuild all installed packages |
| `gerbil pkg clean name` | Remove build products |
| `gerbil pkg uninstall name` | Remove an installed package |
| `gerbil pkg retag` | Regenerate the workspace's tags |

Install packages from sources you trust. Builds run with your privileges.
Both the build script and macro expansion can execute code.

## Find packages

`gerbil pkg search` searches the
[Mighty Gerbils directory](https://git.cons.io/mighty-gerbils/gerbil-directory)
and any directories you have configured. All search terms must match.
Add `--contrib` to include the [community directory](https://git.cons.io/gerbil-contrib/gerbil-directory)
for a single search. To search just one directory, use `-d` instead.

```sh
gerbil pkg search lmdb
gerbil pkg search --all lmdb
gerbil pkg search --contrib tree-sitter
gerbil pkg search -d git.cons.io/gerbil-contrib/gerbil-directory
```

Search recommends the first compatible tag listed by the maintainer.
Use `--all` to see other releases. Entries without compatibility metadata
remain visible. Copy the full name including `@tag` to install a recommendation.

```sh
gerbil pkg install git.cons.io/mighty-gerbils/gerbil-lmdb@v0.19
```

The release range belongs to a particular checkout. For example, LMDB's
default branch requires Gerbil v0.19, while its `v0.18` tag still works
with Gerbil v0.18. The package manager shipped with v0.18 predates version
filtering. On that release, select the tag explicitly.

```sh
gxpkg install git.cons.io/mighty-gerbils/gerbil-lmdb@v0.18
```

A directory is advisory. A fresh install without a tag uses the repository's
default branch. An update without a tag keeps an existing pin. To switch
releases, supply the new tag explicitly. A directory cannot redirect an
install or add a dependency to your project.

Use `gerbil pkg dir list` to inspect additional directories and
`gerbil pkg dir add URL` to register one persistently. Supply a repository
name or a direct HTTPS URL to its `package-list` file.

## Publish a package release

Publish the repository with its `gerbil.pkg` and `build.ss`. The usual
way to write `build.ss` is to import `:std/build-script` and use
`defbuild-script`. A directory listing is optional.

Choose a Git tag for **your library's release**. The `gerbil:` range in
the tagged commit identifies the Gerbil releases it supports. For example,
to publish v2.0 of a library that now requires Gerbil v0.19, set
`gerbil: (from: "0.19")`, test the library, then commit the manifest
before creating the tag.

```sh
git add gerbil.pkg
git commit -m "Require Gerbil v0.19"
git tag -a v2.0 -m "Release v2.0"
git push origin HEAD refs/tags/v2.0
```

To advertise both release lines, submit an entry like this to the
directory's `package-list`. The file contains a list of entries. Put the
preferred tag first and keep each range consistent with its tagged manifest.

```scheme
("git.cons.io/gerbil-contrib/example"
 description: "Example library"
 versions: (("v2.0" from: "0.19")
            ("v1.4" from: "0.18" before: "0.19")))
```

On Gerbil v0.19 the recommendation is `git.cons.io/gerbil-contrib/example@v2.0`.
For a package distributed from its default branch, replace `versions:`
and its list with `gerbil: (from: "0.19")`. Search then prints the bare
repository name.
