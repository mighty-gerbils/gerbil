;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler basic env
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        (only-in "../runtime/thread" system-thread-group)
        (only-in "../runtime/gambit"
                 macro-lock-mutex!
                 macro-unlock-mutex!
                 macro-lock-thread!
                 macro-unlock-thread!
                 macro-btq-owner
                 macro-btq-link!
                 macro-mutex-state-not-abandoned
                 macro-mutex-lock!
                 macro-mutex-unlock!
                 ##thread-abandoned-mutex-action!))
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
(def current-compile-runtime-names
  (make-parameter #f))
(def current-compile-local-counter
  (make-parameter #f))
(def current-compile-section
  (make-parameter 0))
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
(def current-compile-debug
  (make-parameter #f))
(def current-compile-generate-ssxi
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
(def current-compile-bundle-libdir
  (make-parameter #f))

;; quote-syntax lifts
(def current-compile-lift
  (make-parameter #f))
(def current-compile-marks
  (make-parameter #f))
(def current-compile-identifiers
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

(defstruct symbol-table (gensyms bindings)
  id: gxc#symbol-table::t
  constructor: :init!)

(defmethod {:init! symbol-table}
  (lambda (self)
    (struct-instance-init! self (make-hash-table-eq) (make-hash-table-eq))))

(def (raise-compile-error message stx . details)
  (let (ctx (or (current-compile-context) '(compile)))
    (apply raise-syntax-error ctx message stx details)))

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

(def (strip-trailing-digits str)
  (let lp ((i (string-length str)))
    (if (and (fx> i 0)
             (let (c (string-ref str (fx1- i)))
               (and (char>=? c #\0) (char<=? c #\9))))
      (lp (fx1- i))
      (substring str 0 i))))

(def (next-compile-local-counter!)
  (let (b (current-compile-local-counter))
    (and b
         (let (n (unbox b))
           (set-box! b (fx1+ n))
           n))))

(def (generate-compiler-temporary (prefix '__tmp))
  (let (n (next-compile-local-counter!))
    (if n
      (make-symbol prefix "$" (number->string n))
      (let (name (core-module-next-gensym-suffix! prefix))
        (if name
          (string->symbol name)
          (make-symbol (gensym prefix)))))))

(def (generate-compiler-lifted-id sym (suffix ""))
  (let* ((base (if (interned-symbol? sym)
                 sym
                 (strip-trailing-digits (symbol->string sym))))
         (n (next-compile-local-counter!)))
    (if n
      (make-symbol base suffix "__$" (number->string n))
      (make-symbol base suffix (gensym '__)))))

(def (generate-runtime-binding-id id)
  (cond
   ((and (syntax-quote? id) (resolve-identifier id))
    => (lambda (bind)
         (let ((eid (binding-id bind))
               (ht (symbol-table-bindings (current-compile-symbol-table))))
           (cond
            ((interned-symbol? eid) eid)
            ((hash-get ht eid))
            ((local-binding? bind)
             (let* ((n (next-compile-local-counter!))
                    (gid (if n
                           (make-symbol "_%" (strip-trailing-digits (symbol->string eid))
                                        "$" (number->string n) "%_")
                           (generate-runtime-gensym-reference eid))))
               (hash-put! ht eid gid)
               gid))
            ((module-binding? bind)
             (let (gid
                   (cond
                    ((module-context-ns (module-binding-context bind))
                     => (lambda (ns) (make-symbol ns "#" eid)))
                    (else (generate-runtime-gensym-reference eid))))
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

(def (generate-runtime-binding-id* id)
  (if (identifier? id)
    (generate-runtime-binding-id id)
    (generate-runtime-temporary)))

(def (generate-runtime-temporary (top #f))
  (let* ((n (next-compile-local-counter!))
         (tag (if n (string-append "t" (number->string n)) (gensym))))
    (if top
      (let ((ns (module-context-ns (core-context-top (current-expander-context))))
            (phi (current-expander-phi))
            (sec (current-compile-section)))
        (if ns
          (if (fxpositive? phi)
            (make-symbol ns "[" (number->string phi) "~" (number->string sec) "]#_" tag "_")
            (make-symbol ns "#_" tag "_"))
          (if (fxpositive? phi)
            (make-symbol "[" (number->string phi) "~" (number->string sec) "]#_" tag "_")
            (make-symbol "_" tag "_"))))
      (make-symbol "_" tag "_"))))

(def (generate-runtime-gensym-reference sym (quote? #f))
  (let (ht (symbol-table-gensyms (current-compile-symbol-table)))
    (cond
     ((hash-get ht sym))
     (else
      (let (g (if quote?
                (make-symbol "__" sym "__" (current-compile-timestamp))
                (make-symbol "_%" sym "%_")))
        (hash-put! ht sym g)
        g)))))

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

(def (identifier-symbol stx)
  (if (syntax-quote? stx)
    (generate-runtime-binding-id stx)
    (stx-e stx)))

(def (runtime-identifier-properties id)
  (let* ((bind (resolve-identifier id))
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
                            ((method-ref type ':repr)
                             => (lambda (method)
                                  (let (repr (method type))
                                    [type: repr :: props])))
                            (else
                             (raise-compile-error "unrepresentable type" id type)))))
                     (else props))))
              props))
           (else []))))
         (cond
          ((binding-properties bind)
           => (lambda (props)
                (foldl (lambda (prop props)
                         (with ([key . value] prop)
                           (cond
                            ((method-ref value ':repr)
                             => (lambda (method)
                                  (let (repr (method value))
                                    [key repr :: props])))
                            (else
                             [key ['quote value] :: props]))))
                       runtime-props
                       props)))
          (else runtime-props))))

;; Parallel build support: a fixed worker pool starts when the first job is
;; submitted, allowing native compilation to overlap with Scheme expansion.
;; Job dependencies are tracked via completion handles rather than blocked
;; threads.
(def (available-build-cores)
  (let* ((value (getenv "GERBIL_BUILD_CORES" #f))
         (configured (and value (string->number value))))
    (if (and (integer? configured) (> configured 0))
      configured
      (max 1 (##core-count)))))

(def __available-cores (available-build-cores))
(defstruct compile-executor (submit close abort))
(defstruct compile-job-handle (owner completed? failed? dependents))
(defstruct compile-job-record (body name handle remaining failed? weight))
(def __compile-executor #f)
(def __compile-executor-mx (make-mutex 'compile-executor-lifecycle))
(def __compile-executor-cleanups [])

(def (register-compile-executor-cleanup! thunk)
  (with-lock __compile-executor-mx
    (lambda ()
      (set! __compile-executor-cleanups
            (cons thunk __compile-executor-cleanups)))))

;; Shared single-source owned-mutex & condvar helpers (stage0-bootstrap-safe in gxc namespace).
(include "../runtime/smp-sync-impl.ss")

(def (open-compile-executor)
  (def mx (make-mutex 'compile-worker-pool))
  (def cv (make-condition-variable 'compile-worker-pool))
  (def front [])
  (def back [])
  (def closing? #f)
  (def active 0)
  (def first-error? #f)
  (def first-error #f)

  (def (broadcast!)
    (__runtime-cv-broadcast! cv))

  ;; Online LPT extraction: pop highest-weight job from ready list (O(1) head
  ;; pop when all queued weights are 0 so FIFO order is preserved for unweighted jobs).
  (def (pop-heaviest-ready!)
    (let ((head (car front))
          (tail (cdr front)))
      (if (null? tail)
        (begin
          (set! front [])
          head)
        (let loop ((rest tail) (best head) (best-w (compile-job-record-weight head)))
          (if (null? rest)
            (if (eq? best head)
              (begin
                (set! front tail)
                head)
              (let rebuild ((xs front) (acc []))
                (cond
                 ((null? xs) (set! front (reverse! acc)) best)
                 ((eq? (car xs) best)
                  (set! front (append (reverse! acc) (cdr xs)))
                  best)
                 (else (rebuild (cdr xs) (cons (car xs) acc))))))
            (let* ((cand (car rest))
                   (cw (compile-job-record-weight cand)))
              (if (fx> cw best-w)
                (loop (cdr rest) cand cw)
                (loop (cdr rest) best best-w))))))))

  (def (submit! thunk name dependencies (weight 0))
    (unless (and (list? dependencies) (andmap compile-job-handle? dependencies))
      (error "Invalid compiler task dependencies" name))
    (set! dependencies
          (foldr (lambda (dep result) (if (memq dep result) result (cons dep result)))
                 [] dependencies))
    (match (make-compile-job thunk name)
      ([body job-name]
       (let* ((handle (make-compile-job-handle mx #f #f []))
              (job (make-compile-job-record body job-name handle 0 #f (if (fixnum? weight) weight 0))))
         (with-lock mx
           (lambda ()
             (when (and closing? (not (memq (current-thread) workers)))
               (error "Compiler executor is closing" name))
             (for-each
              (lambda (dep)
                (unless (eq? (compile-job-handle-owner dep) mx)
                  (error "Compiler dependency belongs to a different executor" name)))
              dependencies)
             (let* ((waiting (filter (lambda (dep) (not (compile-job-handle-completed? dep)))
                                     dependencies))
                    (links (map (lambda (dep)
                                  (cons dep (cons job (compile-job-handle-dependents dep))))
                                waiting))
                    (queue (if (null? waiting) (cons job back) back)))
               (set! (compile-job-record-remaining job) (length waiting))
               (set! (compile-job-record-failed? job)
                     (ormap compile-job-handle-failed? dependencies))
               (for-each
                (lambda (entry)
                  (set! (compile-job-handle-dependents (car entry)) (cdr entry)))
                links)
               (set! back queue))))
         (broadcast!)
         handle))))

  ;; Async-interrupt-safe dequeue recording the claimed job into `job-box`
  ;; atomically alongside `active += 1` so the caller's `unwind-protect` never
  ;; leaks `active` or abandons `mx`.
  (def (next-job-into! job-box)
    (let loop ()
      (let* ((self (##current-thread))
             (state (##vector 0))
             (eh (##current-exception-handler))
             (res
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (__runtime-mx-unlock-if-held! mx self state)
                 (eh e))
               (lambda ()
                 (__runtime-mx-lock-into! mx self state)
                 (let wait ()
                   (cond
                    ((pair? back)
                     (set! front (append front (reverse! back)))
                     (set! back [])
                     (wait))
                    ((pair? front)
                     (let ()
                       (declare (not interrupts-enabled))
                       (let* ((job (pop-heaviest-ready!))
                              (pre-failed? (compile-job-record-failed? job)))
                         (set! active (fx1+ active))
                         (##vector-set! job-box 0 job)
                         (__runtime-mx-unlock-if-held! mx self state)
                         (cons job pre-failed?))))
                    ((and closing? (fxzero? active))
                     (__runtime-mx-unlock-if-held! mx self state)
                     #f)
                    (else
                     (let ()
                       (declare (not interrupts-enabled))
                       (##vector-set! state 0 3)
                       (__runtime-cv-wait! mx cv))
                     'retry)))))))
        (if (eq? res 'retry)
          (loop)
          res))))

  ;; Uninterruptible exactly-once job completion keyed on `done-box`.
  (def (complete-once! job done-box success? value)
    (let ((did-complete?
           (__runtime-mx-call-uninterruptible!
            mx
            (lambda ()
              (if (##vector-ref done-box 0)
                #f
                (begin
                  (##vector-set! done-box 0 #t)
                  (let* ((handle (compile-job-record-handle job))
                         (dependents (compile-job-handle-dependents handle))
                         (ready (filter (lambda (dep) (fx= (compile-job-record-remaining dep) 1))
                                        dependents))
                         (queue (append ready back)))
                    (when (and (not success?) (not first-error?))
                      (set! first-error? #t)
                      (set! first-error value))
                    (set! (compile-job-handle-completed? handle) #t)
                    (set! (compile-job-handle-failed? handle) (not success?))
                    (for-each
                     (lambda (dep)
                       (unless success? (set! (compile-job-record-failed? dep) #t))
                       (set! (compile-job-record-remaining dep)
                             (fx1- (compile-job-record-remaining dep))))
                     dependents)
                    (set! (compile-job-handle-dependents handle) [])
                    (set! back queue))
                  (set! active (fx1- active))
                  #t))))))
      (when did-complete?
        (broadcast!))))

  (def (worker)
    (let loop ()
      (let ((job-box (##vector #f))
            (done-box (##vector #f))
            (has-err-box (##vector #f))
            (err-box (##vector #f)))
        (let ((continue?
               (unwind-protect
                 (let ((entry (next-job-into! job-box)))
                   (if entry
                     (let ((job (car entry))
                           (pre-failed? (cdr entry)))
                       (with-catch
                        (lambda (err)
                          (##vector-set! has-err-box 0 #t)
                          (##vector-set! err-box 0 err))
                        (lambda ()
                          (unless pre-failed?
                            (with-verbose-mutex
                             (displayln "... execute compile job " (compile-job-record-name job)))
                            ((compile-job-record-body job)))))
                       (complete-once! job done-box
                                       (and (not pre-failed?) (not (##vector-ref has-err-box 0)))
                                       (##vector-ref err-box 0))
                       #t)
                     #f))
                 (let ((job (##vector-ref job-box 0)))
                   (when job
                     (complete-once! job done-box #f
                                     (if (##vector-ref has-err-box 0)
                                       (##vector-ref err-box 0)
                                       'compile-worker-aborted)))))))
          (when continue?
            (loop))))))

  ;; Spawn compiler executor workers in the process `system-thread-group` so
  ;; lazy initialization from inside an ephemeral `:std/sync/nursery` or
  ;; `:std/actor/nursery` worker does not bind the shared pool to that nursery's
  ;; thread-group teardown.
  (def workers
    (let (tg (system-thread-group))
      (map (lambda (index) (make-thread worker `(compile-worker ,index) tg))
           (iota (max 1 (available-build-cores))))))
  (for-each thread-start! workers)

  (def (close!)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (set! closing? #t)))
    (broadcast!)
    (let ((join-has-err? #f)
          (join-err #f))
      (for-each
       (lambda (w)
         (with-catch
          (lambda (e)
            (unless join-has-err?
              (set! join-has-err? #t)
              (set! join-err e)))
          (cut join! w)))
       workers)
      (let-values (((err? err)
                    (with-lock mx (lambda () (values first-error? first-error)))))
        (cond
         (err? (raise err))
         (join-has-err? (raise join-err))))))

  (def (abort!)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (set! closing? #t)
       (set! front [])
       (set! back [])))
    (broadcast!)
    (for-each
     (lambda (w)
       (with-catch void (cut join! w)))
     workers))

  (make-compile-executor submit! close! abort!))

(def (current-or-open-compile-executor)
  (with-lock __compile-executor-mx
    (lambda ()
      (unless __compile-executor
        (set! __compile-executor (open-compile-executor)))
      __compile-executor)))

(def (add-compile-job! thunk (name (current-compile-context)) (dependencies []) (weight 0))
  (let (executor (current-or-open-compile-executor))
    ((compile-executor-submit executor) thunk name dependencies weight)))

(def (execute-pending-compile-jobs!)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (when executor
      (unwind-protect
        ((compile-executor-close executor))
        (let (cleanups
              (with-lock __compile-executor-mx
                (lambda ()
                  (when (eq? __compile-executor executor)
                    (set! __compile-executor #f))
                  __compile-executor-cleanups)))
          (for-each (lambda (fn) (with-catch void fn)) cleanups))))))

(def (abort-pending-compile-jobs!)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (when executor
      (unwind-protect
        ((compile-executor-abort executor))
        (let (cleanups
              (with-lock __compile-executor-mx
                (lambda ()
                  (when (eq? __compile-executor executor)
                    (set! __compile-executor #f))
                  __compile-executor-cleanups)))
          (for-each (lambda (fn) (with-catch void fn)) cleanups))))))

(def (make-compile-job thunk name)
  ;; Capture compiler parameters at submission time so pooled workers observe
  ;; the same dynamic environment as per-job threads did.
  (let ((dir (current-directory))
        (target (current-compilation-target))
        (output-dir (current-compile-output-dir))
        (invoke-gsc (current-compile-invoke-gsc))
        (gsc-options (current-compile-gsc-options))
        (keep-scm (current-compile-keep-scm))
        (verbose (current-compile-verbose))
        (optimize (current-compile-optimize))
        (debug (current-compile-debug))
        (generate-ssxi (current-compile-generate-ssxi))
        (static (current-compile-static))
        (timestamp (current-compile-timestamp))
        (decls (current-compile-decls))
        (context (current-compile-context))
        (parallel (current-compile-parallel))
        (bundle-libdir (current-compile-bundle-libdir)))
    [(lambda ()
       (parameterize ((current-directory dir)
                      (current-compilation-target target)
                      (current-compile-output-dir output-dir)
                      (current-compile-invoke-gsc invoke-gsc)
                      (current-compile-gsc-options gsc-options)
                      (current-compile-keep-scm keep-scm)
                      (current-compile-verbose verbose)
                      (current-compile-optimize optimize)
                      (current-compile-debug debug)
                      (current-compile-generate-ssxi generate-ssxi)
                      (current-compile-static static)
                      (current-compile-timestamp timestamp)
                      (current-compile-decls decls)
                      (current-compile-context context)
                      (current-compile-parallel parallel)
                      (current-compile-bundle-libdir bundle-libdir))
         (thunk)))
     name]))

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
