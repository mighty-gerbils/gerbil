# Gerbil and Guix

This repository is a [Guix channel](https://guix.gnu.org/manual/en/html_node/Channels.html)
with one package, `gerbil`. Guix has a package of the same name, of an older
version; the newest wins.

## Installing it

Add the channel to `~/.config/guix/channels.scm`:

```scheme
(cons (channel
       (name 'gerbil)
       (url "https://git.cons.io/mighty-gerbils/gerbil.git")
       (branch "master"))
      %default-channels)
```

```sh
guix pull
guix install gerbil
```

Or from a checkout of this repository, without the channel:

```sh
guix shell -L dist/container/guix/channel gerbil -- gxi
```

Guix compiles it on your machine, because no server has it built: one to two
hours, and 8 GB of memory with as much swap.

Our commits aren't signed for Guix, so it can't authenticate the channel; you trust
the server and HTTPS.

The package brings what `gxc` needs: GCC, OpenSSL, SQLite and zlib. Guix refuses to
have two versions of one of them in a profile. If you have, say, another
`gcc-toolchain`, use `guix shell gerbil`, or a profile of its own:

```sh
guix install -p ~/.guix-gerbil gerbil
. ~/.guix-gerbil/etc/profile
```

It compiles to C and to JavaScript. For `gxc -static`, add the static libraries, which Guix keeps
apart:

```sh
guix shell -L dist/container/guix/channel gerbil gcc-toolchain gcc-toolchain:static \
    openssl:static sqlite:static zlib:static
```

## Building and checking it

This needs Podman or Docker, not Guix:

```sh
make -C dist/container guix                                      # the released tarball
make -C dist/container guix tarball=/tmp/gerbil-v0.19.1.tar.gz   # this file
```

The path of a tarball is absolute, and it has to be the one in the package: after
`release.sh` for a new version. This builds the package in Guix's sandbox, and compiles programs with it in an
environment that has nothing else. The container is privileged, because Guix
isolates its builds itself.

| File | What it does |
|---|---|
| [channel](channel/gerbil/packages/gerbil.scm) | the package |
| [build.sh](build.sh) | starts the container of the [Containerfile](Containerfile) |
| [in-container.sh](in-container.sh) | builds the package |
| [check.sh](check.sh) | compiles programs with it |
| [release.sh](release.sh) | changes the version and the checksum |

## A new release

The package builds the tarball on the release page, so it is updated after the
release is published. `make -C dist published tag=v0.19.1` does that, together with
Homebrew and MacPorts. Commit the change; the channel has it once it is on `master`.
