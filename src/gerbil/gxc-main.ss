;;; -*- Gerbil -*-
;;; © vyzo
;;; gxc main function; included by main.ss

(def (gxc-print-usage!)
  (displayln "gxc [options...] <file> ...")
  (displayln "Options: ")
  (displayln " -v,--version                display version information")
  (displayln " -h,--help                   display this help message and exit")
  (displayln " -d <dir>                    set compiler output directory; defaults to $GERBIL_PATH/lib,")
  (displayln "                             or $GERBIL_PATH/lib/js for target js")
  (displayln " -exe                        compile an executable")
  (displayln " -deps                       write the dependency graph of the supplied modules")
  (displayln " -compile-source             emit one module and write its outputs and deferred native jobs")
  (displayln " -target                     the compilation output target: C or js; defaults to C")
  (displayln " -l,--lang <lang>            set prelude language")
  (displayln " -o <file>                   set executable or build result output file")
  (displayln " -O0                         verify types and emit unoptimized Gerbil code")
  (displayln " -O1,-O                      verify and optimize Gerbil code (default)")
  (displayln " -no-fast-call                call other modules' procedures through their checked entries")
  (displayln " -full-program-optimization  perform full program optimization")
  (displayln " -static                     link the executable's external library dependencies statically")
  (displayln " -s                          keep intermediate .scm files")
  (displayln " -S                          don't invoke gsc")
  (displayln " -portable                   use portable fixnum bounds and leave host placement to Gambit")
  (displayln " -portable-fixnums           use fixnum bounds common to 32- and 64-bit builds")
  (displayln " -fixpoint-budget <n>        refinement rounds before widening (default 32)")
  (displayln " -inference-budget <n>       fact comparisons per search (default 16384)")
  (displayln " -W<group>, -Wno-<group>     enable or disable a compiler warning group")
  (displayln " -Werror                     treat compiler warnings as errors")
  (displayln " -V                          be verbose during compilation")
  (displayln " -g                          compile with debug symbols; c code is compiled with -g")
  (displayln " -include-gambit-sharp       include _gambit# with necessary cond expand features")
  (displayln " -prelude <sexpr>            add [-prelude <sexpr>] to gsc options")
  (displayln " -cc-options <string>        add [-cc-options <string>] to gsc options")
  (displayln " -ld-options <string>        add [-ld-options <string>] to gsc options")
  (displayln " -gsc-flag   <opt>           add [<opt>] to gsc options")
  (displayln " -gsc-option <opt> <string>  add [<opt> <string>] to gsc options")
  (force-output))

(def (gxc-parse-args args)
  (def outdir #f)
  (def invoke-gsc #t)
  (def target 'C)
  (def keep-scm #f)
  (def portable #f)
  (def portable-fixnums #f)
  (def verbose #f)
  (def warnings-as-errors #f)
  (def warning-groups [])
  (def budgets [])
  (def optimize #t)
  (def no-fast-call #f)
  (def full-program-optimization #f)
  (def debug #f)
  (def gsc-options #f)
  (def compile-exe #f)
  (def dependencies #f)
  (def compile-source #f)
  (def outfile #f)
  (def lang 'gerbil/base)

  (def (add-gsc-option! opt)
    (set! gsc-options
      (if gsc-options
        (append gsc-options opt)
        opt)))

  (def (make-opts)
    [dependencies: dependencies
     compile-source: compile-source
     invoke-gsc: invoke-gsc
     keep-scm: keep-scm
     portable: portable
     portable-fixnums: portable-fixnums
     target: target
     budgets ...
     warning-groups: warning-groups
     warnings-as-errors: warnings-as-errors
     verbose: verbose
     optimize: optimize
     (if no-fast-call [fast-call: #f] []) ...
     full-program-optimization: full-program-optimization
     debug: debug
     static: #t
     gsc-options: gsc-options
     output-dir: (or outdir (user-libdir target))
     output-file: outfile])

  (let lp ((rest args))
    (match rest
      ([arg . rest]
       (case arg
         (("-v" "--version")
          (displayln (gerbil-system-version-string))
          (force-output)
          (exit 0))
         (("-h" "--help")
          (gxc-print-usage!)
          (exit 0))
         (("-d")
          (match rest
            ([dir . rest]
             (set! outdir dir)
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
         (("-S")
          (set! invoke-gsc #f)
          (lp rest))
         (("-portable")
          (set! portable #t)
          (lp rest))
         (("-portable-fixnums")
          (set! portable-fixnums #t)
          (lp rest))
         (("-s")
          (set! keep-scm #t)
          (lp rest))
         (("-static")
          (when (member "--enable-shared" (string-split (configure-command-string) #\'))
            (error "system is configured with --enable-shared and cannot build static executables"))
          (add-gsc-option! '("-cc-options" "-Bstatic"))
          (add-gsc-option! '("-ld-options" "-static"))
          (lp rest))
         (("-g")
          (set! keep-scm #t)
          (set! debug #t)
          (lp rest))
         (("-fixpoint-budget" "-inference-budget")
          (match rest
            ([value . rest]
             (let (n (string->number value))
               (unless (and (fixnum? n) (positive? n))
                 (error "Expected a positive compiler budget" arg value))
               (set! budgets [(if (equal? arg "-fixpoint-budget") fixpoint-budget: inference-budget:)
                              n budgets ...])
               (lp rest)))
            (else (error "Missing compiler budget" arg))))
         (("-Werror")
          (set! warnings-as-errors #t)
          (lp rest))
         (("-V")
          (set! verbose #t)
          (lp rest))
         (("-no-fast-call")
          (set! no-fast-call #t)
          (lp rest))
         (("-O0")
          (set! optimize #f)
          (lp rest))
         (("-O1" "-O")
          (set! optimize #t)
          (lp rest))
         (("-full-program-optimization")
          (set! full-program-optimization #t)
          (lp rest))
         (("-exe")
          (set! compile-exe #t)
          (lp rest))
         (("-deps")
          (set! dependencies #t)
          (lp rest))
         (("-compile-source")
          (set! compile-source #t)
          (lp rest))
         (("-o")
          (match rest
            ([file . rest]
             (set! outfile file)
             (lp rest))))
         (("-include-gambit-sharp")
          (add-gsc-option!
           (let* ((gambit-sharp
                   (path-expand "lib/_gambit#.scm"
                                (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
                  (include-gambit-sharp
                   (string-append "(include " (object->string gambit-sharp) ")")))
             (cond
              ((gerbil-runtime-smp?)
               `("-e" "(define-cond-expand-feature|enable-smp|)"
                 "-e" ,include-gambit-sharp))
              (else
               `("-e" ,include-gambit-sharp)))))
          (lp rest))
         (("-target")
          (match rest
            ([opt . rest]
	     (set! target (string->symbol opt))
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
	     (("-prelude")
          (match rest
            ([opt . rest]
             (add-gsc-option! ["-prelude" opt])
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
         (("-cc-options")
          (match rest
            ([opt . rest]
             (add-gsc-option! ["-cc-options" opt])
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
         (("-ld-options")
          (match rest
            ([opt . rest]
             (add-gsc-option! ["-ld-options" opt])
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
         (("-gsc-flag")
          (match rest
            ([opt . rest]
             (add-gsc-option! [opt])
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
         (("-gsc-option")
          (match rest
            ([opt arg . rest]
             (add-gsc-option! [opt arg])
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
         (("-l" "--lang")
          (match rest
            ([lang-opt . rest]
             (set! lang (if (string-prefix? ":" lang-opt)
                            (string->symbol lang-opt)
                            lang-opt))
             (lp rest))
            (else
             (gxc-print-usage!)
             (exit 1))))
         (else
          (cond
           ((string-prefix? "-W" arg)
            (set! warning-groups (cons arg warning-groups))
            (lp rest))
           ((and (not (string-empty? arg)) (eq? (string-ref arg 0) #\-))
            (error "Unexpected option" arg))
           (else (values compile-exe lang (make-opts) (cons arg rest)))))))
      (else
       (values compile-exe lang (make-opts) rest)))))

(def (gxc-compile-exe file opts)
  (compile-module file [invoke-gsc: #f opts ...])
  (compile-exe file opts))

(def (gxc-compile-file file opts)
  (compile-module file opts))

(def (gxc-write-dependencies files opts)
  (when (null? files)
    (error "-deps requires at least one module"))
  ;; Only the disposable worker can leave promises in the module registry.
  ;; A caller of the compiler API may compile the same modules after discovery.
  (parameterize ((current-expander-postpone-bodies? #t))
    (gxc-write-build-result (lambda () (compile-dependency-graph files opts)) opts)))

(def (gxc-write-source files opts)
  (match files
    ([file]
     (gxc-write-build-result (lambda () (compile-module-source file opts)) opts))
    (else
     (error "-compile-source requires exactly one module" files))))

;; Build workers return data on stdout or in -o; expansion diagnostics go to stderr.
(def (gxc-write-build-result compile opts)
  (let (result
        (parameterize ((current-output-port (current-error-port)))
          (compile)))
    (def (write-result port)
      (write result port)
      (newline port)
      (force-output port))
    (cond
     ((pgetq output-file: opts)
      => (lambda (path) (call-with-output-file path write-result)))
     (else (write-result (current-output-port))))))

(def (gxc-main . args)
  (let ((values compile-exe? lang opts files)
        (gxc-parse-args args))
    (when (and compile-exe? (pgetq dependencies: opts))
      (error "-deps and -exe cannot be combined"))
    (when (and (pgetq compile-source: opts)
               (or compile-exe? (pgetq dependencies: opts)))
      (error "-compile-source cannot be combined with -deps or -exe"))
    ;; the language can be a module of the library, and its macros choose code for the target
    (call-with-compilation-target opts (cut set-lang! lang))
    (cond
     ((pgetq dependencies: opts)
      (gxc-write-dependencies files opts))
     ((pgetq compile-source: opts)
      (gxc-write-source files opts))
     (compile-exe?
      (let lp ((rest files))
        (match rest
          ([last]
           (gxc-compile-exe last opts))
          ([file . rest]
           (gxc-compile-file file opts)
           (lp rest))
          (else
           (gxc-print-usage!)
           (exit 1)))))
     (else
      (for-each (cut gxc-compile-file <> opts) files)))))
