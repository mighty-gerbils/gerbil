#!/bin/sh
set -eu
cd $(dirname "$0") # Change to this directory

#===============================================================================
# Assuming this script is run with: `cd $GERBIL_BASE/src && ./build.sh`
#===============================================================================

# utility to get number of cores from make -j
build_flags_cores() {
    for x in $1; do
        case $x in
            -j*)
                echo ${x##-j}
                break
                ;;
            *)
                ;;
        esac
    done
}

# Check for GERBIL_PREFIX being set
# This is necessary for the bach build script to set the correct RUNPATH in the
# gerbil binary.
if [ "x${GERBIL_PREFIX:-}" = "x" ]; then
    echo "GERBIL_PREFIX is not set"
    exit 1
fi

# On Windows this script runs in MSYS2, but the programs that it builds are native.
# They need D:/x where the shell has /d/x, except in PATH, which MSYS2 converts.
case "$(uname -s)" in
    MINGW*|UCRT*|CLANG*)
        readonly windows=t exe=.exe bat=.bat
        native_path() { cygpath -m "$1"; }
        ;;
    *)
        readonly windows=f exe="" bat=""
        native_path() { printf '%s\n' "$1"; }
        ;;
esac

## global constants
readonly GERBIL_SOURCE="$(native_path "$(pwd -P)")"
readonly GERBIL_BASE="$(dirname "${GERBIL_SOURCE}")"
readonly GERBIL_STAGE0="${GERBIL_BASE}/bootstrap"

export GERBIL_SOURCE GERBIL_STAGE0

## Build Environment
GERBIL_BUILD_PREFIX="${GERBIL_BASE}/build"
export GERBIL_BUILD_PREFIX

GERBIL_GSC="${GERBIL_BUILD_PREFIX}/bin/gsc${exe}"
export GERBIL_GSC

GERBIL_LOADPATH="${GERBIL_BUILD_PREFIX}/lib"
export GERBIL_LOADPATH

GAMBOPT="~~bin=${GERBIL_BUILD_PREFIX}/bin,~~lib=${GERBIL_BUILD_PREFIX}/lib,~~include=${GERBIL_BUILD_PREFIX}/include"
export GAMBOPT

base_path="$(dirname "$(pwd -P)")"
PATH="${base_path}/build/bin:${base_path}/bootstrap/bin:${PATH}"
export PATH

# required when --enable-shared
if [ "x${LD_LIBRARY_PATH:-}" = "x" ]; then
    LD_LIBRARY_PATH="${GERBIL_BUILD_PREFIX}/lib"
else
    LD_LIBRARY_PATH="${GERBIL_BUILD_PREFIX}/lib:${LD_LIBRARY_PATH}"
fi

DYLD_LIBRARY_PATH="$LD_LIBRARY_PATH"
DYLD_FALLBACK_LIBRARY_PATH="$LD_LIBRARY_PATH"

export LD_LIBRARY_PATH DYLD_LIBRARY_PATH DYLD_FALLBACK_LIBRARY_PATH

if [ "x${GERBIL_BUILD_FLAGS:-}" != "x" ]; then
    num_cores=$(build_flags_cores "${GERBIL_BUILD_FLAGS}")
    if [ "x${num_cores:-}" != "x" ]; then
        GERBIL_BUILD_CORES=${num_cores}
        export GERBIL_BUILD_CORES
    fi
fi

if [ "x${GERBIL_BUILD_CORES:-}" != "x" ]; then
    echo "--- using ${GERBIL_BUILD_CORES} cores for the build"
fi

#===============================================================================
## feedback
feedback_err() {
  (1>&2 echo "*** ERROR; ${1}")
}

feedback_low() {
  echo "[*] ${1}"
}

feedback_mid() {
  echo ">>> ${1}"
}

die() {
  local exitcode=$?
  feedback_err "build failed"
  exit $exitcode
}

target_setup() {
  local target="${1}"
  rm -rf "${target:?}/bin"  # warning: `:?` necessary for safety
  rm -rf "${target:?}/lib"  # warning: `:?` necessary for safety
  mkdir -p "${target}/bin"
  mkdir -p "${target}/lib"
  mkdir -p "${target}/include"
}

build_prepare() {
  feedback_mid "Preparing build"
  feedback_low "preparing ${GERBIL_STAGE0}"
  target_setup "${GERBIL_STAGE0}"
  feedback_low "preparing ${GERBIL_BUILD_PREFIX}"
  target_setup "${GERBIL_BUILD_PREFIX}"
}

# Gambit's bootstrap C: the first bootstrap compiles it as it is on disk.
# A build regenerates it, maybe with an older Gambit, and marks it
# skip-worktree so git status hides it. So each build seeds from the
# committed C, restoring only what a build of ours wrote: what is marked
# skip-worktree and has the content recorded after that build. A staged
# change or any other difference stops the build, also C left by a build
# from before records, as a mark alone can't tell it from a later edit.
# Without .git (a source tarball) or git there is nothing to restore or
# record.
GAMBIT_SEED="gsc/_*.c gsi/_*.c lib/_*.c"

gambit_seed_git() {
  [ -e gambit/.git ] && command -v git >/dev/null 2>&1
}

gambit_seed_record() {
  gambit_seed_git || return 0
  (set -f; cd gambit &&
    record=$(git rev-parse --git-path gerbil-seed-built) &&
    git ls-files -- $GAMBIT_SEED > "$record.paths" &&
    git hash-object --stdin-paths < "$record.paths" |
      paste -d ' ' - "$record.paths" > "$record" &&
    rm -f "$record.paths")
}

gambit_seed_restore() {
  gambit_seed_git || return 0
  (set -f; cd gambit || exit 1
    record=$(git rev-parse --git-path gerbil-seed-built)
    staged=$(git diff --cached --name-only HEAD -- $GAMBIT_SEED) || exit 1
    if [ -n "$staged" ]; then
      feedback_err "staged changes to Gambit's bootstrap C in src/gambit:"
      printf '  %s\n' $staged >&2
      feedback_err "the build seeds from the committed C; commit or unstage them"
      exit 1
    fi
    ours=; edited=
    for line in $(git ls-files -t -- $GAMBIT_SEED | tr ' ' :); do
      tag=${line%%:*}; path=${line#*:}
      want=$(git rev-parse "HEAD:$path") || exit 1
      have=$(git hash-object -- "$path" 2>/dev/null) || have=none
      [ "$have" = "$want" ] && continue
      if [ "$tag" = S ] &&
         [ -e "$record" ] && grep -qxF "$have $path" "$record"; then
        ours="$ours $path"
      else
        edited="$edited $path"
      fi
    done
    if [ -n "$edited" ]; then
      feedback_err "changes to Gambit's bootstrap C in src/gambit that no recorded build of ours wrote:"
      printf '  %s\n' $edited >&2
      feedback_err "the build would overwrite them; commit them, or, if they are"
      feedback_err "output of an earlier build, or edits to give up, discard them with"
      feedback_err "  git -C src/gambit update-index --no-skip-worktree --$edited &&"
      feedback_err "  git -C src/gambit checkout HEAD --$edited"
      exit 1
    fi
    if [ -n "$ours" ]; then
      feedback_low "seeding Gambit's bootstrap from the committed C"
      git update-index --no-skip-worktree -- $ours &&
        git checkout HEAD -- $ours
    fi)
}

build_gambit() {
  feedback_low "Building Gambit in ${GERBIL_BUILD_PREFIX}/gambit"
  feedback_mid "Building core gambit"
  (cd gambit && rm -rf boot gsc-boot) || die
  gambit_seed_restore || die
  # Both the checked-in C and the C emitted by that compiler predate
  # host register maps, so both bootstraps keep host procedure parameters
  # out of registers. The final core build passes them in registers.
  # gsi and gsc can finish together. Run their Git index updates serially
  # after compilation, including when bootstrapping from a submodule.
  # The C the build leaves, also when it fails, is recorded as its own.
  if ! (cd gambit && m="make -j ${GERBIL_BUILD_CORES:-1} RC=:" &&
    $m bootstrap DEFS_OBJ=-D___HOST_PROC_PARAMS_IN_REGS=1 &&
    $m bootclean &&
    $m bootstrap DEFS_OBJ=-D___HOST_PROC_PARAMS_IN_REGS=1 &&
    $m bootclean &&
    $m core &&
    make -j1 deselect-gen-for-commit); then
    (cd gambit && make -j1 deselect-gen-for-commit >/dev/null 2>&1) || :
    gambit_seed_record || :
    die
  fi
  gambit_seed_record || die

  feedback_mid "Installing Gambit to ${GERBIL_BUILD_PREFIX}"
  cp -v gambit/gsi/gsi${exe} "${GERBIL_STAGE0}/bin"
  cp -v gambit/gsc/gsc${exe} gambit/bin/gambuild-C${bat} "${GERBIL_BUILD_PREFIX}/bin"
  cp -v gambit/include/gambit.h gambit/include/gambit-not*.h "${GERBIL_BUILD_PREFIX}/include"
  cp -v gambit/lib/*\#.scm "${GERBIL_BUILD_PREFIX}/lib"
  cp -v gambit/lib/_define-syntax.scm "${GERBIL_BUILD_PREFIX}/lib"
  cp -v gambit/gsc/*\#.scm "${GERBIL_BUILD_PREFIX}/lib"
  cp -v gambit/lib/_gambit.c "${GERBIL_BUILD_PREFIX}/lib"
  for f in lib/libgambit.so lib/libgambit.a lib/libgambit.dylib\
           gsi/libgambitgsi.so gsi/libgambitgsi.a  gsi/libgambitgsi.dylib\
           gsc/libgambitgsc.so gsc/libgambitgsc.a gsc/libgambitgsc.dylib;
  do
      if [ -e gambit/$f ]; then
          cp -v gambit/$f "${GERBIL_BUILD_PREFIX}/lib"
      fi
  done

  # with --enable-targets=js
  if grep -q '^BUILD_TARGETS = .*js' gambit/lib/makefile; then
      (cd gambit/lib && make _gambit.js) || die
      cp -v gambit/lib/_gambit.js "${GERBIL_BUILD_PREFIX}/lib"
      cp -v gambit/bin/gambuild-js${bat} "${GERBIL_BUILD_PREFIX}/bin"
  fi
}

gambuild_flag () {
  gambuild-C${bat} "$1" | tr -d '\r'
}

# The compiler that configure chose for Gambit, unless make has another.
c_compiler () {
  echo "${CC:-$(gambuild_flag C_COMPILER)}"
}

build_boot_gxi () {
  feedback_low "Compiling bootstrap gxi shim"
  (cd gerbil && $(c_compiler) -O2 -o boot-gxi boot-gxi.c)
}

finalize_stage0 () {
  local target_lib="${1}"
  local target_bin="${2}"
  cp -v gerbil/boot/*.scm \
     "${target_lib}"
  cp -v gerbil/boot-gxi${exe} \
     "${target_bin}"
}

clean_stage0() {
  ## clean up stage0
  feedback_low "Cleaning up bootstrap"
  rm -rf "${GERBIL_STAGE0}"
}

# The tools are the gerbil binary, by another name.
link_tool () {
  local target_bin="${1}"
  local tool="${2}"
  if [ "${windows}" = t ]; then
    $(c_compiler) -O2 -s -o "${target_bin}/${tool}.exe" gerbil/launcher.c || die
  else
    (cd "${target_bin}" && ln -sf gerbil "${tool}")
  fi
}

finalize_stage1 () {
  local target_lib="${1}"
  local target_bin="${2}"
  cp -v gerbil/interactive/*.ss \
     "${target_lib}"
  link_tool "${target_bin}" gxi
  link_tool "${target_bin}" gxc
}

# GCC emits vzeroupper even on scalar tail jumps between Gambit hosts.
# Keep this local to the core. Native extensions may mix AVX and legacy SSE.
core_compile () (
  local flags
  flags=$(gambuild_flag CORCXXFLAGS_GAMBUILD)
  case " $flags " in
    *" -mvzeroupper "*|*" -mno-vzeroupper "*) ;;
    *)
      if $(gambuild_flag C_COMPILER) $(gambuild_flag FLAGS_OBJ) -mno-vzeroupper \
           -dM -E -x c /dev/null 2>/dev/null | grep -q '^#define __x86_64__ '; then
        export CORCXXFLAGS_GAMBUILD="$flags -mno-vzeroupper"
      fi
      ;;
  esac
  "$@"
)

build_stage0 () {
  local target_bin="${GERBIL_STAGE0}/bin"
  local target_lib="${GERBIL_STAGE0}/lib"

  ## feedback
  feedback_low "Building Gerbil bootstrap"

  ## gerbil bootstrap
  feedback_mid "preparing bootstrap"
  cp -R bootstrap/gerbil "${target_lib}"
  find "${target_lib}" -name \*.scm > .build.stage0

  feedback_mid "compiling bootstrap gerbil"
  core_compile gsi ./build/build0.scm || die

  ## cleaning up
  rm -f .build.stage0

  ## finalize build
  feedback_mid "finalizing bootstrap"
  finalize_stage0 "${target_lib}" "${target_bin}"
}

build_stage1 () {
  ## constants
  local target_lib_gerbil="${GERBIL_BUILD_PREFIX}/lib/gerbil"
  local target_lib_static="${GERBIL_BUILD_PREFIX}/lib/static"

  ## feedback
  feedback_low "Building Gerbil core"

  ## stage1 build
  feedback_mid "preparing core build"
  mkdir -p "${target_lib_gerbil}"
  mkdir -p "${target_lib_static}"

  feedback_mid "updating gerbil version"
  gsi ./build/build-version.scm || die

  GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
  export GERBIL_HOME

  feedback_mid "compiling gerbil core"
  # The bootstrap runtime and its expander must use the same procedure entries.
  GERBIL_LOADPATH="${GERBIL_STAGE0}/lib" GERBIL_BUILTIN_SSXI="${target_lib_gerbil}/builtin.ssxi" \
    "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build-builtin-ssxi.ss || die
  # With env, because an assignment before a shell function stays set after the
  # call in the sh of macOS, and the rest would build with the bootstrap compiler.
  # Forward DYLD_* as explicit arguments so macOS SIP does not strip them across env.
  core_compile env GERBIL_LOADPATH="${GERBIL_STAGE0}/lib" \
    DYLD_LIBRARY_PATH="${DYLD_LIBRARY_PATH}" DYLD_FALLBACK_LIBRARY_PATH="${DYLD_FALLBACK_LIBRARY_PATH}" \
    "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build1.ss || die

  build_stage1_bach
}

build_stage1_bach () {
  ## constants
  local target_bin="${GERBIL_BUILD_PREFIX}/bin"
  local target_lib="${GERBIL_BUILD_PREFIX}/lib"

  GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
  export GERBIL_HOME

  feedback_mid "compiling gerbil bach"
  # Compile main against the runtime and compiler that will be linked into it.
  core_compile env GERBIL_STAGE0="${GERBIL_BUILD_PREFIX}" \
    DYLD_LIBRARY_PATH="${DYLD_LIBRARY_PATH}" DYLD_FALLBACK_LIBRARY_PATH="${DYLD_FALLBACK_LIBRARY_PATH}" \
    "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build-bach.ss || die

  ## unset GERBIL_HOME from its bootstrap value to avoid confusing the rest of the build
  unset GERBIL_HOME

  ## finalize build
  feedback_mid "finalizing build ${final:+${final_string}}"
  finalize_stage1 "${target_lib}" "${target_bin}"
}

debug_stage1() {
    GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
    export GERBIL_HOME

    gdb "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build1.ss

    unset GERBIL_HOME
}

debug_stage1_bach() {
    GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
    export GERBIL_HOME

    gdb "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build-bach.ss

    unset GERBIL_HOME
}

## commands
build_stdlib () {
  feedback_low "Building stdlib"
  (cd std && gxi ./build.ss) || die
  build_doc_index
}

# for (@doc id) in the REPL
build_doc_index () {
  feedback_low "Indexing the documentation"
  (cd "${GERBIL_BASE}" && gxi doc/doc-index.ss "${GERBIL_BUILD_PREFIX}/lib/doc-index.scm") || die
}

debug_stdlib () {
  ( cd std && gdb --args gxi ./build.ss ) || die
}

build_libgerbil () {
  feedback_low "Building libgerbil"
  gxi ./build/build-libgerbil.ss || die
}

build_lang () {
  feedback_low "Building languages"
  (cd lang && gxi ./build.ss) || die
}

build_r7rs_large() {
  feedback_low "Building R7RS large"
  (cd r7rs-large && gxi ./build.ss) || die
}

build_srfi() {
    feedback_low "Building SRFI shims"
    (cd srfi && gxi ./build.ss) || die
}

build_tools () {
  feedback_low "Building gerbil tools"
  (cd tools && gxi ./build.ss) || die
  if [ "${windows}" = t ]; then
    for tool in gxrun gxdoc gxprof; do
      link_tool "${GERBIL_BUILD_PREFIX}/bin" "${tool}"
    done
    return
  fi
  $(c_compiler) -std=c11 -O2 -Wall -Wextra tools/gxexec.c -o "${GERBIL_BUILD_PREFIX}/bin/gxexec.tmp" || die
  mv -f "${GERBIL_BUILD_PREFIX}/bin/gxexec.tmp" "${GERBIL_BUILD_PREFIX}/bin/gxexec" || die
  link_tools
}

# The code of Gerbil for gxc -target js, if Gambit has the target.
build_js () {
  if [ -e "${GERBIL_BUILD_PREFIX}/lib/_gambit.js" ]; then
    feedback_low "Building Gerbil for JavaScript"
    ./gerbil/js/lib.sh "${GERBIL_BUILD_PREFIX}/lib/js" || die
  fi
}

link_tools () {
  gxi ./build/build-libgerbil.ss tools || die
  for tool in tools/gx*.ss; do
      # Test modules are run by gxtest, not installed as commands.
      case "${tool}" in *-test.ss) continue ;; esac
      toolname=$(basename "${tool}" .ss)
      link_tool "${GERBIL_BUILD_PREFIX}/bin" "${toolname}"
  done
}

build_container_core () {
  local lib="${GERBIL_BUILD_PREFIX}/lib"
  # Use the expanded core itself to bootstrap BACH. The tools have their
  # own build spec; the remaining gerbil/ modules use Gambit's sharp forms.
  find "$lib/gerbil" -path "$lib/gerbil/tools" -prune -o -name '*.scm' -print0 > "$GERBIL_STAGE0/core-modules"
  xargs -0 -n 1 -P "${GERBIL_BUILD_CORES:-1}" "$GERBIL_GSC" \
    -e '(include "~~lib/_gambit#.scm")' < "$GERBIL_STAGE0/core-modules" || die
  gsi ./build/build-version.scm || die
  env GERBIL_STAGE0="$GERBIL_BUILD_PREFIX" GERBIL_HOME="$GERBIL_BUILD_PREFIX" \
    DYLD_LIBRARY_PATH="${DYLD_LIBRARY_PATH}" DYLD_FALLBACK_LIBRARY_PATH="${DYLD_FALLBACK_LIBRARY_PATH}" \
    gsi gerbil/boot/gerbil-boot.scm ./build/build-bach.ss || die
  finalize_stage1 "$lib" "$GERBIL_BUILD_PREFIX/bin"
}

build_container_modules () {
  # Bootstrap the build script's stdlib imports from source while its
  # loadable modules are still being compiled.
  ln -sf "$GERBIL_SOURCE/std" "$GERBIL_STAGE0/std"
  gxi -e '(add-load-path! (getenv "GERBIL_STAGE0"))' \
      -e '(eval (quote (begin-foreign (include "~~lib/_gambit#.scm"))))' \
      ./build/build-container.ss || die
  link_tools
}

build_tags () {
  feedback_low "Building gerbil TAGS"
  gxtags gerbil std lang
}

build_doc () {
  feedback_low "Building the Gerbil documentation"
  make -C "${GERBIL_BASE}" doc
}

#===============================================================================
## main
build_gerbil() {
  feedback_low "Building Gerbil"
  build_prepare    || die
  build_gambit     || die
  build_boot_gxi   || die
  build_stage0     || die
  build_stage1     || die
  build_stdlib     || die
  if [ "${windows}" != t ]; then
    build_libgerbil || die
    build_lang      || die
  fi
  build_tools      || die
  build_js         || die
}

## handling command line
if [ "$#" -eq 0 ]; then
  build_gerbil
else
  case "$1" in
      "prepare")
         build_prepare || die
         ;;
      "container-core")
         build_container_core || die
         ;;
      "container-modules")
         build_container_modules || die
         ;;
      "gambit")
         build_gambit || die
         ;;
      "boot-gxi")
         build_boot_gxi || die
         ;;
      "stage0")
         build_stage0 || die
         ;;
      "stage1")
         build_stage1 || die
         ;;
      "stage1-bach")
         build_stage1_bach || die
         ;;
      "stage1-noopt")
         GERBIL_BUILD_NOOPT=t build_stage1 || die
         ;;
      "stage1-debug")
         debug_stage1
         ;;
      "stage1-debug-bach")
         debug_stage1_bach
         ;;
      "stdlib")
         build_stdlib || die
         ;;
      "stdlib-debug")
         debug_stdlib || die
         ;;
      "libgerbil")
         build_libgerbil || die
         ;;
      "lang")
         build_lang || die
         ;;
      "tools")
         build_tools || die
         ;;
      "js")
         build_js || die
         ;;
      "tags")
         build_tags || die
         ;;
      "doc-index")
         build_doc_index || die
         ;;
      "doc")
         build_doc || die
         ;;
      "env")
         exec "$@"
         ;;
      "test")
         exec gerbil "$@"
         ;;
      "gdb")
         shift;
         exec gdb "$@"
         ;;
      *)
         feedback_err "Unknown command."
         feedback_err \
           "Correct usage: ./build.sh [prepare|gambit|boot-gxi|stage0|stage1|stdlib|libgerbil|lang|r7rs-large|srfi|tools|js|tags|doc-index|doc]"
         die
         ;;
  esac
fi
feedback_low "Done"
