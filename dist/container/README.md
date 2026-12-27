# Images and packages of Gerbil

Each distribution gets an image with Gerbil in it, and a package made from the
same build. Podman or Docker is all you need.

```sh
make -C dist/container debian            # the image localhost/gerbil/debian:<version>
make -C dist/container debian-package    # the package, in dist/container/out/debian
make -C dist/container packages          # the packages of all distributions
make -C dist/container help              # the other targets, and the variables
```

| Distribution | Release | Package |
|---|---|---|
| `alpine` | 3.25 | apk |
| `amazonlinux` | 2023 | rpm |
| `archlinux` | rolling | pkg.tar.zst |
| `centos` | Stream 10; also for RHEL 10 and its rebuilds | rpm |
| `debian` | 13 | deb |
| `fedora` | 45 | rpm |
| `ubuntu` | 26.04 | deb |

[Guix](guix/README.md) has a package too, made differently.

[distros.mk](distros.mk) is the list, with what each one needs. A package is for
the release that it was built on. For another one, give its image:

```sh
make -C dist/container ubuntu-package ubuntu_base=docker.io/library/ubuntu:24.04
```

## What gets built

The commit `HEAD`, without what isn't committed. `revision` picks another one,
and `tag` the version to call it. For a release, build the tarball that is
published, so that everything comes from the same file:

```sh
make -C dist/container packages tarball=/tmp/gerbil-v0.19.tar.gz
```

Allow one to two hours for a single job. On the v0.19.1 development tree, a
single job built with 8 GB of memory and no swap. For the original v0.19 release,
allow another 8 GB of swap. Use `jobs=8` for up to eight jobs.
More jobs need more memory. The standard library
scheduler estimates job sizes when limiting parallelism. To set a memory limit
with Podman, use `build_args="--memory=8g"`.

`configure` looks at the memory, and with more than 8 GB it makes larger C
functions on x86-64. To get the same on every machine, set it:
`configure_args="--enable-targets=js --enable-c-entries=32"`. The default is
`--enable-targets=js`, which adds the JavaScript target to C; keep it when you
give others.

## The packages

The package is `gerbil-scheme`. It puts Gerbil in `/opt/gerbil/<version>`, with
links to `gerbil`, `gxi`, `gxc` and the other tools in `/usr/bin`. It isn't
linked to `gsc`, because that name is taken by Ghostscript on some systems; it is
in `/opt/gerbil/bin`. `gxc` calls the C compiler and links to OpenSSL, SQLite and
zlib, so the package depends on GCC and on the development packages of these.
Projects need Git and `make`, so it depends on those too.

The compiled modules have no C debug information, which makes them a quarter
smaller.

No package is left in `out` that wasn't tried: the build installs it in the plain
image of the distribution and [check.sh](check.sh) compiles and runs a program
that uses these libraries.

```sh
sudo apt install ./gerbil-scheme_0.19-1~debian13_amd64.deb     # Debian, Ubuntu
sudo dnf install ./gerbil-scheme-0.19-1.fc45.x86_64.rpm        # Fedora, RHEL, Amazon
sudo apk add --allow-untrusted ./gerbil-scheme_0.19-r1_x86_64.apk
sudo pacman -U ./gerbil-scheme-0.19-1-x86_64.pkg.tar.zst
```

They aren't signed. They are for the architecture of the machine that builds them.

## The images

An image has Gerbil in `/opt/gerbil`, and what `gxc` needs. The one of Alpine also
has the static libraries, for `gxc -static`.

```sh
podman run --rm -it localhost/gerbil/debian:v0.19
```

### Publishing them

```sh
make -C dist/container publish
```

builds the images of `image_distros` for this machine's architecture, and asks
where they should go: Docker Hub, GitHub, Quay and any other registry. Each one is
optional, and you can change the name, so it works for your own account too. It asks
for the login, with a token that isn't shown or saved, and lists every tag before
it publishes anything. In a script, name them, and sign in beforehand:

```sh
make -C dist/container publish publish_to="ghcr.io/me/gerbil registry.example.org/gerbil"
```

One image name has all distributions, in its tags. For v0.19.1:

| Tag | What it is |
|---|---|
| `0.19.1`, `latest` | Debian |
| `0.19.1-alpine`, `alpine` | Alpine; the same for the others |
| `0.19.1-alpine-arm64` | only that architecture |

`latest=no` leaves out the ones without a version, for a fix of an older release.
For a release, `make -C dist images-publish` publishes images of both architectures,
which GitHub built: see [the release](../README.md#a-release).

## Files

| File | What it does |
|---|---|
| [Makefile](Makefile) | the targets above |
| [distros.mk](distros.mk) | base image, package format and dependencies of each distribution |
| [Containerfile](Containerfile) | the build, the same for all distributions |
| [install.sh](install.sh) | installs packages with the package manager of the distribution |
| [package.sh](package.sh) | writes the package, with [nFPM](https://nfpm.goreleaser.com/) |
| [check.sh](check.sh) | checks an installed Gerbil |
| [publish.sh](publish.sh) | publishes images to registries |
| [github.sh](github.sh) | builds the packages and images of a tag on GitHub |
| [alpine-build](alpine-build/) | another image: `make alpine-image` in the root of the sources |

`make alpine-image` doesn't use the tarball. It takes the modules that you already
built and compiles them for musl, for the projects of `gerbil new`; see
[Gerbil in Docker](../../src/guide/docker.md#alpine-build-image-from-a-local-checkout).
