#!/bin/sh
# Test that github.sh takes only a complete set of builds, with a gh that has none of
# GitHub. Run it in a clone with a tag: dist/container/test-github.sh [TAG]
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tag=${1:-$(git describe --tags --abbrev=0)}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/bin" "$work/tar"
echo source > "$work/tar/file"
tar -C "$work/tar" -czf "$work/gerbil-$tag.tar.gz" file
digest=$("$here/github.sh" contents "$work/gerbil-$tag.tar.gz")

cat > "$work/bin/gh" <<'END'
#!/bin/sh
case "$1 $2" in
"run list") echo "[{\"databaseId\":1,\"status\":\"completed\",\"conclusion\":\"success\",\"displayTitle\":\"$REVISION\"}]" ;;
"run download")
    while [ "$1" != -D ]; do shift; done
    cp -r "$ARTIFACTS"/. "$2" ;;
*) echo "gh $*?" >&2; exit 1 ;;
esac
END
chmod +x "$work/bin/gh"
REVISION=$(git rev-parse "$tag^{commit}") ARTIFACTS=$work/artifacts PATH=$work/bin:$PATH
export REVISION ARTIFACTS PATH

artifact() { # NAME FILE...
    mkdir -p "$ARTIFACTS/$1"
    echo "$digest" > "$ARTIFACTS/$1/source"
    name=$1; shift
    for file; do echo x > "$ARTIFACTS/$name/$file"; done
}
complete() {
    rm -rf "$ARTIFACTS"
    case $1 in
    npm) artifact npm gambit-scheme-1.0.0.tgz gambit-loader-1.0.0.tgz \
             gerbil-scheme-1.0.0.tgz gerbil-loader-1.0.0.tgz ;;
    check-source) artifact check-source ;;
    *)
        kind=package
        [ "$1" = fetch ] || kind=image
        for distro in $(sed -n 's/^distros := //p' "$here/distros.mk"); do
            for machine in ubuntu-24.04 ubuntu-24.04-arm; do
                [ "$distro $machine" = "archlinux ubuntu-24.04-arm" ] ||
                    artifact "$kind-$distro-$machine" "$distro-$machine.tar.gz"
            done
        done ;;
    esac
}
run() { # COMMAND: into an empty directory
    rm -rf "$work/out"; mkdir "$work/out"
    set -- "$1" "$tag" "$work/out" "$work/gerbil-$tag.tar.gz"
    case $1 in
    fetch) cp "$4" "$work/out"; set -- "$1" "$2" "$3" ;;
    check-source) set -- "$1" "$2" "$4" ;;
    images) set -- "$@" $(sed -n 's/^distros := //p' "$here/distros.mk") ;;
    esac
    "$here/github.sh" "$@" > "$work/log" 2>&1
}
failures=0
fail() { echo "FAIL $1"; cat "$work/log"; failures=$((failures + 1)); }
passes() { # COMMAND COUNT
    if run "$1" && [ "$(ls "$work/out" | grep -vc '^gerbil-v')" -eq "$2" ]; then
        echo "ok   $1: a complete set"
    else fail "$1: a complete set"; fi
}
refuses() { # COMMAND WHAT
    if run "$1"; then fail "$1: $2 passes"
    elif ls "$work/out" | grep -qv '^gerbil-v'; then fail "$1: $2 leaves files"
    else echo "ok   $1: $2"; fi
}

complete fetch; passes fetch 13
rm -r "$ARTIFACTS/package-fedora-ubuntu-24.04-arm"; refuses fetch "a missing package"
complete fetch; artifact package-other-ubuntu-24.04 x; refuses fetch "an unknown package"
complete fetch; rm "$ARTIFACTS/package-debian-ubuntu-24.04/debian-ubuntu-24.04.tar.gz"
refuses fetch "a build without its package"
complete fetch; echo 0 > "$ARTIFACTS/package-debian-ubuntu-24.04/source"
refuses fetch "a package from other sources"
rm -rf "$ARTIFACTS"; mkdir "$ARTIFACTS"; refuses fetch "nothing"
complete images; passes images 13
rm -r "$ARTIFACTS/image-alpine-ubuntu-24.04"; refuses images "a missing image"
complete npm; passes npm 4
for package in gambit-scheme gambit-loader gerbil-scheme gerbil-loader; do
    complete npm; rm "$ARTIFACTS/npm/$package"-*; refuses npm "no $package"
done
complete npm; echo x > "$ARTIFACTS/npm/gerbil-scheme-2.0.0.tgz"; refuses npm "two of a package"
rm -rf "$ARTIFACTS"; mkdir "$ARTIFACTS"; refuses npm "nothing"
complete check-source; passes check-source 0
rm -rf "$ARTIFACTS"; mkdir "$ARTIFACTS"; refuses check-source "nothing"
[ "$failures" -eq 0 ]
