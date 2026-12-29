#!/bin/sh
# Compile gerbil to js, together with its smoke tests.
# <output-dir>/gerbil.js is the gerbil binary (see main.ss); to run gxc with it:
#   GERBIL_HOME=<output-dir> node --stack-size=3900 <output-dir>/gerbil.js \
#     compile -target js -S -d <dir> <file> ...
# Set NODE_COMPILE_CACHE=<dir> too to let node start it faster.
# Run it with the gerbil being built:
#   ./run.sh src/gerbil/js/build.sh <output-dir>
# Then run the tests with node:
#   node <output-dir>/runtime.js
#   GERBIL_HOME=<output-dir> node <output-dir>/expander.js
#   GERBIL_HOME=<output-dir> node --stack-size=3900 <output-dir>/compiler.js
# It also compiles the code of the npm packages; see README.md.
# GERBIL_JS_REPL=yes also builds the repl for the browser, in <output-dir>/repl. That
# downloads codemirror with wget. Serve it to use the repl, for instance with:
#   python3 -m http.server -d <output-dir>/repl
# This also needs what gerbil-scheme/build.mjs puts there; see README.md.
set -eu
out="${1:?usage: build.sh <output-dir>}"
mkdir -p "${out}/lib/gerbil"
out="$(cd "${out}"; pwd -P)"
here="$(cd "$(dirname "$0")"; pwd -P)"
cd "${here}/../.."                      # src
try="$(pwd -P)/gambit/contrib/try"
codemirror=https://registry.npmjs.org/codemirror/-/codemirror-5.65.18.tgz

core="runtime expander sugar mop macro-object match more-sugar more-syntax-sugar
      module-sugar contract"
runtime="gambit util table control system c3 mop mop-system-classes error
         interface hash thread readtable repl loader init"
expander="ast common stx index core top module compile root stxcase bootstrap init"
compiler="base method contract compile inference optimize-base optimize-xform optimize-flow
          optimize-lift optimize-top optimize-spec optimize-ann optimize-loop optimize-predicates
          optimize-proof optimize-inference optimize-arithmetic optimize-call optimize ssxi driver"

# compile <module> ...: compile the modules in one process, as the types of a module are
# only known to the modules that import its source when the same compiler has compiled it
compile() {
    files=""
    for m in "$@"; do files="${files} gerbil/${m}.ss"; done
    gxc -target js -S -O -d "${out}/lib" ${files}
}

# package <package> <module> ...: the paths of the modules, and of the package itself
package() {
    package="$1"; shift
    for m in "$@"; do echo "${package}/${m}"; done
    echo "${package}"
}

# static <package> <module> ...: the names of the modules' static files
static() {
    package="$1"; shift
    for m in "$@"; do echo "gerbil__${package}__${m}.scm"; done
}

# to_js <file.scm>: compile a static file. It prints the name of the result.
to_js() {
    gsc -target js -prelude '(##include "~~lib/_gambit#.scm")' -c -o "${1%.scm}.js" "$1" >&2
    echo "${1%.scm}.js"
}

# link <program> <main module> <static file or linker option> ...
# This is like gsc -exe, but with gambit's library before the modules: these redefine
# some of its procedures (void, raise, error...), and in js the last definition wins.
# An empty <main module> is for programs that set gambit's ##main themselves.
# The result still has global names.
# gambit knows modules by the names of their files: one of a user can't be gerbil__js__program,
# but it can be main.
link() {
    program="$1"; main="$2"; shift 2
    (cd "${out}/lib/static" &&
     echo ${main:+"(${main}#main)"} > gerbil__js__program.scm
     args=""; files=""
     for arg in "$@" gerbil__js__program.scm; do
         case "${arg}" in
             *.scm)
                 js="$(to_js "${arg}")"
                 args="${args} ${js}"; files="${files} ${js}" ;;
             *) args="${args} ${arg}" ;;
         esac
     done
     gsc -target js -link -o main_.js ${args}
     program_js ${files} > "${out}/${program}.global.js")
}

# link_program: link with hidden names
link_program() {
    link "$@"
    hide_names "${out}/$1.global.js" "" > "${out}/$1.js"
    rm "${out}/$1.global.js"
}

# add_file <path> <file>: the javascript that adds a copy of the file to fs.js
add_file() {
    printf '_os_fs.addFile("%s", "' "$1"
    sed 's/\\/\\\\/g; s/"/\\"/g; s/$/\\n/' "$2" | tr -d '\n'
    printf '");\n'
}

# the code that is linked into gerbil.js, or in core.js for the repl, but only runs on demand
# (see runtime/init.ss): the core library, and the types and the code for the later phases of the rest
linked_files() {
    find gerbil/base.scm gerbil/core.scm gerbil/core -name '*.scm' | sort
    find gerbil/runtime gerbil/expander gerbil/compiler \
         -name '*~[1-9]*.scm' -o -name '*~0~types.scm' | sort
}

# the same for the code of the compiler, which only runs on demand in the repl
repl_linked_files() {
    find gerbil/compiler.scm gerbil/compiler -name '*.scm' ! -name '*~[1-9]*' ! -name '*~0~types.scm' |
        sort
}

# copy_linked <dir> <file> ...: copy linked code to static/<dir>, named as
# runtime/init.ss expects
copy_linked() {
    dir="${out}/lib/static/$1"; shift
    mkdir -p "${dir}"
    (cd "${out}/lib" &&
     for file in "$@"; do
         cp "${file}" "${dir}/$(echo "${file}" | sed 's|/|__|g')"
     done)
}

gambit_js="$(gsc -i -e '(display (path-expand "~~lib/_gambit.js"))')"
link_js="${out}/lib/static/main_.js"
gambit_src="${here}/gambit/gambit-scheme/src"
. "${here}/gambit/gambit-scheme/names.sh"

cp "$(gsc -i -e '(display (path-expand "~~lib/gerbil/builtin.ssxi"))')" "${out}/lib/gerbil"
compile $(package core ${core}) $(package runtime ${runtime}) \
        $(package expander ${expander}) $(package compiler ${compiler}) interpreter base
compile main

compile test/js/runtime
compile test/js/expander
compile test/js/compiler
compile js/init
if [ "${GERBIL_JS_REPL:-no}" = yes ]; then compile js/repl; fi
compile js/embed

link_program runtime gerbil/test/js/runtime \
     $(static runtime ${runtime}) gerbil__test__js__runtime.scm
link_program expander gerbil/test/js/expander \
     $(static runtime ${runtime}) $(static expander ${expander}) gerbil__test__js__expander.scm
link_program compiler gerbil/test/js/compiler \
     $(static runtime ${runtime}) $(static expander ${expander}) $(static compiler ${compiler}) \
     gerbil__test__js__compiler.scm
copy_linked linked $(cd "${out}/lib"; linked_files)
copy_linked repl-linked $(cd "${out}/lib"; repl_linked_files)
link_program gerbil "" \
     -nopreload "${out}"/lib/static/linked/*.scm -preload \
     $(static runtime ${runtime}) $(static expander ${expander}) $(static compiler ${compiler}) \
     gerbil__interpreter.scm gerbil__main.scm

# gambit's expander of six, for the repl and gerbil-scheme. js/init.ss defines six.infix for
# gerbil, so leave out gambit's. The includes are made absolute, as our gambit doesn't
# install all of them.
cp "${try}/../../lib/_six/six-expand#.scm" "${out}/lib/static"
sed -e "s|\"~~lib/gambit/|\"${try}/../../lib/gambit/|" \
    "${try}/../../lib/_six/six-expand.scm" > "${out}/lib/static/six-expand.scm"

# The repl for the browser, with GERBIL_JS_REPL=yes. Its ui and console ports are our copies
# of those of gambit's online repl (contrib/try): UI.js, UI.css and VM.scm. Without it, an
# old repl goes, so that gerbil-scheme/build.mjs doesn't put the rest beside it.
if [ "${GERBIL_JS_REPL:-no}" != yes ]; then
    rm -rf "${out}/repl" "${out}/repl.js"
else
    mkdir -p "${out}/repl/codemirror"
    [ -e "${out}/codemirror.tgz" ] || wget -q -O "${out}/codemirror.tgz" "${codemirror}"
    tar xzf "${out}/codemirror.tgz" -C "${out}/repl/codemirror" --strip-components 1
    cp "${here}/UI.js" "${here}/UI.css" "${here}/index.html" "${gambit_src}/fs.js" "${here}/files.js" \
       "${here}/files.css" "${here}/library.js" "${here}/network.js" "${here}/network.css" "${here}/theme.css" "${out}/repl"
    sed -e "s|\"../../gsi/_gsi.scm\"|\"${try}/../../gsi/_gsi.scm\"|" \
        "${here}/VM.scm" > "${out}/lib/static/VM.scm"
    add_file /README.html "${here}/README.html" > "${out}/repl/lib.js"
    link repl/repl gerbil/js/repl \
         $(static runtime ${runtime}) $(static expander ${expander}) six-expand.scm VM.scm \
         gerbil__js__init.scm gerbil__js__repl.scm
    # the page uses main_vm, UI.js the classes, and javascript at the prompt can use foreign.
    # library.js adds modules. gerbil-scheme/build.mjs makes these, so the repl needs that too: core.js,
    # compiler.js and the standard library in std. It also puts a smaller repl.js there.
    hide_names "${out}/repl/repl.global.js" \
               "Object.assign(globalThis, { main_vm, foreign, _ScmString, _ScmSymbol });
                gerbilPage.modules = RTS.modules;" \
               > "${out}/repl.js"
    rm "${out}/repl/repl.global.js"
fi

# The npm packages. Only the runtime is linked into gerbil.js. gerbil-scheme/build.mjs makes
# the rest into modules to load: the expander, from npm-linked, and the compiler, from
# repl-linked. These are built with or without the repl.
"${here}/gambit/gambit-scheme/build.sh" "${try}/../.." "${out}"
mkdir -p "${out}/gerbil-scheme"
link gerbil-scheme/gerbil gerbil/js/embed \
     $(static runtime ${runtime}) gerbil__js__init.scm gerbil__js__embed.scm
module "${out}/gerbil-scheme/gerbil.global.js" > "${out}/gerbil-scheme/gerbil.js"
rm "${out}/gerbil-scheme/gerbil.global.js"
copy_linked npm-linked \
     $(cd "${out}/lib"; find gerbil/expander.scm gerbil/expander -name '*.scm' \
                             ! -name '*~[1-9]*' ! -name '*~0~types.scm')
for file in "${out}"/lib/static/npm-linked/*.scm "${out}"/lib/static/repl-linked/*.scm \
            "${out}/lib/static/six-expand.scm"; do
    to_js "${file}"
done > /dev/null
cp "${out}/lib/static/six-expand.js" "${out}/lib/static/npm-linked/gerbil__js__six-expand.js"

# The standard library, in lib/std, where gerbil-scheme/build.mjs takes it from.
# std-order.ss puts the modules in the order of their imports, std.ss compiles them to
# Gambit code in batches, and then gsc compiles each file to js, GERBIL_BUILD_CORES at
# once. It is all built again each time, as a module has to be compiled again when one of the
# macros it uses changes. It needs a few GB of memory; GERBIL_JS_STD=no leaves it out.
if [ "${GERBIL_JS_STD:-yes}" != no ]; then
    rm -rf "${out}/lib/std" "${out}/std-phase"
    mkdir -p "${out}/std-phase"
    gxi "${here}/std-order.ss" > "${out}/std-phase/order"
    # Keep the JS interfaces on disk, but release the expansion state between batches.
    split -l 96 "${out}/std-phase/order" "${out}/std-phase/batch-"
    for batch in "${out}"/std-phase/batch-*; do
        gxi "${here}/std.ss" "${batch}" "${out}/lib" "${out}/std-phase"
    done
    rm -rf "${out}/std-phase"
    (cd "${out}/lib" &&
     find std -name '*.scm' | sort |
         xargs -P "${GERBIL_BUILD_CORES:-4}" -n 1 sh -c \
               'gsc -target js -prelude "(##include \"~~lib/_gambit#.scm\")" -c -o "${1%.scm}.js" "$1"' sh)
fi
