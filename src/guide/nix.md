# Gerbil with Nix

Use a Nix shell to supply the native tools and libraries for a Gerbil
source build. The v0.19 source archive includes the matching Gambit
revision. In a Git checkout, `./configure` fetches that revision for you.

## A development shell

Run this in the Gerbil source directory with `nixpkgs` on your Nix search path.

```sh
nix-shell -p bash git gnumake gcc pkg-config openssl zlib sqlite
```

Inside the shell, follow the [source build](./README.md#build-from-source).
Use a writable prefix if you intend to install. For work on the compiler
or standard library, you can use `./run.sh` in the checkout after the
build.

Keep the shell open when compiling applications. The C compiler and
linker need the library search paths supplied by the shell, including
any additional libraries your [foreign bindings](./ffi.md) use.

## A packaged Gerbil

If your Nix package set provides Gerbil, check the selected version
with `gerbil version` before trying the examples. Include Gerbil and
the libraries your project uses in the same development environment.
For a reproducible build pin both the package set and the source
revision. A sandboxed derivation also needs the pinned Gambit sources
available before configuration.
