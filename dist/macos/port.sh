#!/bin/sh
# Send our MacPorts port to MacPorts, which takes pull requests only on GitHub.
# The port in dist/macos/macports is the one to edit; GitHub gets a copy.
#
# usage: dist/macos/port.sh diff           what MacPorts has, against ours
#        dist/macos/port.sh submit [-f]    put ours on the fork, as one commit
#
# People of MacPorts can change their copy, and the one of an open pull request.
# Then submit stops: look at diff, take over here what they did, and use -f. Submit
# again to change an open pull request. It uses gh, signed in as the owner of the
# fork, and jq.
set -eu
[ $# -eq 1 ] || [ "$*" = "submit -f" ] ||
    { sed -n 's/^# \{0,1\}//; 2,12p' "$0" >&2; exit 2; }

port=gerbil-scheme
path=lang/$port/Portfile
here=$(cd "$(dirname "$0")" && pwd)
file=$here/macports/$path
theirs=macports/macports-ports
version=$(awk '$1 == "version" { print $2 }' "$file")

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# get REPOSITORY REVISION: its port, empty if it has none
get() {
    if gh api "repos/$1/contents/$path?ref=$2" > "$tmp/answer" 2> "$tmp/error"; then
        jq -r .content "$tmp/answer" | base64 -d
    else
        grep -q 'HTTP 404' "$tmp/error" || { cat "$tmp/error" >&2; exit 1; }
    fi
}

# ours FILE: is it empty, or a port that we had? Otherwise somebody else changed it.
ours() {
    [ -s "$1" ] || return 0
    git -C "$here" log --format= --raw --no-abbrev -- "$file" |
        grep -q " $(git hash-object "$1") "
}

user=$(gh api user -q .login)
fork=$user/macports-ports
get "$theirs" master > "$tmp/theirs"
get "$fork" "$port" > "$tmp/fork"

case $1 in
diff)
    [ -s "$tmp/theirs" ] || echo "MacPorts has no $port yet"
    diff -u --label MacPorts --label ours "$tmp/theirs" "$file" || true
    [ ! -s "$tmp/fork" ] || cmp -s "$tmp/fork" "$tmp/theirs" ||
        diff -u --label "$fork" --label ours "$tmp/fork" "$file" || true
    ;;
submit)
    ! grep -Eq '^(checksums)? +.*(rmd160|sha256|size) +0( |$)' "$file" ||
        { echo "no checksums in $file: run release.sh first" >&2; exit 1; }
    git -C "$here" diff --quiet HEAD -- "$file" ||
        { echo "commit $file first: GitHub gets a copy of ours" >&2; exit 1; }
    ! cmp -s "$tmp/theirs" "$file" || { echo "MacPorts has this one already"; exit; }
    if [ "${2:-}" != -f ]; then
        ours "$tmp/theirs" || { echo "MacPorts changed the port: see $0 diff" >&2; exit 1; }
        ours "$tmp/fork" ||
            { echo "somebody changed the port on $fork: see $0 diff" >&2; exit 1; }
    fi
    if cmp -s "$tmp/fork" "$file"; then
        echo "$fork has this one already, on the branch $port"
    else
        if [ -s "$tmp/theirs" ]; then
            message="$port: update to $version"
        else
            message="$port: new port, version $version"
        fi
        # One commit on top of their master. The address is GitHub's for people who
        # don't publish their own.
        base=$(gh api "repos/$theirs/git/ref/heads/master" -q .object.sha)
        gh api "repos/$fork/merge-upstream" -f branch=master > /dev/null
        tree=$(jq -n --arg base "$base" --arg path "$path" --rawfile text "$file" \
            '{base_tree: $base, tree: [{path: $path, mode: "100644", type: "blob", content: $text}]}' |
            gh api "repos/$fork/git/trees" --input - -q .sha)
        commit=$(gh api user | jq --arg message "$message" --arg tree "$tree" --arg base "$base" \
            '{message: $message, tree: $tree, parents: [$base],
              author: {name: (.name // .login), email: "\(.id)+\(.login)@users.noreply.github.com"}}' |
            gh api "repos/$fork/git/commits" --input - -q .sha)
        if gh api "repos/$fork/git/ref/heads/$port" > /dev/null 2>&1; then
            gh api -X PATCH "repos/$fork/git/refs/heads/$port" -f sha="$commit" -F force=true > /dev/null
        else
            gh api "repos/$fork/git/refs" -f ref="refs/heads/$port" -f sha="$commit" > /dev/null
        fi
        echo "$fork: $message"
    fi
    open=$(gh pr list -R "$theirs" --author "$user" --head "$port" --json url -q '.[].url')
    if [ -n "$open" ]; then
        echo "in the pull request $open"
    else
        echo "now: gh pr create -R $theirs --head $user:$port --web"
    fi
    ;;
*) echo "$0: diff or submit, not $1" >&2; exit 2 ;;
esac
