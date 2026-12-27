# Gerbil in Docker

The images are on Docker Hub, as [`gerbil/gerbil`](https://hub.docker.com/r/gerbil/gerbil).
Each one has Gerbil, a C compiler and the libraries that the standard library needs.

```sh
docker run --rm -it gerbil/gerbil                  # the interactive shell
docker run --rm gerbil/gerbil gerbil version
```

With Podman the name is `docker.io/gerbil/gerbil`. To compile `hello.ss` in the
current directory to a static executable:

```sh
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -v "$PWD:/work" \
  gerbil/gerbil:alpine gxc -exe -static -o hello hello.ss
./hello
```

| Tag | Distribution |
|---|---|
| `latest`, `debian` | Debian 13 |
| `alpine` | Alpine 3.25, with the static libraries for `gxc -static` |
| `ubuntu` | Ubuntu 26.04 LTS |
| `fedora` | Fedora 45 |
| `centos` | CentOS Stream 10 |
| `amazonlinux` | Amazon Linux 2023 |
| `archlinux` | Arch Linux, only for x86-64 |

The others are for x86-64 and ARM64. These tags move to each new release. To stay with
one version, put it in the tag: `0.19` is Debian, `0.19-alpine` is Alpine, and so
on. The images can compile for JavaScript as well as for C.

## Build an image

A project that uses the typed prelude needs an image built from a
matching Gerbil revision. You can check an existing image with
`gerbil version` or build one from the same Git commit as your checkout.

From a Gerbil checkout, this builds the current commit on Debian, with Podman if
it is installed and Docker otherwise:

```sh
git submodule update --init
make -C dist/container debian jobs=4 tag=dev
podman run --rm localhost/gerbil/debian:dev gerbil version
podman run --rm -it localhost/gerbil/debian:dev
```

The other distributions are `alpine`, `amazonlinux`, `archlinux`, `centos`,
`fedora` and `ubuntu`. The same files make their packages: `debian-package`,
without `tag=dev`, makes a `.deb`. See `dist/container/README.md`.

The images are built with an empty `--enable-march=`, so they run on any CPU
of the architecture. A normal source build on Linux is tuned for the machine
that builds it.

## Build a project

From the directory containing the project's `gerbil.pkg`, mount the
sources and run the same [project commands](./getting-started.md)
as on the host.

```sh
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$PWD:/work" gerbil/gerbil sh -ec 'gerbil deps -i && gerbil build'
```

The build products land in the mounted project's `.gerbil` directory.
Use a fresh checkout if the host and the container have different
toolchains. Compiled modules are native code.

## Build a static executable

In a project created with `gerbil new`, run `make` for Docker or
`make docker=podman` for Podman. The generated Makefile uses the Alpine image
from the active Gerbil installation. It checks the image ID in the local
engine and loads the installed archive on first use. The release executable
is written to `.gerbil/bin/`.

[Cross-platform binaries](cross-platform-binaries.md) shows how to make a static
executable several times smaller, and for other processors and systems.

To use a different image, pass `DOCKER_IMAGE`, for example
`make docker=podman DOCKER_IMAGE=localhost/my-gerbil:dev`.

### Alpine build image from a local checkout

From the source root, run `make -j4 alpine-image docker=podman`.
This separate build step uses
Docker by default and tags the result locally as
`localhost/gerbil/alpine-build:<short Git commit>`. Set `alpine_image` to choose
a different tag or `alpine_base` to supply a local Alpine base. The default base
is `docker.io/library/alpine:3.25`.

After the image build, `make install` installs the archive at
`<gerbil-home>/share/images/alpine/gerbil.tar` and its image ID in the
adjacent `gerbil.id`. The same files are included in a staged `DESTDIR`
installation. Installing Gerbil requires no running container engine.

Start with a completed Linux build of this checkout for the image architecture.
The build takes the generated Scheme modules and their interfaces from
`build/lib`. Inside Alpine it rebuilds the pinned Gambit revision with musl,
compiles the loadable modules with their FFI flags, and runs `build-libgerbil.ss`
on the separate Scheme files in `lib/static` for standalone executables.
The image contains the Gerbil tools in `/opt/gerbil/bin`, a musl C/C++
toolchain, and development headers and static libraries for OpenSSL, SQLite
and zlib.

To compile a standalone executable and run it on a Linux host of the same
architecture, run the following from a project containing `hello.ss` with an
exported `main`. Set `image` to the tag produced above.

```sh
podman run --rm --pull=never -v "$PWD:/work:Z" "$image" gxc -exe -static -o hello hello.ss
./hello
```
