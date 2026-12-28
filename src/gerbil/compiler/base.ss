;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler basic env
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put!)
        "../core/expander"
        "../expander"
        (only-in "../runtime/table" make-raw-table raw-table-ref raw-table-set!)
        (only-in "../runtime/error" Error Error:::init!))
(export #t)

(def __DEBUG-COMPILE
  (and (string? __DEBUG)
       (string-contains __DEBUG "compilation")))

(defsyntax (ast-case stx)
  (macro-expand-syntax-case stx 'stx-eq? 'stx-e 'quote))

(defsyntax (ast-rules stx)
  (syntax-case stx ()
    ((_ ids clause ...)
     (identifier-list? #'ids)
     (with-syntax (((clause ...)
                    (stx-map (lambda (clause)
                               (syntax-case clause ()
                                 ((hd body)
                                  #'(hd (syntax body)))
                                 ((hd fender body)
                                  #'(hd fender (syntax body)))))
                             #'(clause ...))))
       #'(lambda ($stx)
           (ast-case $stx ids clause ...))))))

(def current-compile-symbol-table
  (make-parameter #f))
(def current-compile-runtime-sections
  (make-parameter #f))
;; The names of the procedures that take the arguments of a call with keywords, see
;; generate-runtime-keyword-entry in compile.ss
(def current-compile-keyword-entries
  (make-parameter #f))
(def current-compile-runtime-names
  (make-parameter #f))
(def current-compile-output-dir
  (make-parameter #f))
(def current-compile-invoke-gsc
  (make-parameter #f))
(def current-compile-gsc-options
  (make-parameter #f))
(def current-compile-keep-scm
  (make-parameter #f))
(def current-compile-verbose
  (make-parameter
   (alet (verbosity (getenv "GERBIL_BUILD_VERBOSE" #f))
     (or (string->number verbosity)
         verbosity))))
(def current-compile-optimize
  (make-parameter #f))
;; Use ##fast-call for known fixed-arity procedures by default.
;; Build workers inherit the explicit opt-out from the environment.
(def current-compile-fast-call
  (make-parameter (not (equal? (getenv "GERBIL_BUILD_NO_FAST_CALL" #f) "1"))))

;; The generated bootstrap is distributed as Scheme for both 32- and 64-bit
;; Gambit. A future cross target can supply its bounds at the same boundary.
(def native-fixnum-bounds (cons (##least-fixnum) (##greatest-fixnum)))
(extern namespace: #f macro-max-fixnum32)
(def portable-fixnum-bounds
  (let (max (macro-max-fixnum32))
    (cons (fxnot max) max)))
(def current-compile-fixnum-bounds (make-parameter native-fixnum-bounds))

(def (compile-target-fixnum? n)
  (let (bounds (current-compile-fixnum-bounds))
    (and (exact-integer? n) (<= (car bounds) n (cdr bounds)))))

(def current-compile-debug
  (make-parameter #f))
(def current-compile-static
  (make-parameter #f))
(def current-compile-timestamp
  (make-parameter #f))
(def current-compile-decls
  (make-parameter #f))
(def current-compile-context
  (make-parameter #f))
(def current-compile-parallel
  (make-parameter #f))

;; quote-syntax lifts
(def current-compile-lift
  (make-parameter #f))
(def current-compile-marks
  (make-parameter #f))
(def current-compile-identifiers
  (make-parameter #f))
;; The globals that can change, of those that a phase section reads
(def current-compile-mutable-globals
  (make-parameter #f))
(def current-compile-boolean-context
  (make-parameter #f))

(def (make-bound-identifier-table)
  (def (hash-e id)
    (symbol-hash (stx-e id)))
  (make-hash-table test: bound-identifier=? hash: hash-e))

;; locally scoped identifiers
(def current-compile-local-env
  (make-parameter []))

(defstruct symbol-table
  ((gensyms : HashTable)
   (bindings : HashTable)
   resolutions
   (phase-resolutions : HashTable))
  constructor: :init!)

;; Keep generated names and runtime bindings stable across passes over the same
;; module. Phase zero has its own resolution table. Higher phases allocate
;; theirs on demand.
(defmethod {:init! symbol-table}
  (lambda (self)
    (set! self.gensyms (make-hash-table-eq))
    (set! self.bindings (make-hash-table-eq))
    (set! self.resolutions (compile-make-resolution-table))
    (set! self.phase-resolutions (make-hash-table-eq))))

(def (raise-compile-error message stx . details)
  (let (ctx (or (current-compile-context) '(compile)))
    (apply raise-syntax-error ctx message stx details)))

;; Warnings are enabled independently of optimizer verbosity.
(def current-compile-warnings-as-errors (make-parameter #f))

;; Most compilations use the defaults. The driver installs overrides once, with
;; the last explicit selection for a group first in the alist.
(def compiler-warning-groups
  '((specializer . #t) (traversal . #t) (constructor . #t) (fixpoint . #t) (inference . #t)))
(def current-compile-warning-groups (make-parameter compiler-warning-groups))

(def (compiler-warning-option flag)
  (let* ((disable? (string-prefix? "-Wno-" flag))
         (start (if disable? 5 2))
         (group (string->symbol (substring flag start (string-length flag)))))
    (unless (assq group compiler-warning-groups)
      (error "Unknown compiler warning group" flag))
    (cons group (not disable?))))

;; Source options are overlays. Module directives apply throughout their
;; module, including definitions visited out of order by inference. Internal
;; declarations have the lexical scope of their enclosing body.
(def current-module-pragmas (make-parameter #f))
(def current-body-pragmas (make-parameter []))

(def (warning-setting group)
  (cond
   ((assq group (current-body-pragmas)) => cdr)
   ((alet* ((modules (current-module-pragmas))
            (settings (hash-get modules (current-expander-context))))
      (assq group settings)) => cdr)
   ((eq? group 'error) (current-compile-warnings-as-errors))
   (else (agetq group (current-compile-warning-groups)))))

(def (pragma-options stx declarations options)
  (def (parse option)
    (let (sym (stx-e option))
      (case sym
        ((-Werror) '(error . #t))
        ((-Wno-error) '(error . #f))
        (else
         (let (flag (and (symbol? sym) (symbol->string sym)))
           (unless (and flag (string-prefix? "-W" flag))
             (raise-compile-error "Unknown compiler pragma" stx sym))
           (compiler-warning-option flag))))))
  (foldl (lambda (declaration options)
           (ast-case declaration (pragma)
             ((pragma)
              (raise-compile-error "Missing compiler pragma option" stx))
             ((pragma option ...)
              (foldl (lambda (option rest) (cons (parse option) rest))
                     options #'(option ...)))
             (_ options)))
         options declarations))

;; The source binding pass visits declarations once before checking bodies.
(def (collect-module-pragmas% self stx)
  (alet (modules (current-module-pragmas))
    (let* ((ctx (current-expander-context))
           (old (or (hash-get modules ctx) []))
           (new (pragma-options stx (stx-cdr stx) old)))
      (unless (eq? old new) (hash-put! modules ctx new)))))

(def (with-body-pragmas stx decls thunk)
  (parameterize ((current-body-pragmas
                  (pragma-options stx decls (current-body-pragmas))))
    (thunk)))

(def (compile-warning group message stx . details)
  (when (warning-setting group)
    (apply report-compile-warning group message stx details)))

(def (report-compile-warning group message stx . details)
  (if (warning-setting 'error)
    (apply raise-compile-error (string-append message " [-W" (symbol->string group) "]") stx details)
    (let (line (call-with-output-string ""
                 (lambda (out)
                   (cond
                    ((AST-locat stx) => (lambda (loc) (##display-locat loc #t out)))
                    (else (display (or (current-compile-context) 'gxc) out)))
                   (display " warning: " out)
                   (display message out)
                   (for-each (lambda (detail) (display " " out) (write detail out)) details)
                   (display " [-W" out)
                   (display group out)
                   (display "]" out)
                   (newline out))))
      (display line (current-error-port)))))

;; One set of limits per driver invocation. Search budgets reset on each
;; query, but a large module should only report the first cutoff of each kind.
(defstruct compile-budgets ((fixpoint : :fixnum) (inference : :fixnum) (reported []))
  final: #t)

(def (compiler-budgets opts)
  (def (limit key default)
    (let (n (pgetq key opts default))
      (unless (and (fixnum? n) (positive? n))
        (error "Expected a positive compiler budget" key n))
      n))
  (compile-budgets fixpoint: (limit fixpoint-budget: 32)
                   inference: (limit inference-budget: 16384)))

(def current-compile-budgets (make-parameter (compiler-budgets [])))

(def (warn-budget-exhausted group limit stx message . details)
  (let (budgets (current-compile-budgets) :- compile-budgets)
    (when (and (current-compile-context)
               (warning-setting group)
               (not (memq group budgets.reported)))
      (set! budgets.reported (cons group budgets.reported))
      (let (site (or stx (match (current-compile-context)
                          ([['@ source] . _] (stx-wrap-source group source))
                          (else #f))))
        (apply report-compile-warning group
          (string-append "-" (symbol->string group) "-budget " (number->string limit)
                         " exhausted, " message)
          site details)))))

;; Compiler invariant failures are not errors in the program being compiled.
;; Keep this facility below std/error so bootstrap compilers can use it too.
(defclass (CompilerBug Error) () transparent: #t)

;; Reuse the standard error initializer so the compiler can attach its own error
;; class without changing the exception payload.
(defmethod {:init! CompilerBug} Error:::init!)

(def (raise-compiler-bug where origin (message : :string) (irritants : List))
  (raise
   (CompilerBug (string-append "BUG: " message)
     where: where
     irritants: [origin compilation-context: (current-compile-context) irritants ...])))

;; Same calling convention as std/error's BUG. Capture the expansion call site,
;; but evaluate the message and each irritant exactly once at runtime.
(defsyntax (BUG stx)
  (syntax-case stx ()
    ((_ where message irritants ...)
     (with-syntax ((location
                    (cond
                     ((or (AST-locat #'where)
                          (AST-locat stx))
                      => (lambda (locat)
                           (call-with-output-string "" (cut ##display-locat locat #t <>))))
                     (else (expander-context-id (core-context-top))))))
       #'(raise-compiler-bug 'location 'where message [irritants ...])))))

(def (verbose . args)
  (when (current-compile-verbose)
    (with-verbose-mutex (apply displayln args))))

(def __verbose-mutex (make-mutex 'compiler/driver))
(defrules with-verbose-mutex ()
  ((_ expr)
   (with-lock __verbose-mutex (lambda () expr))))

;; these characters are restricted to avoid confusing shells and other tools
(def module-path-reserved-chars
  ":#<>&!?*;()[]{}|'`\"\\")

(def (module-id->path-string id)
  (let* ((str (if (symbol? id) (symbol->string id) id))
         (len (string-length str))
         (res (make-string len)))
    (let lp ((i 0))
      (if (fx< i len)
        (let* ((char (string-ref str i))
               (xchar (if (string-index module-path-reserved-chars char)
                        #\_ char)))
          (string-set! res i xchar)
          (lp (fx1+ i)))
        res))))

(def (compile-module-output-base ctx)
  (let (name (module-id->path-string (expander-context-id ctx)))
    (cond
     ((current-compile-output-dir) => (cut path-expand name <>))
     (else
      (let (source (module-context-path ctx))
        (path-expand (path-strip-directory name)
          (path-directory (if (string? source) source (last source)))))))))

(def (map* proc maybe-improper-list)
  (let recur ((rest maybe-improper-list))
    (match rest
      ([hd . rest]
       (cons (proc hd)
             (recur rest)))
      ([] [])
      (tail (proc tail)))))

(def (symbol-in-local-scope? sym)
  (or ;; either not a gensym refernce (in which case it is global)
    (not (gensym-reference? sym))
    ;; or it should be in the local env
    (memq sym (current-compile-local-env))))

(def (gensym-reference? sym)
  (let (str (symbol->string sym))
    (and (string-prefix? "_%" str)
         (string-suffix? "%_" str))))

(def (compile-make-resolution-table)
  (def (hash-id id)
    (fxxor (symbol-hash (&AST-e id))
           (eq?-hash (&expander-context-id (&syntax-quote-context id)))))
  (def (same-marks? x y)
    (or (eq? x y)
        (and (pair? x) (pair? y)
             (eq? (car x) (car y))
             (same-marks? (cdr x) (cdr y)))))
  (def (same-id? x y)
    (or (eq? x y)
        (and (eq? (&AST-e x) (&AST-e y))
             (eq? (&syntax-quote-context x) (&syntax-quote-context y))
             (same-marks? (&syntax-quote-marks x) (&syntax-quote-marks y)))))
  (make-raw-table #f hash-id same-id?))

;; A sealed identifier carries its lexical context and marks. Its target still
;; depends on the phase. Keep the binding itself so property changes stay visible.
(def (compile-resolution-table symbols phi)
  (if (fxzero? phi)
    (&symbol-table-resolutions symbols)
    (let (phases (&symbol-table-phase-resolutions symbols))
      (or (hash-get phases phi)
          (let (bindings (compile-make-resolution-table))
            (hash-put! phases phi bindings)
            bindings)))))

;; In compiler input, identifier resolution yields an expander binding or #f.
(def (compile-resolve-identifier id)
  => (:- (Maybe binding))
  (cond
   ((and (syntax-quote? id) (current-compile-symbol-table))
    => (lambda (symbols)
         (let (phi (current-expander-phi))
           (or (core-terminal-binding id phi)
               (let (table (compile-resolution-table symbols phi))
                 (or (raw-table-ref table id #f)
                     (alet (binding (resolve-identifier id phi))
                       (raw-table-set! table id binding)
                       binding)))))))
   (else (resolve-identifier id))))

(def (compile-free-identifier=? x y)
  (compile-resolved-identifier=? x y (compile-resolve-identifier x) (compile-resolve-identifier y)))

(def (compile-syntax-local-e stx (E raise-syntax-ref-error))
  (compile-resolved-syntax-e stx E (compile-resolve-identifier stx)))

(def (compile-syntax-local-value stx E)
  (compile-unwrap-expander-value (compile-syntax-local-e stx E)))

;; Lifting introduces a fresh binding. A collision would change the meaning
;; of already-expanded references independently of the resolution cache.
(def (compile-bind-runtime! id)
  (alet (prior (compile-resolve-identifier id))
    (raise-compiler-bug 'compile-bind-runtime! id
      "Generated identifier already has a binding" [(stx-e id) (binding-id prior)]))
  (core-bind-runtime! id))

(def (generate-runtime-binding-id id)
  (cond
   ((and (syntax-quote? id) (compile-resolve-identifier id))
    => (lambda (bind)
         (let ((eid (binding-id bind))
               (ht (symbol-table-bindings (current-compile-symbol-table))))
           (cond
            ((interned-symbol? eid) eid)
            ((hash-get ht eid))
            ((local-binding? bind)
             (let (gid (generate-runtime-gensym-reference eid))
               (hash-put! ht eid gid)
               gid))
            ((module-binding? bind)
             (let (gid (hidden-module-binding-id eid #f (binding-phi bind)
                                                 (module-binding-context bind)))
               (hash-put! ht eid gid)
               gid))
            (else
             ;; module bindings have been mapped in collect-bindings.
             (raise-compile-error "Cannot compile reference to uninterned binding"
                                  id eid bind))))))
   ((interned-symbol? (stx-e id))
    ;; implicit extern or optimizer introduced symbol
    (stx-e id))
   (else
    ;; gensymed reference, where did you get this one?
    (raise-compile-error "Cannot compile reference to uninterned identifier"
                         id))))

;; The name of a definition that a macro of the module hides, from the number that
;; the expander gave it. The module and its importers compute it separately.
;; Modules can share a namespace, so it has the module id where that differs.
(def (hidden-module-binding-id eid syntax? phi ctx)
  (let* ((ctx (core-context-top ctx))
         (ns (module-context-ns ctx))
         (id (expander-context-id ctx)))
    (make-binding-id
     (if (and ns (eq? (make-symbol ns) id))
       (make-symbol "_%" eid "%_")
       (make-symbol "_%" id ":" eid "%_"))
     syntax? phi ctx)))

(def (generate-runtime-binding-id* id)
  (if (identifier? id)
    (generate-runtime-binding-id id)
    (generate-runtime-temporary)))

(def (generate-runtime-temporary (top #f))
  (if top
    (let ((ns (module-context-ns (core-context-top (current-expander-context))))
          (phi (current-expander-phi)))
      (if ns
        (if (fxpositive? phi)
          (make-symbol ns "[" (number->string phi) "]#_" (gensym) "_")
          (make-symbol ns "#_" (gensym) "_"))
        (if (fxpositive? phi)
          (make-symbol "[" (number->string phi) "]#_" (gensym) "_")
          (make-symbol "_" (gensym) "_"))))
    (make-symbol "_" (gensym) "_")))

(def (generate-runtime-gensym-reference sym (quote? #f))
  (let (ht (symbol-table-gensyms (current-compile-symbol-table)))
    (cond
     ((hash-get ht sym))
     (else
      ;; Distinct gensyms can print alike (b1 + 5562 and b + 15562).
      ;; Input keys are uninterned, so reserve the interned output names
      ;; in the same table before using them as compiler binding ids.
      (let loop ((name sym))
        (let (g (if quote?
                  (make-symbol "__" name "__" (current-compile-timestamp))
                  (make-symbol "_%" name "%_")))
          (if (hash-get ht g)
            (loop (make-symbol name "_"))
            (begin
              (hash-put! ht g sym)
              (hash-put! ht sym g)
              g))))))))

(def (generate-runtime-identifier id)
  (generate-runtime-identifier-key (core-identifier-key id)))

(def (generate-runtime-identifier-key key)
  (cond
   ((interned-symbol? key) key)
   ((uninterned-symbol? key)
    (generate-runtime-gensym-reference key))
   (else
    (match key
      ([eid . mark]
       (cond
        ((expander-mark-subst mark)
         => (lambda (ht)
              (cond
               ((hash-get ht eid)
                => (lambda (id)
                     (if (interned-symbol? id) id
                         (generate-runtime-gensym-reference id))))
               (else
                (generate-runtime-identifier-key eid)))))
        (else
         (generate-runtime-identifier-key eid))))))))

(def (runtime-identifier=? id1 id2)
  (def (symbol-e id)
    (if (symbol? id) id
        (generate-runtime-binding-id id)))
  (eq? (symbol-e id1) (symbol-e id2)))

(def (mutable-binding? id)
  (let (bind (compile-resolve-identifier id))
    (if (runtime-binding? bind)
      (&runtime-binding-mutable? bind)
      ;; An implicit extern or a late-bound REPL name has no binding to mark.
      (and (not bind) (syntax-quote? id)))))

(def (identifier-symbol stx)
  (if (syntax-quote? stx)
    (generate-runtime-binding-id stx)
    (stx-e stx)))

(def (runtime-identifier-properties id (encode-type identity) (lift-type #f))
  (let* ((bind (compile-resolve-identifier id))
         (runtime-props
          (cond
           ((runtime-binding? bind)
            (let* ((props
                    (cond
                     ((runtime-binding-macro bind)
                      => (lambda (macro-id)
                           [macro: (generate-runtime-identifier macro-id)]))

                     (else [])))
                   (props
                    (cond
                     ((runtime-binding-type bind)
                      => (lambda (type)
                           (cond
                            ((and lift-type (method-ref type ':type-initializer))
                             => (lambda (initializer)
                                  [type: (lift-type id (initializer type)) :: props]))
                            ((method-ref type ':repr)
                             => (lambda (method)
                                  (let (repr (method type))
                                    [type: (encode-type repr) :: props])))
                            (else
                             (raise-compile-error "unrepresentable type" id type)))))
                     (else props))))
              (if (and (module-binding? bind) (&runtime-binding-mutable? bind))
                [mutable: #t :: props]
                props)))
           (else []))))
         (cond
          ((binding-properties bind)
           => (lambda (props)
                ;; Binding properties are a plist. The optimizer publishes the
                ;; physical entry in SSXI after lifting the implementation.
                (let loop ((tail props) (result runtime-props))
                  (match tail
                    ([key value . rest]
                     (cond
                      ((eq? key unchecked-entry:) (loop rest result))
                      ;; Both entries are defined in this SSI at the same phase.
                      ((memq key '(checked-entry: instance-selector:))
                       (let (id (generate-runtime-identifier-key (binding-key (compile-resolve-identifier value))))
                         (loop rest [key ['%#quote-syntax id] :: result])))
                      ((method-ref value ':repr)
                       => (lambda (repr) (loop rest [key (encode-type (repr value)) :: result])))
                      (else (loop rest [key ['quote value] :: result]))))
                    ([] result)))))
          (else runtime-props))))

;; parallel build support
(def __compile-jobs [])
(def __available-cores
  (string->number
   (getenv "GERBIL_BUILD_CORES" "1")))
(def __jobs-mx (make-mutex))
(def __jobs-cv (make-condition-variable))

(def (add-compile-job! thunk (name (current-compile-context)))
  (queue-compile-job! thunk name 0))

(def (queue-compile-job! thunk name input-size)
  (let (job (cons input-size (make-compile-job thunk name)))
    (mutex-lock! __jobs-mx)
    (set! __compile-jobs (cons job __compile-jobs))
    (mutex-unlock! __jobs-mx)))

(def (pending-compile-jobs)
  (mutex-lock! __jobs-mx)
  (let (result (reverse! __compile-jobs))
    (set! __compile-jobs [])
    (mutex-unlock! __jobs-mx)
    ;; Start large translation units early. Stable sorting preserves submission
    ;; order for equal sizes, including ordinary jobs without a file input.
    (map cdr (list-sort! (lambda (a b) (> (car a) (car b)))
                         result))))

(def (execute-pending-compile-jobs! (cores #f))
  (when (and cores (not (and (fixnum? cores) (> cores 0))))
    (error "invalid native compilation concurrency" cores))
  (let (saved-cores __available-cores)
    (when cores (set! __available-cores cores))
    (unwind-protect
      (let drain ()
        (let ((pending (pending-compile-jobs)) (failure #f))
          (unless (null? pending)
            (for-each thread-start! pending)
            (for-each
              (lambda (job)
                (with-catch
                  (lambda (exn) (unless failure (set! failure (list exn))))
                  (cut join! job)))
              pending)
            (if failure (raise (car failure)) (drain)))))
      (set! __available-cores saved-cores))))


(def (make-compile-job thunk name)
  (make-thread
   (lambda ()
     (let loop ()
       (mutex-lock! __jobs-mx)
       (if (> __available-cores 0)
         (begin
           (set! __available-cores (1- __available-cores))
           (mutex-unlock! __jobs-mx)
           (with-verbose-mutex
            (displayln "... execute compile job " name))
           ;; An uncaught thread exception need not unwind dynamic-wind frames.
           ;; Catch locally so the slot is returned before the thread fails.
           (with-catch raise
             (lambda ()
               (unwind-protect
                 (thunk)
                 (mutex-lock! __jobs-mx)
                 (set! __available-cores (fx1+ __available-cores))
                 (condition-variable-signal! __jobs-cv)
                 (mutex-unlock! __jobs-mx)))))
         (begin
           (mutex-unlock! __jobs-mx __jobs-cv)
           (loop)))))
   name))

(defrules go! ()
  ((_ expr)
   (spawn (lambda () expr))))

(def (join! thread)
  (with-catch
   (lambda (exn)
     (if (uncaught-exception? exn)
       (raise (uncaught-exception-reason exn))
       (raise exn)))
   (cut thread-join! thread)))
