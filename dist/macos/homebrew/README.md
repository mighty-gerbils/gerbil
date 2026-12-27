# Gerbil Homebrew Tap

The Homebrew packages of [Gerbil Scheme](https://cons.io), for macOS and Linux.

```sh
brew tap mighty-gerbils/gerbil https://git.cons.io/mighty-gerbils/homebrew-gerbil
brew install mighty-gerbils/gerbil/gerbil-scheme
```

The home of this tap is [git.cons.io/mighty-gerbils/homebrew-gerbil](https://git.cons.io/mighty-gerbils/homebrew-gerbil). The
repository on GitHub is a mirror. If you tapped that one before, change to
this one with

```sh
brew tap --custom-remote mighty-gerbils/gerbil https://git.cons.io/mighty-gerbils/homebrew-gerbil
```

Use the full name of the formula: `brew install gerbil-scheme` can install the
one of homebrew-core instead, which may be a release behind.

If you installed it with `--HEAD` before, Homebrew takes that for the newest one
and doesn't upgrade it. Remove it first, with all older versions:

```sh
brew uninstall --force mighty-gerbils/gerbil/gerbil-scheme
```

## With your OpenSSL, or with ours

There are two packages for a Mac, and you can have one of them at a time:

- `gerbil-scheme` uses the OpenSSL of Homebrew, `openssl@4`. Homebrew installs
  it if you don't have it, and keeps it up to date. Take this one, unless you
  have a reason not to.
- `gerbil-scheme-with-ssl` brings an OpenSSL of its own and needs no other
  package. Take this one on an Intel Mac: Homebrew has no bottles for Intel
  anymore, and would compile its OpenSSL on your machine. Security fixes for
  this OpenSSL come with new versions of this package, so keep it up to date.

```sh
brew install mighty-gerbils/gerbil/gerbil-scheme-with-ssl
```

On Linux there is only `gerbil-scheme`.

## The compiler

`gxc` compiles your programs with the C compiler that Gerbil was built with. From
v0.19.1 on, that is GCC 16 for `gerbil-scheme` on Apple Silicon, and Homebrew
installs it too: a small benchmark ran about 20% faster with it. If you don't want
GCC, take `gerbil-scheme-with-ssl`, which uses Apple's clang, as every package does
on Intel.

## Programs that you compile

An executable that `gxc` makes uses the OpenSSL of the package that you compiled
it with, if it uses one at all, for example for `:std/crypto/digest` or HTTPS. It
doesn't contain it:

- with `gerbil-scheme`, it needs Homebrew's `openssl@4`
- with `gerbil-scheme-with-ssl`, it needs that package itself

It runs on your Mac. On another Mac it runs only if the same package is
installed there too, in the same place. To see what a program needs, run
`otool -L` on it.

## Staging

To test the next release, install `gerbil-scheme-staging`, or
`gerbil-scheme-staging-with-ssl`. Uninstall the package that you have first.

```sh
brew uninstall gerbil-scheme
brew install mighty-gerbils/gerbil/gerbil-scheme-staging
```

## gsc and gsi

They are not linked, because Gambit and Ghostscript have programs with those
names. They are in

```sh
ls "$(brew --prefix gerbil-scheme)"/libexec/current/bin
```

## Problems and changes

Please report problems [here](https://git.cons.io/mighty-gerbils/homebrew-gerbil/issues). The source of this tap is `dist/macos/homebrew` in
the [Gerbil repository](https://git.cons.io/mighty-gerbils/gerbil); send changes there.
