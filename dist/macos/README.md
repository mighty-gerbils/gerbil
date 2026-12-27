# Gerbil packages for macOS

This directory has the sources of the macOS packages. To install Gerbil
on a Mac see [the guide](../../src/guide/macos.md).

- [homebrew](homebrew): the tap, [mighty-gerbils/homebrew-gerbil](https://git.cons.io/mighty-gerbils/homebrew-gerbil), as a git subtree
- [macports](macports): a ports tree with the port `gerbil-scheme`
- [release.sh](release.sh): points both of them at a release
- [formulae.sh](formulae.sh): writes the other formulae from `gerbil-scheme.rb`
- [bottles.sh](bottles.sh): has the bottles built, and publishes them

## A release

Tag the release as [the release process](../../src/dev/release.md) says, then make the source
tarball. It includes Gambit; the archives that Forgejo and GitHub make
from a tag do not, and cannot be built.

```sh
dist/source-tarball.sh -o /tmp v0.19
dist/macos/release.sh v0.19 /tmp/gerbil-v0.19.tar.gz
```

Attach that same file to the release: the recipes have its checksums, and
another `tar` gives other ones. Then try the recipes and commit them.

## Homebrew

The tap is <https://git.cons.io/mighty-gerbils/homebrew-gerbil>. GitHub has a
mirror of it, whose machines build the bottles. The bottles are on the release
pages of that mirror for now; `BOTTLE_HOST=cons` puts them on git.cons.io, when
[Homebrew can download from there](https://git.cons.io/mighty-gerbils/homebrew-gerbil/issues/1).

homebrew-core has [a `gerbil-scheme`](https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/g/gerbil-scheme.rb) too, which Homebrew's own people and bots
update from the tags on GitHub. Since v0.19 has Gambit as a submodule, its
`url` has to change from GitHub's archive of the tag to our tarball.

### Bottles

In a checkout of the tap, with the new formula committed:

```sh
.../dist/macos/bottles.sh build gerbil-scheme
# when builds have passed, and again for the ones that come later
.../dist/macos/bottles.sh publish gerbil-scheme
```

`publish` attaches the bottles to a release of the tap, writes their checksums
into the formula and commits it. The `main` of the tap is protected: push the
commit as a branch, open a pull request, and after its merge run `bottles.sh
mirror gerbil-scheme` for the copy on GitHub. The bottles are
for Apple Silicon and Intel with macOS 15 or later, and for Linux on x86-64 and
ARM64.

### The formulae

Edit `gerbil-scheme.rb` only. `formulae.sh` writes the others from it:

```sh
dist/macos/formulae.sh release                         # -with-ssl
dist/macos/formulae.sh staging origin/v0.19-staging    # -staging, -staging-with-ssl
```

Those `-with-ssl` have an OpenSSL of their own, whose version is at the top of
`formulae.sh`. **We** have to follow its security releases: change the version
there, write the formulae and make new bottles. Each formula has bottles of its
own.

### The compiler

GCC, as on Linux. On an M3, a small benchmark ran about 20% faster with GCC 16 than
with Apple's clang. Compiling isn't faster: all of v0.19 took half an hour with
either, and a 50 kB module 12 seconds with GCC against 8 with clang. The exception
is C code with `___SINGLE_HOST`, which takes clang many times as long as GCC.

`gxc` uses the same compiler, so the packages depend on it. These use clang:

- Homebrew on Intel, because Homebrew has no bottle of GCC there and compiling GCC
  takes hours.
- Homebrew's `gerbil-scheme-with-ssl`, which needs no other package.
- MacPorts with the variant `+clang`.

The Mac bottles of v0.19 were all built with clang.

### The subtree

Change the formula here, then send it to the tap.

```sh
git subtree push --prefix dist/macos/homebrew \
    ssh://gitea@git.cons.io:2222/mighty-gerbils/homebrew-gerbil.git main
```

`git subtree` finds the last common commit by two lines in the message of
a commit that has the same files as the tap. A squash merge has to keep
them:

    git-subtree-dir: dist/macos/homebrew
    git-subtree-split: <the commit of the tap>

## MacPorts

MacPorts has an unrelated port called `gerbil`, an image viewer, so ours
is `gerbil-scheme`. To use the tree here, add its URL to
`/opt/local/etc/macports/sources.conf`, above the `rsync` line:

    file:///path/to/gerbil/dist/macos/macports [nosync]

```sh
(cd dist/macos/macports && portindex)
port lint gerbil-scheme
sudo port -v test gerbil-scheme
sudo port -v install gerbil-scheme
```

In that order `install` uses the build of `test`. The other way around MacPorts
compiles everything twice.

`.github/workflows/macports.yml` does this on GitHub's machines: push the files of
this directory to a branch `macports/TAG` of the GitHub mirror of the tap.

MacPorts takes ports only as pull requests on GitHub. The port here is the one to
edit, and `port.sh` copies it to the fork that the pull request comes from:

```sh
dist/macos/release.sh v0.19.1 gerbil-v0.19.1.tar.gz    # the version and checksums
# commit it, and then
dist/macos/port.sh submit
```

It stops if somebody at MacPorts changed their copy, or that of the open pull
request. `port.sh diff` shows what: take
it over here, and use `submit -f`.

## Others

- Nix: nixpkgs has Gerbil packages, in `pkgs/development/compilers/gerbil`.
  Their maintainers update them there.
