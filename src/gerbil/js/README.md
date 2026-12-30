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
`GERBIL_JS_STD=no` leaves it out. `GERBIL_JS_REPL=yes` also builds the REPL for the browser
into `build-js/repl`; it is off by default, as it downloads CodeMirror with `wget`. Then make
the packages, with node and pnpm. This doesn't need Gerbil. It also adds the standard library
to the REPL, if there is one:

```sh
cd src/gerbil/js
pnpm install
BUILD_DIR="$OLDPWD/build-js" pnpm build
pnpm test
```

`gxc -target js -exe` doesn't need any of that. The build of Gerbil runs `lib.sh`, which puts the
code of Gerbil and the standard library for this target in `lib/js`. To do only that, run
`make js`, which does nothing if the sources are the same as last time.

## Versions

`gerbil-scheme` has the version of Gerbil: `0.19.0` for v0.19, and `0.19.1` for v0.19.1.
npm takes a version only once, so a fix of the package alone waits for the next Gerbil.
Development builds carry a prerelease suffix, as in `0.19.0-dev.0`.

`gambit-scheme` can change while the version of Gambit doesn't, as Gerbil pins commits of
Gambit. So its patch is that of Gambit times 100, plus the number of our own releases since:
4.9.800 for Gambit 4.9.8, then 4.9.801 and so on, and 4.9.900 for Gambit 4.9.9. Raise it in
its `package.json` when Gerbil's Gambit changed since the last release.

gerbil-scheme needs the exact gambit-scheme that is built with it, as compiled code only
runs with the same version of Gambit. The loaders work with any and have versions of their
own.

## Publish

```sh
pnpm -r publish
```

Use `--tag dev` for a prerelease. pnpm only publishes versions that aren't on npm yet, and replaces `workspace:` in the
dependencies with the versions.
