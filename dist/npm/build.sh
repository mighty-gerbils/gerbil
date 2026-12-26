#!/bin/sh
# Make the npm packages from a release tarball: gambit-scheme, gambit-loader,
# gerbil-scheme (with the standard library) and gerbil-loader.
#
# usage: dist/npm/build.sh [-o DIR] [-j BUILD_JS] TARBALL VERSION
#
# VERSION is that of gerbil-scheme, 0.19.0 for v0.19: see src/gerbil/js/README.md.
# The .tgz files go to DIR, or the current directory. BUILD_JS is the output of
# src/gerbil/js/build.sh for the same sources, if there is one already; otherwise
# Gerbil is built here first, with GERBIL_BUILD_CORES jobs. It needs node and pnpm.
set -eu

usage() { sed -n 's/^# \{0,1\}//; 2,10p' "$0" >&2; exit 2; }

out=$(pwd)
build_js=
while getopts o:j: opt; do
    case $opt in
        o) out=$(cd "$OPTARG" && pwd) ;;
        j) build_js=$(cd "$OPTARG" && pwd) ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))
[ $# -eq 2 ] || usage
tarball=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
version=$2

work=$(mktemp -d "${TMPDIR:-/var/tmp}/gerbil-npm.XXXXXX")
trap 'rm -rf "$work"' EXIT
tar -xzf "$tarball" -C "$work"
cd "$work"/*/

if [ -z "$build_js" ]; then
    build_js=$PWD/build-js
    ./configure --prefix="$work/gerbil" --enable-march= --enable-targets=js
    make
    ./run.sh src/gerbil/js/build.sh "$build_js"
fi

cd src/gerbil/js
pnpm install --frozen-lockfile
(cd gerbil-scheme && pnpm pkg set version="$version")
BUILD_DIR=$build_js pnpm build
pnpm test
for package in gambit/gambit-scheme gambit/gambit-loader gerbil-scheme gerbil-loader; do
    (cd "$package" && pnpm pack --pack-destination "$out")
done
