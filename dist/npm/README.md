# Gerbil packages for npm

| Package | What it is |
|---|---|
| `gerbil-scheme` | Gerbil, its compiler and the standard library in JavaScript |
| `gerbil-loader` | imports Gerbil modules with webpack, rspack, vite and rollup |
| `gambit-scheme` | Gambit and its compiler in JavaScript, which `gerbil-scheme` needs |
| `gambit-loader` | imports Gambit files with the same tools |

Their sources and versions are explained in
[src/gerbil/js](../../src/gerbil/js/README.md). To make them from the source
tarball of a release and test them, on Linux with node and pnpm:

```sh
mkdir -p /var/tmp/npm
dist/npm/build.sh -o /var/tmp/npm gerbil-v0.19.tar.gz 0.19.0
```

It builds Gerbil for C and JavaScript first, which takes most of the time. On a Mac
the standard library doesn't build for JavaScript yet: `std/os/kqueue` fails. Then
an owner of the packages publishes them:

```sh
pnpm login --registry https://registry.npmjs.org/
dist/npm/publish.sh /var/tmp/npm --dry-run
dist/npm/publish.sh /var/tmp/npm
```

`.github/workflows/npm.yml` builds and tests them on GitHub in about two hours: push
the files of this directory to a branch `npm/TAG` of the GitHub mirror of the tap, and
download the artifact `npm-whole`.

npm wants a second factor from whoever publishes. If it refuses without asking for
one, add `--otp CODE`; the packages that are there already are left out.

The other packages of Gerbil can compile for JavaScript too, but don't have these
libraries. In v0.19 that takes two steps, because `gxc` without `-S` makes native
code of the module:

```sh
gxc -target js -S -O -d js hello.ss
gsc -target js -prelude '(##include "~~lib/_gambit#.scm")' -c -o hello.js js/hello.scm
```
