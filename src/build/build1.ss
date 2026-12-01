;; -*- Gerbil -*-
(import :gerbil/compiler)

(def stage1-module-groups
  (call-with-input-file "./build/build1-modules.scm" read))

(def gerbil-libdir
  (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX")))

(def gsc-gx-macros
  (if (gerbil-runtime-smp?)
    ["-e" "(define-cond-expand-feature|enable-smp|)"
     "-e" "(include \"~~lib/_gambit#.scm\")"]
    ["-e" "(include \"~~lib/_gambit#.scm\")"]))

(def (compile1 modf)
  (displayln "... compile " modf)
  (compile-module modf [output-dir: gerbil-libdir invoke-gsc: #f
                        debug: #f
                        optimize: (not (getenv "GERBIL_BUILD_NOOPT" #f))
                        generate-ssxi: #t
                        parallel: #f
                        gsc-options: gsc-gx-macros]))

(def (compile-group group . options)
  (for-each (lambda (x) (apply compile1 x options)) group))

(displayln "building gerbil in " gerbil-libdir)
;; initialize optimizer and preload builtin.ssxi so that we have visibility
(unless (getenv "GERBIL_BUILD_NOOPT" #f)
  (gxc#optimizer-info-init!)
  (gx#import-module "gerbil/builtin.ssxi.ss" #t)
  (gx#import-module "gerbil/builtin-inline-rules.ssxi.ss" #t))
;; expand and emit core, runtime, expander, compiler, and base .ssi/.ssxi/.scm/static
;; native .scm -> .o1 compilation runs after build-bach via stage1 bin/gxi (build1-native.scm)
(for-each (lambda (group) (compile-group (cdr group)))
          stage1-module-groups)
