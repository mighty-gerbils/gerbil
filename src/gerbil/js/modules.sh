# The modules of Gerbil itself, for build.sh and lib.sh.

core="runtime expander sugar mop macro-object match more-sugar more-syntax-sugar
      module-sugar contract"
runtime="gambit util table control system c3 mop mop-system-classes error
         interface hash thread readtable repl loader init"
expander="ast common stx index core top module compile root stxcase bootstrap init"
compiler="base method contract compile inference optimize-base optimize-xform optimize-flow
          optimize-lift optimize-top optimize-spec optimize-ann optimize-loop optimize-predicates
          optimize-proof optimize-inference optimize-arithmetic optimize-call optimize ssxi js driver"

# package <package> <module> ...: the paths of the modules, and of the package itself
package() {
    package="$1"; shift
    for m in "$@"; do echo "${package}/${m}"; done
    echo "${package}"
}
