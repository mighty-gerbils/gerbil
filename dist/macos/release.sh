#!/bin/sh
# Point the Homebrew formula and the MacPorts port at a release tarball.
#
# usage: dist/macos/release.sh TAG TARBALL
#
# TARBALL is the file of dist/source-tarball.sh, the same one that is on the
# release page: the recipes get its checksums.
set -eu
[ $# -eq 2 ] || { echo "usage: $0 TAG TARBALL" >&2; exit 2; }

tag=$1
tarball=$2
version=${tag#v}
here=$(dirname "$0")
[ "$(basename "$tarball")" = "gerbil-$tag.tar.gz" ] || {
    echo "$tarball is not gerbil-$tag.tar.gz" >&2
    exit 1
}

sum() { openssl dgst "-$1" "$tarball" | sed 's/.*= *//'; }
sha256=$(sum sha256)
rmd160=$(sum rmd160)
size=$(($(wc -c < "$tarball")))
[ ${#sha256} -eq 64 ] && [ ${#rmd160} -eq 40 ] || { echo "no checksums" >&2; exit 1; }

formula=$here/homebrew/Formula/gerbil-scheme.rb
port=$here/macports/lang/gerbil-scheme/Portfile
# Again would remove the bottles that were made since.
if grep -q "^  url .*/$tag/" "$formula" && grep -q "\"$sha256\"" "$formula" &&
    grep -q "$sha256" "$port"; then
    echo "the recipes are of gerbil $version already"
    exit
fi

edit() {
    file=$1
    shift
    sed "$@" "$file" > "$file.new"
    cat "$file.new" > "$file"
    rm "$file.new"
}

# A bottle and a revision belong to the version they were made for.
edit "$formula" \
    -e "s|^  url \".*\"|  url \"https://git.cons.io/mighty-gerbils/gerbil/releases/download/$tag/gerbil-$tag.tar.gz\"|" \
    -e "s|^  sha256 \".*\"|  sha256 \"$sha256\"|" \
    -e '/^  revision /d' -e '/^  bottle do$/,/^  end$/d'
edit "$port" \
    -e "s|^\(version  *\).*|\1$version|" \
    -e "s|^\(revision  *\).*|\10|" \
    -e "s|\(rmd160  *\)[0-9a-f]*|\1$rmd160|" \
    -e "s|\(sha256  *\)[0-9a-f]*|\1$sha256|" \
    -e "s|\(size  *\)[0-9]*|\1$size|"
"$here/formulae.sh" release
echo "gerbil $version: sha256 $sha256"
