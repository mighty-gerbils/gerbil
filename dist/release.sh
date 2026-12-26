#!/bin/sh
# The parts of dist/Makefile that ask or change the release page.
#
# usage: release.sh preflight TAG REMOTE REPO BUILDS LINUX DOCKER OUT [NOTES]
#          BUILDS and LINUX are github or local
#        release.sh draft TAG REPO TITLE DIR [NOTES]
#        release.sh published TAG REPO TARBALL
#
# It uses fj, signed in as somebody who may write to REPO, and jq.
set -eu

usage() { sed -n 's/^# \{0,1\}//; 2,9p' "$0" >&2; exit 2; }
die() { echo "release: $*" >&2; exit 1; }

# The release of TAG as JSON, or nothing. Drafts are in the list too, for those
# who may write. An error of the server is an error here, not "no release".
find_release() { # REPO TAG
    all=$(fj -H git.cons.io api --all "repos/$1/releases") || die "can't list the releases of $1"
    printf '%s' "$all" | jq -c --arg tag "$2" '[.[] | select(.tag_name == $tag)][0] // empty'
}

[ $# -ge 1 ] || usage
command=$1
shift
case $command in
preflight)
    [ $# -ge 7 ] && [ $# -le 8 ] || usage
    tag=$1 remote=$2 repo=$3 builds=$4 linux=$5 docker=$6 out=$7 notes=${8:-}
    [ -z "$notes" ] || [ -f "$notes" ] || die "there is no file $notes for the text"
    # Gerbil's JavaScript library doesn't build on macOS: std/os/kqueue
    [ "$(uname)" = Linux ] || die "dist/npm needs Linux; run this there"
    missing=
    for where in "$builds" "$linux"; do
        case $where in
        github | local) ;;
        *) die "builds and linux are github or local, not $where" ;;
        esac
    done
    set -- git fj jq sha256sum openssl
    case "$builds $linux" in *github*) set -- "$@" gh ;; esac
    case "$builds $linux" in *local*) set -- "$@" "$docker" ;; esac
    [ "$builds" = github ] || set -- "$@" node pnpm
    for program; do
        command -v "$program" >/dev/null || missing="$missing $program"
    done
    [ -z "$missing" ] || die "these programs are missing:$missing"
    if [ "$builds" = github ] || [ "$linux" = github ]; then
        gh auth status >/dev/null 2>&1 || die "sign in first: gh auth login"
        git ls-remote -q git@github.com:mighty-gerbils/homebrew-gerbil.git HEAD >/dev/null ||
            die "GitHub doesn't take your SSH key"
    fi
    # Without a login, drafts are invisible, and hours later the upload fails.
    fj -H git.cons.io api "repos/$repo" | jq -e .permissions.push >/dev/null ||
        die "fj isn't signed in on git.cons.io as somebody who may write to $repo"

    here=$(git rev-parse --verify -q "refs/tags/$tag^{commit}") || die "there is no tag $tag here"
    there=$(git ls-remote "$remote" "refs/tags/$tag" "refs/tags/$tag^{}") || die "can't reach $remote"
    # an annotated tag has a second line, for its commit
    there=$(printf '%s\n' "$there" | tail -n 1 | cut -f 1)
    [ -n "$there" ] || die "$tag isn't on $remote yet; push it first"
    [ "$here" = "$there" ] || die "$tag is $here here, and $there on $remote"
    git cat-file -e "$tag:MANIFEST" 2>/dev/null ||
        die "$tag has no MANIFEST; see src/dev/release.md"
    # What is there from before has to be of the same commit, if the tag was moved.
    if [ -f "$out/commit" ]; then
        [ "$(cat "$out/commit")" = "$here" ] ||
            die "$tag was another commit when $out was made; remove that directory"
    elif [ -n "$(find "$out" -type f 2>/dev/null | head -n 1)" ]; then
        die "$out is of an unknown commit; remove that directory"
    fi
    echo "$here" > "$out/commit"

    release=$(find_release "$repo" "$tag")
    [ -z "$release" ] || [ "$(printf '%s' "$release" | jq .draft)" = true ] ||
        die "$tag is published already"
    echo "release: $tag is ready to build"
    ;;
draft)
    [ $# -ge 4 ] && [ $# -le 5 ] || usage
    tag=$1 repo=$2 title=$3 dir=$4 notes=${5:-}
    body="The text of this release isn't written yet."
    [ -z "$notes" ] || body=$(cat "$notes")
    # Exactly the files of SHA256SUMS: --check says nothing about one that isn't in it.
    # Hidden files and directories count too. The names have no spaces.
    [ -f "$dir/SHA256SUMS" ] || die "there is no SHA256SUMS in $dir; run make sums"
    files=$(cut -c 67- "$dir/SHA256SUMS" | LC_ALL=C sort)
    found=$(cd "$dir" && ls -A | grep -vx SHA256SUMS | LC_ALL=C sort) || true
    for file in $found; do
        printf '%s\n' "$files" | grep -qxF -e "$file" || die "$dir/$file isn't in SHA256SUMS"
    done
    for file in $files; do
        printf '%s\n' "$found" | grep -qxF -e "$file" || die "$dir/$file is missing"
    done
    [ "$files" = "$found" ] || die "SHA256SUMS doesn't list the files of $dir once each"
    (cd "$dir" && sha256sum --quiet --strict --check SHA256SUMS) || die "SHA256SUMS is out of date"

    release=$(find_release "$repo" "$tag")
    if [ -z "$release" ]; then
        fj -H git.cons.io release create -r "$repo" --tag "$tag" --draft --body "$body" "$title"
    else
        [ "$(printf '%s' "$release" | jq .draft)" = true ] ||
            die "$tag is published; its files aren't changed from here"
        # somebody may have given the draft a title and a text of their own
        title=$(printf '%s' "$release" | jq -r .name)
        [ -z "$notes" ] || fj -H git.cons.io release edit -r "$repo" --body "$body" "$title"
    fi
    # fj may run in a container that sees only the current directory
    cd "$dir"
    for file in $files SHA256SUMS; do
        # Somebody can publish it meanwhile. And fj finds a release by its title.
        all=$(fj -H git.cons.io api --all "repos/$repo/releases")
        printf '%s' "$all" | jq -e --arg tag "$tag" \
            '[.[] | select(.tag_name == $tag)] | length == 1 and .[0].draft' >/dev/null ||
            die "$tag isn't a draft anymore"
        printf '%s' "$all" | jq -e --arg title "$title" \
            '[.[] | select(.name == $title)] | length == 1' >/dev/null ||
            die "another release has the title $title too"
        size=$(($(wc -c < "$file")))
        echo "uploading $file"
        fj -H git.cons.io release replace -r "$repo" "$title" "$file"
        got=$(find_release "$repo" "$tag" |
            jq -r --arg name "$file" '[.assets[] | select(.name == $name) | .size] | join(" ")')
        [ "$got" = "$size" ] || die "$file has $size bytes, and on the release: ${got:-none}"
    done
    echo "The draft \"$title\" has every file of SHA256SUMS. The checksums were right before"
    echo "the upload, and the sizes after it."
    extra=$(find_release "$repo" "$tag" | jq -r '.assets[].name' |
        grep -vxF -e SHA256SUMS -e "$files") || true
    if [ -n "$extra" ]; then
        echo "It also has files that aren't from this build. Nothing checked them:"
        printf '%s\n' "$extra" | sed 's/^/  /'
        echo "Remove them there, or make sure that they belong to $tag."
    fi
    echo "Read the draft, then publish it on"
    echo "https://git.cons.io/$repo/releases"
    ;;
published)
    [ $# -eq 3 ] || usage
    tag=$1 repo=$2 tarball=$3
    [ -f "$tarball" ] || die "no $tarball; the recipes need the file that was released"
    release=$(find_release "$repo" "$tag")
    [ -n "$release" ] || die "there is no release of $tag"
    [ "$(printf '%s' "$release" | jq .draft)" = false ] || die "$tag is still a draft"
    # Not the sizes only: the recipes get the checksum of this file.
    dir=$(mktemp -d ./out/check.XXXXXX)
    trap 'rm -rf "$dir"' EXIT
    name=$(basename "$tarball")
    (cd "$dir" && fj -H git.cons.io release download -r "$repo" -p "$name" \
        "$(printf '%s' "$release" | jq -r .name)")
    cmp "$dir/$name" "$tarball" || die "$name on the release page is another file"
    ;;
*) usage ;;
esac
