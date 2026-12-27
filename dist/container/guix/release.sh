#!/bin/sh
# Point the Guix package at a release tarball.
#
# usage: dist/container/guix/release.sh TAG TARBALL
set -eu
[ $# -eq 2 ] || { echo "usage: $0 TAG TARBALL" >&2; exit 2; }
tag=$1 tarball=$2
[ "$(basename "$tarball")" = "gerbil-$tag.tar.gz" ] || {
    echo "$tarball is not gerbil-$tag.tar.gz" >&2
    exit 1
}
sha256=$(openssl dgst -sha256 "$tarball" | sed 's/.*= *//')
[ ${#sha256} -eq 64 ] || { echo "no checksum" >&2; exit 1; }

file=$(dirname "$0")/channel/gerbil/packages/gerbil.scm
sed -e "s|^    (version \".*\")|    (version \"${tag#v}\")|" \
    -e "s|^         \"[0-9a-f]\{64\}\"|         \"$sha256\"|" "$file" > "$file.new"
cat "$file.new" > "$file"
rm "$file.new"
grep -q "\"$sha256\"" "$file" && grep -q "(version \"${tag#v}\")" "$file" || {
    echo "$file wasn't updated" >&2
    exit 1
}
echo "guix gerbil ${tag#v}: sha256 $sha256"
