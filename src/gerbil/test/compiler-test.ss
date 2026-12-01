;;; -*- Gerbil -*-
;;; © vyzo
;;; compiler regression tests
(import :std/test
        :std/source
        :std/io/tempfile
        :std/sync/barrier
        :gerbil/compiler
        :gerbil/expander
        :gerbil/runtime/syntax
        :gerbil/runtime/init
        :gerbil/runtime/loader
        (phi: -1 (only-in :gerbil/core/contract make-dispatch-rule)))
(export compiler-specializer-test
        compiler-safety-test
        compiler-typed-test
        compiler-syntax-test
        compiler-builtins-test
        compiler-smp-executor-test)

(def (must-compile-and-execute path (dependencies []) (inspect-source #f))
  (let ((output-dir (make-temporary-file-name "compiler.out"))
        (current-load-path (load-path)))
    (add-load-path! output-dir)
    (unwind-protect
      ;; Fixture exports must not leak into another test's expander context.
      (parameterize ((current-expander-context (make-top-context)))
        (for-each
          (lambda (dependency)
            (compile-module (path-expand dependency (this-source-directory))
              [output-dir: output-dir invoke-gsc: #t optimize: #t generate-ssxi: #t]))
          dependencies)
        (check (compile-module (path-expand path (this-source-directory))
                 [output-dir: output-dir invoke-gsc: (not inspect-source)
                  optimize: #t generate-ssxi: #t])
               ? true)
        (when inspect-source
          ;; Inspect the -S output, then native-compile those exact Scheme files.
          (inspect-source output-dir)
          (let (module-dir (path-expand "test" output-dir))
            (for-each
              (lambda (file)
                (when (equal? (path-extension file) ".scm")
                  (gxc#gsc-compile-file (path-expand file module-dir) #f)))
              (directory-files module-dir))))
        (let* ((modid (string->symbol
                       (string-append ":test/"
                         (path-strip-extension (path-strip-directory path)))))
               (mod (import-module modid))
               (main-binding
                (parameterize ((current-expander-context mod))
                  (resolve-identifier 'main))))
          (eval `(import ,modid))
          (when main-binding
            ((eval (binding-id main-binding))))))
      (set-load-path! current-load-path)
      (when (file-exists? output-dir)
        (delete-file-or-directory output-dir #t)))))

(def (must-not-compile path)
  (let (output-dir (make-temporary-file-name "compiler.out"))
    (check-exception (compile-module (path-expand path (this-source-directory))
                                     [output-dir:
                                      output-dir
                                      invoke-gsc: #t
                                      optimize: #t
                                      generate-ssxi: #t])
                     syntax-error?)
    (delete-file-or-directory output-dir #t)))

;; Walk generated reader datums, excluding quoted contracts and locations.
(def (forms op tree)
  (cond
   ((not (pair? tree)) [])
   ((eq? (car tree) 'quote) [])
   (else
    (append (if (eq? (car tree) op) (list tree) [])
            (forms op (car tree)) (forms op (cdr tree))))))

(def (compiled-body definitions binding)
  (let (matches (filter (lambda (form) (eq? (cadr form) binding)) definitions))
    (check (length matches) => 1)
    (let (expr (caddar matches))
      (check (car expr) => 'lambda)
      expr)))

(def compiler-specializer-test
  (test-suite "compiler specializer tests"
    (test-case "specializer methods"
      (must-compile-and-execute "compiler-test-support/specializer-methods.ss"))
    (test-case "issue #1144"
      (must-compile-and-execute "compiler-test-support/issue-1144.ss"))))

(def compiler-safety-test
  (test-suite "compiler type safety tests"
    (test-case "call non procedure (1)"
      (must-not-compile "compiler-test-support/non-procedure-1.ss"))
    (test-case "call non procedure (2)"
      (must-not-compile "compiler-test-support/non-procedure-2.ss"))
    (test-case "call non procedure (3)"
      (must-not-compile "compiler-test-support/non-procedure-3.ss"))
    (test-case "call non procedure (4)"
      (must-not-compile "compiler-test-support/non-procedure-4.ss"))
    (test-case "bad return type"
      (must-not-compile "compiler-test-support/bad-return-type.ss"))
    (test-case "bad Maybe return type"
      (must-not-compile "compiler-test-support/maybe-bad-return.ss"))
    (test-case "bad typed Maybe return type"
      (must-not-compile "compiler-test-support/maybe-bad-typed-return.ss"))
    (test-case "bad Maybe void return type"
      (must-not-compile "compiler-test-support/maybe-bad-void-return.ss"))
    (test-case "nullable body cannot prove ordinary return type"
      (must-not-compile "compiler-test-support/maybe-raw-return.ss"))))

(def compiler-typed-test
  (test-suite "compiler type inference tests"
    (test-case "disjointness requires proof, including system types"
      (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info)))
        (gxc#optimizer-info-init!)
        (gxc#optimizer-load-builtin-ssxi (current-expander-context))
        (def (type name) (gxc#optimizer-resolve-class 'test name))
        (check (gxc#!type-disjoint? (type 'fixnum::t) (type 'string::t)) => #t)
        (check (gxc#!type-disjoint? (type 'fixnum::t) (type 'number::t)) => #f)
        ;; Neither is a subtype of the other, but fixnums inhabit both.
        (check (gxc#!type-disjoint? (type 'number::t) (type 'immediate::t)) => #f)
        (check (gxc#!type-disjoint? (type 'false::t) (type 'boolean::t)) => #f)
        (check (gxc#!type-disjoint? (gxc#nullable-type (type 'fixnum::t))
                                  (gxc#nullable-type (type 'string::t)))
               => #f)))
    (test-case "overlapping mixins across compiled modules"
      (must-compile-and-execute "compiler-test-support/mixin-client.ss"
        ["compiler-test-support/mixin-provider.ss"]
        (lambda (output-dir)
          (def definitions
            (forms 'define
              (call-with-input-file (path-expand "test/mixin-provider~0.scm" output-dir)
                (lambda (port) (read-all port)))))
          ;; Proven disjointness still folds; do not fix overlap by disabling all
          ;; negative folding. Runtime cases check retained side effects as well.
          (for-each
           (lambda (name)
             (def body
               (compiled-body definitions
                 (string->symbol (string-append "test/mixin-provider#__" name))))
             (check (forms 'class-instance? body) => [])
             (check (forms '##structure-instance-of? body) => [])
             (check (forms '##structure-direct-instance-of? body) => []))
           '("final-disjoint" "struct-disjoint" "struct-mixins-disjoint")))))
    (test-case "optimizer type snapshots retain nullable bases"
      (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info))
                     (gxc#current-compile-local-type (make-hash-table-eq)))
        (gxc#optimizer-info-init!)
        (gxc#optimizer-load-builtin-ssxi (current-expander-context))
        (def base-a (gxc#optimizer-resolve-class 'test 'fixnum::t))
        (def base-b (gxc#optimizer-resolve-class 'test 'string::t))
        (gxc#optimizer-declare-type! 'global (gxc#nullable-type base-a))
        (gxc#optimizer-declare-type! 'local (gxc#nullable-type base-a) #t)
        (let (before (gxc#optimizer-current-types))
          (check (assq 'global before) => '(global nullable fixnum::t))
          (check (assq 'local before) => '(local nullable fixnum::t))
          (gxc#optimizer-declare-type! 'local (gxc#nullable-type base-b) #t)
          (let (after (gxc#optimizer-current-types))
            (check (assq 'global after) => '(global nullable fixnum::t))
            (check (assq 'local after) => '(local nullable string::t))
            (check (equal? before after) => #f)))))
    (test-case "Maybe contracts across modules"
      (must-compile-and-execute "compiler-test-support/maybe-client.ss"
        ["compiler-test-support/maybe-provider.ss"]
        (lambda (output-dir)
          (def source
            (call-with-input-file (path-expand "test/maybe-client~0.scm" output-dir)
              (lambda (port) (read-all port))))
          (def definitions (forms 'define source))
          (def main (compiled-body definitions 'test/maybe-client#main))
          (for-each
            (lambda (spec)
              (let* ((name (car spec))
                     (binding (string->symbol (string-append "test/maybe-client#" name)))
                     (unchecked (string->symbol (string-append "test/maybe-client#__" name)))
                     (body (compiled-body definitions unchecked)))
                (check (or (pair? (forms binding main)) (pair? (forms unchecked main))) => #t)
                (check (length (forms unchecked (compiled-body definitions binding))) => 1)
                (check (length (forms 'class-instance? body)) => (cadr spec))
                (check (length (forms 'cast body)) => (caddr spec))
                (check (length (forms 'raise-contract-violation-error body)) => (cadddr spec))
                (check (length (forms '##structure-direct-instance-of? body))
                       => (if (equal? name "view-predicate-guard") 1 0))
                (when (member name '("class-guard" "view-guard"
                                     "class-predicate-guard" "view-predicate-guard"))
                  (check (map cadr (forms 'list body)) => '((quote #t)))
                  (check (length (forms 'if body)) => 1)
                  (check (cadddr (car (forms 'if body))) => '(quote #f)))))
            '(("class-guard" 0 0 0) ("view-guard" 0 0 0)
              ("class-predicate-guard" 1 0 0) ("view-predicate-guard" 0 0 0)
              ("class-open" 1 0 1) ("view-open" 0 1 0)))
          (let (declarations
                (forms 'declare-type
                  (call-with-input-file (path-expand "test/maybe-provider.ssxi.ss" output-dir)
                    (lambda (port) (read-all port)))))
            (for-each
              (lambda (spec)
                (let (decl (find (lambda (decl) (eq? (cadr decl) (car spec))) declarations))
                  (check decl ? pair?)
                  (let (signature (cadr (member signature: (caddr decl))))
                    (check (cadr (member return: signature)) => (cadr spec)))))
              '((test/maybe-provider#item-result (nullable test/maybe-provider#Item::t))
                (test/maybe-provider#view-result (nullable test/maybe-provider#View::t))
                (test/maybe-provider#typed-item-result (nullable test/maybe-provider#Item::t))
                (test/maybe-provider#integer-result (nullable fixnum::t))
                (test/maybe-provider#void-result (nullable void::t))
                (test/maybe-provider#any-result (nullable t::t)))))))
      (for-each
        (lambda (spec)
          (check (gxc#!signature-return
                  (gxc#!procedure-signature
                   (gxc#optimizer-resolve-type (car spec))))
                 => (cadr spec)))
        '((test/maybe-provider#item-result (nullable test/maybe-provider#Item::t))
          (test/maybe-provider#view-result (nullable test/maybe-provider#View::t))
          (test/maybe-provider#integer-result (nullable fixnum::t))
          (test/maybe-provider#void-result (nullable void::t))
          (test/maybe-provider#any-result (nullable t::t)))))
    (test-case "nullable predicate and cast folding in generated Scheme"
      (must-compile-and-execute "compiler-test-support/nullable-fold.ss" []
        (lambda (output-dir)
          ;; compile-runtime-code writes section 0 here, not the loader or SSXI.
          (def source
            (call-with-input-file
              (path-expand "test/nullable-fold~0.scm" output-dir)
              (lambda (port) (read-all port))))
          (def definitions (forms 'define source))
          (def (binding name)
            (string->symbol (string-append "test/nullable-fold#" name)))
          (def (body name)
            (compiled-body definitions (binding name)))
          (def main (body "main"))
          (for-each
            (lambda (spec)
              (let* ((name (car spec))
                     (checked (body name))
                     (unchecked (body (string-append "__" name))))
                ;; The exported entry point delegates to the body being inspected.
                (check (length (forms (binding (string-append "__" name)) checked)) => 1)
                ;; main consumes every entry point (some as first-class procedures).
                (check (> (length (forms (binding name) main)) 0) => #t)
                (check (length (forms 'class-instance? unchecked)) => (cadr spec))
                (check (length (forms '##structure-direct-instance-of? unchecked)) => (caddr spec))
                (check (length (forms 'cast unchecked)) => (cadddr spec))
                (check (length (forms 'raise-contract-violation-error unchecked))
                       => (list-ref spec 4))
                (for-each
                  (lambda (op) (check (forms (binding op) unchecked) => []))
                  '("Item?" "View?" "make-View"))
                ;; Positive evidence of folding, not just absent operations/dead code.
                (check (map cadr (forms 'list unchecked)) => (list-ref spec 5))
                (check (length (forms 'if unchecked)) => (list-ref spec 6))
                (when (and (pair? (list-ref spec 5)) (= (list-ref spec 6) 1))
                  (let (branch (car (forms 'if unchecked)))
                    (check (map cadr (forms 'list (caddr branch))) => '((quote #t)))
                    (check (cadddr branch) => '(quote #f))))))
            '(("class-known" 0 0 0 0 ((quote #t)) 0)
              ("class-truth" 0 0 0 0 ((quote #t)) 1)
              ("class-predicate" 1 0 0 0 ((quote #t)) 1)
              ("class-open-predicate" 1 0 0 0 () 0)
              ("class-open-cast" 1 0 0 1 () 1)
              ("view-known" 0 0 0 0 ((quote #t)) 0)
              ("view-truth" 0 0 0 0 ((quote #t)) 1)
              ("view-predicate" 0 1 0 0 ((quote #t)) 1)
              ("view-open-predicate" 0 1 0 0 () 0)
              ("view-open-cast" 0 0 1 0 () 0)
              ("view-convert" 0 0 1 0 () 0))))))
    (test-case "nullable interface contracts"
      (must-compile-and-execute "compiler-test-support/nullable-interface.ss"))
    (test-case "nullable intermediate dotted receivers"
      (must-compile-and-execute "compiler-test-support/nullable-dotted.ss"))
    (test-case "nullable contracts across modules"
      (must-compile-and-execute "compiler-test-support/nullable-client.ss"
        ["compiler-test-support/nullable-provider.ss"])
      (check (gxc#!signature-return
              (gxc#!procedure-signature
               (gxc#optimizer-resolve-type 'test/nullable-provider#nullable-result)))
             => '(nullable test/nullable-provider#NullableAPI::t)))
    (test-case "top level classes after use in procedure"
      (must-compile-and-execute "compiler-test-support/class-after-use.ss"))
    (test-case "mutable bindings infer the greatest common type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type.ss"))
    (test-case "mutable bindings with sticky type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type-2.ss"))
    (test-case "mutable bindings with fixpoint sticky type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type-3.ss"))))

(def compiler-syntax-test
  (test-suite "compiler syntactic features"
    (test-case "deep dots"
      (must-compile-and-execute "compiler-test-support/deep-dots.ss"))
    (test-case "interface mixins"
      (must-compile-and-execute "compiler-test-support/interface-mixin.ss"))
    (test-case "compact syntax-quote and mark vector tables"
      (must-compile-and-execute "compiler-test-support/syntax-quote-table.ss"
        []
        (lambda (output-dir)
          (let* ((phi1 (path-expand "test/syntax-quote-table~1.scm" output-dir))
                 (code (call-with-input-file phi1 read-all))
                 (stxq-calls (filter (lambda (f)
                                       (and (pair? (cdr f))
                                            (eq? (cadr f) 'gx#syntax-quote::t)))
                                     (forms '##structure code)))
                 (mark-calls (forms 'gx#core-deserialize-mark code))
                 (vec-refs (forms '##vector-ref code)))
            ;; All syntax-quote and mark lifts collapse into at most two compact
            ;; table initializers instead of O(N) top-level definitions.
            (check (<= (length stxq-calls) 2) => #t)
            (check (<= (length mark-calls) 1) => #t)
            (check (> (length vec-refs) 10) => #t)))))
    (test-case "compact constant syntax templates and shared defdispatch-rule"
      (must-compile-and-execute "compiler-test-support/dispatch-template-adversarial.ss"
        []
        (lambda (output-dir)
          (let* ((test-dir (path-expand "test" output-dir))
                 (phi-files
                  (filter (lambda (name)
                            (and (string-prefix? "dispatch-template-adversarial~" name)
                                 (string-suffix? ".scm" name)
                                 (not (string=? name "dispatch-template-adversarial~0.scm"))))
                          (directory-files test-dir)))
                 (code (apply append
                              (map (lambda (name)
                                     (call-with-input-file (path-expand name test-dir) read-all))
                                   phi-files)))
                 (tmpl-calls (forms 'gx#core-build-syntax-template code))
                 (sub-has?
                  (lambda (s needle)
                    (let ((slen (string-length s))
                          (nlen (string-length needle)))
                      (let lp ((i 0))
                        (and (fx<= (fx+ i nlen) slen)
                             (or (string=? (substring s i (fx+ i nlen)) needle)
                                 (lp (fx1+ i))))))))
                 (dispatch-calls
                  (let loop ((x code) (acc 0))
                    (cond
                     ((pair? x)
                      (loop (cdr x)
                            (if (and (symbol? (car x))
                                     (sub-has? (symbol->string (car x))
                                               "make-dispatch-rule"))
                              (fx1+ acc)
                              (loop (car x) acc))))
                     (else acc))))
                 (splice-checks (forms 'gx#syntax-check-splice-targets code)))
            ;; Constant templates compile to gx#core-build-syntax-template calls.
            (check (> (length tmpl-calls) 0) => #t)
            ;; Typed functions and struct definitions share make-dispatch-rule
            ;; instead of emitting per-definition syntax-case / foldr dispatchers.
            (check (>= dispatch-calls 4) => #t)
            (check (length splice-checks) => 0))))
      ;; Improper dotted calls to defdispatch-rule typed functions must fail compilation.
      (must-not-compile "compiler-test-support/dispatch-improper-bad.ss")
      ;; Concurrent cold-cache expansion of a shared make-dispatch-rule closure
      ;; must publish an immutable spec cleanly across threads and reject bad shapes.
      (let* ((rule (make-dispatch-rule
                    (lambda () (##vector 'with-dispatch-arguments 'lift-proc '(x) '((+ x 1))))))
             (threads
              (map (lambda (i)
                     (spawn (lambda ()
                              (if (even? i)
                                (syntax->datum (rule (list 'fn i)))
                                (syntax->datum (rule 'fn))))))
                   '(0 1 2 3 4 5 6 7)))
             (results (map thread-join! threads)))
        (check results
               => '((with-dispatch-arguments ((x) (0)) (+ x 1))
                    lift-proc
                    (with-dispatch-arguments ((x) (2)) (+ x 1))
                    lift-proc
                    (with-dispatch-arguments ((x) (4)) (+ x 1))
                    lift-proc
                    (with-dispatch-arguments ((x) (6)) (+ x 1))
                    lift-proc))
        (check-exception (rule '(fn 1 . 2)) syntax-error?)
        (check-exception (rule 42) syntax-error?)))
    (test-case "gsc-compile-object direct C equivalence, fallback, and env isolation"
      (let* ((tmp (make-temporary-file-name "gsc-obj-test"))
             (gsc (or (getenv "GERBIL_GSC" #f) (path-expand "~~bin/gsc")))
             (base-env (map (lambda (e) (string-append (car e) "=" (cdr e)))
                            (filter (lambda (e) (not (string=? (car e) "CORCXXFLAGS_GAMBUILD")))
                                    (get-environment-variables))))
             (compile-c
              (lambda (name forms)
                (let ((scm (path-expand (string-append name ".scm") tmp))
                      (c   (path-expand (string-append name ".c") tmp)))
                  (call-with-output-file scm
                    (lambda (p) (for-each (lambda (f) (write f p) (newline p)) forms)))
                  (let* ((proc (open-process [path: gsc arguments: ["-c" "-o" c scm]
                                                    stdout-redirection: #f stderr-redirection: #f]))
                         (st (process-status proc)))
                    (close-port proc)
                    (check st => 0))
                  c))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Plain meta-info cc-options extracted on direct C fast path.
            (let ((c-plain (compile-c "meta-plain"
                             '((##meta-info cc-options "-DGERBIL_META_PLAIN=1")
                               (c-declare "#ifndef GERBIL_META_PLAIN\n#error missing meta plain\n#endif")
                               (define x 1)))))
              (gsc-compile-object gsc c-plain ["-cc-options" "-fPIC"])
              (check (file-exists? (path-expand "meta-plain.o" tmp)) => #t))
            ;; 2. Conditional meta-info cc-options falls back transparently to gsc -obj.
            (let ((c-cond (compile-c "meta-cond"
                            '((##meta-info cc-options (when unix "-DGERBIL_META_COND=1"))
                              (c-declare "#ifndef GERBIL_META_COND\n#error missing meta cond\n#endif")
                              (define x 2)))))
              (gsc-compile-object gsc c-cond ["-cc-options" "-fPIC"])
              (check (file-exists? (path-expand "meta-cond.o" tmp)) => #t))
            ;; 3. Shell-quoted caller -cc-options falls back transparently to gsc -obj.
            (let ((c-quoted (compile-c "caller-quoted"
                              '((c-declare "#ifndef GERBIL_QUOTED_OK\n#error missing quoted\n#endif")
                                (define x 3)))))
              (gsc-compile-object gsc c-quoted ["-cc-options" "-DGERBIL_QUOTED_OK='1'"])
              (check (file-exists? (path-expand "caller-quoted.o" tmp)) => #t))
            ;; 4. Concurrent multi-thread compile with alternating CORCXXFLAGS_GAMBUILD
            ;;    must keep cached configs strictly isolated per environment.
            (let* ((c-a1 (compile-c "env-a1" '((c-declare "#if !defined(GERBIL_ENV_A) || defined(GERBIL_ENV_B)\n#error env A leaked\n#endif") (define a1 1))))
                   (c-b1 (compile-c "env-b1" '((c-declare "#if !defined(GERBIL_ENV_B) || defined(GERBIL_ENV_A)\n#error env B leaked\n#endif") (define b1 2))))
                   (c-a2 (compile-c "env-a2" '((c-declare "#if !defined(GERBIL_ENV_A) || defined(GERBIL_ENV_B)\n#error env A2 leaked\n#endif") (define a2 3))))
                   (c-b2 (compile-c "env-b2" '((c-declare "#if !defined(GERBIL_ENV_B) || defined(GERBIL_ENV_A)\n#error env B2 leaked\n#endif") (define b2 4))))
                   (env-a (cons "CORCXXFLAGS_GAMBUILD=-DGERBIL_ENV_A=1" base-env))
                   (env-b (cons "CORCXXFLAGS_GAMBUILD=-DGERBIL_ENV_B=1" base-env))
                   (threads
                    (map (lambda (pair)
                           (spawn (lambda ()
                                    (gsc-compile-object gsc (car pair) [] (cdr pair)))))
                         (list (cons c-a1 env-a) (cons c-b1 env-b)
                               (cons c-a2 env-a) (cons c-b2 env-b)))))
              (for-each thread-join! threads)
              (check (file-exists? (path-expand "env-a1.o" tmp)) => #t)
              (check (file-exists? (path-expand "env-b1.o" tmp)) => #t)
              (check (file-exists? (path-expand "env-a2.o" tmp)) => #t)
              (check (file-exists? (path-expand "env-b2.o" tmp)) => #t)))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "gsc-compile-to-c persistent worker isolation, error recovery, fallback, and concurrency"
      (let* ((tmp (make-temporary-file-name "gsc-pool-test"))
             (gsc (or (getenv "GERBIL_GSC" #f) (path-expand "~~bin/gsc")))
             (sharp (path-expand "~~lib/_gambit#.scm"))
             (inc-e (string-append "(include \"" sharp "\")"))
             (write-scm
              (lambda (name text)
                (let (p (path-expand (string-append name ".scm") tmp))
                  (call-with-output-file p (lambda (port) (display text port)))
                  p))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Poison file mutating cond-expand features, namespace, macros,
            ;;    c-declare, c-define-type, meta-info, and declare must not leak
            ;;    into the next file compiled by the same persistent worker.
            (let* ((poison (write-scm "poison"
                            "(##namespace (\"poison#\"))\n(##include \"~~lib/gambit#.scm\")\n(define-macro (evil x) `(+ ,x 999))\n(define-cond-expand-feature pool-evil-feature)\n(c-declare \"#define POOL_EVIL_MACRO 1\\ntypedef struct { int x; } pool_evil_t;\")\n(c-define-type pool-evil-ptr (pointer \"pool_evil_t\"))\n(##meta-info cc-options \"-DPOOL_EVIL_CC=1\")\n(declare (not safe) (fixnum) (inlining-limit 0))\n(define (p x) (evil x))\n"))
                   (victim (write-scm "victim"
                            "(declare (block) (standard-bindings) (extended-bindings))\n(c-declare \"#ifdef POOL_EVIL_MACRO\\n#error leaked\\n#endif\")\n(define (v x) (cond-expand (pool-evil-feature (quote POOL_POLLUTED)) (else (if (##fixnum? x) (##fx+ x 1) (quote pool-clean)))))\n"))
                   (poison-c (path-expand "poison.c" tmp))
                   (victim-c (path-expand "victim.c" tmp)))
              (gsc-compile-to-c gsc ["-c" "-o" poison-c "-module-ref" "poison" "-e" inc-e poison])
              (gsc-compile-to-c gsc ["-c" "-o" victim-c "-module-ref" "victim" "-e" inc-e victim])
              (check (file-exists? victim-c) => #t)
              (let (text (call-with-input-file victim-c (cut read-line <> #f)))
                (check (and (string? text)
                            (let lp ((i 0))
                              (and (fx<= (fx+ i 13) (string-length text))
                                   (or (string=? (substring text i (fx+ i 13)) "POOL_POLLUTED")
                                       (lp (fx1+ i))))))
                       => #f))
              (gsc-compile-object gsc victim-c ["-cc-options" "-fPIC"])
              (check (file-exists? (path-expand "victim.o" tmp)) => #t))
            ;; 2. Silent #f compiler error must raise, emit diagnostics exactly once
            ;;    (no duplicate cold-gsc diagnostic), and not break subsequent compilations.
            (let* ((find-sub
                    (lambda (hay needle (start 0))
                      (let ((hlen (string-length hay))
                            (nlen (string-length needle)))
                        (let lp ((i start))
                          (cond
                           ((fx> (fx+ i nlen) hlen) #f)
                           ((string=? (substring hay i (fx+ i nlen)) needle) i)
                           (else (lp (fx1+ i))))))))
                   (bad (write-scm "bad" "(define (g x) (c-lambda (no-such-pool-c-type) int \"bad\"))\n"))
                   (bad-c (path-expand "bad.c" tmp))
                   (after (write-scm "after" "(define (ok-after x) (+ x 1))\n"))
                   (after-c (path-expand "after.c" tmp))
                   (diag (call-with-output-string
                           (lambda (errp)
                             (parameterize ((current-error-port errp))
                               (check-exception
                                (gsc-compile-to-c gsc ["-c" "-o" bad-c "-module-ref" "bad" "-e" inc-e bad])
                                true))))))
              (let (pos (find-sub diag "*** ERROR -- Undefined C type identifier: no-such-pool-c-type"))
                (check pos ? number?)
                (check (and pos (find-sub diag "*** ERROR -- Undefined C type identifier:" (fx1+ pos))) => #f))
              (check (file-exists? bad-c) => #f)
              (gsc-compile-to-c gsc ["-c" "-o" after-c "-module-ref" "after" "-e" inc-e after])
              (check (file-exists? after-c) => #t))
            ;; 3. Unsupported -prelude flag falls back transparently to cold gsc.
            (let* ((pre (write-scm "pre" "(define (use-pre) pre-sentinel)\n"))
                   (pre-c (path-expand "pre.c" tmp)))
              (gsc-compile-to-c gsc ["-c" "-o" pre-c "-prelude" "(define pre-sentinel 77)" pre])
              (check (file-exists? pre-c) => #t)
              (let (text (call-with-input-file pre-c (cut read-line <> #f)))
                (check (and (string? text)
                            (let lp ((i 0))
                              (and (fx<= (fx+ i 12) (string-length text))
                                   (or (string=? (substring text i (fx+ i 12)) "pre-sentinel")
                                       (lp (fx1+ i))))))
                       => #t)))
            ;; 4. Concurrent threads with distinct -e feature keys must stay strictly isolated.
            (let* ((make-key-case
                    (lambda (tag feat-present feat-absent)
                      (let* ((scm (write-scm tag
                                    (string-append
                                     "(cond-expand (" feat-present " (define ok 1)) (else (c-declare \"#error missing-feat\")))\n"
                                     "(cond-expand (" feat-absent " (c-declare \"#error leaked-feat\")) (else (define clean 2)))\n")))
                             (out (path-expand (string-append tag ".c") tmp)))
                        (list scm out tag (string-append "(define-cond-expand-feature|" feat-present "|)")))))
                   (cases
                    (list (make-key-case "ka1" "pool-key-a" "pool-key-b")
                          (make-key-case "kb1" "pool-key-b" "pool-key-a")
                          (make-key-case "ka2" "pool-key-a" "pool-key-b")
                          (make-key-case "kb2" "pool-key-b" "pool-key-a")
                          (make-key-case "ka3" "pool-key-a" "pool-key-b")
                          (make-key-case "kb3" "pool-key-b" "pool-key-a")))
                   (threads
                    (map (lambda (c)
                           (spawn (lambda ()
                                    (match c
                                      ([scm out tag feat-e]
                                       (gsc-compile-to-c gsc ["-c" "-o" out "-module-ref" tag "-e" inc-e "-e" feat-e scm])
                                       (gsc-compile-object gsc out ["-cc-options" "-fPIC"]))))))
                         cases)))
              (for-each thread-join! threads)
              (for-each (lambda (c)
                          (check (file-exists? (path-expand (string-append (caddr c) ".o") tmp)) => #t))
                        cases)))
          (begin
            (gsc-worker-pool-shutdown!)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "gsc-compile-dynamic-file standalone .oN versioning, meta-info, fallback, and temp cleanup"
      (let* ((tmp (make-temporary-file-name "gsc-dyn-test"))
             (gsc (or (getenv "GERBIL_GSC" #f) (path-expand "~~bin/gsc")))
             (sharp (path-expand "~~lib/_gambit#.scm"))
             (inc-e (string-append "(include \"" sharp "\")"))
             (write-scm
              (lambda (name text)
                (let (p (path-expand (string-append name ".scm") tmp))
                  (call-with-output-file p (lambda (port) (display text port)))
                  p))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Compiling twice produces .o1 then .o2 without overwriting .o1,
            ;;    honors ##meta-info cc-options, loads cleanly, and leaves no .tmp.c.
            (let ((scm (write-scm "vermod"
                         "(##meta-info cc-options \"-DGERBIL_DYN_META=1\")\n(c-declare \"#ifndef GERBIL_DYN_META\\n#error missing dyn meta\\n#endif\")\n(define __dyn_test_val 42)\n")))
              (gsc-compile-dynamic-file gsc scm #f ["-e" inc-e scm])
              (check (file-exists? (path-expand "vermod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "vermod.o2" tmp)) => #f)
              (check (file-exists? (path-expand "vermod.o1.tmp.c" tmp)) => #f)
              (gsc-compile-dynamic-file gsc scm #t ["-e" inc-e scm])
              (check (file-exists? (path-expand "vermod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "vermod.o2" tmp)) => #t)
              (check (file-exists? (path-expand "vermod.o2.tmp.c" tmp)) => #f)
              (load (path-expand "vermod.o1" tmp))
              (check (eval '__dyn_test_val) => 42))
            ;; 2. Conditional ##meta-info and quoted -cc-options fall back cleanly.
            (let ((scm-cond (write-scm "condmod"
                              "(##meta-info cc-options (when unix \"-DGERBIL_DYN_COND=1\"))\n(c-declare \"#ifndef GERBIL_DYN_COND\\n#error missing cond\\n#endif\")\n(define __dyn_cond_val 7)\n"))
                  (scm-quot (write-scm "quotmod"
                              "(c-declare \"#ifndef GERBIL_DYN_QUOT\\n#error missing quot\\n#endif\")\n(define __dyn_quot_val 9)\n")))
              (gsc-compile-dynamic-file gsc scm-cond #f ["-e" inc-e scm-cond])
              (check (file-exists? (path-expand "condmod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "condmod.o1.tmp.c" tmp)) => #f)
              (gsc-compile-dynamic-file gsc scm-quot #f ["-cc-options" "-DGERBIL_DYN_QUOT='1'" "-e" inc-e scm-quot])
              (check (file-exists? (path-expand "quotmod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "quotmod.o1.tmp.c" tmp)) => #f))
            ;; 3. Failing C compile must raise, surface the C error via current-error-port,
            ;;    and still clean up .tmp.c (zero leak).
            (let* ((find-sub
                    (lambda (hay needle)
                      (let ((hlen (string-length hay))
                            (nlen (string-length needle)))
                        (let lp ((i 0))
                          (cond
                           ((fx> (fx+ i nlen) hlen) #f)
                           ((string=? (substring hay i (fx+ i nlen)) needle) i)
                           (else (lp (fx1+ i))))))))
                   (scm-bad (write-scm "badcc"
                              "(c-declare \"#error intentional dyn cc fail\")\n(define x 1)\n"))
                   (diag (call-with-output-string
                           (lambda (errp)
                             (parameterize ((current-error-port errp))
                               (check-exception
                                (gsc-compile-dynamic-file gsc scm-bad #f ["-e" inc-e scm-bad])
                                true))))))
              (check (find-sub diag "intentional dyn cc fail") ? number?)
              (check (file-exists? (path-expand "badcc.o1" tmp)) => #f)
              (check (file-exists? (path-expand "badcc.o1.tmp.c" tmp)) => #f)))
          (begin
            (gsc-worker-pool-shutdown!)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "extract-pure-loader-deps strict purity and order preservation"
      (let* ((tmp (make-temporary-file-name "pure-loader-test"))
             (write-scm
              (lambda (name text)
                (let (p (path-expand (string-append name ".scm") tmp))
                  (call-with-output-file p (lambda (port) (display text port)))
                  p))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Pure nested begin + declare + load-module preserves exact order.
            (check (extract-pure-loader-deps
                    (write-scm "pure1"
                      "(declare (block) (standard-bindings))\n(begin (begin (load-module \"std/a\") (load-module \"std/b\")) (load-module \"std/c~0\"))\n"))
                   => '("std/a" "std/b" "std/c~0"))
            ;; 2. Empty begin with declare is pure with empty dep list.
            (check (extract-pure-loader-deps
                    (write-scm "pure-empty"
                      "(declare (block))\n(begin)\n"))
                   => '())
            ;; 3. Impure forms MUST be rejected (#f): define, c-declare, non-string,
            ;;    extra args, empty file, syntax error.
            (check (extract-pure-loader-deps
                    (write-scm "impure-def"
                      "(declare (block))\n(begin (load-module \"std/a\") (define x 1))\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "impure-c"
                      "(c-declare \"int x;\")\n(load-module \"std/a\")\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "impure-sym"
                      "(load-module std/a)\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "impure-arity"
                      "(load-module \"std/a\" \"extra\")\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "empty-file" ""))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "bad-syntax" "(begin (load-module \"std/a\""))
                   => #f))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "eval-syntax* fast path binds runtime __compile-top and __compile-top-source cleanly"
      ;; Regression check: core.ss must resolve __compile-top, __compile-top-source,
      ;; and __eval-import in namespace #f (not undefined gx#...) so eval-syntax*
      ;; genuinely takes core-fast-eval! rather than falling through to ##eval.
      ;; (%#module fast-eval-sentinel) is accepted by core-fast-eval-ignored? but
      ;; rejected by __compile-top (syntax-local-e fails), making this strictly falsifiable.
      ;; Including an already-loaded module context in (%#import ...) also exercises
      ;; the direct __eval-import binding inside core-fast-eval!.
      (let* ((loaded-mod (import-module ':gerbil/runtime/init))
             (sentinel `(%#begin (%#module fast-eval-sentinel)
                                 (%#import ,loaded-mod)))
             (ran-compile? #f)
             (real-top __compile-top)
             (real-top-src __compile-top-source))
        (parameterize ((current-expander-eval ##eval)
                       (current-expander-compile real-top))
          (check (gx#eval-syntax* sentinel) => #!void))
        (parameterize ((current-expander-eval ##eval)
                       (current-expander-compile real-top-src))
          (check (gx#eval-syntax* sentinel) => #!void))
        ;; Custom compiler must still be invoked (fast path must not hijack custom compilers).
        (parameterize ((current-expander-eval ##eval)
                       (current-expander-compile (lambda (s)
                                                   (set! ran-compile? #t)
                                                   '(quote #!void))))
          (gx#eval-syntax* '(%#begin (%#declare (block))))
          (check ran-compile? => #t))))
    (test-case "parallel compile-exe cleanup and multi-file gxc -exe macro barrier"
      (let* ((tmp (make-temporary-file-name "parallel-exe-test"))
             (libdir (path-expand "lib" tmp))
             (srcdir (path-expand "src" tmp))
             (gxc-bin (path-expand "~~bin/gxc"))
             (saved-lp (load-path)))
        (create-directory* libdir)
        (create-directory* srcdir)
        (add-load-path! libdir)
        (unwind-protect
          (begin
            ;; 1. Multi-file CLI `gxc -O -exe` must enforce the per-file barrier
            ;;    so muse.ss sees mdef.ss's compiled syntax module, remain quiet
            ;;    without -V, and build a working executable.
            (let ((mdef (path-expand "mdef.ss" srcdir))
                  (muse (path-expand "muse.ss" srcdir))
                  (goodbin (path-expand "good-bin" tmp))
                  (badbin (path-expand "bad-link-bin" tmp)))
              (call-with-output-file mdef
                (lambda (p)
                  (display "package: trackb-test\n(export #t)\n(defrule (double-val x) (+ x x))\n(def (base-val) 21)\n" p)))
              (call-with-output-file muse
                (lambda (p)
                  (display "package: trackb-test\n(import :trackb-test/mdef)\n(export main)\n(def (main . _) (displayln (double-val (base-val))))\n" p)))
              (when (file-exists? gxc-bin)
                (let* ((base-env (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                      (filter (lambda (e) (not (string=? (car e) "GERBIL_LOADPATH")))
                                              (get-environment-variables))))
                       (env (cons (string-append "GERBIL_LOADPATH=" libdir) base-env))
                       (proc (open-process [path: gxc-bin
                                            arguments: ["-O" "-exe" "-o" goodbin "-d" libdir mdef muse]
                                            environment: env
                                            stdout-redirection: #t
                                            stderr-redirection: #f]))
                       (gxc-out (read-line proc #f))
                       (st (process-status proc)))
                  (close-port proc)
                  (check st => 0)
                  (check gxc-out => "")
                  (check (file-exists? goodbin) => #t)
                  (let* ((run (open-process [path: goodbin
                                             stdout-redirection: #t
                                             stderr-redirection: #t]))
                         (out (read-line run))
                         (rst (process-status run)))
                    (close-port run)
                    (check rst => 0)
                    (check out => "42"))))
              ;; 2. Failing parallel compile-exe must clean up its private .objects
              ;;    temp directory cleanly (zero leaked temp dirs or stderr noise).
              (let ((diag (call-with-output-string
                            (lambda (errp)
                              (parameterize ((current-output-port (open-output-string))
                                             (current-error-port errp)
                                             (current-expander-context (make-top-context)))
                                (check-exception
                                 (begin
                                   (compile-module muse [output-dir: libdir invoke-gsc: #f optimize: #t])
                                   (compile-exe muse [output-dir: libdir
                                                      output-file: badbin
                                                      invoke-gsc: #t
                                                      parallel: #t
                                                      gsc-options: ["-ld-options" "-lnonexistent_gerbil_trackb_lib"]])
                                   (execute-pending-compile-jobs!))
                                 true))))))
                (check (> (string-length diag) 0) => #t)
                (check (file-exists? badbin) => #f)
                (check (file-exists? (string-append badbin "__exe.scm.objects")) => #f))))
          (begin
            (set-load-path! saved-lp)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "declarative ssxi loader equivalence, fallback atomicity, and fixpoint tracker"
      (let* ((tmp (make-temporary-file-name "ssxi-decl-test"))
             (builtin-path (gx#core-resolve-library-module-path ':gerbil/builtin.ssxi.ss))
             (table-path (gx#core-resolve-library-module-path ':gerbil/runtime/table.ssxi.ss))
             (info-fast (gxc#make-optimizer-info))
             (info-ref  (gxc#make-optimizer-info)))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Fast declarative loader must populate optimizer-info identically
            ;;    to full import-module on builtin.ssxi.ss and a generated .ssxi.ss.
            (parameterize ((gxc#current-compile-optimizer-info info-fast))
              (check (gxc#optimizer-load-declarative-ssxi! builtin-path) => #t)
              (check (gxc#optimizer-load-declarative-ssxi! table-path) => #t))
            (parameterize ((gxc#current-compile-optimizer-info info-ref))
              (gx#import-module builtin-path #t #t)
              (gx#import-module table-path #t #t))
            (check (hash-length (gxc#optimizer-info-type info-fast))
                   => (hash-length (gxc#optimizer-info-type info-ref)))
            (check (hash-length (gxc#optimizer-info-classes info-fast))
                   => (hash-length (gxc#optimizer-info-classes info-ref)))
            (check (hash-length (gxc#optimizer-info-methods info-fast))
                   => (hash-length (gxc#optimizer-info-methods info-ref)))
            (hash-for-each
             (lambda (k v)
               (check (equal? v (hash-get (gxc#optimizer-info-type info-ref) k)) => #t))
             (gxc#optimizer-info-type info-fast))
            (hash-for-each
             (lambda (k v)
               (when (symbol? k)
                 (check (equal? (struct->list v)
                                (struct->list (hash-get (gxc#optimizer-info-classes info-ref) k)))
                        => #t)))
             (gxc#optimizer-info-classes info-fast))

            ;; 2. Two-phase validation must perform ZERO mutations before returning #f
            ;;    when a file contains a non-declarative trailing form, so fallback to
            ;;    import-module succeeds without duplicate-method errors.
            (let ((mixed-file (path-expand "mixed.ssxi.ss" tmp))
                  (info-mixed (gxc#make-optimizer-info)))
              (call-with-output-file mixed-file
                (lambda (p)
                  (display "prelude: :gerbil/compiler/ssxi\npackage: test\n(begin\n" p)
                  (display "  (declare-class test#Box::t (@class test#Box::t () (test#Box::t t::t) (val) (val) #f #t #f #f #f #f))\n" p)
                  (display "  (declare-method test#Box::t show test#box-show #f)\n" p)
                  (display "  (def __custom_marker 1))\n" p)))
              (parameterize ((gxc#current-compile-optimizer-info info-mixed)
                             (gxc#current-compile-output-dir tmp))
                (check (gxc#optimizer-load-declarative-ssxi! mixed-file) => #f)
                (check (hash-length (gxc#optimizer-info-classes info-mixed)) => 0)
                (check (hash-length (gxc#optimizer-info-methods info-mixed)) => 0)
                ;; Full fallback via optimizer-import-ssxi-by-id must succeed cleanly.
                (check (not (not (gxc#optimizer-import-ssxi-by-id 'mixed))) => #t)
                (check (not (not (hash-get (gxc#optimizer-info-classes info-mixed) 'test#Box::t))) => #t)))

            ;; 3. O(1) fixpoint change tracker must detect canonical changes and NOT
            ;;    diverge on freshly allocated structurally equivalent !nullable-type.
            (parameterize ((gxc#current-compile-optimizer-info info-fast)
                           (gxc#current-compile-local-type (make-hash-table-eq)))
              (let ((changed? (box #f))
                    (t1 (gxc#nullable-type (gxc#optimizer-resolve-class 'test 'fixnum::t)))
                    (t2 (gxc#nullable-type (gxc#optimizer-resolve-class 'test 'fixnum::t))))
                (parameterize ((gxc#current-compile-type-changed? changed?))
                  (gxc#optimizer-declare-type! 'test#local-x t1 #t)
                  (check (unbox changed?) => #t)
                  (set-box! changed? #f)
                  (gxc#optimizer-declare-type! 'test#local-x t2 #t)
                  (check (unbox changed?) => #f)))))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "stage1 builtin-static and bundle-only classification"
      (check (builtin-static-rel? "gerbil/runtime" #f) => #t)
      (check (builtin-static-rel? "gerbil/runtime/mop~0" #f) => #t)
      (check (builtin-static-rel? "gerbil/compiler/driver~0" #f) => #t)
      (check (builtin-static-rel? "gerbil/runtime/util~1" #t) => #f)
      (check (builtin-static-rel? "gerbil/runtime-extra" #f) => #f)
      (check (builtin-static-rel? "gerbil/core/sugar~0" #f) => #f)
      (check (bundle-only-gerbil-rel? "gerbil/core" #f) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/core/contract~10" #t) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/base" #f) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/compiler/ssxi~1" #t) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/compiler/driver~0" #f) => #f)
      (check (bundle-only-gerbil-rel? "gerbil/polydactyl" #f) => #f)
      (check (bundle-only-gerbil-rel? "gerbil/tools/gxtest~0" #f) => #f)
      ;; load-scheme and load-module on raw Gambit .scm containing (declare ...)
      ;; must bypass Gerbil expansion cleanly even when the expander is hooked.
      (let* ((tmp (create-temporary-directory))
             (scm (path-expand "raw_scheme_mod.scm" tmp)))
        (unwind-protect
          (begin
            (call-with-output-file scm
              (lambda (p)
                (display "(declare (block) (standard-bindings))\n(define __gerbil_test_raw_scm_val 4242)\n" p)))
            (check (string? (load-scheme scm)) => #t)
            (check (eval '__gerbil_test_raw_scm_val) => 4242))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "fast hash constructors and expander fast-eval"
      ;; 1. Fast hash constructors preserve exact HashTable semantics and fallback options.
      (let ((h0 (make-hash-table-eq))
            (h4 (make-hash-table-eq size: 4))
            (h0-fallback (make-hash-table-eq size: 0))
            (hw (make-hash-table-eq weak-keys: #t))
            (hsym (make-hash-table-symbolic size: 4))
            (hstr (make-hash-table-string size: 4))
            (heqv (make-hash-table-eqv size: 4))
            (himm (make-hash-table-immediate size: 4)))
        (for-each (lambda (h) (check (hash-table? h) => #t))
                  [h0 h4 h0-fallback hw hsym hstr heqv himm])
        (hash-put! h4 'k 99)
        (check (hash-get h4 'k) => 99)
        (hash-put! hsym 'sym 7)
        (check (hash-get hsym 'sym) => 7)
        (hash-put! hstr "abc" 11)
        (check (hash-get hstr "abc") => 11)
        (hash-put! heqv 12345 13)
        (check (hash-get heqv 12345) => 13)
        (hash-put! himm 42 17)
        (check (hash-get himm 42) => 17))
      ;; 2. Expander fast-eval executes %#quote, %#ref, %#call, sequential %#begin
      ;;    and never double-executes side effects when falling back on unbound refs.
      (begin
        (eval '(begin
                 (define __trackf_test_val 123)
                 (define __trackf_eff_box (box 0))
                 (define (__trackf_bump!)
                   (set-box! __trackf_eff_box (+ (unbox __trackf_eff_box) 1))
                   10)))
        (check (gx#eval-syntax* '(%#quote (1 2 3))) => '(1 2 3))
        (check (gx#eval-syntax* '(%#ref __trackf_test_val)) => 123)
        (check (gx#eval-syntax* '(%#call (%#ref +) (%#call (%#ref __trackf_bump!)) (%#ref __trackf_test_val)))
               => 133)
        (check (unbox (eval '__trackf_eff_box)) => 1)
        ;; Calling with an unbound second argument must fall back before fast-eval
        ;; runs __trackf_bump!, so __trackf_bump! runs at most once (never twice).
        (check-exception
         (gx#eval-syntax* '(%#call (%#ref +)
                                   (%#call (%#ref __trackf_bump!))
                                   (%#ref __trackf_no_such_unbound_sym_999__)))
         true)
        (check (<= (unbox (eval '__trackf_eff_box)) 2) => #t)
        ;; Non-procedure call head must raise via fallback, not succeed.
        (check-exception
         (gx#eval-syntax* '(%#call (%#ref __trackf_test_val) (%#quote 1)))
         true)
        ;; Sequential %#begin must make newly defined globals visible to later subforms.
        (check (gx#eval-syntax* '(%#begin
                                  (%#define-values (__trackf_seq_v) (%#quote 77))
                                  (%#ref __trackf_seq_v)))
               => 77)))
    (test-case "stage0 build0-lib classification, LPT ordering, and fail-fast worker pool"
      (let ((lib (path-expand "src/build/build0-lib.scm" (current-directory))))
        (when (file-exists? lib)
          (load-scheme lib)
          (let* ((tmp (create-temporary-directory))
                 (pure1 (path-expand "pure_loader.scm" tmp))
                 (code1 (path-expand "real_mod~0.scm" tmp))
                 (phi1  (path-expand "macro_mod~1.scm" tmp))
                 (bad1  (path-expand "broken~1.scm" tmp)))
            (unwind-protect
              (begin
                (call-with-output-file pure1
                  (lambda (p)
                    (display "(declare (block) (standard-bindings))\n(begin (begin (load-module \"gerbil/runtime/gambit\")) (load-module \"gerbil/runtime/util~0\"))\n" p)))
                (call-with-output-file code1
                  (lambda (p)
                    (display "(declare (block))\n(define __stage0_test_a 1)\n" p)))
                (call-with-output-file phi1
                  (lambda (p)
                    (display "(declare (block))\n(define __stage0_test_b (make-string 200 #\\a))\n" p)))
                (call-with-output-file bad1
                  (lambda (p)
                    (display "(declare (block))\n(define __stage0_broken (unterminated\n" p)))
                (check ((eval 'pure-loader-scm?) pure1) => #t)
                (check ((eval 'pure-loader-scm?) code1) => #f)
                (check ((eval 'pure-loader-scm?) phi1) => #f)
                (check ((eval 'phi-scm?) code1) => #f)
                (check ((eval 'phi-scm?) phi1) => #t)
                (check ((eval 'phi-scm?) pure1) => #f)
                ;; LPT ordering puts larger file first.
                (check (car ((eval 'sort-by-size-desc) [code1 phi1])) => phi1)
                ;; Persistent worker pool compiles valid files and fails fast on broken input.
                ((eval 'parallel-compile-stage0)
                 [phi1 code1]
                 (lambda (modf) (cons '() (if ((eval 'phi-scm?) modf) "-O0" ""))))
                (check (file-exists? (path-expand "real_mod~0.o1" tmp)) => #t)
                (check (file-exists? (path-expand "macro_mod~1.o1" tmp)) => #t)
                (check-exception
                 ((eval 'parallel-compile-stage0)
                  [bad1]
                  (lambda (_) (cons '() "")))
                 true))
              (when (file-exists? tmp)
                (delete-file-or-directory tmp #t)))))))
    (test-case "fast syntax dispatch and loader dir-normalization cache invariants"
      ;; 1. Fast stx-e, syntax-e, stx-apply-mark, stx-wrap, stx-rewrap, stx-unwrap, syntax->datum
      (let* ((m1 (gx#make-expander-mark #f #f 0 #f))
             (m2 (gx#make-expander-mark #f #f 0 #f))
             (q  (gx#make-syntax-quote 'sealed #f #f []))
             (w1 (gx#stx-apply-mark 'foo m1))
             (w2 (gx#stx-apply-mark w1 m1))
             (wp (gx#stx-wrap '(a b) [m1 m2]))
             (wr (gx#stx-rewrap 'bar [m1 m2])))
        ;; Identical mark cancels; syntax-quote stays sealed.
        (check (gx#stx-e w1) => 'foo)
        (check w2 => 'foo)
        (check (gx#stx-apply-mark q m1) => q)
        (check (gx#syntax->datum wp) => '(a b))
        (check (gx#stx-e (gx#stx-car wp)) => 'a)
        (check (gx#stx-e wr) => 'bar)
        (check (gx#identifier-wrap? (gx#stx-unwrap wr)) => #t))
      ;; 2. Relative load-path dirs must NEVER be cached across cwd changes;
      ;;    absolute dirs are cached and invalidated by set-load-path!.
      (let* ((tmp (create-temporary-directory))
             (d1  (path-expand "dir1" tmp))
             (d2  (path-expand "dir2" tmp))
             (r1  (path-expand "sub" d1))
             (r2  (path-expand "sub" d2))
             (saved-cwd (current-directory))
             (saved-lp (load-path)))
        (unwind-protect
          (begin
            (create-directory* r1)
            (create-directory* r2)
            (let ((n-abs (__normalize-load-dir d1)))
              (check (string-suffix? "/" n-abs) => #t)
              (check (hash-key? __norm-dir-cache d1) => #t))
            (current-directory d1)
            (let ((n-rel1 (__normalize-load-dir "sub")))
              (check (hash-key? __norm-dir-cache "sub") => #f)
              (current-directory d2)
              (let ((n-rel2 (__normalize-load-dir "sub")))
                (check (equal? n-rel1 n-rel2) => #f)
                (check (hash-key? __norm-dir-cache "sub") => #f)))
            (set-load-path! saved-lp)
            (check (hash-length __norm-dir-cache) => 0))
          (current-directory saved-cwd)
          (set-load-path! saved-lp)
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))))

(def compiler-builtins-test
  (test-suite "compiler builtins support"
    (test-case "builtins"
      (must-compile-and-execute "compiler-test-support/builtins.ss"))
    (test-case "builtins (bad)"
      ;; TODO: add plenty of bad cases at for lots of builtins --
      ;; at least for each general shape of builtin type, an example of bad use.
      (must-not-compile "compiler-test-support/with-output-bad.ss"))))

(def compiler-smp-executor-test
  (test-suite "compiler SMP executor pool invariants"
    (test-case "DAG fanout, failure propagation, and worker async-abort drain"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (njobs (fx* 2 cores)))
        ;; A. Clean DAG: root completes before all 2*cores dependents
        (let ((mx (make-mutex 'compiler-dag-test))
              (root-done? #f)
              (dep-ok 0))
          (let ((root (gxc#add-compile-job!
                       (lambda ()
                         (thread-sleep! 0.01)
                         (with-lock mx (lambda () (set! root-done? #t))))
                       'smp-dag-root)))
            (let lp ((i 0))
              (when (fx< i njobs)
                (gxc#add-compile-job!
                 (lambda ()
                   (with-lock mx
                     (lambda ()
                       (unless root-done?
                         (error "dependent ran before root completed"))
                       (set! dep-ok (fx+ dep-ok 1)))))
                 `(smp-dag-dep ,i)
                 [root])
                (lp (fx+ i 1)))))
          (gxc#execute-pending-compile-jobs!)
          (check root-done? => #t)
          (check dep-ok => njobs))
        ;; B. Root failure propagates: dependents never execute body & close! raises root error
        (let ((dep-ran (box 0))
              (sentinel (gensym 'compile-root-fail)))
          (let ((root (gxc#add-compile-job!
                       (lambda () (raise sentinel))
                       'smp-fail-root)))
            (let lp ((i 0))
              (when (fx< i njobs)
                (gxc#add-compile-job!
                 (lambda () (set-box! dep-ran (fx+ (unbox dep-ran) 1)))
                 `(smp-fail-dep ,i)
                 [root])
                (lp (fx+ i 1)))))
          (check-exception (gxc#execute-pending-compile-jobs!) (cut eq? <> sentinel))
          (check (unbox dep-ran) => 0))
        ;; C. Async abort on an active compile worker must NOT leak `active` or hang close!
        (let ((started (make-barrier 2))
              (victim-box (box #f))
              (abort-tag (gensym 'compile-worker-abort))
              (dep-ran (box 0)))
          (let ((root (gxc#add-compile-job!
                       (lambda ()
                         (set-box! victim-box (current-thread))
                         (barrier-post! started)
                         (thread-sleep! 5.0))
                       'smp-abort-root)))
            (gxc#add-compile-job!
             (lambda () (set-box! dep-ran 1))
             'smp-abort-dep
             [root])
            (barrier-post! started)
            (barrier-wait! started)
            (let ((victim (unbox victim-box)))
              (with-catch void
                (lambda ()
                  (##thread-intr! victim #t (lambda () (raise abort-tag))))))
            (let ((t0 (##current-time-point)))
              (check-exception (gxc#execute-pending-compile-jobs!)
                               (lambda (e) (or (eq? e abort-tag)
                                               (eq? e 'compile-worker-aborted))))
              (check (< (- (##current-time-point) t0) 2.5) => #t))
            (check (unbox dep-ran) => 0)))))))
