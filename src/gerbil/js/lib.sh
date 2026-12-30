#!/bin/sh
# Compile Gerbil and its standard library for target js, for gxc -target js. Run it with the
# gerbil being built:
#   ./run.sh src/gerbil/js/lib.sh <output-dir>
# The build puts it in lib/js when Gambit has the target. It has
#   static/  the code of each module, which gxc -target js -exe links into a program
#   std/     the interfaces and the code for macros of the standard library. The code for the
#            run time isn't there, so that a macro that runs a module of :std gets the native one.
# It is Gambit code, as in lib/static: gxc compiles what a program uses to js.
# If the library there is of the same sources, it stays as it is.
set -eu
lib="${1:?usage: lib.sh <output-dir>}"
mkdir -p "$(dirname "${lib}")"
lib="$(cd "$(dirname "${lib}")"; pwd -P)/$(basename "${lib}")"
here="$(cd "$(dirname "$0")"; pwd -P)"
cd "${here}/../.."                      # src
. "${here}/modules.sh"

gambit="$(gsc -i -e '(display (path-expand "~~lib"))')"
# the checksums of the code of Gerbil and Gambit that it is made from. gxc-test leaves programs
# in gerbil/test.
sources() {
    { find gerbil std \( -name node_modules -o -path gerbil/test \) -prune -o \
           -type f ! -name '*-test.ss' ! -name '*.md' ! -name boot-gxi -print
      ls "${gambit}/_gambit.js" "${gambit}"/*\#.scm
    } | LC_ALL=C sort | tr '\n' '\0' | xargs -0 cksum | cksum
}
sources="$(sources)"
if [ "$(cat "${lib}/sources" 2>/dev/null)" = "${sources}" ]; then
    echo "${lib} is up to date"
    exit
fi

# It gets its name when it is complete. The old one goes first: gxc would use it here.
out="${lib}.tmp"
rm -rf "${lib}" "${out}"
mkdir -p "${out}/build/lib/gerbil" "${out}/static"
build="${out}/build"

files=""
for m in $(package core ${core}) $(package runtime ${runtime}) $(package expander ${expander}) \
         $(package compiler ${compiler}) interpreter base; do
    files="${files} gerbil/${m}.ss"
done
cp "${gambit}/gerbil/builtin.ssxi" "${build}/lib/gerbil"
# in one process, as for build.sh
gxc -target js -S -O -d "${build}/lib" ${files}

gxi "${here}/std-order.ss" > "${build}/order"
split -l 96 "${build}/order" "${build}/batch-"
for batch in "${build}"/batch-*; do
    gxi "${here}/std.ss" "${batch}" "${build}/lib" "${out}"
done
mv "${build}"/lib/static/*.scm "${out}/static"

rm -rf "${build}"
mv "${out}" "${lib}"

# The first program compiles the runtime and what many programs use of std to js, next to
# the code. Others can then use that, also when they can't write there.
first="$(mktemp -d)"
trap 'rm -rf "${first}"' EXIT
cat > "${first}/first.ss" <<'END'
(import :std/cli/getopt :std/encoding/json :std/error :std/format :std/iter :std/misc/ports
        :std/string/misc)
(export main)
(def (main . args) (void))
END
gxc -target js -exe -d "${first}/lib" -o "${first}/first.js" "${first}/first.ss"
# after everything else, so that an interrupted build starts again
echo "${sources}" > "${lib}/sources"
