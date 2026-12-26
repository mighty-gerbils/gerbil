#!/bin/sh
# Package the completed Gerbil build's Scheme and interfaces, and the sources
# needed by configure, the native build and make install.
set -eu
engine=$1
base=$2
image=$3
jobs=$4
cd "$(dirname "$0")/../../.."
commit=$(git rev-parse HEAD)
gambit=$(git rev-parse "$commit:src/gambit")
if [ ! -x build/bin/gxi ] || [ ! -f build/lib/std/make.ssi ] || [ ! -f build/lib/gerbil/tools/gxrun.ssi ]; then
    echo "make alpine-image requires a completed local Gerbil build" >&2
    exit 1
fi
context=$(mktemp -d "$PWD/build/.alpine-XXXXXXXX")
trap 'rm -rf "$context"' EXIT
trap 'exit 1' HUP INT TERM
arch=$(./run.sh gxi -e '(cond-expand
    (linux (when (gerbil-runtime-smp?) (error "Alpine image expects a non-SMP build"))
           (display (car (system-type))))
    (else (error "Alpine image requires modules expanded for Linux")))')
case $arch in
    x86_64) platform=linux/amd64 ;;
    aarch64) platform=linux/arm64 ;;
    *) platform=linux/$arch ;;
esac
git ls-files -z -- ':!src/gambit' ':!src/build/build-container.ss' > "$context/sources"
tar -cf "$context/gerbil.tar" --null -T "$context/sources"
# Cache the native Gambit build independently from changes to Gerbil modules.
tar -cf "$context/boot.tar" Makefile configure build.sh src/build.sh src/gerbil/boot-gxi.c
git -C src/gambit archive --output="$context/gambit.tar" "$gambit"
./run.sh gxi src/build/build-container.ss inputs > "$context/modules"
(cd build/lib &&
    find gerbil -path gerbil/tools -prune -o -type f \
        \( -name '*.scm' -o -name '*.ssi' -o -name '*.ssxi' -o -name '*.ss' \) -print0 >> "$context/modules" &&
    find static -type f \( -name 'gerbil__*.scm' ! -name 'gerbil__tools__*' -o -name '*.h' \) \
        -print0 >> "$context/modules" &&
    tar -cf "$context/modules.tar" --null -T "$context/modules")
if git cat-file -e "$commit:MANIFEST" 2>/dev/null; then
    git show "$commit:MANIFEST" > "$context/MANIFEST"
else
    version=$(./run.sh gxi -e '(display (gerbil-version-string))')
    ./manifest.sh "$version" "$context/MANIFEST" "$gambit"
fi
cp dist/container/alpine-build/Dockerfile "$context/Dockerfile"
cp src/build/build-container.ss "$context/"
"$engine" build --platform "$platform" --build-arg "ALPINE_BASE=$base" --build-arg "JOBS=$jobs" \
    --label "org.opencontainers.image.revision=$commit" --iidfile "$context/gerbil.id" -t "$image" "$context"
mkdir "$context/export"
"$engine" save -o "$context/export/gerbil.tar" "$(cat "$context/gerbil.id")"
mkdir -p build/.alpine-image
mv "$context/export/gerbil.tar" "$context/gerbil.id" build/.alpine-image/
