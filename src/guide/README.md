# The Gerbil Guide

Gerbil is a post modern dialect of LISP with a Scheme core, designed for growing programs.
You can try an idea at the REPL, turn it into a library, and compile a
program that uses it to a native executable.

Start with [installation](#installation), take a [tour of the language](./intro.md),
or [build and test your first project](./getting-started.md).

## Try Gerbil

Suppose a web server logs the path and byte count of each response.
How many bytes did we serve for a particular path? Try this in the
browser REPL or in `gxi`.

```scheme
(defstruct Transfer ((path : :string) (bytes : :fixnum)))

(def (bytes-served path transfers)
  (def (count (item : Transfer) total)
    (if (equal? item.path path)
      (+ total item.bytes)
      total))
  (foldl count 0 transfers))

(def traffic
  [(Transfer "/index" 120)
   (Transfer "/logo"  800)
   (Transfer "/index"  80)])

(bytes-served "/index" traffic)
```

The result is `200`. The annotation `(item : Transfer)` tells Gerbil how
to resolve `item.path` and `item.bytes`. The running total starts at zero
and needs no annotation. Try `"/logo"` and a path that never appears.

## Explore the language

- Start with [An Introduction to Gerbil](./intro.md). Follow an event
  counter from the REPL to a native executable and explore the standard library.
- [The module system](./module-system.md) builds a library with a macro,
  a separately compiled client and a custom prelude.
- [The object system](./object-system.md) explains how Gerbil constructs
  objects, resolves methods and specializes code for a class. It includes
  a tour of the metaobject protocol.
- [The type system](./type-system.md) explains what a contract enforces,
  with examples of expansion and the Scheme emitted by the compiler.
- [What a type promises](./type-semantics.md) states the rules for
  substitution, mutation, higher-order calls and separate compilation.
- [Calling C](./ffi.md) takes a binding from a C prototype to a Gerbil
  module, including the awkward bits about ownership.

## Installation

The quickest way to try Gerbil is with Docker or Podman, on x86-64 or ARM64:

```sh
docker run --rm -it gerbil/gerbil
```

This starts the [interactive shell](./shell.md). See [Docker](./docker.md) for the
images of other distributions, and for building a project with them.

The examples in this guide use Gerbil v0.19. Run `gerbil version` to
check your installation, or install a [Linux package](#linux-packages) or
[Homebrew's](#homebrew), for macOS.
If you’re upgrading from v0.18, see the [porting guide](../release-notes/porting-to-v0.19.md)
for changes to the prelude and standard library imports.

Coming from Scheme? Install the [R7RS prelude](./r7rs.md) to use
`define-library` and Scheme import sets. The [SRFI libraries](./srfi.md)
also work directly in Gerbil programs. Both are separate packages in v0.19.

### Linux packages

The [release page](https://git.cons.io/mighty-gerbils/gerbil/releases) has packages
for these distributions. Download the one for your processor, then install it from
the directory that it is in:

| Distribution | Processor | Install it |
|---|---|---|
| Debian 13 | x86-64, ARM64 | `sudo apt install ./gerbil-scheme_0.19-1.debian13_amd64.deb` |
| Ubuntu 26.04 LTS | x86-64, ARM64 | `sudo apt install ./gerbil-scheme_0.19-1.ubuntu26.04_amd64.deb` |
| Fedora 45 | x86-64, ARM64 | `sudo dnf install ./gerbil-scheme-0.19-1.fc45.x86_64.rpm` |
| CentOS Stream 10, RHEL 10 | x86-64, ARM64 | `sudo dnf install ./gerbil-scheme-0.19-1.el10.x86_64.rpm` |
| Amazon Linux 2023 | x86-64, ARM64 | `sudo dnf install ./gerbil-scheme-0.19-1.amzn2023.x86_64.rpm` |
| Alpine 3.25 | x86-64, ARM64 | `sudo apk add --allow-untrusted ./gerbil-scheme_0.19-r1_x86_64.apk` |
| Arch Linux | x86-64 | `sudo pacman -U ./gerbil-scheme-0.19-1-x86_64.pkg.tar.zst` |

These are the names for x86-64; those for ARM64 end in `arm64` or `aarch64`.
The packages aren't signed. To check a download, get `SHA256SUMS` from the same page
and run `sha256sum --check --ignore-missing SHA256SUMS`.

They install Gerbil in `/opt/gerbil`, with links to its commands in `/usr/bin`, and
bring the C compiler and libraries that `gxc` needs. They can compile for JavaScript
as well as for C.

### Homebrew

On macOS, install Gerbil from our
[Homebrew tap](https://git.cons.io/mighty-gerbils/homebrew-gerbil):

```sh
brew tap mighty-gerbils/gerbil https://git.cons.io/mighty-gerbils/homebrew-gerbil
brew install mighty-gerbils/gerbil/gerbil-scheme
```

It also works with Homebrew on Linux. On an Intel Mac, install
`mighty-gerbils/gerbil/gerbil-scheme-with-ssl` instead: Homebrew no longer has
bottles for Intel, and would compile `openssl@4` first, which takes several minutes.
See [the Homebrew tap](./homebrew/README.md) and [macOS](./macos.md) for other notes.

### Dependencies

A source build needs Bash, Make, a C toolchain and the OpenSSL headers
and libraries. If you build from a checkout, you also need Git. The
standard library uses zlib and SQLite by default. On Debian or Ubuntu, install the build dependencies with

```sh
sudo apt install build-essential git libssl-dev zlib1g-dev libsqlite3-dev
```

On x86-64 Linux, we recommend GCC 15 or newer. GCC 15 introduced
[`musttail`](https://gcc.gnu.org/gcc-15/changes.html), which lets the
compiler enforce tail calls between C entry points. Older GCC versions
use the conventional entry points. GCC 16 can also use `preserve_none`
on supported targets.

You can leave out zlib or SQLite by passing `--disable-zlib` or
`--disable-sqlite` to `./configure`. See `./configure --help` for the
other build options.

### Build from source

```sh
git clone --branch v0.19 https://git.cons.io/mighty-gerbils/gerbil.git
cd gerbil
```

For an offline build, extract `gerbil-v0.19.tar.gz` from the
[release page](https://git.cons.io/mighty-gerbils/gerbil/releases)
and change into the extracted directory instead. This archive includes
Gambit. The automatic source archives on the same page omit it.

From a Git checkout,
`./configure` initializes the Gambit submodule and checks out the
revision pinned by Gerbil. It needs network access. The build uses
that copy of Gambit, including its compiler and runtime headers.

Choose a directory dedicated to Gerbil. The following installs under
your home directory and uses six build jobs.

```sh
./configure --prefix="$HOME/opt/gerbil"
make -j6
make install
export PATH="$HOME/opt/gerbil/bin:$PATH"
gerbil version
```

Starting with v0.19.1, you can try the experimental generational
collector in a native build with `./configure --enable-generational-gc`.
It runs on a single processor in a single VM. The default collector
remains in use unless you enable this option.

Use a clean build tree and a separate installation prefix when switching
collectors. Rebuild all native packages, including dynamically loaded
modules. Generated stores and the runtime must agree on the write
barrier. Mixing builds can cause the collector to miss live objects.

On x86-64 Linux, Gerbil enables split C entry points when the compiler
and calling convention support them. Splitting saves a dispatch on calls
and returns, at the cost of more C code for the compiler to process.
The limit counts externally reachable labels per procedure, including
closures and return continuations. Local branches do not count.

`./configure` selects 32 on builders with at most 8 GiB of RAM and 192
otherwise. It takes Linux cgroup memory limits into account. To reduce
peak RAM on a busy builder, try `./configure --enable-c-entries=32` and
`make -j2`. Use `--disable-c-entries` to keep ordinary dispatch.
The value `0` removes the limit and can greatly increase build memory.

The default prefix is `/opt/gerbil`. If you choose a system directory,
you may need elevated privileges for the install step. The installer
places each version in its own directory under the prefix and points
`current` at the version just installed. The `bin`, `lib`, `include`,
`share` and `src` links follow `current`.

To work directly from a checkout, stop after `make` and use
[the checkout's tools](./hacking-on-the-stdlib.md). For platform-specific
notes see [macOS](./macos.md), [Docker](./docker.md) and [Nix](./nix.md).

## Working environment

Use the [interactive shell](./shell.md) to inspect a module or expand
a macro. [Gerbil mode](./emacs.md) connects Emacs to that session.
The [package manager](./package-manager.md) handles dependencies and local
checkouts. If two builds disagree about what a name refers to, check the
[module search path](./env-vars.md#gerbil_loadpath) first.
