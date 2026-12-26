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

[The release process](../src/dev/release.md) says when to do what.
