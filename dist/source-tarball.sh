#!/bin/sh
# Make the release source tarball: Gerbil at a revision, the Gambit it pins in
# src/gambit, and the MANIFEST that stamps both. See src/dev/release.md.
#
# usage: dist/source-tarball.sh [-o DIR] TAG [REVISION]
#
# TAG names the version (v0.19). REVISION defaults to TAG; give another one,
# such as HEAD, to try the packages before the tag exists.
set -eu

usage() {
    echo "usage: $0 [-o DIR] TAG [REVISION]" >&2
    exit 2
}

out=$(pwd)
while getopts o: opt; do
    case $opt in
        o) out=$(cd "$OPTARG" && pwd) ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))
[ $# -ge 1 ] && [ $# -le 2 ] || usage

tag=$1
rev=${2:-$1}
name="gerbil-$tag"
cd "$(dirname "$0")/.."

pin=$(git rev-parse --verify "$rev:src/gambit")
git -C src/gambit cat-file -e "$pin^{commit}" 2>/dev/null || {
    echo "src/gambit doesn't have $pin; run: git submodule update --init" >&2
    exit 1
}
# Without its tags, as in a shallow clone, the stamp would be only the commit.
git -C src/gambit describe --tags "$pin" >/dev/null 2>&1 || {
    echo "src/gambit has no tag for the version of $pin; run:" >&2
    echo "  git -C src/gambit fetch --tags    (with --unshallow if it is a shallow clone)" >&2
    exit 1
}

# The headers hold the owner and modes of the files: root's, and not those of
# whoever runs this, or each of us makes a tarball with a different checksum.
umask 022
if tar --version | grep -q GNU; then
    owner="--owner=root:0 --group=root:0"
else
    owner="--uid 0 --gid 0 --uname root --gname root"
fi

stage=$(mktemp -d)
new="$out/$name.tar.gz.$$"
trap 'rm -rf "$stage" "$new"' EXIT
git -c tar.umask=022 archive --prefix="$name/" -o "$stage/gerbil.tar" "$rev"
git -C src/gambit -c tar.umask=022 archive --prefix="$name/src/gambit/" -o "$stage/gambit.tar" "$pin"
tar -xf "$stage/gerbil.tar" -C "$stage"
tar -xf "$stage/gambit.tar" -C "$stage"

# The commit of a release has a MANIFEST; it must be for this tag and Gambit.
./manifest.sh "$tag" "$stage/MANIFEST" "$pin"
if [ -f "$stage/$name/MANIFEST" ]; then
    diff -u "$stage/$name/MANIFEST" "$stage/MANIFEST" >&2 || {
        echo "the MANIFEST of $rev is not the one for $tag" >&2
        exit 1
    }
else
    cp "$stage/MANIFEST" "$stage/$name/MANIFEST"
fi

test -f "$stage/$name/src/gambit/configure"
# One time for every file, that of the commit, and one order: the same revision
# gives the same tarball again.
when=$(TZ=UTC git show -s --date=format-local:%Y%m%d%H%M.%S --format=%cd "$rev^{commit}")
find "$stage/$name" -exec env TZ=UTC touch -h -t "$when" {} +
(cd "$stage" && find "$name" -print | LC_ALL=C sort | tar $owner --no-recursion -cf source.tar -T -)
# Into place when it is complete: something may be reading the last one.
gzip -9n < "$stage/source.tar" > "$new"
mv "$new" "$out/$name.tar.gz"
echo "$out/$name.tar.gz"
