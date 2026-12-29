# gxpkg — Package manager

```text
gerbil pkg command [option ...] [argument ...]
gxpkg command [option ...] [argument ...]
```

Run `gerbil pkg help` for all commands. Gerbil also accepts `new`,
`deps`, `build`, `env` and `clean` directly. The following sequence
creates a project and opens a REPL in its environment.

```sh
mkdir greeting
cd greeting
gerbil new -p example -n hello
gerbil build
gerbil env gxi
```

See [Getting started](../guide/getting-started.md) to turn this project
into a command-line program.

## new

`gerbil new` writes a project template into the current directory.
`-p prefix` sets the package prefix (defaulting to the current user).
`-n name` sets the project name (defaulting to the directory name).
Use `-l public-name` to link the project under a public package name.

## add and remove

`gerbil pkg add name[@tag] ...` adds dependencies to the current project and
installs them. `gerbil pkg remove name ...` removes dependencies, and uninstalls
the packages that nothing needs anymore. With `add --strict`, packages that want
different versions of a dependency are an error. See
[a project and its dependencies](../guide/package-manager.md#a-project-and-its-dependencies).

## dlx

`gerbil pkg dlx [-u] [-c program] name[@tag] [argument ...]` runs a program of a
package without installing it. See
[run a program without installing it](../guide/package-manager.md#run-a-program-without-installing-it).

## deps

`gerbil deps list` shows dependencies and `gerbil deps install` installs
them. Use `gerbil deps add` or `gerbil deps remove` to change the set,
and `gerbil deps update` to update dependencies. The project's
[gerbil.pkg](../guide/package-manager.md#the-package-manifest) records its dependencies
and the Gerbil releases it supports. For example, `gerbil: (from: "0.19" before: "1.0")`
includes v0.19 and excludes v1.0. See [publishing a tagged release](../guide/package-manager.md#publish-a-package-release).

`gerbil deps install` writes the exact commit of every package to `gerbil.lock`,
and later installs use those commits. See
[the lock file](../guide/package-manager.md#the-lock-file).

`gerbil deps why name` prints each path of dependencies from the project to a
package, and `gerbil deps outdated` lists the locked packages that have something
newer. See [inspecting dependencies](../guide/package-manager.md#inspect-the-dependencies).

| Option | Effect |
| --- | --- |
| `install --frozen` | Fail if `gerbil.lock` is missing or doesn't match `gerbil.pkg`, and never change it. For CI. |
| `install --offline` | Never download. Fail if the [package store](../guide/package-manager.md#the-package-store) lacks a package. Independent of `--frozen`. |
| `add -i`, `add --install` | Also install the project's dependencies. |
| `--strict` | With `add -i`, `install` or `update`, fail when packages want different versions of a dependency. |

## build

`gerbil build` builds the current project. Supply package names to
build installed packages or `all` to build every installed package.

| Option | Effect |
| --- | --- |
| `-d`, `--dependencies` | Build package dependencies. |
| `-r`, `--dependents` | Rebuild installed packages that depend on the selected packages. |
| `-R`, `--release` | Build static release executables. |
| `-O`, `--optimized` | Request full-program optimization for executables. |
| `--debug` | Build with debugging symbols. |
| `-g`, `--global-env` | Use the user's global environment even inside a project. |

Each package builds after the installed packages it depends on among those
being built, so `gerbil build -r foo` rebuilds `foo` and then its dependents
in dependency order. A dependency cycle among them is an error.

The build runs the package's `build.ss` with `compile`, and `clean` runs it
with `clean`. A script without the owner's executable bit, as from an archive
or a checkout that lost file modes, runs as `gxi build.ss`.

See [Building](../dev/build.md) and [build scripts](../std/build-script.md)
for defining the targets.

In a [workspace](../guide/package-manager.md#workspaces), `gerbil build` at the
root builds every package. In the directory of a package it builds that one,
after the packages of the workspace that it needs.

## env

`gerbil env command argument ...` runs a command with the project's
binaries and libraries available. In the example above, `gerbil env hello
--help` invokes the executable in `.gerbil/bin`. The parent shell keeps
its original environment when the command exits.

## clean

`gerbil clean` removes build products for the current project.
As with `build`, you can name installed packages, use `all` or select
the global environment with `-g`.

## Packages

Use `gerbil pkg search` to find packages. Search terms are case-insensitive
[rx patterns](../std/text/rx.md#syntax) matched against package names and descriptions.

| Search option | Effect |
| --- | --- |
| `--contrib` | Include the [community directory](https://git.cons.io/gerbil-contrib/gerbil-directory) for this search only. |
| `-d`, `--directory` | Search only the specified repository or package list URL. Cannot be combined with `--contrib`. |
| `--all` | Include every listed tag and packages for other Gerbil releases. |
| `--list` | Print an association list of names and descriptions. |

Search includes the Mighty Gerbils directory and any configured directories by default.
It shows the first compatible tag as `name@tag`. A fresh `install name` uses the
repository default. Use `install name@tag` to select that exact release.

Use `list` to see installed packages, and `install`, `update` and `uninstall` to manage them.
`link` and `unlink` let you work from a local checkout. `dir` manages
the package directories used for discovery. See the
[package manager guide](../guide/package-manager.md) for workflows and
`gerbil pkg help install` for an individual command's options.
