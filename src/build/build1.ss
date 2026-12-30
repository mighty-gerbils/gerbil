;; -*- Gerbil -*-
(import :gerbil/compiler)

(def gerbil-modules-runtime
  '("gerbil/runtime/gambit.ss"
    "gerbil/runtime/util.ss"
    "gerbil/runtime/table.ss"
    "gerbil/runtime/control.ss"
    "gerbil/runtime/system.ss"
    "gerbil/runtime/c3.ss"
    "gerbil/runtime/mop.ss"
    "gerbil/runtime/mop-system-classes.ss"
    "gerbil/runtime/error.ss"
    "gerbil/runtime/interface.ss"
    "gerbil/runtime/hash.ss"
    "gerbil/runtime/thread.ss"
    "gerbil/runtime/readtable.ss"
    "gerbil/runtime/repl.ss"
    "gerbil/runtime/loader.ss"
    "gerbil/runtime/init.ss"
    "gerbil/runtime.ss"))

(def gerbil-modules-expander
  '("gerbil/expander/ast.ss"
    "gerbil/expander/common.ss"
    "gerbil/expander/stx.ss"
    "gerbil/expander/index.ss"
    "gerbil/expander/core.ss"
    "gerbil/expander/top.ss"
    "gerbil/expander/module.ss"
    "gerbil/expander/compile.ss"
    "gerbil/expander/root.ss"
    "gerbil/expander/stxcase.ss"
    "gerbil/expander/bootstrap.ss"
    "gerbil/expander/init.ss"
    "gerbil/expander.ss"))

(def gerbil-modules-compiler
  '("gerbil/compiler/base.ss"
    "gerbil/compiler/method.ss"
    "gerbil/compiler/contract.ss"
    "gerbil/compiler/compile.ss"
    "gerbil/compiler/inference.ss"
    "gerbil/compiler/optimize-base.ss"
    "gerbil/compiler/optimize-xform.ss"
    "gerbil/compiler/optimize-flow.ss"
    "gerbil/compiler/optimize-lift.ss"
    "gerbil/compiler/optimize-top.ss"
    "gerbil/compiler/optimize-spec.ss"
    "gerbil/compiler/optimize-ann.ss"
    "gerbil/compiler/optimize-loop.ss"
    "gerbil/compiler/optimize-predicates.ss"
    "gerbil/compiler/optimize-proof.ss"
    "gerbil/compiler/optimize-inference.ss"
    "gerbil/compiler/optimize-arithmetic.ss"
    "gerbil/compiler/optimize-call.ss"
    "gerbil/compiler/optimize.ss"
    "gerbil/compiler/js.ss"
    "gerbil/compiler/driver.ss"
    "gerbil/compiler/ssxi.ss"
    "gerbil/compiler.ss"
    "gerbil/interpreter.ss"))

(def gerbil-modules-core
  '("gerbil/core/runtime.ss"
    "gerbil/core/expander.ss"
    "gerbil/core/sugar.ss"
    "gerbil/core/mop.ss"
    "gerbil/core/macro-object.ss"
    "gerbil/core/match.ss"
    "gerbil/core/more-sugar.ss"
    "gerbil/core/more-syntax-sugar.ss"
    "gerbil/core/module-sugar.ss"
    "gerbil/core/contract.ss"
    "gerbil/core.ss"))

(def gerbil-modules-base
  '("gerbil/base.ss"))

(def gerbil-libdir
  (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX")))

(def (compile1 modf)
  (displayln "... compile " modf)
  (compile-module modf [output-dir: gerbil-libdir
                        debug: #f
                        optimize: (not (getenv "GERBIL_BUILD_NOOPT" #f))
                        gsc-options: ["-e" "(include \"~~lib/_gambit#.scm\")"]]))

;; The compiler submits each native job after closing its generated Scheme file.
;; Serial expansion retains one core, then joins the native workers to drain the queue.
(def (with-native-build-workers cores compile-sources)
  (def mutex (make-mutex))
  (def ready (make-condition-variable))
  (def backlog [])
  (def closed? #f)
  (def reraise #f)

  (def (submit! job)
    (match job
      (['gsc 1 path directory _ _]
       (let (entry (cons (file-size (path-expand path directory)) job))
         (with-lock mutex
           (lambda ()
             (when reraise
               (reraise))
             (set! backlog
               (list-sort! (lambda (a b) (> (car a) (car b)))
                           (cons entry backlog)))
             (condition-variable-signal! ready)))))))

  (def (next-job)
    (let loop ()
      (mutex-lock! mutex)
      (cond
       ((pair? backlog)
        (let (job (cdar backlog))
          (set! backlog (cdr backlog))
          (mutex-unlock! mutex)
          job))
       (closed?
        (mutex-unlock! mutex)
        #f)
       (else
        (mutex-unlock! mutex ready)
        (loop)))))

  ;; Drop queued work on the first failure. Jobs already inside gsc finish
  ;; before the build reports that exception to its caller.
  (def (fail! exn)
    (with-lock mutex
      (lambda ()
        (unless reraise
          (set! reraise (lambda () (raise exn))))
        (set! backlog [])
        (set! closed? #t)
        (condition-variable-broadcast! ready))))

  (def (work)
    (with-catch fail!
      (lambda ()
        (let loop ()
          (let (job (next-job))
            (when job
              (execute-native-compile-job! job)
              (loop)))))))

  (unless (and (fixnum? cores) (positive? cores))
    (error "GERBIL_BUILD_CORES must be a positive integer" cores))
  (let (workers [])
    (with-catch fail!
      (lambda ()
        (for-each
          (lambda (_)
            (set! workers (cons (spawn work) workers)))
          (iota (1- cores)))
        (parameterize ((gxc#current-compile-native-job-collector submit!))
          (compile-sources))))
    (with-lock mutex
      (lambda ()
        (set! closed? #t)
        (condition-variable-broadcast! ready)))
    (work)
    (for-each thread-join! workers)
    (when reraise
      (reraise))))

(displayln "building gerbil in " gerbil-libdir)
(unless (getenv "GERBIL_BUILD_NOOPT" #f)
  (gxc#optimizer-info-init!)
  (gxc#read-ssxi! (path-expand "gerbil/builtin.ssxi" gerbil-libdir) 'gerbil/builtin)
  (hash-put! (gxc#optimizer-info-ssxi (gxc#current-compile-optimizer-info)) 'gerbil/builtin #t))
(with-native-build-workers (string->number (getenv "GERBIL_BUILD_CORES" "1"))
  (lambda ()
    (for-each (cut for-each compile1 <>)
              [gerbil-modules-core gerbil-modules-runtime gerbil-modules-expander
               gerbil-modules-compiler gerbil-modules-base])))
