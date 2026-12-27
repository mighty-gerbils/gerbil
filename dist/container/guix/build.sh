#!/bin/sh
# Build the Guix package in a container, and check it as a user would.
#
# usage: dist/container/guix/build.sh [TARBALL]
#
# TARBALL is gerbil-TAG.tar.gz of the version in gerbil.scm; without it, Guix
# downloads the one that is released. The variables:
#   docker=podman          or docker
#   jobs=1                 files to compile at once, 4 at most
#   run_args=              more arguments for podman run, such as --memory=8g
#
# Guix isolates its builds, and for that the container is privileged.
set -eu
[ $# -le 1 ] || { sed -n 's/^# \{0,1\}//; 2,13p' "$0" >&2; exit 2; }

here=$(cd "$(dirname "$0")" && pwd)
docker=${docker:-$(command -v podman >/dev/null 2>&1 && echo podman || echo docker)}
# shellcheck disable=SC2086 # docker and run_args can have several words
$docker build -f "$here/Containerfile" -t localhost/gerbil/guix "$here"

tarball=${1:-}
name=
if [ -n "$tarball" ]; then
    [ -f "$tarball" ] || { echo "no file $tarball" >&2; exit 1; }
    name=$(basename "$tarball")
    tarball=$(cd "$(dirname "$tarball")" && pwd)/$name
    set -- -v "$tarball:/source/$name:ro"
fi
# shellcheck disable=SC2086
exec $docker run --rm --privileged ${run_args:-} "$@" \
    -v "$here:/guix:ro" -e "name=$name" -e "jobs=${jobs:-1}" \
    localhost/gerbil/guix sh /guix/in-container.sh
