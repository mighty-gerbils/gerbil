;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler: code generation
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash->list hash-fold hash-get hash-put!)
        "../core/expander"
        "../expander"
        "base"
        "method")
(export #t)

(def gambit-annotations
  '(not
    gambit-scheme
    ieee-scheme
    r4rs-scheme
    r5rs-scheme
    block
    separate
    core
    inline
    inline-primitives
    inlining-limit
    constant-fold
    lambda-lift
    standard-bindings
    extended-bindings
    run-time-bindings
    safe
    interrupts-enabled
    poll-on-return
    proper-tail-calls
    generative-lambda
    optimize-dead-local-variables
    optimize-dead-definitions
    generic
    fixnum
    flonum
    mostly-fixnum
    mostly-flonum
    mostly-fixnum-flonum
    debug
    debug-location
    debug-source
    debug-environments))

;; primitives that must remain checked, as they change to unchecked when (not safe)
(def checked-primitives
  '(##direct-structure-ref
    ##direct-structure-set!
    ##structure-ref
    ##structure-set!))

;; Give module bindings stable names before generating references. Visit
;; transformer definitions at their own phase so gensyms agree across files.
(defcompile-method (apply-collect-bindings)
  (::collect-bindings ::void) ()
  final:
  (%#begin         apply-begin%)
  (%#begin-syntax  apply-begin-syntax%)
  (%#module        apply-module%)
  (%#define-values collect-bindings-define-values%)
  (%#define-syntax collect-bindings-define-syntax%))

;; Gather nested module contexts for separate compilation. The caller supplies a
;; box and recovers the modules in reverse visitation order.
(defcompile-method (apply-lift-modules modules: modules)
  (::lift-modules ::void)
  (modules)
  final:
  (%#begin         apply-begin%)
  (%#module        lift-modules-module%))

;; Does this module need a runtime body? A module containing only syntax
;; definitions and directives can still have an interface.
(defcompile-method (apply-find-runtime-code) ::find-runtime-code ()
  final:
  (%#begin                   find-runtime-begin%)
  (%#begin-syntax            false-method)
  (%#begin-foreign           true-method)
  (%#begin-annotation        true-method)
  (%#module                  false-method)
  (%#import                  false-method)
  (%#export                  false-method)
  (%#provide                 false-method)
  (%#extern                  false-method)
  (%#define-values           true-method)
  (%#define-runtime          false-method)
  (%#define-syntax           false-method)
  (%#define-alias            false-method)
  (%#declare                 false-method)
  (%#lambda                       true-method)
  (%#case-lambda                  true-method)
  (%#let-values              true-method)
  (%#letrec-values           true-method)
  (%#letrec*-values          true-method)
  (%#quote                   true-method)
  (%#call                    true-method)
  (%#call-unchecked          true-method)
  (%#if                      true-method)
  (%#ref                     true-method)
  (%#set!                    true-method)
  (%#struct-instance?        true-method)
  (%#struct-direct-instance? true-method)
  (%#struct-ref              true-method)
  (%#struct-set!             true-method)
  (%#struct-direct-ref       true-method)
  (%#struct-direct-set!      true-method)
  (%#struct-unchecked-ref    true-method)
  (%#struct-unchecked-set!   true-method))

;; Look through wrappers in result position to find a lambda that can take the
;; name of its enclosing definition.
(defcompile-method (apply-find-lambda-expression) (::find-lambda-expression ::false) ()
  final:
  (%#begin                   apply-last-begin%)
  (%#begin-annotation        apply-begin-annotation%)
  (%#lambda                       identity-method)
  (%#case-lambda                  identity-method)
  (%#let-values              apply-body-last-let-values%)
  (%#letrec-values           apply-body-last-let-values%)
  (%#letrec*-values          apply-body-last-let-values%))

;; Return an exact value count or #f. A known count lets a receiver omit the
;; dynamic arity test and select the appropriate extraction code.
(defcompile-method (apply-count-values) (::count-values ::false-expression) ()
  final:
  (%#begin                   apply-last-begin%)
  (%#begin-annotation        count-values-annotation%)
  (%#lambda                       count-values-single%)
  (%#case-lambda                  count-values-single%)
  (%#let-values              apply-body-last-let-values%)
  (%#letrec-values           apply-body-last-let-values%)
  (%#letrec*-values          apply-body-last-let-values%)
  (%#quote                   count-values-single%)
  (%#call                    count-values-call%)
  (%#call-unchecked          count-values-call%)
  (%#if                      count-values-if%))

;; Use an empty begin as the neutral element for code generation. Each generator
;; opts into the forms that belong in its output file.
(defcompile-method #f ::generate-runtime-empty ()
  (%#begin                   generate-runtime-empty)
  (%#begin-syntax            generate-runtime-empty)
  (%#begin-foreign           generate-runtime-empty)
  (%#begin-annotation        generate-runtime-empty)
  (%#module                  generate-runtime-empty)
  (%#import                  generate-runtime-empty)
  (%#export                  generate-runtime-empty)
  (%#provide                 generate-runtime-empty)
  (%#extern                  generate-runtime-empty)
  (%#define-values           generate-runtime-empty)
  (%#define-syntax           generate-runtime-empty)
  (%#define-alias            generate-runtime-empty)
  (%#define-runtime          generate-runtime-empty)
  (%#declare                 generate-runtime-empty)
  (%#lambda                       generate-runtime-empty)
  (%#case-lambda                  generate-runtime-empty)
  (%#let-values              generate-runtime-empty)
  (%#letrec-values           generate-runtime-empty)
  (%#letrec*-values          generate-runtime-empty)
  (%#quote                   generate-runtime-empty)
  (%#call                    generate-runtime-empty)
  (%#call-unchecked          generate-runtime-empty)
  (%#if                      generate-runtime-empty)
  (%#ref                     generate-runtime-empty)
  (%#set!                    generate-runtime-empty)
  (%#struct-instance?        generate-runtime-empty)
  (%#struct-direct-instance? generate-runtime-empty)
  (%#struct-ref              generate-runtime-empty)
  (%#struct-set!             generate-runtime-empty)
  (%#struct-direct-ref       generate-runtime-empty)
  (%#struct-direct-set!      generate-runtime-empty)
  (%#struct-unchecked-ref    generate-runtime-empty)
  (%#struct-unchecked-set!   generate-runtime-empty))

;; Generate the loader separately so importing dependencies and running the
;; module body remain distinct steps.
(defcompile-method (apply-generate-loader) (::generate-loader ::generate-runtime-empty)
  ()
  final:
  (%#begin                   generate-runtime-begin%)
  (%#import                  generate-runtime-loader-import%))

;; Translate expanded forms into Gambit Scheme. Each handler returns a datum
;; ready for the surrounding form to splice into its output.
(defcompile-method (apply-generate-runtime) (::generate-runtime ::generate-runtime-empty)
  ()
  (%#begin                   generate-runtime-begin%)
  (%#begin-foreign           generate-runtime-begin-foreign%)
  (%#begin-annotation        generate-runtime-begin-annotation%)
  (%#define-values           generate-runtime-define-values%)
  (%#declare                 generate-runtime-declare%)
  (%#lambda                       generate-runtime-lambda%)
  (%#case-lambda                  generate-runtime-case-lambda%)
  (%#let-values              generate-runtime-let-values%)
  (%#letrec-values           generate-runtime-letrec-values%)
  (%#letrec*-values          generate-runtime-letrec*-values%)
  (%#quote                   generate-runtime-quote%)
  (%#quote-syntax            generate-runtime-quote-syntax%)
  (%#call                    generate-runtime-call%)
  (%#call-unchecked          generate-runtime-call-unchecked%)
  (%#if                      generate-runtime-if%)
  (%#ref                     generate-runtime-ref%)
  (%#set!                    generate-runtime-setq%)
  (%#struct-instance?        generate-runtime-struct-instancep%)
  (%#struct-direct-instance? generate-runtime-struct-direct-instancep%)
  (%#struct-ref              generate-runtime-struct-ref%)
  (%#struct-set!             generate-runtime-struct-setq%)
  (%#struct-direct-ref       generate-runtime-struct-direct-ref%)
  (%#struct-direct-set!      generate-runtime-struct-direct-setq%)
  (%#struct-unchecked-ref    generate-runtime-struct-unchecked-ref%)
  (%#struct-unchecked-set!   generate-runtime-struct-unchecked-setq%))

;; Transformer code uses the runtime generator too. Its definitions may already
;; carry the external names assigned during interface generation.
(defcompile-method (apply-generate-runtime-phi) (::generate-runtime-phi
                                                 ::generate-runtime)
  ()
  final:
  (%#define-runtime generate-runtime-phi-define-runtime%))

;; Collect both reads and assignment targets under their resolved binding IDs.
(defcompile-method (apply-collect-expression-refs table: table)
  (::collect-expression-refs ::walk-expression)
  ((table : HashTable))
  (%#ref  collect-refs-ref%)
  (%#set! collect-refs-setq%))

;; Read the state at the concrete visitor's slot offset before sharing the handler.
(defrule (meta-state-method klass handler)
  (lambda ((self :- klass) stx) (handler self.state stx)))

;; Build the .ssi forms that let an importing expander recreate the module's
;; bindings. The shared state accumulates code to compile separately.
(defcompile-method (apply-generate-meta state: state) (::generate-meta ::void-expression)
  (state)
  final:
  (%#begin          generate-meta-begin%)
  (%#begin-syntax   (meta-state-method ::generate-meta generate-meta-begin-syntax%))
  (%#module         generate-meta-module%)
  (%#import         generate-meta-import%)
  (%#export         generate-meta-export%)
  (%#provide        generate-meta-provide%)
  (%#extern         generate-meta-extern%)
  (%#define-values  generate-meta-define-values%)
  (%#define-syntax  (meta-state-method ::generate-meta generate-meta-define-syntax%))
  (%#define-alias   generate-meta-define-alias%)
  (%#define-runtime generate-meta-define-runtime%)
  (%#begin-foreign  void-method)
  (%#declare        void-method))

;; Split a higher phase into declarations for the importer and executable forms
;; for the current phase block.
(defcompile-method (apply-generate-meta-phi state: state) ::generate-meta-phi
  (state)
  final:
  (%#begin                   generate-meta-begin%)
  (%#begin-syntax            (meta-state-method ::generate-meta-phi generate-meta-begin-syntax%))
  (%#define-syntax           (meta-state-method ::generate-meta-phi generate-meta-define-syntax%))
  (%#define-alias            generate-meta-define-alias%)
  (%#define-values           generate-meta-phi-define-values%)
  (%#begin-annotation        generate-meta-phi-expr)
  (%#lambda                       generate-meta-phi-expr)
  (%#case-lambda                  generate-meta-phi-expr)
  (%#let-values              generate-meta-phi-expr)
  (%#letrec-values           generate-meta-phi-expr)
  (%#letrec*-values          generate-meta-phi-expr)
  (%#quote                   generate-meta-phi-expr)
  (%#quote-syntax            generate-meta-phi-expr)
  (%#call                    generate-meta-phi-expr)
  (%#call-unchecked          generate-meta-phi-expr)
  (%#if                      generate-meta-phi-expr)
  (%#ref                     generate-meta-phi-expr)
  (%#set!                    generate-meta-phi-expr)
  (%#struct-instance?        generate-meta-phi-expr)
  (%#struct-direct-instance? generate-meta-phi-expr)
  (%#struct-ref              generate-meta-phi-expr)
  (%#struct-set!             generate-meta-phi-expr)
  (%#struct-direct-ref       generate-meta-phi-expr)
  (%#struct-direct-set!      generate-meta-phi-expr)
  (%#struct-unchecked-ref    generate-meta-phi-expr)
  (%#struct-unchecked-set!   generate-meta-phi-expr)
  (%#declare                 void-method))

;;; Method implementations

;;; collect-bindings
;; Register each named result, including a rest binding. Ignored positions need
;; no runtime name.
(def (collect-bindings-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (stx-for-each
      (lambda (bind)
        (when (identifier? bind)
          (add-module-binding! bind #f)))
      #'hd))))

;; Mark the name as a syntax binding so references can distinguish it from a
;; value binding with the same spelling.
(def (collect-bindings-define-syntax% self stx)
  (ast-case stx ()
    ((_ id expr)
     (add-module-binding! #'id #t))))

;;; lift-modules
;; Save the enclosing module before visiting any modules nested inside it.
(def (lift-modules-module% (self :- ::lift-modules) stx)
  (ast-case stx ()
    ((_ id . body)
     (let (ctx (compile-syntax-local-e #'id))
       (set! (box self.modules)
         (cons ctx (unbox self.modules)))
       (parameterize ((current-expander-context ctx))
         (compile-e self (module-context-code ctx)))))))

;;; runtime code generation
(defrules with-primitive-bind+args ()
  ((_ (bind args init) body ...)
   (let lp ((rest init)
            (bind [])
            (args []))
     (match rest
       ([e . rest]
        (ast-case e (%#quote %#ref)
          ((%#ref _)
           (lp rest bind (cons (compile-e e) args)))
          ((%#quote _)
           (lp rest bind (cons (compile-e e) args)))
          (_
           (let (tmp (make-symbol (gensym '__tmp)))
             (lp rest (cons [tmp (compile-e e)] bind) (cons tmp args))))))
       (else body ...)))))

(def (current-compile-decls-unsafe?)
  (alet (decls (current-compile-decls))
    (let lp ((rest decls))
      (match rest
        ([decl . decls]
         (cond
          ((equal? decl '(not safe)) #t)
          ((equal? decl '(safe)) #f)
          (else (lp decls))))
        (else #f)))))

(def (add-module-binding! id syntax?)
  (let ((eid (binding-id (compile-resolve-identifier id)))
        (ht (symbol-table-bindings (current-compile-symbol-table))))
    (unless (interned-symbol? eid)
      (hash-put! ht eid
                 (hidden-module-binding-id eid syntax? (current-expander-phi)
                                           (current-expander-context))))))

;; Leave no executable forms when the enclosing begin is flattened.
(def (generate-runtime-empty self stx)
  '(begin))

;; Flatten nested sequences. Only the final literal or reference contributes a
;; value, but calls in earlier positions must still run.
(def (generate-runtime-begin% self stx)
  (def (simplify body)
    (let lp ((rest body) (r []))
      (match rest
        ([hd . rest]
         (match hd
           (['begin . exprs]
            (lp (append exprs rest) r))
           (['quote _]
            (if (null? rest)
              (lp rest (cons hd r))
              (lp rest r)))
           ((? symbol?)
            (if (null? rest)
              (lp rest (cons hd r))
              (lp rest r)))
           (else
            (lp rest (cons hd r)))))
        (else
         (reverse r)))))

  (ast-case stx ()
    ((_ . body)
     (let* ((body (map (cut compile-e self <>) #'body))
            (body (simplify body)))
       (if (fx= (length body) 1)
         (car body)
         ['begin body ...])))))

;; Foreign forms are already backend code. Strip syntax context and splice the
;; forms directly into the sequence.
(def (generate-runtime-begin-foreign% self stx)
  (ast-case stx ()
    ((_ . body)
     ['begin (syntax->datum #'body) ...])))

;; Pragmas are consumed by gxc. Keep neighboring Gambit declarations intact.
(def (backend-declarations decls)
  (filter-map (lambda (decl)
                (ast-case decl (pragma)
                  ((pragma . _) #f)
                  (_ (syntax->datum decl))))
              decls))

;; Consume compiler annotations here. Gambit declarations also affect how the
;; enclosed expression is generated, so install them while descending.
(def (generate-runtime-begin-annotation% self stx)
  ;; Source verification discharges proof annotations even at -O0.
  (ast-case stx ()
    ((_ ann expr)
     (identifier? #'ann) ; context annotation mark
     ;; TODO track the annotation context in parameter
     (compile-e self #'expr))
    ((_ (ann . _) _)
     ;; (@kw-entry key ...)
     (and (current-compile-keyword-entries) (keyword-entry-parts stx))
     (generate-runtime-keyword-entry self (keyword-entry-parts stx)))
    ((_ (ann param ...) expr)
     (and (identifier? #'ann) ; extended optimizer annotation?
          (not (memq (stx-e #'ann) gambit-annotations)))
     (if (memq (stx-e #'ann) '(@inline))
       ;; optimizer declaration, skip
       '(begin)
       ;; other annotations
       (compile-e self #'expr)))
    ((_ ann expr)
     (let (decls (backend-declarations #'ann))
       (if (null? decls)
         (compile-e self #'expr)
         (parameterize ((current-compile-decls (append decls (current-compile-decls))))
           ['begin ['declare decls ...]
                   (compile-e self #'expr)]))))))

;; Record the declaration for subsequent forms and emit it for Gambit.
(def (generate-runtime-declare% self stx)
  (ast-case stx ()
    ((_ . decls)
     (let (decls (backend-declarations #'decls))
       (if (null? decls)
         '(begin)
         (begin
           (current-compile-decls (append decls (current-compile-decls)))
           ['declare decls ...]))))))

;; Give a single definition its runtime name. For destructuring, evaluate the
;; producer once and bind each requested position from that result.
(def (generate-runtime-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (ast-case #'hd ()
       ((#f)
        (compile-e self #'expr))
       ((id)
        (let (eid (generate-runtime-binding-id #'id))
          (alet (lambda-expr (apply-find-lambda-expression #'expr))
            (hash-put! (current-compile-runtime-names) lambda-expr eid))
          (note-keyword-entry! #'id #'expr)
          ['define eid (compile-e self #'expr)]))
       (_
        (let* ((tmp (generate-runtime-temporary #t))
               (count (apply-count-values #'expr))
               (body
                (let lp ((rest #'hd) (k 0) (r []))
                  (ast-case rest ()
                    ((#f . rest)
                     (lp #'rest (fx1+ k) r))
                    ((id . rest)
                     (lp #'rest (fx1+ k)
                         (cons ['define (generate-runtime-binding-id #'id)
                                 (generate-runtime-values-ref tmp k #'rest count)]
                               r)))
                    (id
                     (identifier? #'id)
                     (foldl cons
                            [['define (generate-runtime-binding-id #'id)
                               (generate-runtime-values->list tmp k count)]]
                            r))
                    (_ (reverse r))))))
          ['begin
           ['define tmp (compile-e self #'expr)]
           (generate-runtime-check-values tmp #'hd #'expr count)
           body ...]))))))

(def (generate-runtime-check-values vals hd expr (count (apply-count-values expr)))
  (cond
   (count
    (let ((len (stx-length hd))
          (cmp (if (stx-list? hd) fx= fx>=)))
      (if (cmp count len)
        #!void
        (raise-compile-error "Value count mismatch" expr hd))))
   (else
    (let* ((len (stx-length hd))
           (cmp (if (stx-list? hd) '##fx= '##fx>=))
           (errmsg
            (string-append
             (if (stx-list? hd)
               "Context expects "
               "Context expects at least ")
             (number->string len)
             " values"))
           (count (generate-runtime-temporary)))
      (if (and (not (stx-list? hd)) (fx= len 0))
        #!void
        ['let [[count (generate-runtime-values-count vals)]]
          ['if ['not [cmp count len]]
            ['error errmsg count]]])))))

(def (generate-runtime-values-count var)
  ['if ['##values? var] ['##values-length var] 1])

(def (generate-runtime-values-ref var i rest (count #f))
  (if (and (not count) (fx= i 0) (not (stx-pair? rest)))
    ['if ['##values? var] ['##values-ref var 0] var]
    (if (and count (fx= count 1)) var ['##values-ref var i])))

(def (generate-runtime-values->list var i (count #f))
  (cond
   (count
    (cond
     ((fx= i count) '(quote ()))
     ((fx= (fx1+ i) count) ['list (generate-runtime-values-ref var i #f count)])
     ((fxzero? i) ['##values->list var])
     (else ['##list-tail ['##values->list var] i])))
   ((fx= i 0)
    ['if ['##values? var] ['##values->list var] ['list var]])
   ((fx= i 1)
    ['if ['##values? var] ['##cdr ['##values->list var]] '(quote ())])
   (else
    ['##list-tail ['##values->list var] i])))

;; Use the same formal translation for a standalone lambda and an arm of a
;; case-lambda.
(def (generate-runtime-lambda% self stx)
  (cond
   ((generate-runtime-keyword-dispatch self stx))
   (else
    (ast-case stx ()
      ((_ hd body)
       (generate-runtime-lambda-form self #'hd #'body))))))

;; A lambda with keywords expands to three procedures: `main` takes a table or #f, the values of the
;; keywords and the positional arguments. The entry takes a table and the positional arguments, and
;; calls `main`. The last one is the procedure itself, which makes that table with keyword-dispatch.
;;
;; That's slow, so here it calls the entry with the vector of the accepted keywords and the list of
;; its arguments instead, and the entry looks for the keywords itself. It does that for positional
;; arguments that are followed by different accepted keywords, and leaves the rest, such as
;; #!key or an error, to keyword-dispatch.
;;
;; The expander marks such an entry with (@kw-entry key ...), see make-dispatch in
;; core/sugar.ss. `main` is taken from the call in its body, as the optimizer renames it
;; there when it lifts the entry. Returns [keys main], or #f.
(def (keyword-entry-parts stx)
  (ast-case stx (%#begin-annotation %#lambda %#ref @kw-entry)
    ((%#begin-annotation (@kw-entry key ...)
                         (%#lambda (_ . _) (call (%#ref -apply) main . _)))
     (and (call-form? #'call)
          (apply-identifier? #'-apply)
          (stx-pair? #'(key ...))
          (andmap stx-keyword? #'(key ...)))
     [(map stx-e #'(key ...)) #'main])
    (_ #f)))

;; The body of an entry without its mark, for the optimizer.
(def (keyword-entry-body stx)
  (ast-case stx (%#begin-annotation @kw-entry)
    ((%#begin-annotation (@kw-entry . _) body) #'body)
    (_ stx)))

;; the optimizer replaces calls of procedures it knows
(def (call-form? id)
  (and (identifier? id) (memq (stx-e id) '(%#call %#call-unchecked)) #t))
(def (apply-identifier? id)
  (or (runtime-identifier=? id 'apply) (runtime-identifier=? id '##apply)))

;; Whether the value of `expr` is an entry, which can be in the scope of its `main`
(def (keyword-entry? expr)
  (or (and (keyword-entry-parts expr) #t)
      (ast-case expr (%#let-values %#begin-annotation)
        ((%#let-values _ body) (keyword-entry? #'body))
        ((%#begin-annotation _ body) (keyword-entry? #'body))
        (_ #f))))

;; This has to come before the code that refers to `id`.
(def (note-keyword-entry! id expr)
  (when (and (current-compile-keyword-entries) (identifier? id) (keyword-entry? expr))
    (hash-put! (current-compile-keyword-entries) (generate-runtime-binding-id id) #t)))

(def (generate-runtime-keyword-dispatch self stx)
  (ast-case stx (%#lambda %#ref %#quote)
    ((%#lambda args (call (%#ref -apply) (%#ref -keyword-dispatch) (%#quote table)
                          (%#ref entry) (%#ref -args)))
     (and (current-compile-keyword-entries)
          (call-form? #'call)
          (identifier? #'args)
          (apply-identifier? #'-apply)
          (runtime-identifier=? #'-keyword-dispatch 'keyword-dispatch)
          (compile-free-identifier=? #'args #'-args)
          ;; it's #f if all keywords are accepted
          (vector? (stx-e #'table))
          (hash-get (current-compile-keyword-entries) (generate-runtime-binding-id #'entry)))
     (let (args (generate-runtime-binding-id* #'args))
       ['lambda args
         [(compile-e self #'(%#ref entry)) (compile-e self #'(%#quote table)) args]]))
    (_ #f)))

;; Use a literal default so gsc never treats an explicit absent-obj as
;; an omitted argument when it splits nonconstant defaults.
(def missing-argument '(quote #!missing-argument))

;; The wrapper passes the keyword vector and its argument list. Keep the
;; list in a fixed slot to avoid wrapping it in another rest list. On a
;; fallback keyword-dispatch calls this same entry with a table followed
;; by positional arguments, so we emit the table lookups just once.
(def (generate-runtime-keyword-entry self parts)
  (with ([keys main] parts)
    (let* ((vals (map (lambda (_) (generate-runtime-temporary)) keys))
           (main (compile-e self main))
           (entry (generate-runtime-temporary))
           (table (generate-runtime-temporary))
           (rest-args (generate-runtime-temporary))
           (args (generate-runtime-temporary))
           (position-loop (generate-runtime-temporary))
           (keyword-loop (generate-runtime-temporary))
           (rest (generate-runtime-temporary))
           (last (generate-runtime-temporary))
           (key (generate-runtime-temporary))
           (more (generate-runtime-temporary))
           (slow ['##apply 'keyword-dispatch table entry args]))
      (def (scan)
        ;; `last` is the last pair of the positional arguments
        ['let position-loop [[rest args] [last #f]]
          ['cond
           [['##not ['##pair? rest]]
            ['##apply main #f (map (lambda (_) 'absent-value) keys) ... args]]
           [['##keyword? ['##car rest]]
            ['let keyword-loop [[rest rest] (map (cut list <> 'absent-value) vals) ...]
              ['if ['##pair? rest]
                ['let [[key ['##car rest]] [more ['##cdr rest]]]
                  ['cond
                   [['##not ['##pair? more]] slow]
                   (map (lambda (k val)
                          [['and ['##eq? key ['quote k]] ['##eq? val 'absent-value]]
                           [keyword-loop
                            ['##cdr more]
                            (map (lambda (v) (if (eq? v val) ['##car more] v)) vals) ...]])
                        keys vals) ...
                   ['else slow]]]
                ['if last
                  ;; the list was made for this call
                  ['begin ['##set-cdr! last ['quote []]]
                          ['##apply main #f vals ... args]]
                  [main #f vals ...]]]]]
           [['or ['##eq? ['##car rest] ['quote '#!key]] ['##eq? ['##car rest] ['quote '#!rest]]]
            slow]
           ['else [position-loop ['##cdr rest] rest]]]])
      (def (with-table)
        ['##apply main table
                  (map (lambda (k) ['symbolic-table-ref table ['quote k] 'absent-value]) keys) ...
                  ['if ['##eq? args missing-argument] rest-args ['##cons args rest-args]]])
      ['letrec [[entry ['lambda [table '#!optional [args missing-argument] '#!rest rest-args]
                         ['if ['##vector? table] (scan) (with-table)]]]]
        entry])))

(def (generate-runtime-lambda-form self hd body)
  (let* ((hd (generate-runtime-lambda-head hd))
         (body (compile-e self body))
         (body
          (match body
            (['begin . exprs] exprs)
            (else [body]))))
    ['lambda hd body ...]))

(def (generate-runtime-lambda-head hd)
  (stx-map generate-runtime-binding-id* hd))

;; Recognize arms that only forward their arguments in order. A forwarding
;; target that is itself a formal cannot be lifted out of the arm.
(def (generate-runtime-case-lambda% self stx)
  (def (dispatch-case? hd body)
    (let (form [hd body])
      (ast-case form (%#call %#ref)
        (((arg ...) (%#call (%#ref rator) (%#ref xarg) ...))
         (and (identifier-list? #'(arg ...))
              (fx= (length #'(arg ...)) (length #'(xarg ...)))
              (andmap compile-free-identifier=? #'(arg ...) #'(xarg ...))
              (not (find (cut compile-free-identifier=? <> #'rator) #'(arg ...))))
         #t)
        (((arg ... . rest) (%#call (%#ref -apply) (%#ref rator) (%#ref xarg) ... (%#ref xrest)))
         (and (identifier-list? #'(arg ...))
              (identifier? #'rest)
              (runtime-identifier=? #'-apply 'apply)
              (fx= (length #'(arg ...)) (length  #'(xarg ...)))
              (andmap compile-free-identifier=? #'(arg ...) #'(xarg ...))
              (compile-free-identifier=? #'rest #'xrest)
              (not (find (cut compile-free-identifier=? <> #'rator) #'(arg ... rest))))
         #t)
        ((args (%#call (%#ref -apply) (%#ref rator) (%#ref xargs)))
         (and (identifier? #'args)
              (runtime-identifier=? #'-apply 'apply)
              (compile-free-identifier=? #'args #'xargs)
              (not (compile-free-identifier=? #'rator #'args)))
         #t)
        (_ #f))))

  (def (dispatch-case-e hd body)
    (let (form [hd body])
      (ast-case form (%#call %#ref)
        (((arg ...) (%#call (%#ref rator) (%#ref xarg) ...))
         (compile-e self #'(%#ref rator)))
        (((arg ... . rest) (%#call (%#ref -apply) (%#ref rator) . _))
         (compile-e self #'(%#ref rator)))
        ((args (%#call (%#ref -apply) (%#ref rator) _))
         (compile-e self #'(%#ref rator))))))

  (def (generate1 args arglen hd body)
    (let* ((len (stx-length hd))
           (condition
            (cond
             ((stx-list? hd)
              ['##fx= arglen len])
             ((> len 0)
              ['##fx>= arglen len])
             (else #t)))
           (dispatch
            (if (dispatch-case? hd body)
              (dispatch-case-e hd body)
              (generate-runtime-lambda-form self hd body))))
      [condition ['apply dispatch args]]))

  ;; Preserve first-match dispatch. Fixed arities must be consecutive and
  ;; increasing. A final rest arm can also overlap the last fixed arity,
  ;; in which case only a nonempty rest selects it.
  (def (consecutive-arity hds)
    (let* ((first (car hds)) (start (stx-length first)))
      (and (stx-list? first)
           (pair? (cdr hds))
           (let loop ((rest (cdr hds)) (n (fx1+ start)))
             (match rest
               ([] start)
               ([hd . rest]
                (let (len (stx-length hd))
                  (if (stx-list? hd)
                    (and (fx= len n) (loop rest (fx1+ n)))
                    (and (null? rest) (fx<= (fx1- n) len n) start)))))))))

  ;; Let Gambit fill missing slots without allocating an argument list. Keep
  ;; defaults in the original arms so they see the earlier parameters.
  (def (generate-optional start hds bodies)
    (let* ((last-hd (last hds))
           (rest? (not (stx-list? last-hd)))
           (params (map (lambda (_) (generate-runtime-temporary)) (iota (stx-length last-hd))))
           (rest (and rest? (generate-runtime-temporary))))
      (def (arm hd body)
        (let (args (take params (stx-length hd)))
          (cond
           ((not (stx-list? hd))
            [(generate-runtime-lambda-form self (proper hd) body) args ... rest])
           ((dispatch-case? hd body)
            [(dispatch-case-e hd body) args ...])
           (else
            [(generate-runtime-lambda-form self hd body) args ...]))))
      (def (proper hd)
        (ast-case hd ()
          ((id . tail) (cons #'id (proper #'tail)))
          (id [#'id])))
      ['lambda [(take params start) ...
                (if (fx> (length params) start)
                  ['#!optional (map (cut list <> missing-argument) (drop params start)) ...]
                  []) ...
                (if rest? ['#!rest rest] []) ...]
        ['cond
         (let loop ((hds hds) (bodies bodies))
           (match hds
             ([hd] [['else (arm hd (car bodies))]])
             ([hd . rest-hds]
              (let (n (stx-length hd))
                (cons [(if (fx< n (length params))
                         ['##eq? (list-ref params n) missing-argument]
                         ['##null? rest])
                       (arm hd (car bodies))]
                      (loop rest-hds (cdr bodies))))))) ...]]))

  (def (generate-general hds bodies)
    (let ((args (generate-runtime-temporary))
          (arglen (generate-runtime-temporary))
          (name (or (hash-get (current-compile-runtime-names) stx)
                    '(quote case-lambda-dispatch))))
      ['lambda args
        ['let [[arglen ['##length args]]]
          ['cond
           (map (cut generate1 args arglen <> <>) hds bodies) ...
           ['else
            ['##raise-wrong-number-of-arguments-exception name args]]]]]))

  (ast-case stx ()
    ((_ (hd body) ...)
     (let* ((hds #'(hd ...))
            (bodies #'(body ...))
            (start (and (eq? (current-compilation-target) 'C)
                        (pair? hds)
                        (consecutive-arity hds))))
       (if start
         (generate-optional start hds bodies)
         (generate-general hds bodies))))))

;; Use a plain let for simple bindings. For parallel destructuring, stage the
;; results before making any of the new names visible to the body.
(def (generate-runtime-let-values% self stx (compiled-body? #f))
  (def (generate-simple hd body)
    (coalesce-boolean
     (simplify-let
      (generate-runtime-simple-let self 'let hd body compiled-body?))))

  (def (coalesce-boolean code)
    (if (current-compile-boolean-context)
      (match code
        (['let [[id expr1]] ['if (eq? id) (eq? id) expr2]]
         (match expr2
           (['or . exprs]
            ['or expr1 . exprs])
           (else
            ['or expr1 expr2])))
        (else code))
      code))

  (def (simplify-let code)
    (match code
      (['let [] expr]
       expr)
      (['let [[id expr]] ['let [] . body]]
       ['let [[id expr]] . body])
      (['let [[id1 expr1]] ['let [[id2 expr2]] . body]]
       ['let* [[id1 expr1] [id2 expr2]] . body])
      (['let [[id1 expr1]] ['let* bind . body]]
       ['let* [[id1 expr1] . bind] . body])
      (else code)))

  (def (generate-values hd body)
    (let lp ((rest hd) (bind []) (check []) (post []))
      (ast-case rest ()
        ((bind-hd . rest)
         (ast-case #'bind-hd ()
           (((id) expr)
            (let ((eid (generate-runtime-binding-id* #'id))
                  (expr (compile-e self #'expr)))
              (lp #'rest (cons [eid expr] bind) check post)))
           ((hd expr)
            (let* ((vals (generate-runtime-temporary))
                   (count (apply-count-values #'expr))
                   (check-values (generate-runtime-check-values vals #'hd #'expr count))
                   (refs (generate-runtime-let-values-bind vals #'hd count))
                   (expr (compile-e self #'expr)))
              (lp #'rest
                  (cons [vals expr] bind)
                  (cons check-values check)
                  (cons refs post))))))
        (_ (let* ((body (if compiled-body? body (compile-e self body)))
                  (body (generate-values-post post body))
                  (body (generate-values-check check body)))
             ['let (reverse bind) body])))))

  (def (generate-values-post post body)
    (let lp ((rest post) (body body))
      (match rest
        ([bind . rest]
         (lp rest ['let bind body]))
        (else body))))

  (def (generate-values-check check body)
    ['begin (reverse check) ... body])

  (ast-case stx ()
    ((_ hd body)
     (if (generate-runtime-simple-let? #'hd)
       (generate-simple #'hd #'body)
       (generate-values #'hd #'body)))))

(def (generate-runtime-let-values-bind vals hd (count #f))
  (let lp ((rest hd) (k 0) (r []))
    (ast-case rest ()
      ((#f . rest)
       (lp #'rest (fx1+ k) r))
      ((id . rest)
       (lp #'rest
           (fx1+ k)
           (cons [(generate-runtime-binding-id #'id)
                  (generate-runtime-values-ref vals k #'rest count)]
                 r)))
      (tail
       (identifier? #'tail)
       (foldl cons
              [[(generate-runtime-binding-id #'tail)
                (generate-runtime-values->list vals k count)]]
              r))
      (_ (reverse r)))))

;; Allocate recursive bindings together and defer extraction from multiple
;; values until the producers have run.
(def (generate-runtime-letrec-values% self stx (compiled-body? #f))
  (def (generate-simple hd body)
    (generate-runtime-simple-let self 'letrec hd body compiled-body?))

  (def (generate-values hd body)
    (let lp ((rest hd) (bind []) (check []) (post []))
      (ast-case rest ()
        ((bind-hd . rest)
         (ast-case #'bind-hd ()
           (((id) expr)
            (let ((eid (generate-runtime-binding-id* #'id))
                  (expr (compile-e self #'expr)))
              (lp #'rest (cons [eid expr] bind) check post)))
           ((hd expr)
            (let* ((vals (generate-runtime-temporary))
                   (count (apply-count-values #'expr))
                   (check-values (generate-runtime-check-values vals #'hd #'expr count))
                   (refs (generate-runtime-let-values-bind vals #'hd count))
                   (expr (compile-e self #'expr)))
              (lp #'rest
                  (foldl cons
                         (cons [vals expr] bind)
                         (map (match <> ([eid _] [eid #!void])) refs))
                  (cons check-values check)
                  (foldl cons refs post))))))
        (_ (let* ((body (if compiled-body? body (compile-e self body)))
                  (body (generate-values-post post body))
                  (body (generate-values-check check body)))
              ['letrec (reverse bind) body])))))

  (def (generate-values-check check body)
    ['begin (reverse check) ... body])

  (def (generate-values-post post body)
    ['begin (map (cut cons 'set! <>) (reverse post)) ... body])

  (ast-case stx ()
    ((_ hd body)
     (if (generate-runtime-simple-let? #'hd)
       (generate-simple #'hd #'body)
       (generate-values #'hd #'body)))))

;; Check and unpack each result in sequence so the next initializer can refer to
;; all preceding bindings.
(def (generate-runtime-letrec*-values% self stx)
  (def (generate-values hd body)
    (let lp ((rest hd) (bind []))
      (match rest
        ([hd-bind . rest]
         (ast-case hd-bind ()
           (((id) expr)
            (let ((eid (generate-runtime-binding-id* #'id))
                  (expr (compile-e self #'expr)))
              (lp rest (cons [eid expr] bind))))
           ((hd expr)
            (let* ((vals (generate-runtime-temporary))
                   (tmp  (generate-runtime-temporary))
                   (count (apply-count-values #'expr))
                   (check-values (generate-runtime-check-values tmp #'hd #'expr count))
                   (refs (generate-runtime-let-values-bind vals #'hd count))
                   (expr (compile-e self #'expr)))
              (lp rest
                  (foldl cons
                         (cons [vals ['let [[tmp expr]] check-values tmp]]
                               bind)
                         refs))))))
        (else
         (let ((bind (reverse bind))
               (body (compile-e self body)))
           ['letrec* bind body])))))

  (def (generate-letrec? hd)
    (let lp ((rest hd))
      (match rest
        ([hd-bind . rest]
         (ast-case hd-bind ()
           (((id) expr)
            (and (is-lambda-expr? #'expr)
                 (lp rest)))))
        (else #t))))

  (def (is-lambda-expr? expr)
    (ast-case expr (%#lambda)
      ((%#lambda hd . body) #t)
      (_ #f)))

  (ast-case stx ()
    ((_ hd body)
     (if (generate-runtime-simple-let? #'hd)
       (if (generate-letrec? #'hd)
         (generate-runtime-simple-let self 'letrec #'hd #'body #f)
         (generate-runtime-simple-let self 'letrec* #'hd #'body #f))
       (generate-values #'hd #'body)))))

(def (generate-runtime-simple-let? hd)
  (let lp ((rest hd))
    (match rest
      ([[[_] _] . rest]
       (lp rest))
      ([] #t)
      (else #f))))

(def (generate-runtime-simple-let self form hd body compiled-body?)
  (def (generate1 bind)
    (with ([[id] expr] bind)
      (note-keyword-entry! id expr)
      [(generate-runtime-binding-id* id) (compile-e self expr)]))

  (let* ((bind (map generate1 hd))
         (body (if compiled-body? body
                   (compile-e self body)))
         (body
          (match body
            (['begin . exprs] exprs)
            (else [body]))))
    [form bind body ...]))

;; Rewrite gensyms even inside compound literals. The same uninterned symbol
;; must keep its identity wherever it occurs in the module.
(def (generate-runtime-quote% self stx)
  (def (generate1 datum)
    (cond
     ((or (null? datum)
          (interned-symbol? datum)
          (self-quoting? datum)
          (eof-object? datum))
      datum)
     ((uninterned-symbol? datum)
      (generate-runtime-gensym-reference datum #t))
     ((pair? datum)
      (cons (generate1 (car datum))
            (generate1 (cdr datum))))
     ((box? datum)
      (box (generate1 (unbox datum))))
     ((vector? datum)
      (vector-map generate1 datum))
     ((or (s8vector? datum) (u8vector? datum)
          (s16vector? datum) (u16vector? datum)
          (s32vector? datum) (u32vector? datum)
          (s64vector? datum) (u64vector? datum)
          (f32vector? datum) (f64vector? datum))
      datum)
     (else
      (raise-compile-error "Cannot compile non-primitive quote" stx))))

  (ast-case stx ()
    ((_ datum)
     ['quote (generate1 (stx-e #'datum))])))

;; Only the runtime section of an optimized C compilation receives the
;; provider's fixed entries. Leave local jumps and dynamic calls to Gambit.
(def current-compile-fixed-entries
  (make-parameter #f))

(def (fixed-entry-call? rator rands)
  (and (symbol? rator)
       (alet* ((entries (current-compile-fixed-entries))
               (arity (hash-get entries rator)))
         (fx= arity (length rands)))))

;; Recover named let from the expanded immediate application of a recursive
;; lambda so Gambit can recognize the loop.
(def (generate-runtime-call% self stx)
  (def (compile-call rator rands)
    (let ((rator (compile-e self rator))
          (rands (map (cut compile-e self <>) rands)))
      (ast-case rator (letrec lambda)
        ;; decompile let loops -- Gambit optimizes them
        ((letrec ((id (lambda (arg ...) body ...))) ret)
         (eq? #'id #'ret)
         (if (fx= (length rands) (length #'(arg ...)))
           (let* ((id #'id)
                  (args #'(arg ...))
                  (body #'(body ...))
                  (init (map list args rands)))
             ['let id init body ...])
           (raise-compile-error "Illegal loop application; arity mismatch"
                                stx #'(arg ...) rands)))
        (_ (if (fixed-entry-call? rator rands)
             ['##fast-call rator . rands]
             (cons rator rands))))))

  (ast-case stx ()
    ((_ rator rand ...)
     (compile-call #'rator #'(rand ...)))))

;; The proof covers invoking the operator. Keep the surrounding safety policy
;; for the expressions that compute it and its arguments.
(def (generate-runtime-call-unchecked% self stx)
  (if (current-compile-decls-unsafe?)
    (generate-runtime-call% self stx)
    (ast-case stx (%#letrec-values %#ref %#lambda)
      ;; Preserve the backend's direct named-let entry and tail recursion.
      ((_ (%#letrec-values (((id) (%#lambda formals body))) (%#ref entry)) . _)
       (compile-free-identifier=? #'id #'entry)
       (generate-runtime-call% self stx))
      ((_ operand ...)
       ;; Evaluate the operator and arguments in their original safety context.
       ;; Only the invocation has a proof that the operator is a procedure.
       (with-primitive-bind+args (bind call (reverse #'(operand ...)))
         (if (fixed-entry-call? (car call) (cdr call))
           ['let bind ['##fast-call . call]]
           ['let bind '(declare (not safe)) call]))))))

;; The test only needs a truth value. Its branches inherit the surrounding
;; demand for a value or a boolean.
(def (generate-runtime-if% self stx)
  (def (simplify code)
    (match code
      (['if test expr ['quote #f]]
       (match expr
         (['and . exprs]
          ['and test . exprs])
         (else
          ['and test expr])))
      (else code)))

  (ast-case stx ()
    ((_ test K E)
     (if (current-compile-boolean-context)
       (simplify ['if (compile-e self #'test) (compile-e self #'K) (compile-e self #'E)])
       ['if (parameterize ((current-compile-boolean-context #t))
              (compile-e self #'test))
         (compile-e self #'K)
         (compile-e self #'E)]))))

;; Use the runtime name assigned to this binding, including any renaming needed
;; for a generated identifier.
(def (generate-runtime-ref% self stx)
  (ast-case stx ()
    ((_ id)
     (let (eid (generate-runtime-binding-id #'id))
       (alet (mutable (current-compile-mutable-globals))
         (when (and (syntax-quote? #'id) (mutable-binding? #'id))
           (hash-put! mutable eid #t)))
       eid))))

;; Resolve the destination exactly as a read would. Only the right hand side is
;; an expression.
(def (generate-runtime-setq% self stx)
  (ast-case stx ()
    ((_ id expr)
     ['set! (generate-runtime-binding-id #'id)
       (compile-e self #'expr)])))

;; Test membership including subclasses. Gambit takes the object first.
(def (generate-runtime-struct-instancep% self stx)
  (ast-case stx ()
    ((_ type-id obj)
     ['##structure-instance-of? (compile-e self #'obj) (compile-e self #'type-id)])))

;; Test the exact runtime type when a subclass would not suffice.
(def (generate-runtime-struct-direct-instancep% self stx)
  (ast-case stx ()
    ((_ type-id obj)
     ['##structure-direct-instance-of? (compile-e self #'obj) (compile-e self #'type-id)])))

;; Supply the descriptor so Gambit checks the receiver before the slot read.
(def (generate-runtime-struct-ref% self stx)
  (ast-case stx ()
    ((_ type off obj)
     ['##structure-ref (compile-e self #'obj)
                       (compile-e self #'off)
                       (compile-e self #'type)
                       '(quote #f)])))

;; Move the value next to the receiver in Gambit's argument order and retain the
;; descriptor check.
(def (generate-runtime-struct-setq% self stx)
  (ast-case stx ()
    ((_ type off obj val)
     ['##structure-set! (compile-e self #'obj)
                        (compile-e self #'val)
                        (compile-e self #'off)
                        (compile-e self #'type)
                        '(quote #f)])))

;; Use the exact-class check for a read through a direct accessor.
(def (generate-runtime-struct-direct-ref% self stx)
  (ast-case stx ()
    ((_ type off obj)
     ['##direct-structure-ref (compile-e self #'obj)
                              (compile-e self #'off)
                              (compile-e self #'type)
                              '(quote #f)])))

;; Require a direct instance before storing at the supplied offset.
(def (generate-runtime-struct-direct-setq% self stx)
  (ast-case stx ()
    ((_ type off obj val)
     ['##direct-structure-set! (compile-e self #'obj)
                               (compile-e self #'val)
                               (compile-e self #'off)
                               (compile-e self #'type)
                               '(quote #f)])))

;; The caller has established the layout. Pass #f in place of a descriptor for
;; the unchecked read.
(def (generate-runtime-struct-unchecked-ref% self stx)
  (ast-case stx ()
    ((_ type off obj)
     ['##unchecked-structure-ref (compile-e self #'obj)
                                 (compile-e self #'off)
                                 '(quote #f)
                                 '(quote #f)])))

;; As for the unchecked read, the offset is valid by construction here.
(def (generate-runtime-struct-unchecked-setq% self stx)
  (ast-case stx ()
    ((_ type off obj val)
     ['##unchecked-structure-set! (compile-e self #'obj)
                                  (compile-e self #'val)
                                  (compile-e self #'off)
                                  '(quote #f)
                                  '(quote #f)])))

;;; loader
;; Use the linker's traversal, emitting one load per runtime module id.
(def (generate-runtime-loader-import% self stx)
  (def seen (make-hash-table-eq))
  (def (load ctx loads)
    (let (id (expander-context-id ctx))
      (if (hash-get seen id)
        loads
        (begin
          (hash-put! seen id #t)
          (cons ['load-module (module-id->path-string id)] loads)))))
  (ast-case stx ()
    ((_ . imports)
     (cons 'begin (reverse (fold-runtime-imports load [] #'imports))))))

;;; runtime-phi
(def (generate-runtime-phi stx (data? #f))
  (let (lifts (box []))
    (parameterize ((current-compile-lift lifts)
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-marks (make-hash-table-eq))
                   (current-compile-mutable-globals (and data? (make-hash-table-eq))))
      (let (code (apply-generate-runtime-phi stx))
        (cond
         (data? (phase-code->data (reverse (unbox lifts)) code))
         ((null? (unbox lifts)) code)
         (else ['begin (reverse (unbox lifts)) ... code]))))))

;; A phase section initializes itself once, with a long sequence of calls that
;; allocate syntax and type descriptions. Every call is a return point for
;; Gambit and a case of a switch in C, so write the calls as data instead:
;;   (define quotes (gx#phase-quotes '#(entry ...)))
;;   (define name (gx#phase-value '#(code ...) quotes ref ...))
;; Definitions stay in place, and an expression that isn't recognized stays code.
;; So does the whole section when one of its quotes isn't recognized.
(def (phase-code->data lifts code)
  (def indexes (make-hash-table-eq))
  (def table (and (pair? lifts) (generate-runtime-temporary #t)))
  (def kept (make-hash-table-eq))

  (def (context? expr)
    (match expr
      (['gx#import-module ['quote _]] #t)
      (['gx#current-expander-context] #t)
      (else #f)))
  (def (context-ref expr)
    (match expr
      ([_ ['quote ref]] ref)
      (else #f)))

  ;; The marks of a quoted identifier as indexes of earlier lifts, or #f if
  ;; this isn't such a list: a dropped mark would change what the name refers to.
  (def (mark-indexes marks quote-index)
    (match marks
      (['quote []] [])
      ([(or 'list '##list) ids ...]
       (let (refs (map (cut hash-get indexes <>) ids))
         (and (andmap (lambda (ref) (and ref (fx< ref quote-index))) refs)
              refs)))
      (else #f)))

  ;; The two forms that generate-runtime-quote-syntax% lifts, or #f.
  (def (quote-entry lift)
    (match lift
      (['define gid ['##structure 'gx#syntax-quote::t ['quote id] #f (? context? ctx) marks #f]]
       (let ((ref (context-ref ctx))
             (marks (mark-indexes marks (hash-get indexes gid))))
         (and marks
              (if (or ref (pair? marks)) [id ref . marks] id))))
      (['define _ ['gx#core-deserialize-mark ['quote repr] (? context? ctx)]]
       (vector repr (context-ref ctx)))
      (else #f)))

  (def (keep! expr)
    (cond
     ((pair? expr) (keep! (car expr)) (keep! (cdr expr)))
     ((and (symbol? expr) (hash-get indexes expr)) (hash-put! kept expr #t))))

  (def (convert form)
    (match form
      (['begin . forms] ['begin (map convert forms) ...])
      (['define id expr]
       (cond
        ((phase-value-code expr indexes)
         => (match <>
              ([data . refs]
               ['define id ['gx#phase-value ['quote data] table refs ...]])))
        (else (keep! expr) form)))
      (else (keep! form) form)))

  (for-each (lambda (lift i) (hash-put! indexes (cadr lift) i))
            lifts (iota (length lifts)))
  (def entries (map quote-entry lifts))

  (cond
   ((null? lifts) (convert code))
   ((memq #f entries) ['begin lifts ... code])
   (else
    (let (code (convert code))
      ['begin
       ['define table ['gx#phase-quotes ['quote (list->vector entries)]]]
       (filter-map
        (lambda (lift)
          (let (id (cadr lift))
            (and (hash-get kept id)
                 ['define id ['##vector-ref table (hash-get indexes id)]])))
        lifts) ...
       code]))))

;; Encode an expression for gx#phase-value: return [code . refs], where refs are
;; the globals that it needs, or #f. They are read before the first call, so an
;; expression with a global that can change isn't encoded: a call could change it.
;; The code is in prefix order. A symbol stands
;; for an identifier, and a fixnum for an operation in its low three bits with a
;; count or an index above them:
;;   0 a literal symbol or fixnum follows    4 list of n values
;;   1 global in refs                        5 n values, and the tail
;;   2 quoted identifier in the section      6 procedure, and n arguments
;;   3 local variable                        7 let: n values, body length, body
;; Anything else is a literal. Only names that can't be special forms are called.
(def (phase-value-code expr quotes)
  (def code [])
  (def refs [])
  (def calls 0)
  (def mutable (current-compile-mutable-globals))

  (def (emit! x)
    (set! code (cons x code)))
  (def (emit-op! op n)
    (emit! (fx+ op (fx* n 8))))
  (def (emit-literal! datum)
    (when (or (symbol? datum) (fixnum? datum))
      (emit-op! 0 0))
    (emit! datum))
  (def (index-of x lst)
    (let (tail (memq x lst))
      (and tail (fx- (length lst) (length tail)))))
  (def (ref-index id)
    (or (index-of id refs)
        (begin
          (set! refs (append refs [id]))
          (fx1- (length refs)))))

  (def (procedure-name? rator)
    (and (symbol? rator)
         (or (memq rator '(##structure ##unchecked-structure-set!))
             (let (name (symbol->string rator))
               (and (string-index name #\#)
                    (not (string-prefix? "##" name)))))))
  (def (binding? bind)
    (match bind
      ([(? symbol?) _] #t)
      (else #f)))

  (let/cc return
    (def (encode* exprs env)
      (for-each (cut encode <> env) exprs))

    (def (encode-cons expr env)
      (let loop ((expr expr) (heads []))
        (match expr
          (['cons hd tl] (loop tl (cons hd heads)))
          (['quote []]
           (emit-op! 4 (length heads))
           (encode* (reverse heads) env))
          (else
           (emit-op! 5 (length heads))
           (encode* (reverse heads) env)
           (encode expr env)))))

    (def (encode-let bindings body env)
      (let (body (filter (lambda (e) (not (and (pair? e) (eq? (car e) 'declare)))) body))
        (if (and (null? bindings) (fx= (length body) 1))
          (encode (car body) env)
          (begin
            (emit-op! 7 (length bindings))
            (encode* (map cadr bindings) env)
            (emit! (length body))
            (encode* body (foldl cons env (map car bindings)))))))

    (def (encode expr env)
      (match expr
        ((? symbol?)
         (cond
          ((index-of expr env) => (cut emit-op! 3 <>))
          ((hash-get quotes expr) => (cut emit-op! 2 <>))
          ((and mutable (hash-get mutable expr)) (return #f))
          (else (emit-op! 1 (ref-index expr)))))
        (['quote datum] (emit-literal! datum))
        ((? (not pair?)) (emit-literal! expr))
        ((? (not list?)) (return #f))
        (['let (? (and list? (cut andmap binding? <>)) bindings) body ...]
         (encode-let bindings body env))
        (['cons _ _] (encode-cons expr env))
        (['list args ...]
         (emit-op! 4 (length args))
         (encode* args env))
        ([(or 'gx#datum->syntax 'gx#datum->syntax__0) ['quote #f] ['quote (? symbol? id)]]
         (set! calls (fx1+ calls))
         (emit! id))
        ([(? procedure-name? rator) args ...]
         (set! calls (fx1+ calls))
         (emit-op! 6 (length args))
         (encode* expr env))
        (else (return #f))))

    (encode expr [])
    ;; One call is as good as the call of gx#phase-value.
    (and (fx> calls 1)
         [(list->vector (reverse code)) . refs])))

;; Lift syntax constants into the phase body. Reconstruct their marks and
;; defining context so a later expansion resolves quoted identifiers
;; hygienically.
(def (generate-runtime-quote-syntax% self stx)
  (def (add-lift! expr)
    (set! (box (current-compile-lift))
      (cons expr (unbox (current-compile-lift)))))

  (def (generate-syntax-quote stxq id marks)
    ['##structure 'gx#syntax-quote::t
                  ['quote id]
                  #f
                  (let (ctx (core-context-top (syntax-quote-context stxq)))
                    (if (and (module-context? ctx)
                             (not (eq? ctx (core-context-top))))
                      ['gx#import-module ['quote (context-ref ctx)]]
                      '(gx#current-expander-context)))
                  marks #f])

  (def (generate-simple stxq)
    (let ((gid (generate-runtime-temporary #t))
          (qid (generate-runtime-identifier stxq)))
      (add-lift! ['define gid (generate-syntax-quote stxq qid '(quote ()))])
      (hash-put! (current-compile-identifiers) stxq gid)
      gid))

  (def (generate-serialized stxq marks)
    (let* ((mark-refs (map generate-mark marks))
           (gid (generate-runtime-temporary #t))
           ;; The serialized mark maps the original name to its compiled binding.
           ;; Applying that substitution here loses the context where it was bound.
           (qid (generate-runtime-identifier-key (stx-e stxq))))
      ;; The SSI expands this in the importer's prelude, which need not bind
      ;; list; refer to the primitive, as generate-syntax-quote does.
      (add-lift! ['define gid (generate-syntax-quote stxq qid ['##list mark-refs ...])])
      (hash-put! (current-compile-identifiers) stxq gid)
      gid))

  (def (generate-mark mark)
    (cond
     ((hash-get (current-compile-marks) mark))
     (else
      (let* ((gid (generate-runtime-temporary #t))
             (repr (serialize-mark mark))
             (ctx (core-context-top (expander-mark-context mark)))
             (ctx-ref
              (if (eq? ctx (current-expander-context))
                '(gx#current-expander-context)
                ['gx#import-module ['quote (context-ref ctx)]])))
        (hash-put! (current-compile-marks) mark gid)
        (add-lift! ['define gid
                     ['gx#core-deserialize-mark ['quote repr] ctx-ref]])
        gid))))

  (def (serialize-mark mark)
    (def (quote-e sym)
      (if (interned-symbol? sym) sym
          (generate-runtime-gensym-reference sym)))

    (with ((expander-mark subst ctx phi trace) mark)
      (let (subs (if subst (hash->list subst) []))
        (cons phi
              (map (lambda (pair) (cons (quote-e (car pair)) (quote-e (cdr pair))))
                   subs)))))

  (def (context-ref ctx)
    (if (module-context? (phi-context-super ctx))
      (let ((ctx-ref (context-ref-nested ctx))
            (ctx-origin (context-ref-origin ctx))
            (origin (context-ref-origin (current-expander-context))))
        (if (eq? origin ctx-origin)
          (let (ref (context-ref-nested (current-expander-context)))
            (let lp ((ref (cdr ref))
                     (ctx-ref (cdr ctx-ref)))
              (if (and (pair? ref) (eq? (car ref) (car ctx-ref)))
                (lp (cdr ref) (cdr ctx-ref))
                (cons #f ctx-ref))))
          ctx-ref))
      (make-symbol ":" (expander-context-id ctx))))

  (def (context-ref-origin ctx)
    (let lp ((ctx ctx))
      (let (super (phi-context-super ctx))
        (if (module-context? super)
          (lp super)
          ctx))))

  (def (context-ref-nested ctx)
    (let lp ((ctx ctx) (r []))
      (let (super (phi-context-super ctx))
        (if (module-context? super)
          (lp super (cons (car (module-context-path ctx)) r))
          (cons (make-symbol ":" (expander-context-id ctx)) r)))))

  (ast-case stx ()
    ((_ stxq)
     (if (identifier? #'stxq)
       (cond
        ((hash-get (current-compile-identifiers) #'stxq))
        (else
         (let (marks (syntax-quote-marks #'stxq))
           (if (null? marks)
             (generate-simple #'stxq)
             (generate-serialized #'stxq marks)))))
       (raise-compile-error "Cannot quote non-identifier syntax" #'stxq)))))

;; The interface generator has already assigned the external name. Use it
;; verbatim in the phase file.
(def (generate-runtime-phi-define-runtime% self stx)
  (ast-case stx ()
    ((_ eid expr)
     ['define (stx-e #'eid) (compile-e self #'expr)])))

;;; meta
(def current-meta-type-lift (make-parameter #f))

;; Omit forms that contributed only executable code to a separate block.
(def (generate-meta-begin% self stx)
  (ast-case stx ()
    ((_ . body)
     (let* ((c-body (map (cut compile-e self <>) #'body))
            (c-body (filter (? (not void?)) c-body)))
       ['%#begin c-body ...]))))

;; Open a block one phase higher and emit the load at the point where its
;; bindings first become visible.
(def (generate-meta-begin-syntax% state stx)
  (ast-case stx ()
    ((_ . body)
     (let* ((phi (fx1+ (current-expander-phi)))
            (block (meta-state-begin-phi! state phi))
            (compiled
             (parameterize ((current-expander-phi phi))
               (generate-meta-type-section state
                 (lambda () (apply-generate-meta-phi #'(%#begin . body) state: state))))))
       (ast-case compiled (%#begin)
         ((%#begin . body)
          (let (c-body (filter (? (not void?)) #'body))
            (cond
             (block
              ['%#begin-syntax
               ['%#call ['%#ref 'load-module] ['%#quote block]]
               c-body ...])
             ((null? c-body) #!void)
             (else
              ['%#begin-syntax c-body ...])))))))))

;; Generate the nested module's declarations in its own expander context.
(def (generate-meta-module% (self :- ::generate-meta) stx)
  (meta-state-end-phi! self.state)
  (ast-case stx ()
    ((_ id . body)
     ;; The expander names the module context and its runtime section after
     ;; the bare symbol, so a macro-introduced (marked) id is fine; only a
     ;; gensym has no name that the interface can declare.
     (let (key (stx-e #'id))
       (unless (interned-symbol? key)
         (raise-compile-error "Cannot compile module with uninterned id"
                              stx #'id key))
       (let* ((ctx (compile-syntax-local-e #'id))
              (code
               (parameterize ((current-expander-context ctx))
                 (generate-meta-type-section self.state
                   (lambda () (compile-e self (module-context-code ctx))))))
              (rt (hash-get (current-compile-runtime-sections) ctx))
              (loader
               (if rt
                 [['%#call ['%#ref 'load-module] ['%#quote rt]]]
                 []))
              (modid (stx-e #'id)))
         ;; close the module's blocks
         (meta-state-end-phi! self.state)
         ['%#module modid code loader ...])))))

(def (generate-meta-import-path ctx context-chain)
  (let lp ((ctx ctx) (path []))
    (let (super (phi-context-super ctx))
      (cond
       ((memq super context-chain)
        (cons* #f (car (module-context-path ctx)) path))
       ((module-context? super)
        (lp super (cons (car (module-context-path ctx)) path)))
       (else
        (cons (make-symbol ":" (expander-context-id ctx)) path))))))

(def (current-context-chain)
  (let lp ((ctx (current-expander-context)) (r []))
    (cond
     ((module-context? ctx)
      (lp (phi-context-super ctx) (cons ctx r)))
     (else r))))

;; Reconstruct import specifications from resolved imports, preserving phase
;; shifts and local names.
(def (generate-meta-import% (self :- ::generate-meta) stx)
  ;; handle the curious case of the cactus, referring to
  ;;  a nested module a parent.
  ;; this also covers submodule references
  (def context-chain
    (current-context-chain))

  (def (make-import-spec in)
    (with ((module-import (module-export src-ctx src-key src-phi src-name)
                          name phi)
           in)
      [phi (generate-runtime-identifier-key name)
       src-phi (generate-runtime-identifier-key src-name)]))

  (def (make-import-path ctx)
    (generate-meta-import-path ctx context-chain))

  (def (make-import-spec-in ctx in)
    [spec: (make-import-path ctx) (reverse in) ...])

  (meta-state-end-phi! self.state)
  (ast-case stx ()
    ((_ . body)
     (let lp ((rest #'body) (current-src #f) (current-in []) (r []))
       (match rest
         ([in . rest]
          (cond
           ((module-import? in)
            (with ((module-import (module-export src-ctx)) in)
              (cond
               ((eq? current-src src-ctx)
                (lp rest current-src
                    (cons (make-import-spec in) current-in)
                    r))
               (current-src
                (lp rest src-ctx
                    [(make-import-spec in)]
                    (cons (make-import-spec-in current-src current-in)
                          r)))
               (else
                (lp rest src-ctx [(make-import-spec in)] r)))))
           ((import-set? in)
            (let* ((phi (import-set-phi in))
                   (src (import-set-source in))
                   (src-in
                    (match (make-import-path src)
                      ([path] path)
                      (path (cons in: path))))
                   (r (if current-src
                        (cons (make-import-spec-in current-src current-in)
                              r)
                        r)))
              (lp rest #f []
                  (cons (if (fxzero? phi) src-in [phi: phi src-in])
                        r))))
           ((module-context? in)
            ;; don't mix with the current-src accumulation since this
            ;; is a forced runtime reference
            (let (r (if current-src
                      (cons (make-import-spec-in current-src current-in)
                            r)
                      r))
              (lp rest #f []
                  (cons (cons runtime: (make-import-path in))
                        r))))))
         (else
          (let (r (if current-src
                    (cons (make-import-spec-in current-src current-in)
                          r)
                    r))
            ['%#import (reverse r) ...])))))))

;; Describe exported names and their phases so a client can rebuild the public
;; bindings without expanding the source.
(def (generate-meta-export% self stx)
  (def context-chain
    (current-context-chain))

  (def (make-import-path ctx)
    (generate-meta-import-path ctx context-chain))

  (ast-case stx ()
    ((_ . body)
     (let lp ((rest #'body) (r []))
       (match rest
         ([out . rest]
          (match out
            ((module-export _ key phi name)
             (lp rest
                 (cons [spec: phi
                              (generate-runtime-identifier-key key)
                              (generate-runtime-identifier-key name)]
                       r)))
            ((export-set src phi)
             (let* ((out
                     (if src
                       [import:
                        (match (make-import-path src)
                          ([path] path)
                          (path (cons in: path)))]
                       #t))
                    (out (if (fxzero? phi) out [phi: phi out])))
               (lp rest (cons out r))))))
         (else ['%#export (reverse r) ...]))))))

;; Close the pending phase block before publishing the feature names.
(def (generate-meta-provide% (self :- ::generate-meta) stx)
  (meta-state-end-phi! self.state)
  (ast-case stx ()
    ((_ . features)
     ['%#provide (map generate-runtime-identifier #'features) ...])))

;; Pair each local identifier with its external symbol. An uninterned external
;; name could not be recovered by a separate compilation.
(def (generate-meta-extern% self stx)
  (def (generate1 id eid)
    (let (eid (stx-e eid))
      (unless (interned-symbol? eid)
        (raise-compile-error "Cannot compile extern reference" stx eid))
    [(generate-runtime-identifier id) eid]))

  (ast-case stx ()
    ((_ (id eid) ...)
     ['%#extern (map generate1 #'(id ...) #'(eid ...)) ...])))

;; A type's :repr is an SSI expression. A quoted type name inside it must
;; keep its definition context, including marks on macro-generated names.
(def (generate-meta-type-repr expr (in-type-section? #f))
  (def (scheme->core expr)
    (match expr
      (['quote datum] ['%#quote datum])
      ([op . args] ['%#call (scheme->core op) (map scheme->core args) ...])
      ((? symbol?) ['%#ref expr])
      (else ['%#quote expr])))

  (def (local-type-name? id)
    (let (binding (compile-resolve-identifier id))
      (and (syntax-binding? binding)
           (let (e (syntax-binding-e binding))
             (and (user-expander? e)
                  (eq? (user-expander-context e) (current-expander-context)))))))

  (def (walk expr)
    (match expr
      (['%#ref id] ['%#ref (generate-runtime-binding-id id)])
      (['%#quote-syntax (? local-type-name? id)]
       ;; The SSI already defines this key in the context that reloads it.
       (let (key (generate-runtime-identifier-key (binding-key (compile-resolve-identifier id))))
         ['%#quote-syntax
          (if in-type-section? (core-quote-syntax key #f (current-expander-context) []) key)]))
      (['%#quote-syntax id]
       (if in-type-section?
         expr
         (let (lifts (box []))
           (parameterize ((current-compile-lift lifts)
                          (current-compile-marks (make-hash-table-eq))
                          (current-compile-identifiers (make-hash-table-eq)))
             (let (ref (generate-runtime-quote-syntax% #f expr))
               (foldl
                (lambda (lift body)
                  (with ([_ name init] lift)
                    ['%#let-values [[[name] (scheme->core init)]] body]))
                ['%#ref ref] (unbox lifts)))))))
      (['%#quote _] expr)
      ((? pair?) (cons (walk (car expr)) (walk (cdr expr))))
      (else expr)))
  (walk expr))

;; Preserve an explicit external name together with the binding properties the
;; importer needs, including its type.
(def (generate-meta-define-runtime% self stx)
  (ast-case stx ()
    ((_ id eid)
     (let ((ident (generate-runtime-identifier #'id))
           (eid   (stx-e #'eid))
           (props (runtime-identifier-properties #'id generate-meta-type-repr (current-meta-type-lift))))
      ['%#define-runtime ident eid props ...]))))

;; Emit one declaration per visible result. Destructuring and evaluation of the
;; initializer belong to the executable module.
(def (generate-meta-define-values% self stx)
  (def (generate1 id)
    (let ((eid (generate-runtime-binding-id id))
          (ident (generate-runtime-identifier id))
          (props (runtime-identifier-properties id generate-meta-type-repr (current-meta-type-lift))))
      ['%#define-runtime ident eid props ...]))

  (def (generate* all)
    (match all
      ([one] one)
      (else ['%#begin all ...])))

  (ast-case stx ()
    ((_ hd expr)
     (let lp ((rest #'hd) (r []))
       (ast-case rest ()
         ((#f . rest)
          (lp #'rest r))
         ((id . rest)
          (lp #'rest (cons (generate1 #'id) r)))
         (id
          (identifier? #'id)
          (generate* (foldl cons [(generate1 #'id)] r)))
         (_ (generate* (reverse! r))))))))

;; Compile the transformer one phase higher. The interface loads its block and
;; associates the syntax name with the compiled transformer.
(def (generate-meta-define-syntax% state stx)
  (ast-case stx ()
    ((_ id expr)
     (let* ((eid (generate-runtime-binding-id #'id))
            (phi (fx1+ (current-expander-phi)))
            (block (meta-state-begin-phi! state phi)))
       (with-syntax ((rtid eid))
         (meta-state-add-phi! state phi #'(%#define-runtime rtid expr)))
       (if block
         ['%#begin
          ['%#begin-syntax
           ['%#call ['%#ref 'load-module] ['%#quote block]]]
          ['%#define-syntax (generate-runtime-identifier #'id) eid]]
         ['%#define-syntax (generate-runtime-identifier #'id) eid])))))

;; Recreate the alias using both identifiers so the target retains its binding
;; identity.
(def (generate-meta-define-alias% self stx)
  (ast-case stx ()
    ((_ id alias-id)
     ['%#define-alias (generate-runtime-identifier #'id)
                      (generate-runtime-identifier #'alias-id)])))

;; Save the definition for execution and return its binding declarations for the
;; interface.
(def (generate-meta-phi-define-values% (self :- ::generate-meta-phi) stx)
  (meta-state-add-phi! self.state (current-expander-phi) stx)
  (generate-meta-define-values% self stx))

;; Queue the expression for execution at this phase. It introduces no name in
;; the interface.
(def (generate-meta-phi-expr (self :- ::generate-meta-phi) stx)
  (meta-state-add-phi! self.state (current-expander-phi) stx)
  #!void)

;; meta generation state
(defstruct meta-state-block
  ((ctx  : expander-context)
   (phi  : :fixnum)
   (n    : (U :fixnum :string))
   (code :- List)))

(defstruct meta-state
  ((src    : :string)
   (n      : :fixnum)
   (types  : :fixnum)
   (open   : HashTable)
   (blocks :- (List meta-state-block)))
  constructor: :init!)

;; Number phase blocks within a module. Track open blocks separately from the
;; sequence that will be written out.
(defmethod {:init! meta-state}
  (lambda (self ctx)
    (set! self.src (module-id->path-string (expander-context-id ctx)))
    (set! self.n 1)
    (set! self.types 0)
    (set! self.open (make-hash-table-eq))
    (set! self.blocks [])))

;; Take the next section number of the module.
(def (meta-state-next! (state : meta-state)) => :fixnum
  (let (n state.n)
    (set! state.n (fx1+ n))
    n))

;; The name of a lifted type. The number counts the lifted types of the module and is
;; in every name, so no name in the source can be equal to another type's. It doesn't
;; come from the counter of the process: two builds of a module have the same names,
;; and the SSI of one can load the section of the other.
(def (meta-state-type-name! (state : meta-state) (id :~ identifier?))
  (let ((name (stx-e id))
        (n state.types))
    (set! state.types (fx1+ n))
    (make-symbol (if (generated-name? name) (generated-name-hint name) name) "-" n)))

;; Compile synthetic types in the lexical module and phase that declare them.
;; Load their section after the syntax heads it may refer to, before the
;; expander applies pending type properties. A nested begin-syntax has its own
;; pending properties and therefore its own load boundary.
(def (generate-meta-type-section (state : meta-state)
                                 (generate : :procedure))
  (def bindings [])
  (def phi (current-expander-phi))
  (def ctx (current-expander-context))
  (def module-path (module-id->path-string (expander-context-id ctx)))
  ;; Chosen for the first type, as the names of the types have it.
  (def section #f)
  (def (choose-section!)
    (let (name (string-append (number->string phi) "~types"))
      (set! section
        (if (find (lambda ((block : meta-state-block))
                    (and (eq? block.ctx ctx) (equal? block.n name)))
                  (meta-state-blocks state))
          (string-append name "-" (number->string (meta-state-next! state)))
          name))))
  (def (lift (id :~ identifier?)
             (init : :pair))
    (unless section (choose-section!))
    (let (name (make-symbol module-path "~" section "#" (meta-state-type-name! state id)))
      (set! bindings
        (cons ['%#define-runtime name (generate-meta-type-repr init #t)]
              bindings))
      ['%#ref name]))
  (let (code (parameterize ((current-meta-type-lift lift)) (generate)))
    (if (null? bindings)
      code
      ;; Separate begin-syntax blocks can install new syntax between them.
      ;; Loading a later block early would observe the wrong heads.
      (let (path (string-append module-path "~" section))
        (set! (meta-state-blocks state)
          (cons (make-meta-state-block ctx (fx1+ phi) section bindings)
                (meta-state-blocks state)))
        (let (load-types ['%#begin-syntax ['%#call ['%#ref 'load-module] ['%#quote path]]])
          (ast-case code (%#begin)
            ((%#begin . body) ['%#begin #'body ... load-types])
            (_ ['%#begin code load-types])))))))

;; open a block for phi if one is not already phi
;; returns the block modpath if a new one was created
(def (meta-state-begin-phi! (state : meta-state) phi)
  (let (open state.open)
    (if (hash-get open phi) #f
        (let* ((n (meta-state-next! state))
               (block-ref (string-append state.src "~" (number->string n))))
          (hash-put! open phi (make-meta-state-block (current-expander-context)
                                                     phi n []))
          block-ref))))

;; add stx to phi's current block -- error if a block doesn't exist for phi
(def (meta-state-add-phi! state phi stx)
  (let (block (hash-get (meta-state-open state) phi))
    (set! (meta-state-block-code block)
      (cons stx (meta-state-block-code block)))))

;; close all phi blocks
(def (meta-state-end-phi! state)
  (set! (meta-state-blocks state)
    (hash-fold (lambda (_ block r) (cons block r))
               (meta-state-blocks state)
               (meta-state-open state)))
  (set! (meta-state-open state)
    (make-hash-table-eq)))

;; close all phi blocks and get them as [[phi-ctx phi n phi-code] ...]
(def (meta-state-end! state)
  (meta-state-end-phi! state)
  (foldl (lambda (block r)
           (with ((meta-state-block ctx phi n code) block)
             (if (null? code) r
                 (cons [ctx phi n ['%#begin (reverse code) ...]] r))))
         [] (meta-state-blocks state)))

;;; collect refs
(def (collect-expression-refs stx)
  (let (ht (make-hash-table-eq))
    (apply-collect-expression-refs stx table: ht)
    ht))

;; Use the binding ID when available and the symbol itself for an unresolved
;; backend reference.
(def (collect-refs-ref% (self :- ::collect-expression-refs) stx)
  (ast-case stx ()
    ((_ id)
     (let* ((bind (compile-resolve-identifier #'id))
            (eid (if bind (binding-id bind) (stx-e #'id))))
       (hash-put! self.table eid eid)))))

;; A write depends on the destination as well as any names used to compute the
;; stored value.
(def (collect-refs-setq% (self :- ::collect-expression-refs) stx)
  (ast-case stx ()
    ((_ id expr)
     (let* ((bind (compile-resolve-identifier #'id))
            (eid (if bind (binding-id bind) (stx-e #'id))))
       (hash-put! self.table eid eid)
       (compile-e self #'expr)))))

;;; find runtime
;; Stop as soon as one child requires runtime code.
(def (find-runtime-begin% self stx)
  (ast-case stx ()
    ((_ . body)
     (ormap (cut compile-e self <>) #'body))))

;; count-values
;; An explicit count takes precedence. Other annotations leave the count of
;; their expression unchanged.
(def (count-values-annotation% self stx)
  (ast-case stx (@values-count)
    ((_ (@values-count n) _) (stx-e #'n))
    ((_ _ expr) (compile-e self #'expr))))

;; This form always produces exactly one value.
(def (count-values-single% self stx)
  1)

;; A single argument to values passes through unchanged and may already contain
;; multiple values. Other arities give the count directly.
(def (count-values-call% self stx)
  (ast-case stx (%#ref)
    ((_ (%#ref -values) . args)
     (compile-free-identifier=? #'-values 'values)
     (ast-case #'args ()
       ((arg) (compile-e self #'arg))
       (_ (stx-length #'args))))
    (_ #f)))

;; A single extraction scheme works only if both branches have the same known
;; count.
(def (count-values-if% self stx)
  (ast-case stx ()
    ((_ test K E)
     (alet* ((c1 (compile-e self #'K))
             (c2 (compile-e self #'E)))
       (and (fx= c1 c2) c1)))))
