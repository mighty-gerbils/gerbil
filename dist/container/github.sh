#!/bin/sh
# The Linux packages and images of a tag, built on GitHub for x86-64 and ARM64.
#
# usage: dist/container/github.sh start TAG      start the builds
#        dist/container/github.sh fetch TAG DIR  wait for them; packages to DIR,
#                                 which has the source tarball already
#        dist/container/github.sh images TAG DIR SOURCE DISTRO...
#                                 the images, to DIR; SOURCE is the tarball
#        dist/container/github.sh contents TARBALL  a checksum of what is in it
#
# The workflow is packages.yml of the tap, dist/macos/homebrew, whose copy on
# GitHub has the machines. It clones the tag from git.cons.io, so that has to be
# there. It uses gh, signed in as somebody who may write to that copy, and jq.
set -eu

usage() { sed -n 's/^# \{0,1\}//; 2,14p' "$0" >&2; exit 2; }
[ $# -ge 2 ] || usage
repo=mighty-gerbils/homebrew-gerbil
command=$1 tag=$2

# Of the names and the files only: another tar or gzip gives another tarball.
contents() { { tar -tzf "$1"; tar -xzOf "$1"; } | sha256sum | cut -d ' ' -f 1; }
if [ "$command" = contents ]; then
    contents "$2"
    exit
fi

branch=packages/$tag
revision=$(git rev-parse --verify "$tag^{commit}")

# The last run for what the tag is now: ID STATUS CONCLUSION. The title of a run is
# the message of its commit, which names the revision.
last_run() {
    gh run list -R "$repo" -w packages -b "$branch" -L 50 \
        --json databaseId,status,conclusion,displayTitle |
        jq -r --arg revision "$revision" '[.[] | select(.displayTitle | contains($revision))][0]
            // empty | "\(.databaseId) \(.status) \(.conclusion)"'
}

case $command in
start)
    [ $# -eq 2 ] || usage
    run=$(last_run)
    case $run in
    *" completed success") echo "$branch is built: run ${run%% *}" ;;
    *" completed "*)
        echo "run ${run%% *} of $branch failed; trying its failed builds again"
        gh run rerun "${run%% *}" -R "$repo" --failed
        # it is still the failed one for a moment
        for _ in 1 2 3 4 5 6 7 8 9 10; do
            case $(last_run) in
            *" completed "*) sleep "${POLL_SECONDS:-6}" ;;
            *) break ;;
            esac
        done ;;
    ?*) echo "$branch is being built: run ${run%% *}" ;;
    *)
        # a commit of only the tap, as it is in the tag
        tree=$(git rev-parse --verify "$tag^{commit}:dist/macos/homebrew")
        git cat-file -e "$tree:.github/workflows/packages.yml"
        # after what the branch has, if the tag was another revision before
        url=git@github.com:$repo.git
        parent=$(git ls-remote "$url" "refs/heads/$branch" | cut -f 1)
        set --
        if [ -n "$parent" ]; then
            git fetch -q "$url" "refs/heads/$branch"
            set -- -p "$parent"
        fi
        commit=$(git commit-tree "$tree" "$@" -m "$tag $revision")
        git push "$url" "$commit:refs/heads/$branch"
        echo "see: gh run list -R $repo -b $branch" ;;
    esac
    ;;
fetch | images)
    [ $# -ge 3 ] || usage
    dir=$(cd "$3" && pwd)
    if [ "$command" = fetch ]; then
        [ $# -eq 3 ] || usage
        source=$(contents "$dir/gerbil-$tag.tar.gz")
        set -- --pattern 'package-*'
    else
        [ $# -ge 5 ] || usage
        source=$(contents "$4")
        shift 4
        distros=$*
        for distro; do
            set -- "$@" --pattern "image-$distro-*"
            shift
        done
    fi
    tries=0
    while :; do
        run=$(last_run)
        case $run in
        *" completed success") break ;;
        *" completed "*)
            gh run view "${run%% *}" -R "$repo" >&2 || :
            echo "a build of $branch failed; github.sh start tries it again" >&2
            exit 1 ;;
        "")
            # GitHub needs a moment after the push
            tries=$((tries + 1))
            [ "$tries" -le 5 ] || { echo "there is no run of $branch" >&2; exit 1; } ;;
        *) echo "$(date +%T) waiting for run ${run%% *} of $branch" ;;
        esac
        sleep "${POLL_SECONDS:-60}"
    done
    new=$(mktemp -d "$dir/../packages.XXXXXX")
    trap 'rm -rf "$new"' EXIT
    gh run download "${run%% *}" -R "$repo" -D "$new" "$@"
    # a directory for each build: one package or image, and the checksum of its source
    for build in "$new"/*/; do
        [ "$(cat "$build/source")" = "$source" ] ||
            { echo "$(basename "$build") was built from other sources" >&2; exit 1; }
        rm "$build/source"
        set -- "$build"*
        [ $# -eq 1 ] && [ -f "$1" ] || { echo "not one file in $build" >&2; exit 1; }
    done
    mv "$new"/*/* "$dir/"
    [ "$command" = images ] || exit 0
    for distro in $distros; do
        set -- "$dir/$distro"-*.tar.gz
        [ -f "$1" ] || { echo "run ${run%% *} has no image of $distro" >&2; exit 1; }
    done
    ;;
*) usage ;;
esac
