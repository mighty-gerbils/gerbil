#!/bin/sh
# Bottles for the tap. GitHub's machines build them.
#
# usage: dist/macos/bottles.sh build FORMULA    start the builds
#        dist/macos/bottles.sh publish FORMULA  after them: upload and commit
#        dist/macos/bottles.sh mirror FORMULA   after the merge: update GitHub
#
# publish takes the bottles that are ready. Run it again for the ones that come
# later: Intel takes the longest.
#
# FORMULA is one of the formulae, gerbil-scheme for example, in the checkout of
# the tap in the current directory. It uses gh and fj, signed in as somebody who
# may write to both repositories, and jq.
set -eu
[ $# -eq 2 ] || { sed -n 's/^# \{0,1\}//; 2,13p' "$0" >&2; exit 2; }

formula=$2
branch=bottle/$formula
cons=ssh://gitea@git.cons.io:2222/mighty-gerbils/homebrew-gerbil.git
github=git@github.com:mighty-gerbils/homebrew-gerbil.git
file=Formula/$formula.rb

# Where the bottles go: cons, or github if git.cons.io can't have them.
host=${BOTTLE_HOST:-cons}
[ -f "$file" ] || { echo "no $file here; run it in the tap" >&2; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "commit your changes first" >&2; exit 1; }

# a formula without its bottles
without_bottles() {
    awk '/^  bottle do$/ { skip = 1 }
         !skip { print }
         skip && /^  end$/ { skip = 0; getline }'
}

case $1 in
build)
    git push --force "$github" "HEAD:refs/heads/$branch"
    echo "see: gh run list -R mighty-gerbils/homebrew-gerbil -b $branch"
    ;;
publish)
    set -- $(gh run list -R mighty-gerbils/homebrew-gerbil -w bottles -b "$branch" \
        -L 1 --json databaseId,headSha -q '.[0] | "\(.databaseId // "") \(.headSha // "")"')
    [ $# -eq 2 ] || { echo "no run of $branch" >&2; exit 1; }
    run=$1
    [ "$(git show "$2:$file" | without_bottles)" = "$(without_bottles < "$file")" ] ||
        { echo "$file isn't the one that run $run built, of $2" >&2; exit 1; }

    # fj sees only the files of this checkout
    mkdir bottles.tmp
    trap 'rm -rf bottles.tmp' EXIT
    gh run download "$run" -R mighty-gerbils/homebrew-gerbil -D bottles.tmp

    # name--version is the name of the file, name-version the one in its URL
    jq -s '[.[] | to_entries[].value.bottle] |
        {root: .[0].root_url,
         tags: (map(.cellar as $cellar | .tags | map_values(. + {cellar: $cellar})) | add)}' bottles.tmp/*/*.json > bottles.tmp/all
    release=$(jq -r '.root | sub(".*/"; "")' bottles.tmp/all)
    set --
    for tag in $(jq -r '.tags | keys[]' bottles.tmp/all); do
        local=$(jq -r ".tags[\"$tag\"].local_filename" bottles.tmp/all)
        name=$(jq -r ".tags[\"$tag\"].filename" bottles.tmp/all)
        sha256=$(jq -r ".tags[\"$tag\"].sha256" bottles.tmp/all)
        mv bottles.tmp/*/"$local" "bottles.tmp/$name"
        echo "$sha256  bottles.tmp/$name" | sha256sum -c -
        set -- "$@" "bottles.tmp/$name"
    done
    pre=
    case $formula in *-staging*) pre=--prerelease ;; esac
    if [ "$host" = github ]; then
        root=https://github.com/mighty-gerbils/homebrew-gerbil/releases/download/$release
        gh release view "$release" -R mighty-gerbils/homebrew-gerbil >/dev/null 2>&1 ||
            gh release create "$release" -R mighty-gerbils/homebrew-gerbil $pre \
                --latest=false --title "$release" --notes "Bottles of $formula"
        gh release upload "$release" -R mighty-gerbils/homebrew-gerbil --clobber "$@"
    else
        root=https://git.cons.io/mighty-gerbils/homebrew-gerbil/releases/download/$release
        fj="fj -H git.cons.io release"
        if $fj view -r mighty-gerbils/homebrew-gerbil "$release" >/dev/null 2>&1; then
            for bottle; do
                $fj replace -r mighty-gerbils/homebrew-gerbil "$release" "$bottle"
            done
        else
            $fj create -r mighty-gerbils/homebrew-gerbil "$release" \
                --create-tag $pre --body "Bottles of $formula"
            for bottle; do
                $fj replace -r mighty-gerbils/homebrew-gerbil "$release" "$bottle"
            done
        fi
    fi

    {
        echo "  bottle do"
        jq -r --arg root "$root" '"    root_url \"\($root)\"",
            (.tags | to_entries[] |
             "    sha256 " + (if .value.cellar | startswith("any") then "cellar: :\(.value.cellar), "
                              else "" end) + "\(.key): \"\(.value.sha256)\"")' bottles.tmp/all
        echo "  end"
        echo
    } > bottles.tmp/block
    without_bottles < "$file" |
        awk '!done && /^  depends_on / {
                 while ((getline line < "bottles.tmp/block") > 0) print line
                 done = 1 }
             { print }' > bottles.tmp/new
    cat bottles.tmp/new > "$file"
    git commit -m "$formula: bottles of ${release#"$formula"-}" "$file"
    echo "now push this branch to git.cons.io and open a pull request"
    ;;
mirror)
    git fetch "$cons" main
    git push "$github" FETCH_HEAD:refs/heads/main
    ;;
*) echo "$0: build, publish or mirror, not $1" >&2; exit 2 ;;
esac
