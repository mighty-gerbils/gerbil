# The Gerbil release process

A release must identify the Gerbil sources, the generated bootstrap
and the exact Gambit revision that went into the build. A developer
with only the source archive should be able to build that combination
without a Git checkout.

## Prepare the candidate

1. Review the [pull requests](https://git.cons.io/mighty-gerbils/gerbil/pulls)
   and [open issues](https://git.cons.io/mighty-gerbils/gerbil/issues)
   for release blockers. Agree on the target branch and tag.
2. Update the changelog, migration notes and installation instructions.
   Call out changes to source compatibility, generated interfaces,
   package layout and supported platforms.
3. If the language implementation changed, check the
   [bootstrap](bootstrap.md) against the release candidate. Review the
   generated changes separately.
4. Verify the pinned Gambit revision. From a clean checkout with the
   submodule initialized, compare these three values.

```sh
git rev-parse HEAD:src/gambit
git -C src/gambit rev-parse HEAD
grep '^readonly default_gambit_tag=' configure
```

The first is the Git submodule revision recorded by Gerbil. The second
is the actual working checkout. The third is the default selected by
`configure` for a development build. Resolve any discrepancy before
generating the release manifest.

## Validate a clean build

Build and test on the supported targets, including Linux x86-64 and
macOS arm64. Use fresh build directories to catch dependencies on
stale compiler interfaces or locally installed libraries. Coordinate
additional platform coverage with the [core team](../guide/community.md).

- Build from the checked-in bootstrap and run `make check`. Record any
  prerequisites, feature flags and tests that require external services.
- Test the installation from outside the source tree. Check
  `gerbil version`, run a script and build and test a small package.
- Build the site and check the [Getting started](../guide/getting-started.md)
  commands with the candidate. Verify any additional backends that will ship.
- Check the packaging recipes and availability of matching releases
  for separately distributed libraries.

## Stamp the release

The top-level `MANIFEST` records the Gerbil version, Gambit version and
UTC timestamp of the Gambit commit. It serves a different purpose from
a project's [manifest.ss](build.md#version-manifests).

For example, to prepare the v0.19 release commit, run the following
from the repository root with the release sources checked out.

```sh
tag=v0.19
./manifest.sh "$tag"
cat MANIFEST
```

Review the release-only change and commit `MANIFEST` with the release
stamp. Once that change has landed, identify the exact release commit.
Tag that commit and verify the tag before building artifacts.

## Build and upload everything

Run `make release` to build the [release artifacts](https://git.cons.io/mighty-gerbils/gerbil/src/commit/c1010aaf46261362782146a111381060de0de6c1/dist/README.md#user-content-a-release)
and upload them to a draft release. Push the tag to git.cons.io first and
sign in with both `fj` and `gh`.

```sh
make release tag=v0.19.1 notes=/tmp/notes.md
```

The next two sections explain how to run individual steps by hand.

## Package the sources

A Git archive of the main repository alone omits the contents of
`src/gambit`, and so do the archives that Forgejo and GitHub offer for a
tag: they can't be built. Make the source archive with
`dist/source-tarball.sh`. It puts Gerbil at the release tag, Gambit at the
revision recorded by the tag, and the `MANIFEST` in one tarball. Run it in
a checkout with both revisions available locally.

```sh
dist/source-tarball.sh -o /tmp v0.19
dist/check-source-tarball.sh /tmp/gerbil-v0.19.tar.gz 4
```

The second command builds and installs the tarball in a container that
has neither Git nor a network, with four jobs, then compiles a program
with the result. It checks that `gerbil version` reports the stamps of
the `MANIFEST`. To try a candidate before it is tagged, give
`source-tarball.sh` its revision after the tag, for example `v0.19 HEAD`.

When `configure` finds both `MANIFEST` and `src/gambit/configure`, it
uses the recorded stamps and the bundled source, and never runs Git.

Publish that same file. The same revision gives the same tarball with
the same `tar` and `gzip`, but others may give one with another checksum.

## Build the packages

Build the Linux packages from that same tarball, on a machine of each
architecture. Each one is installed and tried in a clean container before it
appears in `dist/container/out`.

```sh
make -C dist/container packages tarball=/tmp/gerbil-v0.19.tar.gz jobs=4
```

`dist/container/README.md` has the distributions and how to build for another
release of one.

## Publish and follow up

- Publish the release notes, source archive and verified binary packages
  on the [release page](https://git.cons.io/mighty-gerbils/gerbil/releases).
  Verify the downloadable files and their checksums. A workflow configured
  on one hosting service may not run on another.
- Remove `MANIFEST` in a follow-up commit on the development line so
  ordinary checkouts resume deriving versions from Git. Keep the
  release tag on the stamped commit.
- Update external package recipes with the final revision and archive
  checksums. Verify the published documentation and links, then send
  the announcement to the [community](../guide/community.md).
