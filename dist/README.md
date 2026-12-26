# Distributing Gerbil

What turns the sources into something to install, for each kind of system.
To build Gerbil on your own machine instead, see the
[installation guide](../src/guide/README.md).

| For | Where |
|---|---|
| Linux packages (deb, rpm, apk, Arch) and container images | [container](container/README.md) |
| macOS and Linux with Homebrew, and MacPorts | [macos](macos/README.md) |
| Guix | [guix](guix/README.md) |
| npm, for browsers and Node.js | [npm](npm/README.md) |
| Everything else: the source tarball | `source-tarball.sh` |

Everything starts from the source tarball. It has Gerbil, the Gambit that it
pins and the stamps of both versions, so it builds without Git or a network:

```sh
dist/source-tarball.sh -o /tmp v0.19
dist/check-source-tarball.sh /tmp/gerbil-v0.19.tar.gz
```

## A release

With the tag pushed, one command does everything up to a draft on the release page:

```sh
make release tag=v0.19.1 notes=/tmp/notes.md
```

It makes the source tarball here. GitHub's machines check that it builds, and make
the npm packages and the Linux packages for x86-64 and ARM64. Then it uploads the
tarball, the Linux packages and `SHA256SUMS` to the draft. With `builds=local`
everything is built on your machine, which takes hours. After an error, run it again: it goes on
where it stopped. It never publishes, and doesn't touch a published release.

Some things need the published files, so they come after it:

| Then | What it does |
|---|---|
| publish the draft | by hand, on the release page |
| `make -C dist published tag=v0.19.1` | compares the published tarball, and points Homebrew and MacPorts at it |
| [the bottles](macos/README.md#bottles) | `bottles.sh`, step by step |
| `make -C dist images-publish tag=v0.19.1` | the [container images](container/README.md#publishing-them), to Docker Hub, GitHub, Quay or any other registry; it asks for the logins |
| `make -C dist macports-publish tag=v0.19.1` | with the new recipe committed, copies the port to a GitHub fork for MacPorts' pull request; it needs `gh`, signed in as the fork's owner |
| `make -C dist npm-publish tag=v0.19.1` | the npm packages; a version can't be taken back |

`make -C dist help` has each step and the variables. The files are in
`dist/out/TAG`. It doesn't cover the Guix package, which is still of 0.18.1.

[The release process](../src/dev/release.md) says what comes before.
