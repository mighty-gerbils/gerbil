;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put! hash-ref hash-remove!)
        "../core/expander"
        "../expander"
        (only-in "../runtime/loader" __scheme-source)
        (only-in "inference" inference-add-rule!)
        "base"
        "method"
        "compile"
        "optimize-base"
        "optimize-xform"
        "optimize-flow"
        "optimize-lift")
(export #t mutable-binding? binding-unchecked-entry (import: "optimize-lift"))

;; One visitor represents one round of type inference. Set changed? on the first
;; new approximation and continue updating bindings. The driver repeats the pass
;; only if something changed. With widen? set, an approximation can only become
;; more general, so that the rounds come to an end.
(defcompile-method #f (::type-iteration ::void) (changed? widen?))

(def (refine-binding-type! (self :- ::type-iteration) sym type (local? #f))
  ;; Branch facts can shadow a binding during this walk. Compare against
  ;; the table we are updating, independently of the current path.
  (let* ((old (hash-get (optimizer-type-table local?) sym))
         (type (if (and self.widen? old) (widen-binding-type sym old type) type)))
    (unless (or self.changed? (equal? old type))
      (set! self.changed? #t))
    (optimizer-declare-type! sym type local?)))

;; An upper bound of two approximations. Procedures keep their shape and widen
;; the results.
(def (widen-binding-type where old new)
  (def (widen-result! old new)
    (alet* ((before (!procedure-signature old))
            (after (!procedure-signature new)))
      (let ((prior (!signature-return before))
            (next (!signature-return after)))
        (unless (equal? prior next)
          (!signature-return-set! after
            (or (and prior next
                     (alet (upper (greatest-common-type where
                                    (optimizer-result-type where prior)
                                    (optimizer-result-type where next)))
                       (optimizer-result-type-expression upper)))
                't::t))))))
  (cond
   ((equal? old new) new)
   ((and (!procedure? old) (!procedure? new))
    (when (and (!case-lambda? old) (!case-lambda? new)
               (= (length (!case-lambda-clauses old)) (length (!case-lambda-clauses new))))
      (for-each widen-result! (!case-lambda-clauses old) (!case-lambda-clauses new)))
    (widen-result! old new)
    new)
   (else
    (or (greatest-common-type where old new)
        (optimizer-resolve-class where 't::t)))))

(def (collect-binding-type! (self :- ::type-iteration) stx sym type local?)
  (if (!class-meta? type)
    (begin
      ;; The descriptor binding still has type :class when its class changes.
      (set! self.changed? #t)
      (optimizer-declare-class! sym (!class-meta-class type))
      (refine-binding-type! self sym (optimizer-resolve-class stx 'class::t) local?))
    (refine-binding-type! self sym type local?)))

;; Seed module bindings from declarations before lifting and specialization.
;; These passes need to recognize classes and their operations even when
;; procedure results are still unknown.
(defcompile-method (apply-collect-top-level-type-info)
  (::collect-top-level-type-info ::type-iteration)
  ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    collect-top-level-type-define-values%)
  (%#lambda                collect-type-lambda%)
  (%#case-lambda           collect-type-case-lambda%)
  (%#let-values       collect-top-level-type-let-values%)
  (%#letrec-values    collect-top-level-type-letrec-values%)
  (%#letrec*-values   collect-top-level-type-letrec-values%)
  (%#call             apply-operands)
  (%#if               apply-operands)
  (%#set!             apply-body-setq%))

;; Install module-level inline rules and specializers after their target
;; bindings have types. Do not descend into local expression scopes.
(defcompile-method (apply-collect-top-level-declarations)
  (::collect-top-level-declarations ::void)
  ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#begin-annotation collect-top-level-decl-begin-annotation%))

;; During the initial scan only an explicit annotation supplies a top-level
;; expression type. Leave other definitions for full inference.
(defcompile-method (apply-basic-expression-top-level-type)
  (::basic-expression-top-level-type ::false)
  ()
  final:
  (%#begin-annotation basic-expression-type-begin-annotation%))

;; Populate module and local types from bindings and initializers. Branches
;; provide additional facts within their own paths.
(defcompile-method (apply-collect-type-info) (::collect-type-info ::type-iteration)
  ()
  final:
  (%#begin            apply-path-type-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    collect-type-define-values%)
  (%#begin-annotation collect-type-begin-annotation%)
  (%#lambda                collect-type-lambda%)
  (%#case-lambda           collect-type-case-lambda%)
  (%#let-values       collect-type-let-values%)
  (%#letrec-values    collect-type-letrec-values%)
  (%#letrec*-values   collect-type-letrec-values%)
  (%#call             apply-operands)
  (%#if               apply-path-type-if%)
  (%#set!             apply-body-setq%))

;; Collect the contribution of assignments to a binding's common type. A mutable
;; binding may hold any of the values written to it.
(defcompile-method #f (::collect-mutable-type-info ::type-iteration)
  ()
  (%#begin            apply-path-type-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    apply-define-values%)
  (%#begin-annotation apply-path-type-annotation%)
  (%#lambda                collect-type-lambda%)
  (%#case-lambda           collect-type-case-lambda%)
  (%#let-values       collect-type-let-values%)
  (%#letrec-values    collect-type-letrec-values%)
  (%#letrec*-values   collect-type-letrec-values%)
  (%#call             apply-operands)
  (%#if               apply-path-type-if%)
  (%#set!             collect-type-setq%))

;; Revisit the tree with the previous round's types. The optional call and write
;; indexes connect a local procedure to its uses without rescanning the
;; enclosing scope for each binding.
(defcompile-method #f (::refine-type-info ::type-iteration)
  ((calls  :? HashTable)
   (writes :? HashTable))
  (%#begin            apply-path-type-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    refine-type-define-values%)
  (%#begin-annotation apply-path-type-annotation%)
  (%#lambda                refine-type-lambda%)
  (%#case-lambda           refine-type-case-lambda%)
  (%#let-values       refine-type-let-values%)
  (%#letrec-values    refine-type-letrec-values%)
  (%#letrec*-values   refine-type-letrec-values%)
  (%#call             refine-type-call%)
  (%#if               apply-path-type-if%)
  (%#set!             apply-body-setq%))

;; Query the type of the value an expression returns. Follow result positions
;; through wrappers and report #f when no type is known. The raw query can
;; recognize positional forwarding before rich arms are lifted.
(defcompile-method (apply-raw-expression-type) (::raw-expression-type ::false)
  ()
  (%#begin            basic-expression-type-begin%)
  (%#begin-annotation basic-expression-type-begin-annotation%)
  (%#lambda                raw-expression-type-lambda%)
  (%#case-lambda           basic-expression-type-case-lambda%)
  (%#let-values       apply-body-last-let-values%)
  (%#letrec-values    apply-body-last-let-values%)
  (%#letrec*-values   apply-body-last-let-values%)
  (%#call             basic-expression-type-call%)
  (%#call-unchecked   basic-expression-type-call%)
  (%#ref              basic-expression-type-ref%)
  (%#if               basic-expression-type-if%)
  (%#quote            basic-expression-type-quote%))

;; The full query also recognizes the two generated layers of keyword dispatch.
;; Other forms share the raw query's result rules.
(defcompile-method (apply-basic-expression-type) (::basic-expression-type ::raw-expression-type ::false)
  ()
  final:
  (%#lambda                basic-expression-type-lambda%))

;; Reconstruct a signature from the formal bindings and the annotations around
;; the body. The argument contracts belong to this particular arm.
(defcompile-method (apply-extract-lambda-signature formals: formals)
  (::extract-lambda-signature ::false) (formals)
  final:
  (%#begin            apply-last-begin%)
  (%#begin-annotation extract-lambda-signature-begin-annotation%)
  (%#let-values       apply-body-last-let-values%)
  (%#letrec-values    apply-body-last-let-values%)
  (%#letrec*-values   apply-body-last-let-values%))

(def (binding-expression-type id expr
                              (type-of :- :procedure))
  ;; The binder belongs to the whole definition. Its separately lifted arms
  ;; can mention a local rigid variable, but cannot supply that binder.
  (let* ((declared (optimizer-lookup-type (identifier-symbol id)))
         (type (if (!forall? declared) declared (type-of expr))))
    (when (and declared type (or (lambda-expr? expr) (case-lambda-expr? expr)))
      (widen-recursive-result! expr declared type))
    (when (and (!lambda? type) (lambda-expr? expr))
      (alet* ((signature (!procedure-signature type))
              (entry (binding-unchecked-entry id)))
        (set! (!signature-unchecked signature) (identifier-symbol entry))))
    ;; Later assignments need only satisfy the binding's contract. The
    ;; initial procedure's result and unchecked entry belong to it alone.
    (if (and (!procedure? type) (mutable-binding? id))
      (mutable-binding-value-type id)
      type)))

(def (mutable-binding-value-type id)
  (or (alet* ((binding (compile-resolve-identifier id))
              (_ (runtime-binding? binding))
              (meta (runtime-binding-type binding))
              (_ (method-ref meta ':type)))
        (optimizer-admit-type id meta))
      (optimizer-resolve-class id 't::t)))

;; An inferred result can contain the previous approximation as a component,
;; e.g. (def (f) (values (f) 1)). Keep their common upper bound instead of
;; unfolding that recursive equation into ever deeper finite tuples.
(def (widen-recursive-result! stx old new)
  (def (components term)
    (match term
      (['values . items] items)
      (['application _ _ . items] items)
      (else #f)))
  (def (contains-result? term prior)
    (alet (items (components term))
      (ormap (lambda (item) (or (equal? item prior) (contains-result? item prior)))
        items)))
  (cond
   ((and (!lambda? old) (!lambda? new))
    (alet* ((before (!procedure-signature old))
            (after (!procedure-signature new))
            (prior (!signature-return before))
            (next (!signature-return after))
            ;; Once a recursive product has widened to its representation,
            ;; keep that bound across the next iteration of the fixpoint.
            (_ (or (components prior)
                   (match next (['application _ base . _] (equal? prior base)) (else #f))))
            (_ (contains-result? next prior)))
      (let (upper (greatest-common-type stx
                    (optimizer-result-type stx prior)
                    (optimizer-result-type stx next)))
        (!signature-return-set! after (if upper (optimizer-result-type-expression upper) 't::t)))))
   ((and (!case-lambda? old) (!case-lambda? new))
    (for-each (cut widen-recursive-result! stx <> <>)
      (!case-lambda-clauses old) (!case-lambda-clauses new)))))

;;; apply-collect-top-level-type-info
;; Reset stale dispatch information when revisiting a quantified definition.
;; Register the descriptor separately if the binding introduces a class.
(def (collect-top-level-type-define-values% self stx)
  (ast-case stx ()
    ((_ (id) expr)
     (identifier? #'id)
     (let (sym (identifier-symbol #'id))
       (when (!forall? (optimizer-lookup-type sym))
         (hash-remove! (optimizer-case-dispatch) sym))
       ;; first pass of type collection, so that we can get preliminary type
       ;; signatures for lambda
       ;; the apply-collect-type-info pass is later applied to collect
       ;; exact type signatures.
       (compile-e self #'expr)
       (alet (type (binding-expression-type #'id #'expr apply-basic-expression-top-level-type))
         (collect-binding-type! self stx sym type #f))))
    (_ (void))))

;;; apply-collect-top-level-declarations
;; Only binding identities travel in this rule. The worker's quantified
;; signature is already in its type declaration.
(def (procedure-specializer-rule name target worker)
  (let (raw (or (binding-unchecked-entry worker)
                (raise-compile-error "Specializer has no unchecked entry" worker)))
    [(identifier-symbol target) 'specializer (stx-e name) (binding-id (compile-resolve-identifier name))
     (identifier-symbol worker) (identifier-symbol raw)]))

;; Turn a specializer declaration into a rule indexed by its target. Attach an
;; inline transformer directly to the procedure it rewrites.
(def (collect-top-level-decl-begin-annotation% self stx)
  (ast-case stx (@inline @procedure-specializer %#quote)
    ((_ (@procedure-specializer name target worker) _)
     (let (rule (procedure-specializer-rule #'name #'target #'worker))
       (inference-add-rule! (optimizer-info-inference-rules (current-compile-optimizer-info))
                            (list-ref rule 3) rule [])))
    ((_ (@inline proc) (%#quote rules))
     (let (type (optimizer-lookup-type (identifier-symbol #'proc)))
       (if (!lambda? type)
         (compile-inline-rule! type #'rules)
         (raise-compile-error "inline rule for non lambda procedure" stx #'proc))))
    ((_ ann body) (void))))

;; Compile a provider's transformer once. Keep its Scheme alongside the live
;; procedure so an importing compiler can install it without Gerbil expansion.
(def (compile-inline-rule! (type :- !lambda) rules)
  (parameterize ((current-expander-context (make-top-context))
                 (current-compile-symbol-table (make-symbol-table)))
    (eval '(import :gerbil/compiler/ssxi))
    (let (code (generate-runtime-phi (core-expand rules #t)))
      (let (expr (match code
                   (['begin . forms] ['let [] forms ...])
                   (else code)))
        (install-compiled-inline-rule! type expr)))))

(def (install-compiled-inline-rule! (type :- !lambda) code)
  (let (transformer (delay-atomic
                     (parameterize ((__scheme-source #t))
                       (##eval code))))
    (set! type.inline-typedecl code)
    (set! type.inline (lambda (stx) ((force transformer) stx)))))

;;; apply-collect-type-info
;; Respect a type seeded by the first pass, but still descend into the
;; initializer to collect any local definitions.
(def (collect-type-define-values% self stx)
  (ast-case stx ()
    ((_ (hd) expr)
     (identifier? #'hd)
     (let (sym (identifier-symbol #'hd))
       (if (optimizer-lookup-type sym) ; already has a type from top
         (compile-e self #'expr)
         (let (type (binding-expression-type #'hd #'expr apply-basic-expression-type))
           (when type (refine-binding-type! self sym type))
           (compile-e self #'expr)))))
    ((_ _ expr)
     (compile-e self #'expr))))

;; Admit operations attached to structural types and install local type
;; assertions before visiting the body that relies on them.
(def (collect-type-begin-annotation% self stx)
  (ast-case stx (@type @type.assert)
    ((_ (@type t) body)
     (let (meta (stx-e #'t))
       (when (and (object? meta) (method-ref meta ':type-operation-rules))
         (optimizer-admit-type stx meta))
       (compile-e self #'body)))
    ((_ (@type.assert assertion ...) body)
     (begin
       (for-each
         (lambda (assertion)
           (ast-case assertion ()
             ((id type)
               (identifier? #'id)
              (refine-binding-type! self (identifier-symbol #'id)
                (optimizer-resolve-type-expression stx (type-expression->datum #'type))
                #t))
             (_ (raise-compile-error "malformed type assertion" stx assertion))))
         #'(assertion ...))
       (compile-e self #'body)))
    (_ (apply-path-type-annotation% self stx))))

;; Register formal types in the lambda's local environment before analyzing the
;; body, including a possible rest binding.
(def (collect-type-lambda% self stx)
  (ast-case stx ()
    ((_ args . body)
     (begin
       (parameterize ((current-compile-local-env (xform-let-locals #'args)))
         (collect-type-lambda-formals-tail self #'args)
         (apply-body-lambda% self stx))))))

;; Process each clause with its own formals. Equal arities do not imply shared
;; lexical bindings.
(def (collect-type-case-lambda% self stx)
  (ast-case stx ()
    ((_ (hd body) ...)
     (for-each
      (lambda (hd body)
        (parameterize ((current-compile-local-env (xform-let-locals hd)))
          (collect-type-lambda-formals-tail self hd)
          (compile-e self body)))
      #'(hd ...) #'(body ...)))))

(def (collect-type-lambda-formals-tail self formals)
  (let loop ((rest formals))
    (ast-case rest ()
      ((_ . rest) (loop #'rest))
      (id
       (identifier? #'id)
       (refine-binding-type! self (identifier-symbol #'id) (unary-predicate-domain 'list?) #t))
      (_ (void)))))

(def (collect-local-binding! self stx hd expr expression-type)
  (ast-case hd ()
    ((id)
     (identifier? #'id)
     (let (sym (identifier-symbol #'id))
       (alet (type (binding-expression-type #'id expr expression-type))
         (collect-binding-type! self stx sym type #t))))
    (_ (void))))

;; Infer each parallel binding from the outer environment. Extend the visible
;; local names only for the body.
(def (collect-type-let-values% self stx (expression-type apply-basic-expression-type))
  (ast-case stx ()
    ((_ ((hd expr) ...) body)
     (begin
       (for-each (cut collect-local-binding! self stx <> <> expression-type)
                 #'(hd ...) #'(expr ...))
       (for-each (cut compile-e self <>) #'(expr ...))
       (parameterize ((current-compile-local-env (xform-let-locals #'(hd ...))))
         (compile-e self #'body))))))

;; Put the whole recursive group in scope first. A change within the group
;; merits an immediate second look at forward references, independently of any
;; changes already made by the outer traversal.
(def (collect-type-letrec-values% (self :- ::type-iteration) stx
                                  (expression-type apply-basic-expression-type))
  (ast-case stx ()
    ((_ ((hd expr) ...) body)
     (parameterize ((current-compile-local-env (xform-let-locals #'(hd ...))))
       ;; Repeat the sweep only if it learned something, including assignments
       ;; or declarations in nested initializers. Propagate changes to the
       ;; enclosing group even when the change was local to this one.
       (let ((outer-changed? self.changed?)
             (collect-e (cut collect-local-binding! self stx <> <> expression-type)))
         (set! self.changed? #f)
         (for-each collect-e #'(hd ...) #'(expr ...))
         (for-each (cut compile-e self <>) #'(expr ...))
         (if self.changed?
           (begin
             (for-each collect-e #'(hd ...) #'(expr ...))
             (for-each (cut compile-e self <>) #'(expr ...)))
           (set! self.changed? outer-changed?)))
       (compile-e self #'body)))))

;; Use the early expression query for local bindings seen during the module
;; scan.
(def (collect-top-level-type-let-values% self stx)
  (collect-type-let-values% self stx apply-raw-expression-type))

;; Apply the same early query with the recursive group's names in scope.
(def (collect-top-level-type-letrec-values% self stx)
  (collect-type-letrec-values% self stx apply-raw-expression-type))

(def (method-declaration stx)
  (ast-case stx (%#ref %#quote)
    ((_ (%#ref bind) (%#ref klass) (%#quote method) (%#ref impl) . opts)
     (runtime-identifier=? #'bind 'bind-method!)
     (let (decl (lambda (rebind?)
                  ['declare-method (identifier-symbol #'klass) (stx-e #'method)
                                   (identifier-symbol #'impl) rebind?]))
       (ast-case #'opts (%#quote)
         (() (decl #f))
         (((%#quote rebind?)) (decl (stx-e #'rebind?)))
         (_ #f))))
    (_ #f)))

;; Join the stored value with the current approximation. A later assignment must
;; not erase the contribution of an earlier one.
(def (collect-type-setq% self stx)
  (ast-case stx ()
    ((_ id expr)
     (let* ((sym (identifier-symbol #'id))
            (bind-type (optimizer-resolve-type sym))
            (expr-type (apply-basic-expression-type #'expr))
            ;; Types with nothing in common leave the value unknown.
            (reduced-type (or (greatest-common-type stx bind-type expr-type)
                              (optimizer-resolve-class stx 't::t))))
       (refine-binding-type! self sym reduced-type
                             (memq sym (current-compile-local-env)))
       (compile-e self #'expr)))))

;; #f denotes no normal successor; an empty path is reachable with no facts.
;; Only stable binding facts are tracked, never mutable object contents.
(def (expression-normal-path stx) => (Maybe List)
  ;; Atomic transfers need no graph allocation. Compound control flow delegates
  ;; to the IR; all existing inference/optimization consumers use this entry.
  (alet (path (current-compile-path-type))
    (expression-flow-transfer stx path)))

;; The increment-4 AST implementation survives only as a differential test oracle.
(def (expression-normal-path/ir stx) => (Maybe List)
  (using (analysis (analyze-flow-graph
                   (lower-flow-graph stx) (current-compile-path-type)
                   expression-flow-transfer expression-flow-split normal-path-join)
                  : flow-analysis)
    analysis.normal))

(def (expression-flow-transfer stx (path : List)) => (Maybe List)
  (parameterize ((current-compile-path-type path))
    (ast-case stx (%#begin %#if %#begin-annotation @abort)
      ;; Empty begins are opaque blocks, not recursive subgraphs.
      ((%#begin) path)
      ((%#begin expr ...) (expression-normal-path/ir stx))
      ((%#if test K E) (expression-normal-path/ir stx))
      ((%#begin-annotation (@abort) _) #f)
      ((%#begin-annotation _ expr) (expression-normal-path #'expr))
      (_ (and (not (!abort? (apply-basic-expression-type stx))) path)))))

(def (expression-flow-split test (path :? List))
  (if path
    (parameterize ((current-compile-path-type path))
      (split-expression-paths test))
    (values #f #f)))

(def (normal-path-join left right)
  ;; Separate imports can reconstruct distinct shadows of the same nominal type.
  ;; Callable shadows also carry a signature, so their kind alone is insufficient.
  (def (same-fact? a b)
    (or (eq? a b)
        (and (!class? a) (!class? b)
             (eq? (!type-id a) (!type-id b)))
        (and (!nullable? a) (!nullable? b)
             (same-fact? (!nullable-base a) (!nullable-base b)))))
  (cond
   ((eq? left right) left)
   ((not left) right)
   ((not right) left)
   (else
    ;; Keep only identical facts at both exits. Do not revive shadowed facts.
    (let loop ((rest left) (seen []) (result []))
      (match rest
        ([[id . type] . rest]
         (if (memq id seen)
           (loop rest seen result)
           (loop rest (cons id seen)
                 (if (same-fact? type (agetq id right))
                   (cons (cons id type) result)
                   result))))
        ([] (reverse! result)))))))

(def (map-path-type-sequence self forms)
  (let loop ((rest forms) (path (current-compile-path-type)) (result []))
    (if (null? rest)
      (reverse! result)
      (let-values (((value next-path)
                    (parameterize ((current-compile-path-type (or path [])))
                      (let* ((expr (car rest))
                             (value (compile-e self expr)))
                        (values value (and path (expression-normal-path expr)))))))
        ;; Still visit unreachable syntax, but do not export its facts.
        ;; Leave each dynamic path scope before visiting the next expression.
        (loop (cdr rest) next-path (cons value result))))))

;; Visit the sequence for its effects on the pass, threading the normal
;; continuation of each expression into its successor.
(def (apply-path-type-begin% self stx)
  (ast-case stx ()
    ((_ expr ...)
     (begin
       (map-path-type-sequence self #'(expr ...))
       (void)))))

;; Infer the final expression under the facts established by its predecessors.
;; If control cannot reach it, the sequence has no normal result.
(def (basic-expression-type-begin% self stx)
  (ast-case stx ()
    ((_ expr ...)
     (let loop ((rest #'(expr ...)) (path (current-compile-path-type)))
       (cond
        ((not path) (make-!abort))
        ((null? rest) (optimizer-resolve-class stx 'void::t))
        ((null? (cdr rest))
         (parameterize ((current-compile-path-type path))
           (compile-e self (car rest))))
        (else
         (loop (cdr rest)
               (parameterize ((current-compile-path-type path))
                 (expression-normal-path (car rest))))))))))

;; Collect both arms while types are still changing. Verification can use the
;; settled facts to skip unreachable arms, but must always check the test.
(def (apply-path-type-if% self stx)
  (visit-conditional self stx expression-path-types))

(def (verify-if% self stx)
  (visit-conditional self stx split-expression-paths))

(def (visit-conditional self stx paths)
  (ast-case stx ()
    ((_ test K E)
     (let-values (((true-path false-path) (paths #'test)))
       (compile-e self #'test)
       (when true-path
         (parameterize ((current-compile-path-type true-path))
           (compile-e self #'K)))
       (when false-path
         (parameterize ((current-compile-path-type false-path))
           (compile-e self #'E)))))))

;; Only a fixed implementation can promise a postcondition. The unchecked
;; entry shares the declaration of its checked sibling. Fn variables hold
;; ordinary procedures after an erased assignment check.
(def (binding-implementation-type id)
  (def (immutable-binding id)
    (alet (b (compile-resolve-identifier id))
      (and (runtime-binding? b) (not (&runtime-binding-mutable? b)) b)))
  (alet* ((b (immutable-binding id))
          (source (cond ((pgetq checked-entry: (binding-properties b)) => immutable-binding)
                        (else b))))
    (runtime-binding-type source)))

(def (binding-result-predicate id)
  (alet* ((meta (binding-implementation-type id))
          (get (method-ref meta ':result-predicate)))
    (get meta)))

(def (fixed-predicate-name id)
  (and (identifier? id)
       (let* ((id (core-quote-syntax id))
              (b (compile-resolve-identifier id)))
         (and (runtime-binding? b) (not (&runtime-binding-mutable? b))
              (identifier-symbol id)))))

(def (predicate-result-domain pred)
  (alet (name (fixed-predicate-name pred))
    (unary-predicate-domain name)))

;; An exact class predicate can exclude members on either path. A predicate
;; summary only describes success: a failed refinement need not exclude its
;; entire domain.
(def (split-union-paths name known klass path)
  (def base (if (!nullable? known) (!nullable-base known) known))
  (def members (if (!union? base) (!union-members base) [base]))
  (def alternatives
    (if (!nullable? known)
      (cons (optimizer-resolve-class name 'false::t) members)
      members))
  (def (refine types)
    (if (null? types) path (cons (cons name (union-type types)) path)))
  (values (refine (filter-map (lambda (type)
                                (and (not (!type-disjoint? type klass))
                                     (narrower-known-type type klass)))
                    alternatives))
          (refine (filter (lambda (type) (not (!type-subtype? type klass))) alternatives))))

(def (predicate-paths pred args path operand-id)
  (def failure path)
  (def (learn entry path)
    (let (id (operand-id (list-ref args (car entry))))
      (if (and (identifier? id) (not (mutable-binding? id)))
        (let* ((name (identifier-symbol id))
               (known (or (agetq name path) (optimizer-resolve-type name))))
          (if (and (or (!union? known) (!nullable? known))
                   (null? (cdr args)) (nominal-predicate-class (identifier-symbol pred)))
            (let-values (((yes no) (split-union-paths name known (cdr entry) path)))
              (set! failure no)
              yes)
            (let (learned (narrower-known-type known (cdr entry)))
              (if (eq? known learned) path (cons (cons name learned) path)))))
        path)))
  (if (mutable-binding? pred) (values path path)
    (let (success (foldl learn path (predicate-domain-types (identifier-symbol pred) (length args))))
      (values success failure))))

(def (assumed-predicate-path checks)
  (foldl (lambda (check path)
           (ast-case check ()
             ((pred arg ...)
              (let-values (((yes _) (predicate-paths #'pred #'(arg ...) path identity)))
                yes))))
    (current-compile-path-type) checks))

;; Scope the entry predicates assumed by an unchecked implementation to its
;; body. Other annotations leave the incoming path alone.
(def (apply-path-type-annotation% self stx)
  (ast-case stx (@assume-predicates)
    ((_ (@assume-predicates check ...) body)
     (parameterize ((current-compile-path-type (assumed-predicate-path #'(check ...))))
       (compile-e self #'body)))
    ((_ _ body) (compile-e self #'body))))

;; Facts apply only to stable bindings, including when a branch creates a closure.
(def (expression-path-types test)
  ;; Syntax-preserving visitors need a context even for unreachable arms.
  (let-values (((yes no) (split-expression-paths test)))
    (values (or yes (current-compile-path-type))
            (or no (current-compile-path-type)))))

(def (split-expression-paths test)
  (def path (current-compile-path-type))
  (ast-case test (%#if %#quote %#call %#ref)
    ((%#quote value)
     (if (stx-e #'value) (values path #f) (values #f path)))
    ((%#if condition K E)
     ;; Join only the routes that can produce the same truth value.
     (let*-values (((yes no) (split-expression-paths #'condition))
                   ((K-yes K-no) (expression-flow-split #'K yes))
                   ((E-yes E-no) (expression-flow-split #'E no)))
       (values (normal-path-join K-yes E-yes)
               (normal-path-join K-no E-no))))
    ((%#call (%#ref -not) expr)
     (and (runtime-identifier=? #'-not 'not)
          (not (mutable-binding? #'-not)))
     (let-values (((true-path false-path) (split-expression-paths #'expr)))
       (values false-path true-path)))
    ((%#ref obj)
     (not (mutable-binding? #'obj))
     (let* ((name (identifier-symbol #'obj))
            (type (optimizer-resolve-type name)))
       (cond
        ((!nullable? type)
         (values (cons (cons name (!nullable-base type)) path)
                 (cons (cons name (optimizer-resolve-class test 'false::t)) path)))
        ((and (!class? type) (eq? (!type-id type) 'false)) (values #f path))
        (else (values path path)))))
    ((%#call (%#ref pred) arg ...)
     (predicate-paths #'pred #'(arg ...) path
       (lambda (expr)
         (ast-case expr (%#ref) ((%#ref id) #'id) (_ #f)))))
    (_ (values path path))))

;; apply-refine-type-info
(def (apply-refine-type-info stx (calls #f) (writes #f) (widen? #f))
  (force ::refine-type-info-bind-methods!)
  (let (pass (::refine-type-info calls: calls writes: writes widen?: widen?))
    (parameterize ((current-compile-method pass))
      (compile-e pass stx))
    (&::type-iteration-changed? pass)))

;; Mutually dependent results can trade places forever. After many rounds
;; only let types widen, so that they settle.
(def (refine-types! stx calls writes)
  (def budget (&compile-budgets-fixpoint (current-compile-budgets)))
  (let loop ((rounds 0))
    (when (fx= rounds budget)
      (warn-budget-exhausted 'fixpoint budget stx "widening inferred types"))
    (when (apply-refine-type-info stx calls writes (fx>= rounds budget))
      (loop (fx1+ rounds)))))

;; Each named projection is stable only if the binding itself is never set!.
;; A single formal captures the entire result and uses ordinary binding inference.
(def (refine-values-bindings! self hd expr local?)
  (def (bind! id component)
    (when (identifier? id)
      (let (sym (identifier-symbol id))
        (unless (mutable-binding? id)
          (refine-binding-type! self sym component local?)))))
  (let (type (apply-basic-expression-type expr))
    (when (!values? type)
      (let loop ((hd hd) (components (!values-components type)))
        (ast-case hd ()
          ((id . rest)
           (when (pair? components)
             (bind! #'id (car components))
             (loop #'rest (cdr components))))
          (rest
           (identifier? #'rest)
           (bind! #'rest (unary-predicate-domain 'list?)))
          (_ (void)))))))

;; Refine stable definitions, solving recursive return equations for named
;; lambdas. A destructuring definition can refine its named results
;; independently.
(def (refine-type-define-values% self stx)
  (ast-case stx ()
    ((_ (id) expr)
     (identifier? #'id)
     (let (sym (identifier-symbol #'id))
       (unless (mutable-binding? #'id)
         (alet (type (binding-expression-type #'id #'expr apply-basic-expression-type))
           (when (and (!lambda? type) (lambda-expr? #'expr))
             (refine-recursive-result! sym #'expr type []))
           (unless (!class-meta? type)
             (refine-binding-type! self sym type #f))))
       (compile-e self #'expr)))
    ((_ hd expr)
     (begin
       (refine-values-bindings! self #'hd #'expr #f)
       (compile-e self #'expr)))))

;; A source is either the local lambda or the name it aliases. Keep a
;; domain only if every link has a single use, including checked aliases.
(defstruct local-call (source use) final: #t)

(def (argument-lambda (calls : HashTable) arg)
  (ast-case arg (%#lambda %#ref)
    ((%#lambda . _) arg)
    ((%#ref id)
     (let loop ((name (identifier-symbol #'id)))
       (alet (entry (hash-get calls name))
         (let (source (local-call-source entry))
           (if (symbol? source) (loop source) source)))))
    (_ #f)))

;; Share the same verified fixed domains with call specialization. An
;; erased procedure check alone says nothing about how a value is used.
(def (procedure-argument-domains id args)
  (alet* ((name (identifier-symbol id))
          (summary (hash-get (optimizer-higher-order-summaries) name))
          (escapes (pgetq escapes: summary))
          (binding (compile-resolve-identifier id))
          (_ (module-binding? binding))
          (type (optimizer-resolve-type name))
          (_ (!procedure? type))
          (signature (!procedure-signature type))
          (inputs (!signature-arguments signature))
          (_ (and (list? inputs) (= (length inputs) (length args)))))
    (map (lambda (input i)
           (and (not (memv i escapes))
                (match input
                  (['fn [n types #f [] #f _]] (and (= n (length types)) types))
                  (else #f))))
         inputs (iota (length inputs)))))

;; A single direct call binds its arguments just like a let. A higher-order
;; call supplies the same information through its verified domain.
(def (refine-local-arguments! self expr args (argument-type apply-basic-expression-type)
                              (observe-input! #f))
  (def (refine! id arg)
    (when (identifier? id)
      (let (binding (compile-resolve-identifier id))
        (when (and (local-binding? binding) (not (&runtime-binding-mutable? binding)))
          ;; The incoming formal describes a contract, not evidence that
          ;; the caller satisfied it. Refine it only from compatible inputs.
          (alet* ((type (argument-type arg))
                  (_ (or (not (runtime-binding-type binding))
                         (!type-subtype? type (optimizer-admit-type id (runtime-binding-type binding))))))
            (cond
             ((or (!class? type) (and (!nullable? type) (!class? (!nullable-base type))))
              (refine-binding-type! self (identifier-symbol id) type #t)
              (when observe-input! (observe-input! 'nominal-type id type)))
             ((and observe-input! (structural-type? type))
              ;; Only the outer representation survives a component write.
              (alet (base (without-structure type))
                (refine-binding-type! self (identifier-symbol id) base #t))
              (observe-input! 'product-shape id type))))))))
  (ast-case expr (%#lambda)
    ((%#lambda (id ...) _)
     (when (fx= (length #'(id ...)) (length args))
       (for-each refine! #'(id ...) args)))
    (_ (void))))

;; A directly applied lambda (e.g. a cond => receiver) has one call by
;; construction. Refine its formals on the path where the call occurs.
(def (refine-type-call% (self :- ::refine-type-info) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) arg ...)
     (begin
       (alet (domains (and self.calls (procedure-argument-domains #'id #'(arg ...))))
         (for-each
          (lambda (arg domain)
            (alet (proc (and domain (argument-lambda self.calls arg)))
              (refine-local-arguments! self proc domain (cut optimizer-resolve-type-expression arg <>))))
          #'(arg ...) domains))
       (apply-operands self stx)))
    ((_ rator arg ...)
     (begin
       (refine-local-arguments! self #'rator #'(arg ...))
       (compile-e self #'rator)
       (for-each (cut compile-e self <>) #'(arg ...))))))

;; A mutable local has no fixed dispatch target. Join the results of all
;; implementations, including every arm. Never copy an entry or its effects.
(def (refine-local-procedure! (self :- ::refine-type-info) id)
  (def (join proc result)
    (cond
     ((!case-lambda? proc) (foldl join result (!case-lambda-clauses proc)))
     ((and result (!lambda? proc))
      (alet* ((sig (!procedure-signature proc))
              (_ (not (soft-type-term? (!signature-return sig))))
              (type (optimizer-signature-return-type id sig))
              (_ (not (!unspecified? type)))
              (_ (or (not (structural-type? type)) (!signature-declared-return? sig))))
        (greatest-common-type id result type)))
     (else #f)))
  ;; Only single-value let binders reach here. A formal or a destructured
  ;; binding has an additional incoming value outside the collected writes.
  (alet* ((_ self.writes)
          (writes (hash-get self.writes (compile-resolve-identifier id)))
          (_ (pair? (cdr writes)))
          (type (foldl (lambda (expr result)
                         (and result (join (apply-basic-expression-type expr) result)))
                  (make-!abort) writes))
          (_ (not (or (!abort? type) (eq? (!type-id type) 't)))))
    (refine-binding-type! self (identifier-symbol id)
      (make-!procedure 'procedure
        (!signature return: (optimizer-result-type-expression type)
                    declared-return?: (structural-type? type)))
      #t)))

;; Use a known call to refine a local lambda's formals. For a mutable procedure,
;; only conclusions shared by all its possible implementations survive.
(def (refine-type-let-values% (self :- ::refine-type-info) stx)
  (def (collect-e hd expr)
    (ast-case hd ()
      ((id)
       (identifier? #'id)
       (let (sym (identifier-symbol #'id))
         (if (mutable-binding? #'id)
           (refine-local-procedure! self #'id)
           (begin
             (when (and self.calls (lambda-expr? expr))
               (alet* ((entry (hash-get self.calls sym))
                       (args (local-call-use entry)))
                 (when (pair? args)
                   (refine-local-arguments! self expr args))))
             (alet (type (binding-expression-type #'id expr apply-basic-expression-type))
               (unless (!class-meta? type)
                 (refine-binding-type! self sym type #t)))))))
      (_ (refine-values-bindings! self hd expr #t))))

  (ast-case stx ()
    ((_ ((hd expr) ...) body)
     (begin
       (for-each collect-e #'(hd ...) #'(expr ...))
       (for-each (cut compile-e self <>) #'(expr ...))
       (parameterize ((current-compile-local-env (xform-let-locals #'(hd ...))))
         (compile-e self #'body))))))

;; Include sibling definitions when solving a recursive result. References
;; between initializers use the same local environment as the body.
(def (refine-type-letrec-values% self stx)
  (def (collect-e hd expr bindings)
    (ast-case hd ()
      ((id)
       (identifier? #'id)
       (let (sym (identifier-symbol #'id))
         (if (mutable-binding? #'id)
           (refine-local-procedure! self #'id)
           (alet (type (binding-expression-type #'id expr apply-basic-expression-type))
             (when (and (!lambda? type) (lambda-expr? expr))
               (refine-recursive-result! sym expr type bindings))
             (unless (!class-meta? type)
               (refine-binding-type! self sym type #t))))))
      (_ (refine-values-bindings! self hd expr #t))))

  (ast-case stx ()
    ((_ ((hd expr) ...) body)
     (parameterize ((current-compile-local-env (xform-let-locals #'(hd ...))))
       (let (bindings #'((hd expr) ...))
         (for-each (lambda (hd expr) (collect-e hd expr bindings))
                   #'(hd ...) #'(expr ...)))
       (for-each (cut compile-e self <>) #'(expr ...))
       (compile-e self #'body)))))

;; In a return equation, a tail call back to the same procedure adds no
;; result. This assumption belongs only to tail positions in this query.
;; Operand inference, control-flow analysis and the optimizer see the
;; ordinary procedure signature throughout.
(defcompile-method #f (::tail-result ::raw-expression-type)
  ((targets : HashTable) (aliases : HashTable))
  (%#ref              tail-result-ref%)
  (%#if               tail-result-if%)
  (%#call             tail-result-call%)
  (%#let-values       tail-result-let%)
  (%#letrec-values    tail-result-let%)
  (%#letrec*-values   tail-result-let%))

(def (refine-recursive-result! sym expr (type :- !lambda) bindings)
  (alet (sig type.signature)
    ;; On the second refinement a recursive call can still carry the
    ;; earlier (Values ... :t) approximation. Solve the normal exits
    ;; independently so that a newly proved field can replace it.
    (when (match (!signature-return sig)
            (['values . fields] (memq 't::t fields))
            (other (memq other '(#f t::t))))
      (ast-case expr ()
        ((_ args body)
         (let (decl (apply-extract-lambda-signature #'body formals: #'args))
           (unless (and decl (!signature-return decl))
             (force ::tail-result-bind-methods!)
             (let* ((recurred? #f)
                    (targets (make-hash-table-eq))
                    (self (::tail-result targets: targets aliases: (make-hash-table-eq))))
               (bind-tail-results! self bindings)
               (hash-put! targets sym
                 (lambda ()
                   (set! recurred? #t)
                   (make-!abort)))
               (alet (result (compile-e self #'body))
                 ;; A cycle alone supplies no concrete exit.
                 (when (and recurred? (not (!abort? result)) (not (eq? (!type-id result) 't)))
                   (!signature-return-set! sig (optimizer-result-type-expression result))))))))))))

;; A match success continuation can return a captured binding. Its other exits
;; (including recursive calls) are still checked by the ordinary return equation.
(defcompile-method (apply-tail-reference) (::tail-reference ::false) ()
  final:
  (%#ref              tail-reference-ref%)
  (%#if               tail-reference-if%)
  (%#begin            apply-last-begin%)
  (%#begin-annotation apply-begin-annotation%)
  (%#let-values       apply-body-last-let-values%)
  (%#letrec-values    apply-body-last-let-values%)
  (%#letrec*-values   apply-body-last-let-values%))

;; A stable tail reference identifies the captured binding that can affect this
;; continuation's result.
(def (tail-reference-ref% self stx)
  (ast-case stx () ((_ id) (and (not (mutable-binding? #'id)) (identifier-symbol #'id)))))

;; Return a single binding ID when possible. The #t sentinel means several
;; different captures may supply the result.
(def (tail-reference-if% self stx)
  (ast-case stx ()
    ((_ _ yes no)
     (let ((a (compile-e self #'yes)) (b (compile-e self #'no)))
       (if (and a b (not (eq? a b))) #t (or a b))))))

(def (tail-binding-fact (self :- ::tail-result) name path)
  (let (root (hash-ref self.aliases name name))
    (ormap (lambda (entry)
             (let (key (car entry))
               (and (eq? root (hash-ref self.aliases key key)) (cdr entry))))
           path)))

;; Memoize by the type of the returned capture. Keying on the whole caller
;; path enumerates unrelated combinations of guards in expanded matches.
(def (bind-tail-results! (self :- ::tail-result) bindings)
  (def targets self.targets)
  (def path (current-compile-path-type))
  (def (register! sym expr)
    (ast-case expr (%#lambda %#begin-annotation)
      ((%#begin-annotation ann body)
       (identifier? #'ann)
       (register! sym #'body))
      ((%#lambda args body)
       (let ((results []) (capture (delay (apply-tail-reference #'body))))
         (def (infer)
           (let* ((caller (current-compile-path-type))
                  (name (and (pair? caller) (not (eq? caller path)) (force capture)))
                  (fact (and (symbol? name) (tail-binding-fact self name caller))))
             (cond
              ((assq fact results) => cdr)
              (else
               ;; A separate cycle through helpers is opaque in this equation.
               (hash-put! targets sym false)
               (let (result (parameterize ((current-compile-path-type
                                            (if fact (cons (cons name fact) path) path)))
                              (compile-e self #'body)))
                 (hash-put! targets sym infer)
                 (set! results (cons (cons fact result) results))
                 result)))))
         (hash-put! targets sym infer)))
      (_ (void))))
  (for-each
    (lambda (binding)
      (ast-case binding ()
        (((id) expr)
         (and (identifier? #'id) (not (mutable-binding? #'id)))
         (register! (identifier-symbol #'id) #'expr))
        (_ (void))))
    bindings))

;; Use a narrower fact about the returned binding or its stable alias when the
;; calling path supplies one.
(def (tail-result-ref% (self :- ::tail-result) stx)
  (ast-case stx ()
    ((_ id)
     (narrower-known-type (basic-expression-type-ref% self stx)
       (tail-binding-fact self (identifier-symbol #'id) (current-compile-path-type))))))

;; Record simple aliases and local result procedures before examining the body.
;; This lets a continuation return a captured value under its caller's path
;; facts.
(def (tail-result-let% (self :- ::tail-result) stx)
  (ast-case stx (%#let-values %#ref)
    ((form bindings body)
     (begin
       ;; Only a nonrecursive let reads an already initialized outer binding.
       (when (eq? (stx-e #'form) '%#let-values)
         (for-each
          (lambda (binding)
            (ast-case binding (%#ref)
              (((id) (%#ref src))
               (and (identifier? #'id) (not (mutable-binding? #'id)) (not (mutable-binding? #'src)))
               (let (name (identifier-symbol #'src))
                 (hash-put! self.aliases (identifier-symbol #'id) (hash-ref self.aliases name name))))
              (_ (void))))
          #'bindings))
       (bind-tail-results! self #'bindings)
       (compile-e self #'body)))))

;; A tail call to the current loop contributes no new result type. Follow known
;; local continuations and defer unrelated calls to ordinary expression
;; inference.
(def (tail-result-call% (self :- ::tail-result) stx)
  (ast-case stx (%#ref %#lambda %#letrec-values)
    ;; A nested named let can tail-call the enclosing loop. Solve its exits
    ;; in the same return equation; its own back edge contributes no value.
    ((_ (%#letrec-values (((id) (%#lambda formals body))) (%#ref entry)) . args)
     (and (compile-free-identifier=? #'id #'entry) (not (mutable-binding? #'id)))
     (begin
       (hash-put! self.targets (identifier-symbol #'id) make-!abort)
       (compile-e self #'body)))
    ;; A cond => arm can put the recursive tail call inside an immediately
    ;; applied lambda. Atomic operands preserve the current path facts.
    ((_ (%#lambda formals body) . args)
     (andmap atomic-operand? #'args)
     (compile-e self #'body))
    ((_ (%#ref id) . _)
     (cond
      ((hash-get self.targets (identifier-symbol #'id)) => (lambda (infer) (infer)))
      (else (apply-basic-expression-type stx))))
    (_ (apply-basic-expression-type stx))))

;; Join both exits using this recursive result query under each branch's path
;; conditions.
(def (tail-result-if% self stx)
  (expression-type-if stx (cut compile-e self <>)))

;; Refine nested bindings with the formal names in scope. Keep any information
;; already learned from calls to the lambda.
(def (refine-type-lambda% self stx)
  (ast-case stx ()
    ((_ args . body)
     (parameterize ((current-compile-local-env (xform-let-locals #'args)))
       (apply-body-lambda% self stx)))))

;; Refine each body independently so a clause sees only its own formals and the
;; enclosing bindings.
(def (refine-type-case-lambda% self stx)
  (ast-case stx ()
    ((_ (hd body) ...)
     (for-each
      (lambda (hd body)
        (parameterize ((current-compile-local-env (xform-let-locals hd)))
          (compile-e self body)))
      #'(hd ...) #'(body ...)))))

;;; apply-basic-expression-type
(def basic-expression-type-annotations (make-hash-table-eq))
(defrules defbasic-expression-type-annotations ()
  ((_ (id type-e) ...)
   (begin
     (hash-put! basic-expression-type-annotations 'id type-e) ...)))

;; Combine predicate evidence with the expression's type. A successful checked
;; identity cast can retain a narrower input type when the failure arm aborts.
;; Other annotations dispatch through the table below.
(def (basic-expression-type-begin-annotation% self stx)
  (ast-case stx (@assume-predicates @result-fact @type %#let-values %#if %#ref)
    ((_ (@assume-predicates . _) _) (apply-path-type-annotation% self stx))
    ((_ (@result-fact pred) expr)
     (narrower-known-type (compile-e self #'expr) (predicate-result-domain #'pred)))
    ;; A successful nominal check returns its input. Preserve a known
    ;; class subtype or procedure implementation across the check.
    ((_ (@type target) (%#let-values (((id) input)) (%#if _ (%#ref result) fail)))
     (and (compile-free-identifier=? #'id #'result) (not (mutable-binding? #'id)))
     (let (target (basic-expression-type-annotation-typedecl stx #'(@type target)))
       (or (and (!class? target) (not (!class-final? target))
                (alet (actual (compile-e self #'input))
                  (and (or (!class? actual) (!procedure? actual)) (!type-subtype? actual target)
                       (!abort? (compile-e self #'fail)) actual)))
           target)))
    ((_ ann expr)
     (ast-case #'ann ()
       ((annotation . args)
        (identifier? #'annotation)
        (cond
         ((hash-get basic-expression-type-annotations (stx-e #'annotation))
          => (lambda (type-e) (type-e stx #'ann)))
         (else
          (compile-e self #'expr))))
       (_ (compile-e self #'expr))))))

;; Translate a prelude type object through its :type protocol or resolve a type
;; expression already in compiler notation.
(def (basic-expression-type-annotation-typedecl stx ann)
  (ast-case ann ()
    ((_ type-id)
     (let (target (stx-e #'type-id))
       (if (and (object? target) (method-ref target ':type))
         (optimizer-admit-type stx target)
         (optimizer-resolve-type-expression stx (type-expression->datum #'type-id)))))))

;; An explicit Fn assertion supplies the signature guarantee that an erased
;; procedure? check cannot establish.
(def (basic-expression-type-annotation-assert-fn stx ann)
  (ast-case ann ()
    ((_ type)
     (optimizer-resolve-type-expression stx (cons 'verified-fn (cdr (type-expression->datum #'type)))))))

;; Build the shadow descriptor from direct supers and logical slots. The !class
;; initializer computes inherited layout.
(def (basic-expression-type-annotation-mop.class stx ann)
  (ast-case ann ()
    ((_ type-id super slots ctor-method struct? final? metaclass)
     (let ((type-id (stx-e #'type-id))
           (super (stx-map identifier-symbol #'super))
           (slots (stx-map stx-e #'slots))
           (ctor-method (stx-e #'ctor-method))
           (struct? (stx-e #'struct?))
           (final? (stx-e #'final?))
           (metaclass (and (stx-e #'metaclass) (identifier-symbol #'metaclass))))
       (make-!class-meta
        (make-!class type-id super slots ctor-method struct? final? #f metaclass))))))

;; A system class contributes nominal ancestry without a Gerbil field layout for
;; allocation.
(def (basic-expression-type-annotation-mop.system stx ann)
  (ast-case ann ()
    ((_ type-id super)
     (let ((type-id (stx-e #'type-id))
           (super (stx-map identifier-symbol #'super)))
       (make-!class-meta
        (make-!class type-id super [] #f #f #f #t #f))))))

;; Associate the generated constructor with its class descriptor binding.
(def (basic-expression-type-annotation-mop.constructor stx ann)
  (ast-case ann ()
    ((_ type-t)
     (make-!constructor (identifier-symbol #'type-t)))))

;; Record which class a successful test establishes for the operand.
(def (basic-expression-type-annotation-mop.predicate stx ann)
  (ast-case ann ()
    ((_ type-t)
     (make-!predicate (identifier-symbol #'type-t)))))

;; Recognize membership in an existing interface wrapper.
(def (basic-expression-type-annotation-instance-predicate stx ann)
  (ast-case ann ()
    ((_ type-t)
     (make-!instance-predicate (identifier-symbol #'type-t)))))

;; Keep the slot name for layout resolution and the original receiver check
;; policy for call lowering.
(def (basic-expression-type-annotation-mop.accessor stx ann)
  (ast-case ann ()
    ((_ type-t slot checked?)
     (make-!accessor (identifier-symbol #'type-t)
                     (stx-e #'slot)
                     (stx-e #'checked?)))))

;; Describe the writer independently so its check policy survives even when both
;; checked and unchecked entries exist.
(def (basic-expression-type-annotation-mop.mutator stx ann)
  (ast-case ann ()
    ((_ type-t slot checked?)
     (make-!mutator (identifier-symbol #'type-t)
                    (stx-e #'slot)
                    (stx-e #'checked?)))))

;; Associate the interface descriptor with its declared method names.
(def (basic-expression-type-annotation-interface stx ann)
  (ast-case ann ()
    ((_ type-t methods)
     (make-!interface (identifier-symbol #'type-t)
                      (stx-map stx-e #'methods)))))

;; A builtin predicate supplies a nominal refinement for its argument.
(def (basic-expression-type-annotation-predicate stx ann)
  (ast-case ann ()
    ((_ type-t)
     (make-!primitive-predicate (identifier-symbol #'type-t)))))

;; An aborting expression contributes no value to a join of normal results.
(def (basic-expression-type-annotation-abort stx ann)
  (ast-case ann ()
    ((_) (make-!abort))))

(defbasic-expression-type-annotations
  (@mop.class       basic-expression-type-annotation-mop.class)
  (@mop.constructor basic-expression-type-annotation-mop.constructor)
  (@mop.predicate   basic-expression-type-annotation-mop.predicate)
  (@mop.accessor    basic-expression-type-annotation-mop.accessor)
  (@mop.mutator     basic-expression-type-annotation-mop.mutator)
  (@mop.system      basic-expression-type-annotation-mop.system)
  (@interface       basic-expression-type-annotation-interface)
  (@interface.predicate basic-expression-type-annotation-instance-predicate)
  (@type            basic-expression-type-annotation-typedecl)
  (@assert-fn       basic-expression-type-annotation-assert-fn)
  (@predicate       basic-expression-type-annotation-predicate)
  (@abort           basic-expression-type-annotation-abort))

;; Record a forwarding target when the formals are passed through unchanged.
;; Otherwise infer the positional signature from this arm.
(def (raw-expression-type-lambda% self stx)
  (ast-case stx ()
    ((_ . form)
     ;; delegate dispatch
     (dispatch-lambda-form? #'form)
     (make-!lambda (lambda-form-arity #'form) (dispatch-lambda-form-delegate #'form)))

    ((_ . form)
     ;; generic lambda -- track type for call arity checking and return type inference
     (let (signature (lambda-form-infer-signature #'form))
       (make-!lambda (lambda-form-arity #'form) #f signature: signature)))))

;; Recognize the keyword wrapper and its argument dispatcher before testing for
;; a plain forwarding lambda. Their argument conventions differ even when each
;; body consists of one call.
(def (basic-expression-type-lambda% self stx)
  (begin-annotation @match:prefix
    (ast-case stx (%#call %#ref %#quote)
      ((_ args (%#call (%#ref -apply) (%#ref -keyword-dispatch) (%#quote kwt)
                       (%#ref dispatch) (%#ref -args)))
       ;; kw-lambda
       (and (identifier? #'args)
            (runtime-identifier=? #'-apply 'apply)
            (runtime-identifier=? #'-keyword-dispatch 'keyword-dispatch)
            (compile-free-identifier=? #'args #'-args))
       (let* ((tab (stx-e #'kwt))
              (keys (and tab (filter identity (vector->list tab)))))
         (make-!kw-lambda keys (identifier-symbol #'dispatch))))

      ((_ (kwvar . args)
          (%#call (%#ref -apply) (%#ref main) (%#ref -kwvar)
                  (%#call (%#ref -hash-ref) (%#ref -xkwvar) (%#quote key) (%#ref -absent-value))
                  ...
                  (%#ref -args)))
       ;; kw-lambda dispatch
       (and (identifier? #'kwvar)
            (identifier? #'args)
            (runtime-identifier=? #'-apply 'apply)
            (compile-free-identifier=? #'kwvar #'-kwvar)
            (andmap stx-keyword? #'(key ...))
            (andmap (cut runtime-identifier=? <> 'symbolic-table-ref) #'(-hash-ref ...))
            (andmap (cut runtime-identifier=? <> 'absent-value) #'(-absent-value ...))
            (andmap (cut compile-free-identifier=? <> #'kwvar) #'(-xkwvar ...)))
       (make-!kw-lambda-primary (map stx-e #'(key ...)) (identifier-symbol #'main)))

      ((_ . form)
       ;; delegate dispatch
       (dispatch-lambda-form? #'form)
       (make-!lambda (lambda-form-arity #'form) (dispatch-lambda-form-delegate #'form)))

      ((_ . form)
       ;; generic lambda -- track type for call arity checking and return type inference
       (let (signature (lambda-form-infer-signature #'form))
         (make-!lambda (lambda-form-arity #'form) #f signature: signature))))))

;; Retain a signature per arm for known arities. Join the results for callers
;; that cannot select an individual arm.
(def (basic-expression-type-case-lambda% self stx)
  (def (clause-e form)
    (let ((signature (lambda-form-infer-signature form) :- !signature)
          (entry (and (dispatch-lambda-form? form) (dispatch-lambda-form-delegate form))))
      ;; At -O0 the target can be local and its name cannot appear in
      ;; SSXI. Preserve its declaration on the forwarding arm itself.
      (alet* ((_ entry)
              (target (optimizer-resolve-type entry))
              (_ (!lambda? target))
              (declared (!procedure-signature target))
              (_ (!signature-declared-return? declared))
              (_ (equal? signature.return (!signature-return declared))))
        (set! signature.declared-return? #t))
      (make-!lambda (lambda-form-arity form) entry signature: signature)))

  (def (return-type-e clauses)
    (let loop ((rest clauses) (result (make-!abort)))
      (match rest
        ([clause . rest]
         (using (clause :- !lambda)
           (alet (return (optimizer-signature-return-type stx clause.signature))
             (alet (joined (greatest-common-type stx result return))
               (loop rest joined)))))
        (else result))))

  (ast-case stx ()
    ((_ . clauses)
     (let* ((clauses (map clause-e #'clauses))
            (return (return-type-e clauses)))
       (make-!case-lambda
        clauses
        signature: (and return
                         (alet (return-type (optimizer-result-type-expression return))
                          (make-!signature return: return-type))))))))

(def basic-expression-type-special (make-hash-table-eq))
(defrules defbasic-expression-type-special ()
  ((_ (id type-e) ...)
   (begin
     (hash-put! basic-expression-type-special 'id type-e) ...)))

;; Lifted unchecked entries and local procedures need not have an SSI
;; binding. Their implementation signature still carries the return contract.
(def (declared-call-result id args (operand-type apply-basic-expression-type))
  (def (implementation-result proc)
    (alet* ((sig (!procedure-signature proc))
            (_ (!signature-declared-return? sig)))
      (optimizer-signature-return-type id sig)))
  (let* ((name (identifier-symbol id))
         (proc (optimizer-resolve-type name)))
    (if (mutable-binding? id)
      ;; Only the common result of the local implementations is evidence.
      ;; The erased Fn contract itself checks the result at the call.
      (and (local-binding? (compile-resolve-identifier id))
           (!procedure? proc) (not (!fn? proc))
           (implementation-result proc))
      (or (element-result-type id name args operand-type)
          ;; An extern can have a quantified implementation in SSXI
          ;; without the declaring module's binding metadata.
          (and (!forall? proc) {proc.return-type #f id args operand-type})
          (and (!lambda? proc) (implementation-result proc))
          ;; An optional procedure can forward to a lifted implementation.
          ;; Only the selected arm or its target can guarantee the result.
          (alet* ((_ (!case-lambda? proc))
                  (arm (find (cut !lambda-arity-match? <> args) (!case-lambda-clauses proc))))
            (or (implementation-result arm)
                (alet* ((entry (!lambda-dispatch arm))
                        (target (optimizer-resolve-type entry))
                        (_ (!lambda? target)))
                  (implementation-result target))))
          (binding-call-result id args)))))

;; A separately compiled procedure can publish its result in SSI alone.
;; The checked entry establishes its input contracts; only a definition's
;; implementation signature can promise a result after a successful call.
(def (binding-call-result id args)
  (alet* ((binding (compile-resolve-identifier id))
          (_ (module-binding? binding))
          (_ (not (&runtime-binding-mutable? binding)))
          (meta (runtime-binding-type binding))
          (project (method-ref meta ':implementation-signature))
          (arms (project meta (cut optimizer-meta-type-expression id <>)))
          (_ (pair? arms)))
    (let ((result (last (car arms)))
          (type (optimizer-resolve-type (identifier-symbol id))))
      (narrower-known-type
       (cond ((!forall? type) {type.return-type #f id args})
             ((soft-type-term? result)
              (and (null? (cdr arms)) (soft-call-result id (apply make-!fn-arm (car arms)) args #f)))
             (else
              (and result (andmap (lambda (arm) (equal? result (last arm))) (cdr arms))
                   (optimizer-result-type id result))))
       (alet (pred (binding-result-predicate id)) (predicate-result-domain pred))))))

;; Builder arguments describe a freshly constructed product. A projection
;; can reuse that evidence while the fresh instance has no writable alias.
(def (product-declaration relation name)
  (alet (info (current-compile-optimizer-info))
    (ormap (lambda (rule)
             (let (head (cadr rule))
               (and (eq? (cadr head) name) (cddr head))))
      (hash-ref (optimizer-info-inference-rules info) relation []))))

;; Rule heads are indexed by binding ID. A flattening constructor carries
;; its ID in (flatten observer id).
(def (structural-rule name kind)
  (alet* ((info (current-compile-optimizer-info))
          (id (if (pair? name) (last name) name)))
    (ormap (lambda (rule)
             (let (head (cadr rule))
               (and (if (pair? kind) (memq (cadr head) kind) (eq? (cadr head) kind))
                    (cddr head))))
      (hash-ref (optimizer-info-inference-rules info) id []))))

(def (join-element-types a b)
  (union-type [a b]))

;; A finite product term supplies a second view when its tail is a sequence
;; or the declared empty terminator. Only compiler type terms are traversed.
(def (structural-view stx type family)
  (or (!application-view type family)
      (and (!application? type)
         (alet (shape (structural-rule family 'spine-shape))
           (with ([product _ empty runtime width] shape)
             (let collect ((node type) (heads []) (count 0))
               (cond
                ((= count width)
                 (let (elements (reverse heads))
                   (alet (args
                          (if (eq? node (optimizer-resolve-class stx empty)) elements
                            (alet (tail (structural-view stx node family))
                              (map join-element-types elements (!application-arguments tail)))))
                     (make-!application 'application family (optimizer-resolve-class stx runtime) args))))
                ((and (!application? node) (eq? product (!application-constructor node)))
                 (let (fields (!application-arguments node))
                   (collect (cadr fields) (cons (car fields) heads) (fx1+ count))))
                (else #f))))))))

;; Unfold one nonempty group. The recursive tail stays a constructor
;; application, so neither expansion nor inference builds an infinite type.
(def (nonempty-spine-type stx type)
  (and (!application? type)
       (alet (shape (structural-rule (!application-constructor type) 'spine-shape))
         (with ([product base _ _ _] shape)
           (let (runtime (optimizer-resolve-class stx base))
             (foldr (lambda (head tail) (make-!application 'application product runtime [head tail]))
               type (!application-arguments type)))))))

(def (fresh-product-type id args (operand-type apply-basic-expression-type))
  (alet (decl (product-declaration 'product-builder (identifier-symbol id)))
    (with ([name base arity] decl)
      (and (not (mutable-binding? id)) (= arity (length args))
           (make-!application 'application name (optimizer-resolve-class id base)
             (map (lambda (arg)
                    (let (type (operand-type arg))
                      (if (and type (not (!class-meta? type))) type (optimizer-resolve-class id 't::t))))
               args))))))

(def (fresh-projection-type id args)
  (ast-case args (%#call %#ref)
    (((%#call (%#ref make) . fields))
     (alet (decl (product-declaration 'product-projection (identifier-symbol id)))
       (with ([builder arity index] decl)
         (and (not (mutable-binding? id)) (not (mutable-binding? #'make))
              (eq? builder (identifier-symbol #'make)) (= arity (length #'fields))
              (apply-basic-expression-type (list-ref #'fields index))))))
    (((%#ref value))
     (and (pair? (current-soft-inputs))
          (alet* ((input (agetq (identifier-symbol #'value) (current-soft-inputs)))
                  (type (or (nonempty-spine-type id input) input))
                  (_ (!application? type))
                  (op (product-declaration 'product-projection (identifier-symbol id)))
                  (builder (product-declaration 'product-builder (car op)))
                  (_ (eq? (!application-constructor type) (car builder))))
            (list-ref (!application-arguments type) (caddr op)))))
    (_ #f)))

;; The caller resolves the operator and checks that its binding is stable.
;; Use the declared path both for ordinary calls and for native projections
;; introduced by match, which need not have an expander binding.
(def (project-path stx decl type yield)
  (with ([raw family base . path] decl)
    (let loop ((type type) (path path) (unchecked raw))
      (cond
       ((null? path) (yield type unchecked))
       ((and (!application? type) (eq? family (!application-constructor type)))
        (loop (list-ref (!application-arguments type) (car path)) (cdr path) unchecked))
       ;; A successful checked read excludes the empty terminator.
       ;; It determines the result type, but the read must still check.
       ((nonempty-spine-type stx type)
        => (lambda (pair) (loop pair path #f)))
       ;; A nominal pair proves the final read, but its result is unknown.
       ((and (null? (cdr path)) (!type-subtype? type (optimizer-resolve-class stx base)))
        (yield (optimizer-resolve-class stx 't::t) unchecked))
       (else #f)))))

;; The same proof selects the native entry and the type of the checked call.
;; Its operands are the original expressions, each evaluated once at runtime.
(def (structural-call-evidence id args yield (operand-type soft-operand-type))
  (let (name (identifier-symbol id))
    (and (not (mutable-binding? id))
         (case (length args)
           ((1)
            (alet (decl (structural-rule name 'project-path))
              (project-path id decl (operand-type (car args)) yield)))
           ((2)
            (alet (decl (structural-rule name 'lookup-entry))
              (with ([raw sequence product] decl)
                (and (atomic-operand? (car args))
                     (let (table (operand-type (cadr args)))
                       (cond
                        ((and table (eq? (!type-id table) 'null))
                         (yield (optimizer-resolve-class id 'false::t) raw))
                        ((structural-view id table sequence)
                         => (lambda (view)
                              (let (entry (car (!application-arguments view)))
                                (and (!application? entry) (eq? (!application-constructor entry) product)
                                     (yield (nullable-type entry) raw)))))
                        (else #f)))))))
           (else #f)))))

;; Compute the result of an observer on a flattening constructor. A plain
;; value survives observation. An erased or overlapping nominal type leaves
;; the result unknown. Tuple components are ordinary values inside the tuple.
(def (observer-result id base type)
  (cond
   ((not type) #f)
   ((!union? type)
    (let (members (map (cut observer-result id base <>) (!union-members type)))
      (and (andmap identity members)
           (foldl join-element-types (car members) (cdr members)))))
   ((!nullable? type)
    (alet (result (observer-result id base (!nullable-base type)))
      (nullable-type result)))
   ((and (!application? type)
         (match (!application-constructor type)
           (['flatten observer _] (eq? observer id))
           (else #f)))
    (observer-result id base (car (!application-arguments type))))
   ((!type-disjoint? type base) type)
   (else #f)))

;; Static operand selections in a call rule. An absent operand fails the
;; premise; an empty selection (e.g. all prefixes of a unary call) succeeds.
(def (call-rule-operands selection args)
  (case selection
    ((all) args)
    ((prefix) (if (pair? args) (drop-right args 1) []))
    ((last) (and (pair? args) [(last args)]))
    (else (and (exact-integer? selection) (<= 0 selection) (< selection (length args))
               [(list-ref args selection)]))))

;; Element evidence for a unary structural sequence. The empty spine adds no
;; element to a union. Literal inspection is performed solely at compile time.
(def (operand-element-type stx arg args family operand-type)
  (let (shape (structural-rule family 'spine-shape))
    (and (or (not shape) (= (last shape) 1))
         (andmap (lambda (other) (or (eq? arg other) (structural-operand-stable? other))) args)
         (ast-case arg (%#quote)
           ((%#quote datum)
            (let (value (stx-e #'datum))
              (and shape (list? value)
                   (if (null? value) (make-!abort) (optimizer-resolve-class stx 't::t)))))
           (_ (let (type (operand-type arg))
                (cond
                 ((and shape (eq? type (optimizer-resolve-class stx (caddr shape)))) (make-!abort))
                 ((structural-view stx type family)
                  => (lambda (view)
                       (let (args (!application-arguments view))
                         (and (pair? args) (null? (cdr args)) (car args)))))
                 (else #f))))))))

;; Look up a conclusion on the operator's binding. Each args-have premise
;; must be established from the original operands before using the conclusion.
(def (apply-call-rule id kind args operand-type yield)
  (alet (info (current-compile-optimizer-info))
    (ormap
     (lambda (rule)
       (with ([_ [_ relation . conclusion] premises] rule)
         (and (eq? relation kind)
              (andmap
               (match <>
                 (['arity n] (= (length args) n))
                 (['args-have selection family]
                  (alet (operands (call-rule-operands selection args))
                    (andmap (cut operand-element-type id <> args family operand-type) operands)))
                 (else #f))
               premises)
              (yield conclusion))))
     (hash-ref (optimizer-info-inference-rules info) (identifier-symbol id) []))))

(def (structural-unchecked-entry id args (operand-type soft-operand-type))
  (and (not (mutable-binding? id))
       (or (apply-call-rule id 'unchecked-entry args operand-type car)
           (structural-call-evidence id args (lambda (_ raw) raw) operand-type))))

(def (apply-call-result-rule stx id args (evidence #f))
  ;; A structural check can only use evidence valid at the call. Use the
  ;; same operand lookup for the premises and the result they establish.
  (def operand-type (or evidence soft-operand-type))
  (apply-call-rule id 'call-result args operand-type
    (rec (result conclusion)
      (match conclusion
        (['values count . component]
         (alet (type (result component))
           (values-type (make-list count type))))
        (['closed-over . domains]
         (and (pair? args)
              (let (types (map apply-basic-expression-type args))
                (ormap (lambda (domain)
                         (let (type (optimizer-resolve-class stx domain))
                           (and (andmap (cut !type-subtype? <> type) types) type)))
                  domains))))
        (['maps-domain domain result]
         (and (= (length args) 1)
              (!type-subtype? (operand-type (car args)) (optimizer-resolve-class stx domain))
              (optimizer-resolve-class stx result)))
        ([arity 'type type]
         (and (= (length args) arity) (optimizer-resolve-type-expression stx type)))
        ([arity 'argument index]
         (and (= (length args) arity)
              ((or evidence apply-basic-expression-type) (list-ref args index))))
        ([arity 'invoke index . inputs]
         (and (= (length args) arity)
              (invocation-result-type (list-ref args index) inputs)))
        ([arity 'component family receiver index]
         (and (= (length args) arity)
              (let (arg (list-ref args receiver))
                (and (andmap (lambda (other) (or (eq? other arg) (atomic-operand? other))) args)
                     (alet (type (operand-type arg))
                       (and (!application? type)
                            (let (name (!application-constructor type))
                              (eq? family (if (pair? name) (last name) name)))
                            (list-ref (!application-arguments type) index)))))))
        (['element-union family selection]
         (alet* ((operands (call-rule-operands selection args))
                 (shape (structural-rule family 'spine-shape)))
           (let (any (optimizer-resolve-class stx 't::t))
             (make-!application 'application family (optimizer-resolve-class stx (cadddr shape))
               [(foldl (lambda (arg elements)
                         (join-element-types elements
                           (or (operand-element-type stx arg args family operand-type) any)))
                  (make-!abort) operands)]))))
        (else #f)))))

;; A forwarding lambda normally stores only its dispatch target. Recover
;; the signature of the actual call when using it as a procedure argument.
(def (procedure-operand-type expr type)
  (if (and (!lambda? type) (!lambda-dispatch type))
    (ast-case expr (%#lambda)
      ((%#lambda . form)
       (make-!lambda (!lambda-arity type) #f signature: (lambda-form-infer-signature #'form)))
      (_ type))
    type))

;; Only the arity is known here. An erased Fn or an opaque procedure
;; provides no implementation result to project.
(def (invocation-result-type expr inputs (operand-type apply-basic-expression-type))
  (let* ((proc (procedure-operand-type expr (operand-type expr)))
         (arm (if (!case-lambda? proc)
                (find (cut !lambda-arity-match? <> inputs) (!case-lambda-clauses proc))
                proc)))
    (alet* ((_ (!lambda? arm))
            (_ (!lambda-arity-match? arm inputs))
            (sig (!procedure-signature arm))
            (type (optimizer-signature-return-type expr sig)))
      (and (or (not (structural-type? type)) (!signature-declared-return? sig)) type))))

(def (element-result-type stx name args (operand-type apply-basic-expression-type))
  (alet (rule (structural-rule name 'element-result))
    (with ([minimum index family runtime] rule)
      (and (>= (length args) minimum)
           (alet (type (invocation-result-type (list-ref args index) (drop args (fx1+ index)) operand-type))
             (application-type family (optimizer-resolve-class stx runtime) [type]))))))

(def (declared-control-result self stx id args)
  (let (name (identifier-symbol id))
    (cond
     ((and (= (length args) 1) (structural-rule name 'observe-or-self))
      => (lambda (rule)
           (observer-result name (optimizer-resolve-class id (car rule))
                            (apply-basic-expression-type (car args)))))
     ((apply-call-result-rule stx id args))
     ((structural-rule name 'thunk-result)
      => (lambda (rule)
           (with ([arity index] rule)
             (and (= arity (length args))
                  (let* ((body (list-ref args index))
                         (thunk (apply-basic-expression-type body)))
                    (and (!procedure? thunk)
                         {thunk.return-type self (xform-wrap-source ['%#call body] stx) []}))))))
     (else (element-result-type stx name args)))))

;; A named operator exposes binding-specific rules, structural evidence and
;; imported declarations. For a computed operator, ask the inferred procedure
;; type what this application returns.
(def (basic-expression-type-call% self stx)
  (def (type-e rator rator-type args)
    (cond
     ((not rator-type) #f)
     ((!procedure? rator-type)
      {rator-type.return-type self stx args})
     (else #f)))

  (ast-case stx (%#ref)
    ((_ (%#ref id) . args)
     (cond
      ((hash-get basic-expression-type-special (identifier-symbol #'id))
       => (lambda (type-e) (type-e self stx)))
      ((and (not (mutable-binding? #'id)) (declared-control-result self stx #'id #'args)))
      ((structural-call-evidence #'id #'args (lambda (type _) type)))
      ((fresh-projection-type #'id #'args))
      ((fresh-product-type #'id #'args))
      (else
       (let (type (optimizer-resolve-type (identifier-symbol #'id)))
         (if type
           (let (result (type-e #'id type #'args))
             (and (not (and (!values? result) (mutable-binding? #'id))) result))
           (binding-call-result #'id #'args))))))
    ((_ rator . args)
     (type-e #'rator (apply-basic-expression-type #'rator) #'args))))

(def (!kw-lambda-split-args stx args)
  (let lp ((rest args) (pargs []) (kwargs []))
    (ast-case rest (%#quote)
      (((%#quote #!key) key . rest)
       (lp #'rest (cons #'key pargs) kwargs))
      (((%#quote #!rest) . rest)
       (values (foldl cons #'rest pargs) (reverse kwargs)))
      (((%#quote kw) val . rest)
       (stx-keyword? #'kw)
       (let (kw (stx-e #'kw))
         (if (assq kw kwargs)
           (raise-compile-error "Illegal keyword lambda application; duplicate keyword" stx kw)
           (lp #'rest pargs (cons (cons kw #'val) kwargs)))))
      ((val . rest)
       (lp #'rest (cons #'val pargs) kwargs))
      (_
       (values (reverse pargs) (reverse kwargs))))))

(def (soft-type-term? t)
  (and (pair? t) (eq? (car t) 'soft)))

;; These assumptions are scoped to a proof of the conditional postcondition.
;; The rewrite pass always compiles the shared body with the ordinary domain.
(def current-soft-inputs (make-parameter []))

(def (atomic-operand? expr)
  (ast-case expr (%#quote %#ref)
    ((%#quote _) #t)
    ((%#ref id) (not (mutable-binding? #'id)))
    (_ #f)))

(def (structural-operand-stable? expr)
  (ast-case expr (%#call %#ref %#lambda %#case-lambda %#begin-annotation)
    ((%#begin-annotation _ body) (structural-operand-stable? #'body))
    ;; Creating a closure leaves the other operands untouched.
    ((%#lambda . _) #t)
    ((%#case-lambda . _) #t)
    ((%#call (%#ref op) . fields)
     (and (not (mutable-binding? #'op))
          (let (name (identifier-symbol #'op))
            (or (product-declaration 'product-builder name)
                (!accessor? (optimizer-resolve-type name))))
          (andmap structural-operand-stable? #'fields)))
    (_ (atomic-operand? expr))))

;; An observation of a mutable product can also be one arm of a result
;; union, as when a lookup has a default outside the stored value type.
(def (structural-type? type)
  (or (!application? type)
      (and (!union? type) (ormap structural-type? (!union-members type)))
      (and (!nullable? type) (structural-type? (!nullable-base type)))))

(def (without-structure type)
  (cond ((!application? type) (!application-runtime type))
        ((structural-type? type) #f)
        (else type)))

(def (fresh-operand-type builder fields field-type)
  (fresh-product-type builder fields
    (lambda (field)
      (let (type (field-type field))
        (if (and (structural-type? type)
                 (not (andmap (lambda (other) (or (eq? other field) (structural-operand-stable? other))) fields)))
          (without-structure type)
          type)))))

(def (soft-operand-type expr (field-type soft-operand-type)
                            (operand-type apply-basic-expression-type))
  (ast-case expr (%#ref %#begin-annotation %#call @type @structural-check)
    ((%#begin-annotation (@structural-check) body) (soft-operand-type #'body field-type operand-type))
    ((%#ref id)
     (or (agetq (identifier-symbol #'id) (current-soft-inputs))
         (alet (type (apply-basic-expression-type expr))
           ;; A field of a mutable container may have changed since its
           ;; binding was checked. Its nominal representation remains valid.
           (without-structure type))))
    ((%#begin-annotation (@type _) _) (apply-basic-expression-type expr))
    ((%#call (%#ref builder) . fields)
     (or (fresh-operand-type #'builder #'fields field-type)
         (and (not (mutable-binding? #'builder))
              (apply-call-result-rule expr #'builder #'fields field-type))
         (alet (type (apply-basic-expression-type expr))
           ;; A declared result holds when the call returns, even if an older
           ;; observation of an argument's contents could have gone stale.
           (if (!application? type) (declared-call-result #'builder #'fields operand-type) type))))
    (_ (alet (type (apply-basic-expression-type expr))
         (and (not (!application? type)) type)))))

;; Match using the proof at this call. Unknown soft inputs never introduce
;; checks. Substitution also retains unions such as (U value default).
(def (soft-call-result stx (arm :- !fn-arm) args tail? (infer-hard-result false))
  (and (not tail?)
       (let/cc unknown
         (def bindings [])
         (def (match-input! term actual)
           (cond
            ((!parameter? term)
             (and actual
                  (let (prior (assq term bindings))
                    (if prior
                      (and (!type-subtype? actual (cdr prior)) (!type-subtype? (cdr prior) actual))
                      (begin (set! bindings (cons (cons term actual) bindings)) #t)))))
            ((and (pair? term) (eq? (car term) 'application))
             (alet (view (structural-view stx actual (cadr term)))
               (and (= (length (cdddr term)) (length (!application-arguments view)))
                    (andmap match-input! (cdddr term) (!application-arguments view)))))
            (else (!type-subtype? actual (optimizer-resolve-type-expression stx term)))))
         (def (input! term arg)
           (cond
            ((soft-type-term? term)
             (unless (and arg
                          (let (actual (soft-operand-type arg))
                            (and (or (not (!application? actual))
                                     (andmap (lambda (other) (or (eq? arg other) (structural-operand-stable? other))) args))
                                 (match-input! (cadr term) actual))))
               (unknown #f)))
            ((!parameter? term)
             (unless (and arg (match-input! term (soft-operand-type arg))) (unknown #f)))))
         (def (result-term term)
           (if (!parameter? term)
             (let (t (or (agetq term bindings) (infer-hard-result term)))
               (if t (optimizer-type-expression t #t) (unknown #f)))
             (map-signature-type result-term term)))
         (let-values (((pos keys) (if (or (pair? arm.keywords) arm.other-keys?)
                                    (!kw-lambda-split-args stx args) (values args []))))
           (unless (and (>= (length pos) arm.minimum)
                        (or arm.rest (<= (length pos) (length arm.positional))))
             (unknown #f))
           (let loop ((types arm.positional) (values pos))
             (cond
              ((pair? types)
               (input! (car types) (and (pair? values) (car values)))
               (loop (cdr types) (if (pair? values) (cdr values) [])))
              (arm.rest (for-each (cut input! arm.rest <>) values))))
           (for-each (lambda (k)
                       (let (arg (assq (car k) keys))
                         (when (and (cadr k) (not arg)) (unknown #f))
                         (input! (caddr k) (and arg (cdr arg)))))
             arm.keywords)
           (unless (or arm.other-keys? (andmap (lambda (k) (assq (car k) arm.keywords)) keys))
             (unknown #f)))
         (optimizer-resolve-type-expression stx (result-term (cadr arm.result))))))

;; Unconditional results follow from normal return. A soft result also needs the
;; input premises of this particular application.
(defmethod {return-type !procedure}
  (lambda (self ctx stx args)
    (let (sig self.signature)
      (if (and sig (soft-type-term? (!signature-return sig)))
        (let (pos (!signature-arguments sig))
          (and (list? pos) (not (soft-type-term? pos))
               (soft-call-result stx (make-!fn-arm (length pos) pos #f [] #f (!signature-return sig)) args #f)))
        (optimizer-signature-return-type stx sig)))))

;; With a spread argument list the base procedure supplies only its ordinary
;; signature guarantee.
(defmethod {apply-return-type !procedure}
  (lambda (self ctx stx args)
    ;; An opaque apply tail supplies no evidence for conditional results.
    (optimizer-signature-return-type stx self.signature)))

;; Follow a positional forwarding target to recover the result promised by the
;; implementation.
(defmethod {return-type !lambda}
  (lambda (self ctx stx args)
    (if self.dispatch
      (alet (dispatch-type (optimizer-lookup-type self.dispatch))
        (and (!procedure? dispatch-type)
             {dispatch-type.return-type ctx stx args}))
      (!procedure::return-type self ctx stx args))))

;; Preserve spread-call semantics when following a forwarding target. The last
;; operand still denotes a list of arguments.
(defmethod {apply-return-type !lambda}
  (lambda (self ctx stx args)
    (if self.dispatch
      (alet (entry (optimizer-lookup-type self.dispatch))
        (and (!procedure? entry) {entry.apply-return-type ctx stx args}))
      (!procedure::apply-return-type self ctx stx args))))

;; A source pass can refine the declared result of a direct primitive call.
;; Indirect calls and apply keep the ordinary signature.
(def current-primitive-result-refiner (make-parameter #f))

;; Start with the signature result. If the active refiner can prove a
;; narrower type from these operands, use it for this call alone. Other
;; applications of the same primitive keep the original declaration.
(defmethod {return-type !primitive-lambda}
  (lambda (self ctx stx args)
    (let (declared (!lambda::return-type self ctx stx args))
      (or (alet (refine (current-primitive-result-refiner))
            (ast-case stx (%#call %#ref)
              ((%#call (%#ref id) . _) (refine stx #'id args declared))
              (_ #f)))
          declared))))

;; Use the first matching arm, in the same order as runtime dispatch.
(defmethod {return-type !case-lambda}
  (lambda (self ctx stx args)
    (cond
     ((find (cut !lambda-arity-match? <> args) self.clauses)
      => (lambda (clause) {clause.return-type ctx stx args}))
     (else
      (!procedure::return-type self ctx stx args)))))

;; The unknown length of the final list may leave several arms possible. Only a
;; result shared by every candidate can be used after apply.
(defmethod {apply-return-type !case-lambda}
  (lambda (self ctx stx args)
    (let* ((candidates
            (filter (cut !lambda-arity-match-apply? <> args)
                    self.clauses))
           (candidate-types
            (map (lambda (candidate)
                   {candidate.apply-return-type ctx stx args})
                 candidates)))
      (if (pair? candidate-types)
        (foldl (lambda (candidate-type ret)
                 (and ret candidate-type
                      (greatest-common-type stx candidate-type ret)))
               (car candidate-types)
               (cdr candidate-types))
        (!procedure::apply-return-type self ctx stx args)))))

;; Query the implementation behind keyword dispatch with the argument shape
;; extracted from the call.
(defmethod {return-type !kw-lambda}
  (lambda (self ctx stx args)
    (match (optimizer-lookup-type self.dispatch)
      ((!kw-lambda-primary _ _ keys main)
       (alet (main-type (optimizer-lookup-type main))
         {main-type.return-type ctx stx (extract-keyword-args args)}))
      ((? !procedure? proc)
       {proc.return-type ctx stx (extract-keyword-args args)})
      (else #f))))

;; Resolve the same keyword target but let it account for the open argument tail
;; when computing the result.
(defmethod {apply-return-type !kw-lambda}
  (lambda (self ctx stx args)
    (match (optimizer-lookup-type self.dispatch)
      ((!kw-lambda-primary _ _ keys main)
       (alet (main-type (optimizer-lookup-type main))
         {main-type.apply-return-type ctx stx (extract-keyword-args args)}))
      ((? !procedure? proc)
       {proc.apply-return-type ctx stx (extract-keyword-args args)})
      (else #f))))

(def (extract-keyword-args args)
  (let loop ((rest args) (result []))
    (ast-case rest (%#quote)
      (((%#quote kw) arg . rest)
       (stx-keyword? #'kw)
       (loop #'rest (cons #'arg result)))
      ((arg . rest)
       (loop #'rest (cons #'arg result)))
      (_ (reverse! result)))))

(def (!lambda-arity-match? self args)
  (with ((!lambda _ _ arity) self)
    (match arity
      ((? fixnum?)
       (fx= (length args) arity))
      ([arity]
       (fx>= (length args) arity)))))

(def (!lambda-arity-match-apply? self args)
  (with ((!lambda _ _ arity) self)
    (match arity
      ((? fixnum?)
       (fx>= arity (length args)))
      ([arity] #t))))

(def (interface-cast-target stx descriptor)
  (ast-case descriptor (%#ref)
    ((%#ref id)
     (alet (type (optimizer-resolve-type (identifier-symbol #'id)))
       (cond
        ((!interface? type)
         (and (not (mutable-binding? #'id))
              (optimizer-resolve-class stx (!type-id type))))
        ((!type-disjoint? type (optimizer-lookup-class 'interface-descriptor::t))
         (raise-compile-error "cast to non interface" stx #'id type))
        (else #f))))
    (_ #f)))

;; The descriptor determines the wrapper type of a successful cast.
(def (basic-expression-type-special-cast ctx stx)
  (ast-case stx ()
    ((_ _ descriptor _) (interface-cast-target stx #'descriptor))))

(def (cast-to-target exemplar)
  (let (type (apply-basic-expression-type exemplar))
    (and (!class? type) (!class-interface-descriptor type) type)))

;; Take the concrete interface from the exemplar. With a dynamic exemplar only
;; the universal result is known.
(def (basic-expression-type-special-cast-to ctx stx)
  (ast-case stx ()
    ((_ _ exemplar _)
     (or (cast-to-target #'exemplar) (optimizer-resolve-class stx 't::t)))
    (_ #f)))

;; Ask the applied procedure for a result with an open tail. In the keyword
;; forwarding expansion, look through the dispatcher to the actual procedure.
(def (basic-expression-type-special-apply ctx stx)
  (def (type-e rator rator-type args)
    (and (!procedure? rator-type)
         {rator-type.apply-return-type ctx stx args}))
  (ast-case stx (%#ref)
    ((_ _ (%#ref -kw-dispatch) kwt rator . args)
     (compile-free-identifier=? #'-kw-dispatch 'keyword-dispatch)
     (alet (rator-type (apply-basic-expression-type #'rator))
       (type-e #'rator rator-type (cons #'kwt #'args))))
    ((_ _ rator . args)
     (alet (rator-type (apply-basic-expression-type #'rator))
       (type-e #'rator rator-type #'args)))
    (_ #f)))

(def (spine-type? type)
  (and (!application? type) (structural-rule (!application-constructor type) 'spine-shape)))

;; Direct values operands are parallel initializers. For a call returning
;; a tuple, use its component contracts instead. A unary values is the
;; identity and may be forwarding an entire bundle.
(def (for-each-values-input hd rhs bind! observe!)
  (def (parallel! fields visit)
    (when (and (stx-list? hd) (= (length hd) (length fields)))
      (for-each (lambda (id field)
                  (when (and (identifier? id) (not (mutable-binding? id)))
                    (visit id field)))
        hd fields)))
  (ast-case rhs (%#call %#ref)
    ((%#call (%#ref op) a b . more)
     (eq? (identifier-symbol #'op) 'values)
     (parallel! #'(a b . more) bind!))
    (_ (let (type (apply-basic-expression-type rhs))
         (when (!values? type)
           (parallel! (!values-components type)
             (lambda (id field)
               (when (spine-type? field) (observe! id field)))))))))

;; A unary values call preserves its argument, even a multiple-value bundle.
;; Other arities retain one component per operand.
(def (basic-expression-type-values self stx)
  (ast-case stx ()
    ((_ _ arg) (apply-basic-expression-type #'arg))
    ((_ _ args ...)
     (values-type
      (map (lambda (arg)
             (let (type (apply-basic-expression-type arg))
               (cond
                ((or (not type) (!class-meta? type)) (optimizer-resolve-class stx 't::t))
                ;; Only the proof pass knows which references still have
                ;; a live spine at tuple construction. It annotates them.
                ((spine-type? type)
                 (ast-case arg (%#begin-annotation @type %#call %#ref)
                   ((%#begin-annotation (@type _) _) type)
                   ((%#call (%#ref op) . _)
                    (or (and (andmap (lambda (other) (or (eq? arg other) (structural-operand-stable? other)))
                               #'(args ...))
                             (soft-operand-type arg))
                        ;; Siblings cannot reach a fresh spine, but they
                        ;; might mutate objects stored in its elements.
                        (alet* ((_ (not (mutable-binding? #'op)))
                                (rule (structural-rule (identifier-symbol #'op) 'fresh-spine))
                                (_ (eq? (car rule) (!application-constructor type))))
                          (application-type (car rule) (!application-runtime type)
                            (map (lambda (_) (optimizer-resolve-class stx 't::t))
                              (!application-arguments type))))
                        (without-structure type)))
                   (_ (without-structure type))))
                (else type))))
        #'(args ...))))))

(defbasic-expression-type-special
  (values basic-expression-type-values)
  (cast basic-expression-type-special-cast)
  (cast-to basic-expression-type-special-cast-to)
  (__cast-to basic-expression-type-special-cast-to)
  (apply basic-expression-type-special-apply)
  (##apply basic-expression-type-special-apply))

(def (primitive-projection-type name (proc :- !primitive-lambda))
  (def arity proc.arity)
  (and (fixnum? arity)
       (ormap
        (lambda (rule)
          (match rule
            ([_ [_ 'call-result (? (cut eqv? <> arity)) 'argument index] []]
             (let (args (!signature-arguments proc.signature))
               (and (list? args) (< -1 index arity) (= arity (length args))
                    (eq? (list-ref args index) 't::t)
                    (let (t (make-!parameter (gensym 'parameter)))
                      (make-quantified-type [t]
                        ['fn [arity (map (lambda (arg i) (if (= i index) t arg)) args (iota arity))
                              #f [] #f t]])))))
            (else #f)))
        (hash-ref (optimizer-info-inference-rules (current-compile-optimizer-info)) name []))))

;; Stable primitives can expose a projection rule. For mutable bindings, recover
;; only structural or multiple-value information that survives reassignment.
(def (basic-expression-type-ref% self stx)
  (ast-case stx ()
    ((_ id)
     (let* ((name (identifier-symbol #'id)) (type (optimizer-resolve-type name)))
       (cond
        ((and (!primitive-lambda? type) (not (mutable-binding? #'id)) (primitive-projection-type name type)))
        ((and (or (!values? type) (!application? type)) (mutable-binding? #'id))
         (mutable-binding-value-type #'id))
        ;; A saved tuple retains its arity. Its lists may have been
        ;; spliced between tuple construction and this read.
        ((and (!values? type) (ormap spine-type? (!values-components type)))
         (values-type (map (lambda (field) (if (spine-type? field) (without-structure field) field))
                        (!values-components type))))
        (else type))))))

;; Join normal results after narrowing the path separately for each arm.
(def (basic-expression-type-if% self stx)
  (expression-type-if stx apply-basic-expression-type))

(def (expression-type-if stx type-of)
  (ast-case stx ()
    ((_ test K E)
     (let-values (((yes no) (expression-flow-split #'test (expression-normal-path #'test))))
       (cond
        ((and yes no)
         (greatest-common-type stx
           (parameterize ((current-compile-path-type yes)) (type-of #'K))
           (parameterize ((current-compile-path-type no)) (type-of #'E))))
        (yes (parameterize ((current-compile-path-type yes)) (type-of #'K)))
        (no (parameterize ((current-compile-path-type no)) (type-of #'E)))
        (else (make-!abort)))))))

(def (greatest-common-type stx type-a type-b)
  (def (common-e left right)
    (let loop ((rest left))
      (match rest
        ([klass-name . rest]
         (if (memq klass-name right)
           (optimizer-resolve-class stx klass-name)
           (loop rest)))
        (else (optimizer-resolve-class stx 't::t)))))

  (def (common-tail precedence-list-a precedence-list-b)
    (let* ((rev-precedence-list-a (reverse precedence-list-a))
           (rev-precedence-list-b (reverse precedence-list-b)))
      (let loop ((rest-a rev-precedence-list-a)
                 (rest-b rev-precedence-list-b)
                 (result #f))
        (match rest-a
          ([super-a . rest-a]
           (match rest-b
             ([super-b . rest-b]
              (if (eq? super-a super-b)
                (loop rest-a rest-b super-a)
                (and result (optimizer-resolve-class stx result))))
             (else
              (and result (optimizer-resolve-class stx result)))))
          (else
           (and result (optimizer-resolve-class stx result)))))))

  (cond
   ((or (!unspecified? type-a) (!unspecified? type-b)) unspecified-result)
   ((or (not type-a) (not type-b))
     (optimizer-resolve-class stx 't::t))
   ((!abort? type-a) type-b)
   ((!abort? type-b) type-a)
   ((!type-subtype? type-a type-b)
    type-b)
   ((!type-subtype? type-b type-a)
     type-a)
   ((!application? type-a) (greatest-common-type stx (!application-runtime type-a) type-b))
   ((!application? type-b) (greatest-common-type stx type-a (!application-runtime type-b)))
   ((and (!values? type-a) (!values? type-b))
    (let ((a (!values-components type-a))
          (b (!values-components type-b)))
      (if (fx= (length a) (length b))
        (values-type
         (map (lambda (x y)
                (or (greatest-common-type stx x y) (optimizer-resolve-class stx 't::t)))
           a b))
        (optimizer-resolve-class stx 'values::t))))
   ((eq? (!type-id type-a) 'false) (nullable-type type-b))
   ((eq? (!type-id type-b) 'false) (nullable-type type-a))
   ((or (!nullable? type-a) (!nullable? type-b))
    (nullable-type
     (greatest-common-type stx
       (if (!nullable? type-a) (!nullable-base type-a) type-a)
       (if (!nullable? type-b) (!nullable-base type-b) type-b))))
   ((or (!values? type-a) (!values? type-b))
    (optimizer-resolve-class stx 't::t))
   ((and (!class? type-a) (!class? type-b))
    (let* ((precedence-list-a (!class-precedence-list type-a))
           (precedence-list-b (!class-precedence-list type-b)))
      (cond
       ((> (length precedence-list-a) (length precedence-list-b))
        (common-e precedence-list-b precedence-list-a))
       ((< (length precedence-list-a) (length precedence-list-b))
        (common-e precedence-list-a precedence-list-b))
       (else
        (common-tail precedence-list-a precedence-list-b)))))
   ((and (eq? (!type-id type-a) 'procedure) (eq? (!type-id type-b) 'procedure))
    (optimizer-resolve-class stx 'procedure::t))
   (else #f)))

;; Classify integer literals against the target fixnum bounds. A host
;; representation alone cannot determine the target representation.
(def (basic-expression-type-quote% self stx)
  (ast-case stx ()
    ((_ value)
     (let (obj (stx-e #'value))
       (cond
        ((exact-integer? obj)
         (optimizer-resolve-class stx
           (cond
            ((compile-target-fixnum? obj) 'fixnum::t)
            ((eq? (current-compile-fixnum-bounds) native-fixnum-bounds) 'bignum::t)
            (else 'integer::t))))
        ((immediate? obj)
         (cond
          ((char? obj)       (optimizer-resolve-class stx 'char::t))
          ((true? obj)       (optimizer-resolve-class stx 'true::t))
          ((not obj)         (optimizer-resolve-class stx 'false::t))
          ((void? obj)       (optimizer-resolve-class stx 'void::t))
          ((eof-object? obj) (optimizer-resolve-class stx 'eof::t))
          ((flonum? obj)     (optimizer-resolve-class stx 'flonum::t))
          ((null? obj)       (optimizer-resolve-class stx 'null::t))
          (else              (optimizer-resolve-class stx 'special::t))))
        ((number? obj)
         (cond
          ((flonum? obj)   (optimizer-resolve-class stx 'flonum::t))
          ((##ratnum? obj) (optimizer-resolve-class stx 'ratnum::t))
          ((##cpxnum? obj) (optimizer-resolve-class stx 'cpxnum::t))
          (else #f)))
        ((symbol? obj)  (optimizer-resolve-class stx 'symbol::t))
        ((keyword? obj) (optimizer-resolve-class stx 'keyword::t))
        ((pair? obj)    (optimizer-resolve-class stx 'pair::t))
        ((sequence? obj)
         (cond
          ((vector? obj)    (optimizer-resolve-class stx 'vector::t))
          ((string? obj)    (optimizer-resolve-class stx 'string::t))
          ((u8vector? obj)  (optimizer-resolve-class stx 'u8vector::t))
          ((s8vector? obj)  (optimizer-resolve-class stx 's8vector::t))
          ((u16vector? obj) (optimizer-resolve-class stx 'u16vector::t))
          ((s16vector? obj) (optimizer-resolve-class stx 's16vector::t))
          ((u32vector? obj) (optimizer-resolve-class stx 'u32vector::t))
          ((s32vector? obj) (optimizer-resolve-class stx 's32vector::t))
          ((u64vector? obj) (optimizer-resolve-class stx 'u64vector::t))
          ((s64vector? obj) (optimizer-resolve-class stx 's64vector::t))
          ((f32vector? obj) (optimizer-resolve-class stx 'f32vector::t))
          ((f64vector? obj) (optimizer-resolve-class stx 'f64vector::t))
          (else #f)))
        ((box? obj) (optimizer-resolve-class stx 'box::t))
        (else #f))))))

;;; Lambda signatures
(def (lambda-form-infer-signature form)
  (ast-case form ()
    ((hd body)
     (let* ((declared (apply-extract-lambda-signature #'body formals: #'hd))
            (signature
             (or declared
                 (make-!signature
                  origin: (expander-context-id (current-expander-context))))))
       (using (signature :- !signature)
         (unless signature.return
           (alet (return-type (apply-basic-expression-type #'body))
             (set! signature.return
               (optimizer-result-type-expression return-type))))
         signature)))))

(def (lambda-formal-types formals)
  (def (argument-type id)
    (alet* ((_ (identifier? id))
            (binding (compile-resolve-identifier id))
            (props (binding-properties binding))
            (formal (pgetq formal: props)))
      (call-method formal ':argument-type
        (cut optimizer-meta-type-expression id <>))))
  (stx-map argument-type formals))

;; Combine result and effect annotations even when nested. Preserve the
;; difference between an omitted result awaiting inference, a declared result
;; and a result conditional on soft inputs.
(def (extract-lambda-signature-begin-annotation% self stx)
  (ast-case stx (@return @effect @soft-return)
    ((_ (@soft-return result . _) _)
     (make-!signature
      return: ['soft (type-expression->datum #'result)]
      arguments: (lambda-formal-types (::extract-lambda-signature-formals self))
      origin: (expander-context-id (current-expander-context))))
    ((_ (@return result) body)
     (make-!signature
      return: (type-expression->datum #'result)
      declared-return?: (and (stx-e #'result) #t)
      arguments: (lambda-formal-types (::extract-lambda-signature-formals self))
      origin: (expander-context-id (current-expander-context))))
    ((_ (@effect effect ...) body)
     (let (signature (or (compile-e self #'body)
                         (make-!signature
                          arguments: (lambda-formal-types (::extract-lambda-signature-formals self))
                          origin: (expander-context-id (current-expander-context)))))
       (!signature-effect-set! signature (stx-map stx-e #'(effect ...)))
       signature))
    ((_ ann body)
     (compile-e self #'body))))
