# Packages and dependencies

The package manager is available as `gerbil pkg` or `gxpkg`. A package
name identifies a repository, for example `git.cons.io/mighty-gerbils/gerbil-utils`.
An import names a module. A single repository can provide many modules
and their names needn't resemble the repository URL.

## A project and its dependencies

Run these commands in the directory containing `gerbil.pkg`.
[Getting started](./getting-started.md) shows how to create a project.

```sh
gerbil pkg add git.cons.io/mighty-gerbils/gerbil-utils
gerbil deps
gerbil build
```

`add` records a repository in `gerbil.pkg`, then fetches and builds it with what
it needs. Add `@tag` to the name for a version. `gerbil deps` lists the declared
dependencies. Commit the package file with your code. On another machine, run
`gerbil deps install` followed by `gerbil build`.

`gerbil deps update` updates dependencies. `gerbil pkg remove name` removes one,
and uninstalls the packages that only it needed. The last part of the name is
enough, such as `gerbil-utils`. These packages stay installed:

- those that another installed package needs
- [linked](#work-on-a-dependency) ones, and those with changes, new files or commits of your own
- all of them if `GERBIL_PATH` isn't the project's own `.gerbil`, as other projects can use them

`gerbil deps add` and `gerbil deps remove` only change `gerbil.pkg` and
`gerbil.lock`, and leave the installed packages as they are.

### The lock file

`gerbil deps install` records the commit of each package, and of the packages
that those need, in `gerbil.lock`. Commit this file too. Another machine then
gets the same sources, even when a branch or a tag has moved since.

| Command | Commits used |
| --- | --- |
| `gerbil deps install` | Those in `gerbil.lock`. After a change to `depend:`, new ones for what changed. |
| `gerbil deps install --frozen` | Those in `gerbil.lock`. It is an error if the file is missing or out of date. Use this in CI. |
| `gerbil deps install --offline` | The same, but only from [the package store](#the-package-store). It is an error if a package isn't there. Can be used with `--frozen`. |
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

### Inspect the dependencies

`gerbil deps why` shows why a package is there. It prints every path from the
project to the package:

```text
$ gerbil deps why util
PACKAGE             WANTED  IN USE
example.org/a       any     75ee5eea517f
  example.org/util  v1      v2 5803d4360c3b

example.org/b       any     88049e5fc31e
  example.org/util  v2      v2 5803d4360c3b
```

`WANTED` is the version that the package above, or the project, asks for.
`IN USE` is the tag or branch and the commit in `gerbil.lock`. The last part of
the name is enough if only one package has it. The command reads the installed
packages and doesn't use the network. The exit status is 1 if the package isn't a
dependency, or if the short name fits several.

`gerbil deps outdated` asks each repository for its branches and tags, and lists
the packages in `gerbil.lock` that have something newer. It changes nothing.

```text
$ gerbil deps outdated
PACKAGE           LOCKED           UPDATE        NEWER TAGS
example.org/a     75ee5eea517f     ec1f1b8c2148
example.org/util  v2 5803d4360c3b  same          v3 v2.1

Up to date: 1, outdated: 2, not checked: 0
```

`UPDATE` is the commit that `gerbil deps update` would choose for the same tag or
branch. An updated package can ask for other versions of its own dependencies,
which shows only after the update. `NEWER TAGS` has the version tags, such as
`v3` or `v2.1`, that are greater than the locked one. `update` doesn't choose
these: use `gerbil deps add -i name@tag`. For a package locked at a branch or a
commit, they are compared with the version tag of that commit, if it has one.

A linked package isn't checked. If a repository can't be reached, there is a
warning and the others are still checked. The exit status is 0 in all these cases,
whether or not something is outdated. It isn't 0 after an error, such as a missing
or invalid `gerbil.lock`.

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
| `name:` | The repository name of a package in a [workspace](#workspaces), by which others there depend on it. |
| `workspace:` | At the root of a [workspace](#workspaces), the directories of its packages. |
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

## Workspaces

Several packages in one repository can form a workspace. The `gerbil.pkg` in
the directory above them lists where they are. A `/*` at the end stands for
each directory there that has a `gerbil.pkg`.

```scheme
(workspace: ("server" "libs/*"))
```

They share the `.gerbil` directory and the `gerbil.lock` of that root, so each
dependency is installed and built once. All commands work in the root and in
the directory of each package. `gerbil deps add` changes the package that you
are in, as `gerbil pkg add` does, and `gerbil deps install` installs what all of them need.

A package that others in the workspace depend on has a `name:`. They then have
that name in `depend:`, and always get the package in the workspace.

```scheme
;; libs/util/gerbil.pkg
(package: acme/util name: "git.cons.io/acme/util")
;; server/gerbil.pkg
(package: acme/server depend: ("git.cons.io/acme/util"))
```

`gerbil build` at the root builds them in the order of their dependencies.
If they ask for different versions of another package, the greatest is used,
with a warning. A version in the `gerbil.pkg` of the root wins.

A workspace is only used if its `gerbil.pkg` has the same owner as the one of
the package. The directories in `workspace:` have to be in the workspace, and not
links to somewhere else.

## Run a program without installing it

`gerbil pkg dlx` runs a program of a package, in the directory that you are in:

```sh
gerbil pkg dlx example.org/tool@v1 --help
```

What comes after the package goes to the program. Neither your project nor
`~/.gerbil/bin` changes. The first time, the package is built, which can take a
while. The messages of the build go to the standard error.

The program is the one with the name of the package, or its only one. Choose
another with `-c name`, before the package. Programs of the packages that it depends
on don't count. Without a tag, gxpkg looks for a newer
version once a day, or at once with `-u`.

This runs code from the package on your machine, as building any package does.
The programs are in `dlx` in the package store. You can delete that directory at
any time.

## Manage the installed packages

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

### The package store

Each package is downloaded once, into a Git repository under `~/.gerbil/store`.
Every project gets a local clone of it, which shares the disk space of the
Git objects when both are on the same file system. The files themselves are
the project's own, so a build can write among them.

With a lock file, a package version that is in the store installs without
the network. A checkout doesn't depend on the store afterwards, so you can
delete the store at any time. Set `GERBIL_PKG_STORE` to keep it in another
directory, for example one that a CI service caches.

If you can't write to your home directory, as in some containers, the store is
in the `.gerbil` directory of the project.

### The build cache

By default, each project builds its packages itself. With
`GERBIL_PKG_BUILD_CACHE=1` in the environment, the store also keeps what each
package builds, and other projects copy that instead of building it again:

```sh
export GERBIL_PKG_BUILD_CACHE=1
gerbil deps install
```

A cached build is used only for the same commit, the same versions of its
dependencies, the same Gerbil and C compiler, and the same values of the
environment variables that its source reads. **It can still be out of date:**
`gxpkg` doesn't compare C libraries, headers or other programs that a build uses.
So use it where those stay the same, as in a CI service that always starts from
the same image. `gerbil pkg build` always runs the build script.

After such a change, delete the directory `build` in the store. Projects still
have what they copied, so build that again in each of them, without the cache:

```sh
unset GERBIL_PKG_BUILD_CACHE
gerbil pkg clean all
gerbil pkg build all
```

Any value other than `1` leaves the cache off. It is also off if you can't write
to the store.

`gxpkg` finds the variables by looking for `(getenv "NAME")` in all files of the
package except `.md` files. If `getenv` is used in another way, the package isn't
cached, with a warning. It doesn't see what shell scripts and makefiles read. In
both cases, the package can list all the variables that its build reads in
`gerbil.pkg`, and they are used instead:

```scheme
(package: my-package
 cache: ("MY_PACKAGE_BACKEND" "MY_PACKAGE_LEVEL"))
```

`cache: #f` keeps a package, and what depends on it, out of the cache.

To make the cache safe, `gxpkg` builds a package from a clean copy of its commit,
with only the packages in its `depend:`, and theirs. In these cases it is built in
the project as before, with a warning, and isn't cached:

- It can't be built like that, for example because it imports a package that it
  doesn't list.
- The output has the path of the source in it, as with `debug: #t` in the build
  script or `-g` for the C compiler. The first such install builds it twice.

With `GERBIL_BUILD_DEBUG` set, nothing is cached.

### Isolated installs

The store is shared between projects, also when `GERBIL_PATH` is the project's
own. For an install that neither reads nor changes anything in `~/.gerbil/store`,
give the project a store of its own, with an absolute path. Fill it from
`gerbil.lock` in a clean checkout, as packages that are already installed
aren't downloaded again:

```sh
export GERBIL_PATH="$PWD/.gerbil"
export GERBIL_PKG_STORE="$PWD/.gerbil/store"
gerbil deps install --frozen
```

With a copy of that store, and the same two variables, a clean checkout on
another machine installs without the network:

```sh
gerbil deps install --frozen --offline
```

`--frozen` and `--offline` are independent. `--frozen` takes the versions from
`gerbil.lock` and never changes it, but downloads what the store lacks.
`--offline` never downloads, and fails if the store lacks something. Without a
lock file, it chooses among the versions that are in the store.

`--offline` is about what `gxpkg` downloads. The build script of a package can
still use the network. To prevent that too, run the install where there is none,
such as in a container without a network.

The manifests of packages that are installed from `gerbil.lock` have the full
commit as the version, so they don't depend on which tags the store has. Other
packages, such as linked ones, have what `git describe --tags --always` says.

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
