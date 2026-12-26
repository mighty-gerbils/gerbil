#!/bin/sh
# Publish the packages of dist/npm/build.sh, in the order of their dependencies.
#
# usage: dist/npm/publish.sh DIR [pnpm publish options]
#
# Try it with --dry-run first. It needs, as an owner of the packages:
#   pnpm login --registry https://registry.npmjs.org/
# A version can't be published again. Those that are on npm already are left out.
set -eu
[ $# -ge 1 ] || { sed -n 's/^# \{0,1\}//; 2,8p' "$0" >&2; exit 2; }
dir=$(cd "$1" && pwd)
shift
# Always the public one: the default of whoever runs this may be another.
registry=https://registry.npmjs.org/

for name in gambit-scheme gambit-loader gerbil-scheme gerbil-loader; do
    file=$(ls "$dir/$name"-[0-9]*.tgz)
    [ -f "$file" ] || { echo "not one file of $name in $dir: $file" >&2; exit 1; }
    version=$(basename "$file" .tgz)
    version=${version#"$name"-}
    if [ "$(pnpm view "$name@$version" version --registry "$registry" 2>/dev/null)" = "$version" ]; then
        echo "$name $version is on npm already"
    else
        pnpm publish "$file" --no-git-checks --registry "$registry" "$@"
    fi
done
