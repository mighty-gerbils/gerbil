# Gerbil in JavaScript

- The npm packages are `gerbil-scheme`, `gerbil-loader`, `gambit-scheme` and `gambit-loader`.
  The directories of the last two are in `gambit/`. Each package has its source in `src`. The
  build makes `dist`, which is what gets published.
- The other files are for the REPL in the browser and for `gerbil.js`, the `gerbil` command.
- `gambit` doesn't depend on Gerbil, so that it can move to the repository of Gambit.

## Build

First compile the Scheme code, in the environment of a Gerbil that is built with
`--enable-targets=js`. From the top of the source tree:

```sh
./run.sh src/gerbil/js/build.sh "$PWD/build-js"
```

That is all for `build-js/gerbil.js`. It also compiles the standard library into
`build-js/lib/std`, with `std-order.ss` and `std.ss`; that takes a while and a few GB of memory, and
`GERBIL_JS_STD=no` leaves it out. Then make the packages, with node and pnpm. This doesn't
need Gerbil. It also adds the standard library to the REPL, which is in `build-js/repl`:

```sh
cd src/gerbil/js
pnpm install
BUILD_DIR="$OLDPWD/build-js" pnpm build
pnpm test
```

## Versions

The major and minor version are those of Gambit or Gerbil. The patch is their patch times
100, plus the number of our own releases since. So for Gambit 4.9.8, gambit-scheme is
4.9.800, then 4.9.801 and so on, and for Gambit 4.9.9 it is 4.9.900. For Gerbil v0.19, the
corresponding release version of `gerbil-scheme` is `0.19.0`. Development
builds carry a prerelease suffix, as in `0.19.0-dev.0`.

gerbil-scheme needs the exact gambit-scheme that is built with it, as compiled code only
runs with the same version of Gambit. The loaders work with any and have versions of their
own.

## Publish

```sh
pnpm -r publish
```

Use `--tag dev` for a prerelease. pnpm only publishes versions that aren't on npm yet, and replaces `workspace:` in the
dependencies with the versions.
