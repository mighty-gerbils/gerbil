#!/usr/bin/env bash
set -e
cd $(dirname "$0")

gerbil_opt="-O"
if [ ! -z "$GERBIL_BUILD_NOOPT" ]; then
    gerbil_opt="-O0"
fi

gerbil_core=$(echo gerbil/core/{runtime,expander,sugar,mop,macro-object,match,more-sugar,more-syntax-sugar,module-sugar,contract}.ss gerbil/core.ss)
gerbil_runtime=$(echo gerbil/runtime/{gambit,util,table,control,system,c3,mop,mop-system-classes,error,interface,hash,thread,readtable,repl,loader,init}.ss gerbil/runtime.ss)
gerbil_expander=$(echo gerbil/expander/{ast,common,stx,index,core,top,module,compile,root,stxcase,bootstrap,init}.ss gerbil/expander.ss)
gerbil_compiler=$(echo gerbil/compiler/{base,method,contract,compile,inference,optimize-base,optimize-xform,optimize-flow,optimize-lift,optimize-top,optimize-spec,optimize-loop,optimize-predicates,optimize-proof,optimize-inference,optimize-arithmetic,optimize-ann,optimize-call,optimize,js,driver,ssxi}.ss gerbil/compiler.ss gerbil/interpreter.ss)

prepare() {
    rm -rf bootstrap/*
    mkdir -p bootstrap/gerbil
    GERBIL_BUILTIN_SSXI=bootstrap/gerbil/builtin.ssxi gxi ./build/build-builtin-ssxi.ss
}

build() {
    gxc $gerbil_opt -Werror -portable -d bootstrap -s -S "$@"
}

build_all() {
    prepare
    build $gerbil_core $gerbil_runtime $gerbil_expander $gerbil_compiler
}

build_noopt() {
    gerbil_opt="-O0"
    build_all
}

build_core() {
    build $gerbil_core
}

build_runtime() {
    build $gerbil_runtime
}

build_expander() {
   build $gerbil_expander
}

build_compiler() {
    build $gerbil_compiler
}

die() {
  local exitcode=$?
  echo "bootstrap failed"
  exit $exitcode
}


if [ "$#" -eq 0 ]; then
    build_all
else
    case "$1" in
        "expand")
            # Use the same module order for timing and sampling, e.g.
            # ./run.sh src/bootstrap.sh expand gerbil prof --eager -o /tmp/expand.samples
            shift
            if [ "$#" -eq 0 ]; then set -- gxi; fi
            exec "$@" ./build/bench-expand.ss $gerbil_core $gerbil_runtime $gerbil_expander $gerbil_compiler
            ;;
        "prepare")
            prepare || die
            ;;
        "core")
            build_core || die
            ;;
        "runtime")
            build_runtime || die
            ;;
        "expander")
            build_expander || die
            ;;
        "compiler")
            build_compiler || die
            ;;
        "noopt")
            build_noopt || die
            ;;
        *)
            echo "unexpected argument $1"
            die
            ;;
    esac
fi
