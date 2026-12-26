;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-length hash-put! hash-ref)
        "../core/expander"
        "../expander"
        "base"
        "method"
        "contract"
        "compile"
        "optimize-base"
        "optimize-xform"
        "optimize-inference"
        "optimize-top")
(export #t)

;; Transform calls with fresh specializer state for this traversal. The
;; declarations table refers to the source before rewriting.
(def (apply-optimize-call stx (declarations #f))
  (apply-optimize-call/method stx declarations: declarations specializers: (make-hash-table-eq)))

;; Keep lexical aliases in sources and share prepared specializers among sibling
;; visitors. A local alias is useful only inside its binding scope.
(defcompile-method (apply-optimize-call/method declarations: declarations specializers: specializers)
  (::optimize-call ::basic-xform) (sources declarations (specializers : HashTable))
  final:
  (%#lambda optimize-lambda-calls%)
  (%#case-lambda optimize-case-lambda-calls%)
  (%#define-values optimize-define-values%)
  (%#let-values optimize-let-values%)
  (%#letrec-values optimize-let-values%)
  (%#letrec*-values optimize-let-values%)
  (%#begin optimize-begin%)
  (%#begin-annotation optimize-call-annotation%)
  (%#call optimize-call%)
  (%#if   optimize-if%))

;; Verify the declarations that other modules will rely on, even when call
;; rewriting is disabled. Branches and sequences supply path-specific types.
(def (apply-check-return-type stx (projections #f) (sources #f))
  (verify-return-types stx projections: projections sources: sources))

(defcompile-method (verify-return-types projections: projections sources: sources)
  (::check-return-type ::void) ((projections :? HashTable) (sources :? HashTable))
  final:
  (%#begin            apply-path-type-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#begin-annotation apply-check-return-type-begin-annotation%)
  (%#module           apply-module%)
  (%#define-values    verify-define-values%)
  (%#define-syntax    apply-define-syntax%)
  (%#lambda                apply-body-lambda%)
  (%#case-lambda           apply-body-case-lambda%)
  (%#let-values       verify-let-values%)
  (%#letrec-values    verify-let-values%)
  (%#letrec*-values   verify-let-values%)
  (%#call             verify-call%)
  (%#if               verify-if%)
  (%#set!             apply-body-setq%))

;; Ordinary single bindings capture the result whole. Only a destructuring
;; receiver needs count evidence; compute it after recursive inference settles.
(def (receiver-count hd expr)
  (ast-case hd ()
    ((_) #f)
    (_ (alet* ((type (apply-basic-expression-type expr))
               (count (cond
                       ((!values? type) (length (!values-components type)))
                       ((and (!class? type) (not (eq? (!type-id type) 'void))
                             (!type-disjoint? type (optimizer-resolve-class expr 'values::t)))
                        1)
                       (else #f))))
         (unless ((if (stx-list? hd) fx= fx>=) count (stx-length hd))
           (raise-compile-error "Value count mismatch" expr hd))
         count))))

;; Validate the number of results a definition consumes, then check any
;; contracts nested inside the producer.
(def (verify-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (begin
       (receiver-count #'hd #'expr)
       (ast-case #'hd ()
         ((id)
          (identifier? #'id)
          (alet* ((binding (compile-resolve-identifier #'id))
                  (meta (pgetq constructor-result: (binding-properties binding))))
            (check-inherited-initializer! stx meta)))
         (_ (void)))
       (compile-e self #'expr)))))

;; Check the result count of each initializer against its own receiver before
;; visiting the binding group.
(def (verify-let-values% self stx)
  (ast-case stx ()
    ((_ ((hd expr) ...) . _)
     (begin
       (for-each receiver-count #'(hd ...) #'(expr ...))
       (apply-body-let-values% self stx)))))

(def (counted-binding-rhs hd source rhs)
  (ast-case hd ()
    ((_) rhs)
    (_
     ;; Lowering can erase a declared result or expose a more precise one.
     (cond
      ((or (receiver-count hd source) (receiver-count hd rhs))
       => (lambda (n) (xform-wrap-source ['%#begin-annotation ['@values-count n] rhs] source)))
      (else rhs)))))

;; Preserve known result counts across rewriting. The runtime generator may no
;; longer recognize the original producer.
(def (optimize-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (let (rhs (compile-e self #'expr))
       (xform-wrap-source ['%#define-values #'hd (counted-binding-rhs #'hd #'expr rhs)] stx)))))

(def (fixed-unchecked-entry type)
  (and (!lambda? type) (fixnum? (!lambda-arity type))
       (alet (signature (!procedure-signature type)) (!signature-unchecked signature))))

(def (procedure-argument-source (self :- ::optimize-call) expr)
  (ast-case expr (%#ref %#lambda)
    ((%#lambda (_ ...) _) expr)
    ((%#ref id)
     (let (binding (compile-resolve-identifier #'id))
       (cond
        ((module-binding? binding)
         (and (not (&runtime-binding-mutable? binding))
              (let (name (identifier-symbol #'id))
                (or (pgetq cases: (hash-get (optimizer-higher-order-summaries) name))
                    (fixed-unchecked-entry (optimizer-resolve-type name))))
              expr))
        (self.sources (agetq (identifier-symbol #'id) self.sources))
        (else #f))))
    (_ (and self.sources
            (alet (ref (proof-result-reference expr)) (agetq ref self.sources))))))

;; Track immutable aliases to procedures and to values narrowed on this path.
;; All initializers see the outer facts. Only the body sees the aliases.
(def (optimize-parallel-let% (self :- ::optimize-call) stx)
  (ast-case stx ()
    ((form ((hd expr) ...) . body)
     (let ((sources self.sources) (path (current-compile-path-type)))
       (for-each
        (lambda (hd expr)
          (ast-case hd ()
            ((id)
             (and (identifier? #'id) (not (mutable-binding? #'id)))
             (begin
               (alet (source (procedure-argument-source self expr))
                 (set! sources (cons (cons (identifier-symbol #'id) source) (or sources []))))
               (ast-case expr (%#ref)
                 ((%#ref ref)
                  ;; A loop invariant can reach the source after the type
                  ;; pass has visited its alias in an entry contract.
                  (alet* ((ref (proof-reference #'ref))
                          (id (identifier-symbol #'id))
                          (type (or (agetq ref (current-compile-path-type))
                                    (and (not (optimizer-lookup-type id))
                                         (hash-get (current-compile-local-type) ref)))))
                    (set! path (cons (cons id type) path))))
                 (_ (void)))))
            (_ (void))))
        #'(hd ...) #'(expr ...))
       (if (and (eq? sources self.sources) (eq? path (current-compile-path-type)))
         (xform-let-values% self stx)
         (with-syntax (((rhs ...) (map (cut compile-e self <>) #'(expr ...))))
           (let (next (:- (struct-copy self) ::optimize-call))
             (set! next.sources sources)
             (parameterize ((current-compile-path-type path)
                            (current-compile-local-env (xform-let-locals #'(hd ...))))
               (with-syntax (((out ...) (map (cut compile-e next <>) #'body)))
                 (xform-wrap-source #'(form ((hd rhs) ...) out ...) stx))))))))))

;; Translate a direct values handoff into parallel bindings when the positions
;; agree. Otherwise carry the producer counts to code generation.
(def (optimize-let-values% self stx)
  (ast-case stx (%#let-values)
    ((form ((_ expr) ...) . _)
     (let* ((xform (if (compile-free-identifier=? #'form '%#let-values)
                     optimize-parallel-let% xform-letrec-values%))
            (result (xform self stx)))
       (ast-case result (%#let-values %#call %#ref)
         ((_ (((_) _) ...) . _) result)
         ;; A producer can expose its values during call optimization. Bind
         ;; them in parallel without allocating and unpacking a tuple.
         ((%#let-values (((id ...) (%#call (%#ref op) arg ...))) . body)
          (and (eq? (identifier-symbol #'op) 'values)
               (fx= (length #'(id ...)) (length #'(arg ...)))
               (andmap identifier? #'(id ...)))
          (xform-wrap-source #'(%#let-values (((id) arg) ...) . body) stx))
         ((_ ((hd rhs) ...) . body)
          (with-syntax (((rhs ...) (map counted-binding-rhs #'(hd ...) #'(expr ...) #'(rhs ...))))
            (xform-wrap-source #'(form ((hd rhs) ...) . body) stx))))))))

(def (declared-value-type expr sources: sources seen: seen)
  (query-declared-type expr sources: sources seen: seen lookup: component-contract results: #f))

;; Look up the operator before inspecting any operand. Only an operation
;; declared by the actual receiver's family supplies a component contract.
(def (component-contract stx id args sources seen)
  (alet (rules (hash-get (optimizer-info-component-operations (current-compile-optimizer-info))
                         (identifier-symbol id)))
    (and (not (mutable-binding? id))
         (ormap
          (lambda (rule)
            (with ([arity family receiver field . value] rule)
              (and (= arity (length args))
                   (alet* ((meta (declared-value-type (list-ref args receiver) sources: sources seen: seen))
                           (contract (method-ref meta ':component-contract))
                           (name (!application-constructor (optimizer-admit-type stx meta)))
                           (_ (eq? family (if (pair? name) (last name) name))))
                     (component-guard contract meta receiver field value)))))
          rules))))

;; Collect guard sites during the existing mutable-binding walk. Modules
;; with no applicable operations keep their original tree.
(defcompile-method (collect-mutations-and-guards sources: sources guards: guards)
  (::collect-mutations-and-guards ::collect-mutable-type-info)
  ((sources : HashTable)
   (guards : HashTable))
  final:
  (%#define-syntax apply-define-syntax%)
  (%#call collect-component-guard%))

;; A valid tail is empty or starts with the sequence's product. An unknown
;; tail is allowed. Traversing it here could not rule out a cycle introduced
;; by the splice itself.
(def (check-splice! stx args rule sources)
  (with ([arity receiver tail] rule)
    (alet* ((_ (= arity (length args)))
            (meta (declared-value-type (list-ref args receiver) sources: sources seen: []))
            (_ (method-ref meta ':component-contract))
            (type (optimizer-admit-type stx meta))
            (pair (nonempty-spine-type stx type))
            (value (list-ref args tail))
            (actual (apply-basic-expression-type value))
            (shape (structural-rule (!application-constructor type) 'spine-shape))
            (empty (optimizer-resolve-class stx (caddr shape))))
      (when (and (!type-disjoint? actual pair) (!type-disjoint? actual empty))
        (raise-compile-error "incompatible list tail" stx value actual type)))))

;; Record a component contract against the original call node. A splice has its
;; own static compatibility test and needs no traversal of the new tail.
(def (collect-component-guard% (self :- ::collect-mutations-and-guards) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) . args)
     (cond
      ((component-contract stx #'id #'args self.sources [])
       => (cut hash-put! self.guards stx <>))
      ((product-declaration 'spine-splice (identifier-symbol #'id))
       => (lambda (rule)
            (unless (mutable-binding? #'id)
              (check-splice! stx #'args rule self.sources))))))
    (_ (void)))
  (apply-operands self stx))

(def (check-component-operations stx sources)
  (let (guards (make-hash-table-eq))
    (collect-mutations-and-guards stx sources: sources guards: guards)
    (if (zero? (hash-length guards)) stx (apply-component-guards stx guards: guards))))

(def (check-constructor-call! stx operator args)
  (case operator
    ((new-instance __new-instance make-instance __make-instance make-class-instance)
     (ast-case args (%#ref)
       (((%#ref id) . _)
        (let (binding (compile-resolve-identifier #'id))
          (when (eq? #t (pgetq abstract: (binding-properties binding)))
            (raise-compile-error "cannot instantiate abstract class" stx #'id))))
       (_ (void))))
    ((apply ##apply)
     (ast-case args (%#ref)
       (((%#ref proc) first tail . _)
        (check-constructor-call! stx (identifier-symbol #'proc) #'(first)))
       (_ (void))))))

;; Reject known abstract construction at either optimization level. When there
;; is no later call rewrite, also perform the usual argument checks here.
(def (verify-call% self stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) . args)
     (check-constructor-call! stx (identifier-symbol #'id) #'args))
    (_ (void)))
  ;; Optimized calls perform these checks when selecting the entry point.
  (unless (current-compile-optimize)
    (ast-case stx ()
      ((_ operator . args)
       (let (type (apply-basic-expression-type #'operator))
         (cond
          ((fn-union? type) (check-fn-union-call! stx type #'args))
          ((!procedure? type) {type.check-arguments self stx #'args})
          ((and type (!class? type)
                (!type-disjoint? type (optimizer-resolve-class stx 'procedure::t)))
           (raise-compile-error "illegal application; not a procedure" stx type)))))))
  (apply-operands self stx))

;;; apply-optimize-call
;; Thread the types established on normal return from each expression into the
;; remainder of the sequence.
(def (optimize-begin% self stx)
  (ast-case stx ()
    ((_ expr ...)
     (xform-wrap-source
      ['%#begin (map-path-type-sequence self #'(expr ...)) ...]
      stx))))

;; Use the domain promised by the receiving procedure to choose an entry for a
;; higher-order argument. Keep the original argument when that evidence is
;; insufficient to bypass its checks.
(def (specialize-procedure-argument self arg domain)
  (def (specialize source)
    (ast-case source (%#ref %#lambda)
      ((%#ref id)
       (let* ((name (identifier-symbol #'id))
              (cases (pgetq cases: (hash-get (optimizer-higher-order-summaries) name)))
              (type (optimizer-resolve-type name))
              (arity (length domain))
              (raw (alet (entry (fixed-unchecked-entry type))
                     (and (eqv? arity (!lambda-arity type)) entry))))
         (and (or cases raw)
              (alet (arms (cast-source-arms source type))
                (def (select arm checked raw)
                  (if (callable-cast-mismatch source
                        [(make-!fn-arm arity domain #f [] #f #f)] [arm] #t)
                    (and checked ['%#ref checked])
                    ['%#ref raw]))
                (if cases
                  (let loop ((arms arms) (entries cases))
                    (and (pair? arms) (pair? entries)
                         (let (arm (car arms) :- !fn-arm)
                           (if (and (>= arity arm.minimum)
                                    (or arm.rest (<= arity (length arm.positional))))
                             (and (car entries) (apply select arm (car entries)))
                             (loop (cdr arms) (cdr entries))))))
                  (and (null? (cdr arms)) (select (car arms) #f raw)))))))
      ((%#lambda (id ...) body)
       (= (length #'(id ...)) (length domain))
       (let (facts (filter-map
                    (lambda (id term)
                      (alet* ((type (optimizer-resolve-type-expression source term))
                              (_ (!class? type)) (_ (not (mutable-binding? id)))
                              (name (identifier-symbol id))
                              ;; A single use may already have refined the original body.
                              (_ (not (eq? type (optimizer-lookup-type name)))))
                        (cons name type)))
                    #'(id ...) domain))
         (and (pair? facts)
              (parameterize ((current-compile-path-type (append facts (current-compile-path-type))))
                (compile-e self source)))))
      (_ #f)))
  (ast-case arg (%#ref %#lambda)
    ((%#ref _) (alet (source (procedure-argument-source self arg)) (specialize source)))
    ((%#lambda . _) (specialize arg))
    (_ #f)))

(def (specialize-procedure-arguments self stx)
  (ast-case stx (%#ref)
    ((form (%#ref id) arg ...)
     (cond
      ((alet (domains (procedure-argument-domains #'id #'(arg ...)))
         (xform-wrap-source
          [#'form #'(%#ref id)
           (map (lambda (arg domain)
                  (or (and domain (specialize-procedure-argument self arg domain)) arg))
                #'(arg ...) domains) ...]
          stx)))
      (else stx)))
    (_ stx)))

;; Unify one fixed positional domain. Parameter bindings belong to this
;; candidate only. Arguments of a structural constructor are invariant.
(def (specializer-domain-matches? expected actual)
  (def bindings [])
  (def (accept? pattern type invariant?)
    (and type
         (cond
          ((!parameter? pattern)
           (cond ((assq pattern bindings) => (lambda (p) (!invariant-argument=? (cdr p) type)))
                 (else (set! bindings (cons (cons pattern type) bindings)) #t)))
          ((!application? pattern)
           (alet (view (if invariant?
                         (and (!application? type)
                              (equal? (!application-constructor pattern) (!application-constructor type)) type)
                         (!application-view type (!application-constructor pattern))))
             (let ((left (!application-arguments pattern)) (right (!application-arguments view)))
               (and (= (length left) (length right))
                    (andmap (lambda (p t) (accept? p t #t)) left right)))))
          (invariant? (!invariant-argument=? type pattern))
          (else (!type-subtype? type pattern)))))
  (and (= (length expected) (length actual))
       (andmap (lambda (p t) (accept? p t #f)) expected actual)))

(def (specializer-visible? name id)
  (def (visible? key)
    (alet (b (resolve-identifier key)) (eq? id (binding-id b))))
  (def (renamed? in)
    (cond ((module-import? in)
           (and (= (module-import-phi in) (current-expander-phi))
                (visible? (module-import-name in))))
          ((import-set? in) (ormap renamed? (import-set-imports in)))
          (else #f)))
  (or (visible? name)
      (let (ctx (core-context-top))
        (and (module-context? ctx) (ormap renamed? (module-context-import ctx))))))

(defstruct call-specializer
  (name raw (arm : !fn-arm) (domain : List) bit stricter)
  final: #t)

;; Each declaration has a single fixed positional arm. Prepare it once in the
;; scope that imports its marker. Repeated imports of the same marker count once.
(def (prepare-call-specializers stx rules)
  (def candidates [])
  (def seen [])
  (def bit 1)
  (for-each
   (lambda (rule)
     (match (cadr rule)
       ([_ 'specializer key marker worker raw]
        (alet* ((_ (not (memq marker seen)))
                (_ (specializer-visible? key marker))
                (type (optimizer-resolve-type worker))
                (_ (!forall? type))
                (fn (instantiate-quantified-type stx type (!forall-parameters type)))
                (arm (car (!fn-arms fn)))
                (domain (map (cut optimizer-resolve-type-expression stx <>) (!fn-arm-positional arm))))
          (set! candidates (cons (make-call-specializer marker raw arm domain bit #f) candidates))
          (set! seen (cons marker seen))
          (set! bit (arithmetic-shift bit 1))))
       (else (void))))
   rules)
  ;; One bit per declaration. Only overlapping matches need the strict ordering.
  (for-each
   (lambda ((a :- call-specializer))
     (set! a.stricter
       (delay
         (foldl (lambda ((b :- call-specializer) mask)
                  (if (and (not (eq? a b))
                           (specializer-domain-matches? a.domain b.domain)
                           (not (specializer-domain-matches? b.domain a.domain)))
                    (bitwise-ior mask b.bit)
                    mask))
                0 candidates))))
   candidates)
  candidates)

(def (visible-call-specializers (self :- ::optimize-call) stx name rules)
  ;; A transform visits nested modules and phases. A sibling may hide or
  ;; rename a marker for the same generic. Keep only the last scope per name.
  (let ((ctx (current-expander-context)) (phi (current-expander-phi))
        (cached (hash-get self.specializers name)))
    (if (and cached (eq? ctx (car cached)) (= phi (cadr cached)))
      (cddr cached)
      (let (candidates (prepare-call-specializers stx rules))
        (hash-put! self.specializers name (cons* ctx phi candidates))
        candidates))))

(def (specializer-operand-type expr declarations)
  (let (inferred (apply-basic-expression-type expr))
    (if (and declarations (!application? inferred))
      ;; A constructor describes its initial contents. Only a declared binding
      ;; or checked result continues to promise that shape through aliases.
      (alet (meta (declared-value-type expr sources: declarations seen: []))
        (optimizer-admit-type expr meta))
      (and (not (!application? inferred)) inferred))))

;; Compare visible specializers only for closed operand types. A worker must
;; also preserve the generic result guarantee. If several best candidates
;; remain, warn and leave the generic call intact.
(def (select-procedure-specializer (self :- ::optimize-call) stx id args)
  ;; A checked direct call has already established the generic's own
  ;; preconditions. Never bypass them on a first-class or opaque invocation.
  (alet* ((binding (compile-resolve-identifier id))
          (_ (module-binding? binding))
          (_ (not (&runtime-binding-mutable? binding)))
          (checked (pgetq checked-entry: (binding-properties binding)))
          (name (identifier-symbol checked))
          (rules (hash-get (optimizer-info-inference-rules (current-compile-optimizer-info)) name))
          (visible (visible-call-specializers self stx name rules))
          (_ (pair? visible))
          (_ (not (binding-result-predicate checked))))
    (let (actual (map (cut specializer-operand-type <> self.declarations) args))
      (def (closed? type)
        (cond ((!application? type) (andmap closed? (!application-arguments type)))
              ((!union? type) (andmap closed? (!union-members type)))
              ((!nullable? type) (closed? (!nullable-base type)))
              ((!values? type) (andmap closed? (!values-components type)))
              (else (and type (not (or (!parameter? type) (!fn? type) (!forall? type)))))))
      (def expected (delay (apply-basic-expression-type stx)))
      (def (applicable? (spec :- call-specializer))
        (and (specializer-domain-matches? spec.domain actual)
             (let (result (force expected))
               (or (not result)
                   (!type-subtype?
                    (quantified-call-result stx spec.arm args #f (!fn-arm-result spec.arm)
                                            [] apply-basic-expression-type)
                    result)))))
      (and (andmap closed? actual)
           (let* ((matches (filter applicable? visible))
                  (best (if (and (pair? matches) (pair? (cdr matches)))
                          (let (mask (foldl (lambda ((s :- call-specializer) m) (bitwise-ior s.bit m))
                                            0 matches))
                            (filter (lambda ((s :- call-specializer))
                                      (zero? (bitwise-and mask (force s.stricter))))
                                    matches))
                          matches)))
             (match best
               ([_ _ . _]
                (apply compile-warning 'specializer "Ambiguous procedure specializers" stx name
                       (map call-specializer-name best))
                #f)
               ([winner] (call-specializer-raw winner))
               (else #f)))))))

;; First specialize procedure arguments, then select an implementation for the
;; call itself. There are two independent decisions here. A known procedure can
;; skip the backend's callable test. Bypassing the procedure's own contracts
;; additionally requires evidence about its arguments.
(def (optimize-call% self source)
  (def stx (specialize-procedure-arguments self source))
  (ast-case stx (%#ref %#lambda)
    ((_ (%#ref rator) rand ...)
     (let* ((rator-id (identifier-symbol #'rator))
            (rator-type (optimizer-resolve-type rator-id)))
       (cond
        ((alet (optimize (hash-get special-procedure-optimizers rator-id))
           (optimize self stx)))
        ((or (select-procedure-specializer self stx #'rator #'(rand ...))
             (structural-unchecked-entry #'rator #'(rand ...) call-operand-type))
         => (lambda (raw)
              (xform-wrap-source
               ['%#call ['%#ref raw] (map (cut compile-e self <>) #'(rand ...)) ...]
               stx)))
        ((fn-union? rator-type)
         (check-fn-union-call! stx rator-type #'(rand ...))
         (unchecked-procedure-call self stx))
        ((!procedure? rator-type)
         (verbose "optimize-call " rator-id  " => " rator-type " " (!type-id rator-type))
         (let (optimized {rator-type.optimize-call self stx #'(rand ...)})
           (ast-case optimized (%#call %#ref)
             ((%#call (%#ref optimized-rator) arg ...)
              (let* ((optimized-rator-id (identifier-symbol #'optimized-rator))
                     (rator-type (or (optimizer-lookup-type optimized-rator-id)
                                     rator-type)))
                (if (or
                      ;; may be unsafe or unecessary to %#call-unchecked
                      (!primitive? rator-type)
                      ;; definitely unsafe, can't #%call-unchecked
                      (memq optimized-rator-id checked-primitives)
                      ;; Gambit can already jump directly to a procedure
                      ;; defined in this module under its block declaration.
                      (and (!procedure? rator-type)
                           (eq? (!procedure-origin rator-type)
                                (expander-context-id (current-expander-context)))
                           (not (memq optimized-rator-id (current-compile-local-env)))))
                  optimized
                  ;; %#call-unchecked to known procedure
                  (xform-wrap-source
                   (cons* '%#call-unchecked #'(%#ref optimized-rator) #'(arg ...))
                   stx))))
             (_ optimized))))
        ((!type-subtype? rator-type (optimizer-resolve-class stx 'procedure::t))
         (unchecked-procedure-call self stx))
        ((or (not rator-type) (!unspecified? rator-type) (!nullable? rator-type) (!union? rator-type)
             (!parameter? rator-type)
             (!type-subtype? (optimizer-resolve-class stx 'procedure::t) rator-type))
         (xform-call% self stx))
        (else
         (raise-compile-error "illegal application; not a procedure" stx rator-type)))))
    ((_ (%#lambda (arg ...) body) rand ...)
     (and (= (length #'(arg ...)) (length #'(rand ...)))
	  (andmap (lambda (id) (not (mutable-binding? id)))
		  #'(arg ...))
	  (andmap (lambda (rand)
		    (ast-case rand (%#ref)
		      ((%#ref id)
		       (not (mutable-binding? #'id)))
		      (_ #t)))
		  #'(rand ...)))
     (let loop ((rest-arg #'(arg ...))
		(rest-rand #'(rand ...))
		(bind [])
		(subst []))
       (match rest-arg
	 ([arg-id . rest-arg]
	  (match rest-rand
	    ([rand . rest-rand]
	     (ast-case rand (%#ref %#quote)
	       ((%#quote datum)
		(loop rest-arg rest-rand
		      bind
		      (cons (cons arg-id rand) subst)))
	       ((%#ref id)
		(loop rest-arg rest-rand
		      bind
		      (cons (cons arg-id rand) subst)))
	       (_
		(loop rest-arg rest-rand
		      (cons [[arg-id] rand] bind)
		      subst))))
	    (else
	     (raise-compile-error "inline lambda arity mismatch" stx #'(arg ...) #'(rand ...)))))
	 (else
	  (let* ((body (if (null? subst)
			 #'body
			 (xform-wrap-source
			  (apply-inline-subst #'body subst: subst)
			  stx)))
		 (expr (xform-wrap-source
			['%#let-values bind body]
			stx)))
	    (apply-refine-type-info expr)
	    (compile-e self expr))))))
    ((_ rator rand ...)
     (let (rator-type (apply-basic-expression-type #'rator))
       (cond
         ((fn-union? rator-type)
          (check-fn-union-call! stx rator-type #'(rand ...))
          (unchecked-procedure-call self stx))
         ((and (!type-subtype? rator-type (optimizer-resolve-class stx 'procedure::t))
               (not (!primitive? rator-type)))
          (when (!procedure? rator-type)
            {rator-type.check-arguments self stx #'(rand ...)})
          (unchecked-procedure-call self stx))
         ((or (not rator-type) (!nullable? rator-type) (!union? rator-type)
              (!type-subtype? (optimizer-resolve-class stx 'procedure::t) rator-type))
         (xform-call% self stx))
        (else
         (raise-compile-error "illegal application; not a procedure" stx rator-type)))))))

(def (unchecked-procedure-call self stx)
  (ast-case stx ()
    ((_ operand ...)
     (xform-wrap-source
      ['%#call-unchecked (map (cut compile-e self <>) #'(operand ...)) ...]
      stx))))

;; A rest parameter starts as a proper list. If forwarding is its sole use,
;; its spine cannot have been exposed or changed. Count references only when
;; an apply in this clause actually needs that evidence.
(def current-forwarded-rest (make-parameter []))

(def (clause-forwarded-rest clause)
  (def (entry rest body)
    (let (id (identifier-symbol rest))
      (cons id (delay (let (refs (make-hash-table-eq))
                        (apply-collect-runtime-refs body table: refs)
                        (fx= (hash-ref refs id 0) 1))))))
  (ast-case clause ()
    ((rest body)
     (identifier? #'rest)
     (entry #'rest #'body))
    (((arg ... . rest) body)
     (identifier? #'rest)
     (entry #'rest #'body))
    (_ #f)))

;; Scope the evidence for a forwarded rest list to the clause that receives it.
;; Count its uses lazily when an apply needs a proper tail.
(def (optimize-lambda-calls% self stx)
  (let (rest (clause-forwarded-rest (stx-cdr stx)))
    (if rest
      (parameterize ((current-forwarded-rest [rest]))
        (xform-lambda% self stx))
      (xform-lambda% self stx))))

;; Each arm has a distinct rest binding. Collect candidates by binding identity
;; so evidence cannot leak from one arity to another.
(def (optimize-case-lambda-calls% self stx)
  (parameterize ((current-forwarded-rest (filter-map clause-forwarded-rest (stx-cdr stx))))
    (xform-case-lambda% self stx)))

(def (sole-rest-reference? id)
  (alet (entry (agetq (identifier-symbol id) (current-forwarded-rest)))
    (force entry)))

(def (call-operand-type expr)
  (or (ast-case expr (%#ref)
        ((%#ref id)
         (and (sole-rest-reference? #'id) (unary-predicate-domain 'list?)))
        (_ #f))
      (soft-operand-type expr)))

(def (proper-apply-tail? tail prefix)
  (ast-case tail (%#quote %#ref %#call %#let-values %#begin-annotation)
    ((%#quote datum) (list? (stx-e #'datum)))
    ((%#ref id)
     (sole-rest-reference? #'id))
    ;; Checked applications bind operands before calling the implementation.
    ((%#let-values _ body) (proper-apply-tail? #'body prefix))
    ((%#begin-annotation _ body) (proper-apply-tail? #'body prefix))
    ((%#call (%#ref op) . _)
     (or (and (runtime-identifier=? #'op 'list) (not (mutable-binding? #'op)))
         ;; A result contract holds on return. Other operands may run
         ;; afterwards and invalidate the spine before apply consumes it.
         (alet* ((_ (andmap structural-operand-stable? prefix))
                 (domain (unary-predicate-domain 'list?))
                 (type (soft-operand-type tail)))
           (structural-view tail type (!application-constructor domain)))))
    (_ #f)))

;; Once the callee is known to be a procedure, the remaining obligation for
;; ##apply is a proper argument list. Keep the checked error path when that fact
;; is unknown.
(def (optimize-special-apply self stx)
  (ast-case stx ()
    ((_ apply-op proc arg ... tail)
     (expression-type? #'proc (optimizer-resolve-class stx 'procedure::t))
     (let (operands #'(proc arg ... tail))
       (check-expression-type! stx #'tail (unary-predicate-domain 'list?))
       (if (proper-apply-tail? #'tail #'(proc arg ...))
         (xform-wrap-source
          ['%#call ['%#ref '##apply] (map (cut compile-e self <>) operands) ...]
          stx)
         ;; A nominal pair may be dotted or cyclic. Evaluate every operand
         ;; once and retain the original apply diagnostic on a malformed tail.
         (let* ((ids (map (lambda (_) (generate-runtime-temporary)) operands))
                (refs (map (lambda (id) ['%#ref id]) ids)))
           (xform-wrap-source
            ['%#let-values
             (map (lambda (id arg) [[id] (compile-e self arg)]) ids operands)
             ['%#if ['%#call ['%#ref 'list?] (last refs)]
              ['%#call ['%#ref '##apply] refs ...]
              ['%#call #'apply-op refs ...]]]
            stx)))))
    (_ #f)))

;; A known interface descriptor lets us specialize the cast. With a dynamic
;; descriptor the runtime still selects the adaptation.
(def (optimize-special-cast self stx)
  (ast-case stx ()
    ((_ _ descriptor object)
     (let ((target (interface-cast-target stx #'descriptor))
           (descriptor (compile-e self #'descriptor)))
       (if target
         (optimize-interface-cast self stx target descriptor #'object)
         (xform-wrap-source ['%#call-unchecked '(%#ref cast) descriptor (compile-e self #'object)] stx))))
    (_ (raise-compile-error "illegal cast; arity mismatch" stx))))

;; Recover the target from an exemplar's concrete wrapper. Even when its value
;; is no longer needed, preserve evaluation of a nontrivial exemplar.
(def (optimize-special-cast-to self stx)
  (ast-case stx ()
    ((_ _ exemplar object)
     (alet (target (cast-to-target #'exemplar))
       (let (cast (optimize-interface-cast self stx target
                    ['%#ref (!class-interface-descriptor target)] #'object))
         (if (atomic-operand? #'exemplar)
           cast
           (xform-wrap-source ['%#begin (compile-e self #'exemplar) cast] stx)))))
    (_ #f)))

;; Allocate the exact number of initially false fields for a known concrete
;; class with ordinary layout. Leave custom allocation to the runtime.
(def (optimize-special-new-instance self stx)
  (ast-case stx (%#ref)
    ((_ _ (%#ref id))
     (alet* ((klass (optimizer-lookup-class (identifier-symbol #'id)))
             (_ (not (!class-system? klass)))
             (_ (not (!class-metaclass klass)))
             (_ (not (pgetq abstract: (binding-properties (compile-resolve-identifier #'id))))))
       (xform-wrap-source
        ['%#call ['%#ref '##structure] #'(%#ref id)
         (make-list (length (!class-fields klass)) '(%#quote #f)) ...]
        stx)))
    (_ #f)))

;; Reuse a proven wrapper, adapt a disjoint object directly, or emit one
;; exact-instance test when either case is possible.
(def (optimize-interface-cast self stx target descriptor expr)
  (def (adapt value)
    ['%#call-unchecked '(%#ref cast-adapt) descriptor value])
  (let ((type (apply-basic-expression-type expr))
        (object (compile-e self expr)))
    (if (and type (!type-subtype? type target))
      object
      (xform-wrap-source
       ['%#begin-annotation ['@type (optimizer-lookup-class-name target)]
        (if (!type-disjoint? type target)
          (adapt object)
          (let* ((id (generate-runtime-temporary))
                 (ref ['%#ref id]))
            ['%#let-values [[[id] object]]
             ['%#if ['%#struct-direct-instance? ['%#quote (!type-id target)] ref]
              ref (adapt ref)]]))]
       stx))))

;; An exact interface wrapper already contains the methods and receiver.
;; A different wrapper can implement this interface itself, so leave that
;; case to the runtime, including its choice of receiver.
(def (optimize-special-interface-prototype self stx)
  (def (unpack ref)
    ['%#call ['%#ref 'values] ref
     (compile-e self ['%#call ['%#ref '&interface-instance-object] ref])])
  (ast-case stx ()
    ((_ _ descriptor object)
     (alet* ((target (interface-cast-target stx #'descriptor))
             (_ (!class-final? target))
             (_ (!type-subtype? (apply-basic-expression-type #'object) target)))
       (xform-wrap-source
        (if (atomic-operand? #'object)
          (unpack #'object)
          (let (id (generate-runtime-temporary))
            ['%#let-values [[[id] (compile-e self #'object)]] (unpack ['%#ref id])]))
        stx)))
    (_ #f)))

;; These handlers depend on the identity of the called binding. Returning #f
;; lets normal type-directed dispatch try the same application.
(def special-procedure-optimizers
  (hash-eq
   (new-instance optimize-special-new-instance)
   (__new-instance optimize-special-new-instance)
   (cast optimize-special-cast)
   (cast-to optimize-special-cast-to)
   (__cast-to optimize-special-cast-to)
   (resolve-interface-prototype optimize-special-interface-prototype)
   (apply optimize-special-apply)))

;; Select a visible unchecked entry only after all obligations are discharged.
;; Revisit the new call because its target may itself be optimizable.
(defmethod {optimize-call !procedure}
  (lambda (self ctx stx args)
    (if {self.check-arguments ctx stx args}
      (using (signature self.signature :- !signature)
        (cond
         ((and signature signature.unchecked)
          => (lambda (unchecked)
               (if (symbol-in-local-scope? unchecked)
                 (xform-wrap-apply
                  (cons* '%#call ['%#ref unchecked] (map (cut compile-e ctx <>) args))
                  stx ctx)
                 (xform-call% ctx stx))))
         (else
          (xform-call% ctx stx))))
      (xform-call% ctx stx))))

;; The nominal component of a refinement cannot discharge its predicate.
;; Fn signatures likewise retain their checked entry across erasure.
(def (check-signature-argument! stx arg declaration)
  (match declaration
    (['soft _] #t) ; the ordinary entry accepts this argument as supplied
    (['refined base]
     (check-signature-argument! stx arg base)
     #f)
    (['fn . arms]
     (check-callable-cast! stx arg (map (cut apply make-!fn-arm <>) arms))
     #f)
    (else
     (check-expression-type! stx arg
       (optimizer-resolve-type-expression stx declaration)))))

;; Return true only if the entry checks can be skipped. Report a contradiction
;; immediately and keep checking later positions even after one argument has an
;; unknown type.
(defmethod {check-arguments !procedure}
  (lambda (self ctx stx args)
    (alet* ((signature self.signature)
            (argument-types (!signature-arguments signature)))
      (let loop ((rest-args args) (rest-types argument-types) (result #t))
        (match rest-args
          ([arg . rest-args]
           (match rest-types
             ([(? (cut memq <> '(nullable union fn application values soft refined))) . _]
              (and (check-signature-argument! stx arg rest-types)
                   (andmap (cut check-signature-argument! stx <> rest-types) rest-args) result))
             ([type . rest-types]
              (loop rest-args rest-types
                    (and (check-signature-argument! stx arg type)
                         result)))
             ([] (raise-compile-error "signature arity mismatch" stx argument-types))
             (tail-type
              (and (check-signature-argument! stx arg tail-type)
                   (andmap (cut check-signature-argument! stx <> tail-type) rest-args)
                   result))))
          (else result))))))

;; Result types assume normal return. Keep primitive calls in value
;; position, as Gambit can discard them even when they may raise.
(def (primitive-initializer? (ctx :- ::optimize-call) id)
  (def (visit expr seen)
    (ast-case expr (%#ref %#call %#begin %#begin-annotation)
      ((%#ref id)
       (alet* ((name (identifier-symbol #'id))
               (rhs (hash-get ctx.declarations name)))
         (or (memq name seen) (visit rhs (cons name seen)))))
      ((%#begin first . rest) (visit (last #'(first . rest)) seen))
      ((%#begin-annotation _ body) (visit #'body seen))
      ((%#call (%#ref op) . _) (!primitive? (optimizer-resolve-type (identifier-symbol #'op))))
      (_ #f)))
  (and ctx.declarations (local-binding? (compile-resolve-identifier id))
       (visit ['%#ref id] [])))

(def (fold-predicate ctx stx expr object klass)
  (def (constant)
    (cond
     ((or (expression-type? object klass) (expression-type? expr klass))
      '(%#quote #t))
     ((or (incompatible-type? object klass) (incompatible-type? expr klass))
      '(%#quote #f))
     (else #f)))
  (def (fold result keep?)
    (xform-wrap-source (if keep? ['%#begin object result] result) stx))
  ;; The final operand determines whether we can fold. Keep the entire
  ;; sequence so that its effects and the facts they establish stay intact.
  (let loop ((value object) (keep? #f))
    (ast-case value (%#begin %#ref %#quote %#call-unchecked)
      ((%#begin first . rest) (loop (last #'(first . rest)) #t))
      ((%#ref id)
       (alet (result (constant))
         (and (not (primitive-initializer? ctx #'id)) (fold result keep?))))
      ((%#quote _) (alet (result (constant)) (fold result keep?)))
      ;; An ordinary procedure call must still run, including its contracts.
      ((%#call-unchecked (%#ref op) . _)
       (alet* ((proc (optimizer-resolve-type (identifier-symbol #'op)))
               (_ (and (!procedure? proc) (not (!primitive? proc))))
               (result (constant)))
         (fold result #t)))
      (_ #f))))

;; Fold a primitive test when the operand's type decides it and its evaluation
;; is preserved. Otherwise keep the primitive call.
(defmethod {optimize-call !primitive-predicate}
  (lambda (self ctx stx args)
    (ast-case stx ()
      ((_ op expr)
       (let (object (compile-e ctx #'expr))
         (or (fold-predicate ctx stx #'expr object (optimizer-resolve-class stx self.id))
             (xform-wrap-source ['%#call #'op object] stx)))))))

;; After constant folding, use an exact test for a final class or a subtype test
;; for a struct. More general class membership can require the MOP.
(defmethod {optimize-call !predicate}
  (lambda (self ctx stx args)
    (ast-case args ()
      ((expr)
       (let* ((klass (optimizer-resolve-class stx self.id))
              (object (compile-e ctx #'expr)))
         (using (klass :- !class)
           (cond
            ((fold-predicate ctx stx #'expr object klass))
            (klass.final?
             (xform-wrap-source
              ['%#struct-direct-instance? ['%#quote klass.id] object]
              stx))
            (klass.struct?
             (xform-wrap-source
              ['%#struct-instance? ['%#quote klass.id] object]
              stx))
            (else ;; generic class instance check
             (xform-wrap-source
              ['%#call ['%#ref 'class-instance?] ['%#ref self.id] object]
              stx)))))))))

(def (expression-type? stx klass)
  (let (expr-type (apply-basic-expression-type stx))
    (and expr-type (!type-subtype? expr-type klass))))

(def (nominal-argument-contract? type)
  (cond
   ;; A structural projection can change through an alias after entry.
   ((!application? type) #f)
   ((!class? type) #t)
   ((!nullable? type) (nominal-argument-contract? (!nullable-base type)))
   ((!union? type) (andmap nominal-argument-contract? (!union-members type)))
   ((!values? type) (andmap nominal-argument-contract? (!values-components type)))
   (else #t)))

(def (incompatible-type? expr type)
  (cond
   ((not type)
    ;; forced contract check
    #f)

   ((eq? (!type-id type) 't)
    #f)					; happy!

   ;; #f needs to be special cased as it is the bottom object
   ((eq? (!type-id type) 'false)
    #f)

   (else
    (let (expr-type (apply-basic-expression-type expr))
      (cond
       ((not expr-type)
        ;; no type information, let the runtime contract check it
        #f)
       ((eq? 't (!type-id expr-type))
        ;; unspecific type, let the runtime contract check it
        #f)

       ((!abort? expr-type)
	#f) ; runtime error, type is satisfied because there is no value

       ((!type-subtype? expr-type type)
	#f)				; happy!
       ((or (!nullable? expr-type) (!nullable? type)) #f)

       ;; fuzzy rules for types that might be compatible and should be checked
       ;; at runtime -- we have incomplete type info in general, and runtime
       ;; contract checks, so we should not fail to compile when the type
       ;; is not definitely wrong.
       ((!interface-instance? type)
        ;; let the runtime contract cast it
        #f)

       ((!type-subtype? type expr-type)
        ;; wider type than what we have; let the runtime contract check it
        ;; most notable this catches unspecific object instances, which are
        ;; abundant.
        #f)

       (else
        (!type-disjoint? expr-type type)))))))

(def (check-expression-type! stx expr type)
  (cond
   ((not type)
    ;; forced contract check
    #f)

   ((eq? (!type-id type) 't))           ; happy!

   (else
    (let (expr-type (apply-basic-expression-type expr))
      (cond
       ((not expr-type)
        ;; no type information, let the runtime contract check it
        #f)
       ((eq? 't (!type-id expr-type))
        ;; unspecific type, let the runtime contract check it
        #f)

       ((!abort? expr-type)) ; runtime error, type is satisfied because there is no value

       ((!type-subtype? expr-type type)
        (or (eq? (!type-id expr-type) 'null) (nominal-argument-contract? type)))
       ((or (!nullable? expr-type) (!nullable? type)) #f)

       ;; fuzzy rules for types that might be compatible and should be checked
       ;; at runtime -- we have incomplete type info in general, and runtime
       ;; contract checks, so we should not fail to compile when the type
       ;; is not definitely wrong.
       ((!interface-instance? type)
        ;; let the runtime contract cast it
        #f)

       ((!type-subtype? type expr-type)
        ;; wider type than what we have; let the runtime contract check it
        ;; most notable this catches unspecific object instances, which are
        ;; abundant.
        #f)

       ((!type-disjoint? expr-type type)
        (raise-compile-error "signature type mismatch" stx expr expr-type type))
       ;; Possibly overlapping types still require checked dispatch.
       (else #f))))))

(def (lookup-constructor-method klass selector)
  (let loop ((type klass) (rest (!class-precedence-list klass)))
    (and type
         (or (!class-lookup-method type selector)
             ;; A custom metaclass may supply the method for this receiver.
             (and (not (!class-metaclass type)) (pair? rest)
                  (loop (optimizer-lookup-class (car rest)) (cdr rest)))))))

;; Check the supplied operands of a declared arm. Defaults belong to the
;; implementation. Do not use the outcome to bypass the checked entry.
(def (check-declared-call! stx (arm :- !fn-arm) args)
  (let-values (((pos keys)
                (if (or (pair? arm.keywords) arm.other-keys?)
                  (!kw-lambda-split-args stx args)
                  (values args []))))
    (unless (accepts-positional-arity? arm (length pos))
      (raise-compile-error "signature arity mismatch" stx arm))
    (let loop ((rest pos) (types arm.positional))
      (when (pair? rest)
        (check-signature-argument! stx (car rest) (if (pair? types) (car types) arm.rest))
        (loop (cdr rest) (if (pair? types) (cdr types) []))))
    (for-each
     (lambda (entry)
       (cond
        ((assq (car entry) arm.keywords)
         => (lambda (formal)
              (check-signature-argument! stx (cdr entry) (caddr formal))))
        ((not arm.other-keys?)
         (raise-compile-error "unexpected keyword argument" stx (car entry)))))
     keys)
    (for-each
     (lambda (formal)
       (when (and (cadr formal) (not (assq (car formal) keys)))
         (raise-compile-error "missing keyword argument" stx (car formal))))
     arm.keywords)))

;; Only the public constructor binding carries the initializer's domain.
;; An inherited initializer can still be overridden by the concrete class.
(defmethod {check-arguments !constructor}
  (lambda (self ctx stx args)
    (ast-case stx (%#ref)
      ((_ (%#ref id) . _)
       (alet* ((binding (compile-resolve-identifier #'id))
               (_ (and (runtime-binding? binding) (not (&runtime-binding-mutable? binding))))
               (meta (runtime-binding-type binding))
               (arms (declared-implementation-arms stx meta))
               (_ (and (pair? arms) (null? (cdr arms)))))
         (check-declared-call! stx (car arms) args)))
      (_ (void)))
    #f))

;; Use the class layout to allocate the receiver. A known initializer can be
;; called directly. When inheritance leaves room for a later override, consult
;; the descriptor's initializer cache.
(defmethod {optimize-call !constructor}
  (lambda (self ctx stx args)
    (def (initializer-ref id obj)
      (let (cached (make-symbol (gensym '__initializer)))
        (xform-wrap-apply
         ['%#let-values [[[cached] ['%#call ['%#ref '&class-type-initializer] ['%#ref id]]]]
                        ['%#if ['%#ref cached] ['%#ref cached]
                               ['%#call ['%#ref '__resolve-class-initializer] ['%#ref id] ['%#ref obj]]]]
         stx ctx)))
    {self.check-arguments ctx stx args}
    (let* ((klass (optimizer-resolve-class stx self.id))
           (fields (length (!class-fields klass)))
           (args (map (cut compile-e ctx <>) args))
           (inline-make-object
            ['%#begin-annotation ['@type self.id]
                                 ['%#call ['%#ref '##structure]
                                          ['%#ref self.id]
                                          (make-list fields '(%#quote #f))
                                          ...]]))
      (using (klass :- !class)
        (cond
         (klass.constructor
          => (lambda (ctor)
               (let (($obj (make-symbol (gensym '__obj)))
                     (ctor-impl (lookup-constructor-method klass ctor)))
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  (cond
                                   (ctor-impl
                                    (xform-wrap-apply
                                     ['%#call ['%#ref ctor-impl] ['%#ref $obj] args ...]
                                     stx ctx))
                                   (else
                                    (let ($ctor (make-symbol (gensym '__constructor)))
                                      ['%#let-values [[[$ctor]
                                                       (initializer-ref self.id $obj)]]
                                                     ['%#if ['%#ref $ctor]
                                                            ['%#call ['%#ref $ctor] ['%#ref $obj] args ...]
                                                            (xform-wrap-apply
                                                             ['%#call ['%#ref 'error]
                                                                      ['%#quote "missing constructor method implementation"]
                                                                      ['%#quote 'class:] ['%#ref self.id]
                                                                      ['%#quote 'method:] ['%#quote ctor]]
                                                             stx ctx)]])))
                                  ['%#ref $obj]]]
                  stx))))
         (klass.metaclass
          => (lambda (metaclass)
               (let* (($obj (make-symbol (gensym '__obj)))
                      (metakons
                       (lookup-constructor-method (optimizer-resolve-class stx metaclass)
                                                  'instance-init!)))
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  (if metakons
                                    (xform-wrap-apply
                                     ['%#call ['%#ref metakons] ['%#ref self.id] ['%#ref $obj] args ...]
                                     stx ctx)
                                    ['%#call ['%#ref 'call-method] ['%#ref self.id] ['%#quote 'instance-init!] ['%#ref $obj] args ...])
                                  ['%#ref $obj]]]
                  stx))))
         (klass.struct?
          (if (fx= (length args) fields)
            (xform-wrap-source
             ['%#begin-annotation ['@type self.id]
                                  ['%#call ['%#ref '##structure]
                                           ['%#ref self.id]
                                           args ...]]
             stx)
            (raise-compile-error "illegal struct constructor application; arity mismatch"
                                 stx self.id klass.fields)))
         (else
          (let ($obj (make-symbol (gensym '__obj)))
            (let lp ((rest args) (initializers []))
              (ast-case rest (%#quote)
                (((%#quote kw) expr . rest)
                 (stx-keyword? #'kw)
                 (let* ((slot (keyword->symbol (stx-e #'kw)))
                        (off  (!class-slot->field-offset klass slot)))
                   (if off
                     (lp #'rest (cons (cons off #'expr) initializers))
                     (raise-compile-error "unknown slot" stx self.id slot))))
                (()
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  (foldl (lambda (i r)
                                           (cons ['%#struct-unchecked-set!
                                                  ['%#ref self.id]
                                                  ['%#quote (car i)]
                                                  ['%#ref $obj]
                                                  (cdr i)]
                                                 r))
                                         [] initializers)
                                  ...
                                  ['%#ref $obj]]]
                  stx))
                (_
                 ;; not canonical static keyword -> value initialization list
                 ;; redirect to class-instance-init!
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  ['%#call ['%#ref 'class-instance-init!]
                                           ['%#ref $obj]
                                           args ...]
                                  ['%#ref $obj]]]
                  stx)))))))))))

;; An explicitly unchecked reader already assumes a suitable receiver. A checked
;; reader follows the ordinary signature rules.
(defmethod {check-arguments !accessor}
  (lambda (self ctx stx args)
    (if self.checked?
      (!procedure::check-arguments self ctx stx args)
      #t)))

;; Resolve the slot to an offset when the layout permits it. The receiver proof
;; determines whether the generated read must still check the class.
(defmethod {optimize-call !accessor}
  (lambda (self ctx stx args)
    (let (arguments-ok? {self.check-arguments ctx stx args})
      (ast-case args ()
        ((object)
         (let* ((klass (optimizer-resolve-class stx self.id))
                (field (!class-slot->field-offset klass self.slot))
                (object (compile-e ctx #'object)))
           (using (klass :- !class)
             (cond
              (klass.final?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-ref
                   '%#struct-direct-ref)
                 ['%#ref self.id]
                 ['%#quote field]
                 object]
                stx))
              (klass.struct?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-ref
                   '%#struct-ref)
                 ['%#ref self.id]
                 ['%#quote field]
                 object]
                stx))
              ((!class-slot-find-struct klass self.slot)
               => (lambda (klass)
                    (xform-wrap-source
                     [(if (or arguments-ok? (not self.checked?))
                        '%#struct-unchecked-ref
                        '%#struct-ref)
                      ['%#ref self.id]
                      ['%#quote field]
                      object]
                     stx)))
              (self.checked?
               (xform-wrap-source
                (let ($obj (make-symbol (gensym '__obj)))
                  ['%#let-values [[[$obj] object]]
                                 ['%#if ['%#struct-direct-instance?
                                         ['%#quote klass.id]
                                         ['%#ref $obj]]
                                        ['%#struct-unchecked-ref
                                         ['%#ref self.id]
                                         ['%#quote field]
                                         ['%#ref $obj]]
                                        (if arguments-ok?
                                          ['%#call ['%#ref 'unchecked-slot-ref]
                                                   ['%#ref $obj]
                                                   ['%#quote (!accessor-slot self)]]
                                          ['%#call
                                           ['%#ref 'class-slot-ref]
                                           ['%#ref self.id]
                                           ['%#ref $obj]
                                           ['%#quote self.slot]])]])
                stx))
              (else
               (xform-wrap-source
                ['%#call ['%#ref 'unchecked-slot-ref]
                         object
                         ['%#quote self.slot]]
                stx))))))))))

;; Choose the store using the same layout constraints as a read. A known field
;; offset alone does not establish receiver membership.
(defmethod {optimize-call !mutator}
  (lambda (self ctx stx args)
    (let (arguments-ok? {self.check-arguments ctx stx args})
      (ast-case args ()
        ((object value)
         (let* ((klass (optimizer-resolve-class stx self.id))
                (field (!class-slot->field-offset klass self.slot))
                (object (compile-e ctx #'object))
                (value (compile-e ctx #'value)))
           (using (klass :- !class)
             (cond
              (klass.final?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-set!
                   '%#struct-direct-set!)
                 ['%#ref self.id]
                 ['%#quote field]
                 object
                 value]
                stx))
              (klass.struct?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-set!
                   '%#struct-set!)
                 ['%#ref self.id]
                 ['%#quote field]
                 object
                 value]
                stx))
              ((!class-slot-find-struct klass self.slot)
               => (lambda (klass)
                    (xform-wrap-source
                     [(if (or arguments-ok? (not self.checked?))
                        '%#struct-unchecked-set!
                        '%#struct-set!)
                      ['%#ref self.id]
                      ['%#quote field]
                      object
                      value]
                     stx)))
              (self.checked?
               (xform-wrap-source
                (let ($obj (make-symbol (gensym '__obj)))
                  ['%#let-values [[[$obj] object]]
                                 ['%#if ['%#struct-direct-instance?
                                         ['%#quote klass.id]
                                         ['%#ref $obj]]
                                        ['%#struct-unchecked-set!
                                         ['%#ref self.id]
                                         ['%#quote field]
                                         ['%#ref $obj]
                                         value]
                                        (if arguments-ok?
                                          ['%#call ['%#ref 'unchecked-slot-set!]
                                                   ['%#ref $obj]
                                                   ['%#quote self.slot]
                                                   value]
                                          ['%#call
                                           ['%#ref 'class-slot-set!]
                                           ['%#ref self.id]
                                           ['%#ref $obj]
                                           ['%#quote self.slot]
                                           value])]])
                stx))
              (else
               (xform-wrap-source
                ['%#call ['%#ref 'unchecked-slot-set!]
                         object
                         ['%#quote self.slot]
                         value]
                stx))))))))))

;; Check arity before applying an inline rule or following a visible forwarding
;; target. Reprocess the resulting syntax in the caller's context.
(defmethod {optimize-call !lambda}
  (lambda (self ctx stx args)
    (with ((!lambda _ _ arity dispatch inline) self)
      (unless (!lambda-arity-match? self args)
        (raise-compile-error "Illegal lambda application; arity mismatch"
                             stx arity))
      (cond
       (inline
        (verbose "inline lambda")
        (xform-wrap-apply
          (inline stx)
          stx ctx))
       ((and dispatch (symbol-in-local-scope? dispatch))
        (verbose "dispatch lambda => " dispatch)
        (xform-wrap-apply
         ['%#call ['%#ref dispatch] args ...]
         stx ctx))
       (else
        (!procedure::optimize-call self ctx stx args))))))

;; Delegate to the first arm accepting this arity, preserving the precedence of
;; overlapping rest clauses.
(defmethod {optimize-call !case-lambda}
  (lambda (self ctx stx args)
    (cond
     ((find (cut !lambda-arity-match? <> args) self.clauses)
      => (lambda (clause) {clause.optimize-call ctx stx args}))
     (else
      (raise-compile-error "Illegal case-lambda application; arity mismatch"
                           stx (map !lambda-arity self.clauses))))))

(def (closed-keyword-arguments stx keys pargs kwargs)
  (for-each
   (lambda (kw)
     (unless (memq (car kw) keys)
       (raise-compile-error "Illegal keyword lambda application; unexpected keyword"
                            stx keys kw)))
   kwargs)
  (let (values (map (lambda (key) (or (agetq key kwargs) '(%#ref absent-value))) keys))
    [['%#quote #f] values ... pargs ...]))

;; When the primary entry is visible, put supplied keywords in its expected
;; order. Pass the absence marker for omitted values so defaults still run in
;; the implementation.
(defmethod {optimize-call !kw-lambda}
  (lambda (self ctx stx args)
    (with ((!kw-lambda _ _ table dispatch) self)
      (if (symbol-in-local-scope? dispatch)
        (match (optimizer-lookup-type dispatch)
          ((!kw-lambda-primary _ _ keys main)
           (let ((values pargs kwargs)
                 (!kw-lambda-split-args stx args))
             (verbose "dispatch kw-lambda => " main)
             (if table
               (let (args (closed-keyword-arguments stx keys pargs kwargs))
                 (xform-wrap-apply ['%#call ['%#ref main] args ...] stx ctx))
               (let* ((kwt (make-symbol (gensym '__kwt)))
                      (kwvars
                       (map (lambda (_) (make-symbol (gensym '__kw)))
                            kwargs))
                      (kwbind
                       (map (lambda (kw kwvar) [[kwvar] (cdr kw)])
                            kwargs kwvars))
                      (kwset
                       (map (lambda (kw kwvar)
                              ['%#call '(%#ref symbolic-table-set!) ['%#ref kwt]
                                       ['%#quote (car kw)]
                                       ['%#ref kwvar]])
                            kwargs kwvars))
                      (xkwargs
                       (map (lambda (kw kwvar)
                              (cons (car kw) ['%#ref kwvar]))
                            kwargs kwvars))
                      (xargs
                       (map (lambda (key)
                              (cond
                               ((agetq key xkwargs))
                               (else '(%#ref absent-value))))
                            keys)))
                 (xform-wrap-apply
                  ['%#let-values kwbind
                                 ['%#let-values [[[kwt]
                                                  (xform-wrap-source
                                                   ['%#call '(%#ref make-symbolic-table)
                                                            ['%#quote (length kwargs)]
                                                            '(%#quote 0)]
                                                   stx)]]
                                                ['%#begin
                                                 kwset ...
                                                 (xform-wrap-source
                                                  ['%#call ['%#ref main] ['%#ref kwt] xargs ... pargs ...]
                                                  stx)]]]
                  stx ctx)))))
          (else
           (verbose "unknown keyword dispatch lambda " dispatch)
           (xform-call% ctx stx)))
        (xform-call% ctx stx)))))

;; Arguments at the primary entry have already been arranged by the keyword
;; dispatcher. Only their subexpressions need rewriting.
(defmethod {optimize-call !kw-lambda-primary}
  (lambda (self ctx stx args)
    (xform-call% ctx stx)))

;; A source lambda with no formal contracts accepts every argument of the
;; right arity. An absent primitive signature gives no such guarantee.
(def (lambda-cast-arm (proc :- !lambda))
  (let* ((arity proc.arity)
         (minimum (if (pair? arity) (car arity) arity))
         (signature proc.signature)
         (inputs (and signature
                      (or (!signature-arguments signature)
                          (and (not (!primitive? proc))
                               (!signature-origin signature)
                               (not proc.dispatch)
                               't::t)))))
    (let loop ((n minimum) (types inputs) (positional []))
      (if (zero? n)
        (make-!fn-arm minimum (reverse! positional)
          (and (pair? arity) (if (or (not types) (null? types)) 't::t types)) [] #f
          (and signature
               (cond
                ((memq 'abort (or (!signature-effect signature) [])) '(abort))
                ;; Legacy inferred and builtin signatures use :t for an
                ;; unknown result, including the unary arm of values.
                ((eq? (!signature-return signature) 't::t) #f)
                (else (!signature-return signature)))))
        (loop (fx1- n) (if (pair? types) (cdr types) types)
              (cons (if (pair? types) (car types) types) positional))))))

(def (declared-implementation-arms stx meta)
  (alet* ((project (method-ref meta ':implementation-signature))
          (arms (project meta (cut optimizer-meta-type-expression stx <>))))
    (map (cut apply make-!fn-arm <>) arms)))

;; Use the declared rich arms for immutable references, including imports.
;; Mutable Fn declarations only guarantee their erased runtime check.
(def (cast-source-arms stx
                       (type :? !type))
  (or (ast-case stx (%#ref)
        ((%#ref id)
         (alet* ((binding (compile-resolve-identifier #'id))
                 (_ (runtime-binding? binding))
                 (_ (not (&runtime-binding-mutable? binding)))
                 (meta (runtime-binding-type binding)))
           (declared-implementation-arms stx meta)))
        (_ #f))
      (callable-cast-arms (procedure-operand-type stx type))))

(def (callable-cast-arms (type :? !type))
  (cond
   ((!fn? type) (!fn-arms type))
   ((!lambda? type) [(lambda-cast-arm type)])
   ((!case-lambda? type) (map lambda-cast-arm (!case-lambda-clauses type)))
   ((!procedure? type)
    (alet* ((signature (!procedure-signature type))
            (args (!signature-arguments signature))
            (_ (list? args)))
      [(make-!fn-arm (length args) args #f [] #f (!signature-return signature))]))
   (else #f)))

(def (accepts-positional-arity? (arm :- !fn-arm)
                               (n   :- :fixnum))
  (and (>= n arm.minimum)
       (or arm.rest (<= n (length arm.positional)))))

;; Test each arity at which arm selection or a positional type can change.
;; Beyond the final fixed position both types repeat their rest argument.
(def (callable-cast-mismatch stx (expected-arms :- List)
                             (arms :- List)
                             (require-proof? :- :boolean))
  (def (incompatible? sub super)
    (cond
     ((soft-type-term? sub) (incompatible? 't::t super))
     ((soft-type-term? super) #f) ; soft input accepts every value
     ((eq? super 't::t) #f)
     ((or (not sub) (not super)) require-proof?)
     ((and (not require-proof?) (equal? sub super)) #f)
     ((and (pair? sub) (eq? (car sub) 'union))
      (ormap (cut incompatible? <> super) (cdr sub)))
     ((and (pair? super) (eq? (car super) 'union))
      (andmap (cut incompatible? sub <>) (cdr super)))
     ((and (pair? sub) (eq? (car sub) 'nullable))
      (or (incompatible? 'false::t super) (incompatible? (cadr sub) super)))
     ((and (pair? super) (eq? (car super) 'nullable))
      (and (not (eq? sub 'false::t)) (incompatible? sub (cadr super))))
     ;; The predicate may narrow its nominal bound. Without its proof we
     ;; cannot exhibit an input outside the other procedure's domain.
     ((and (pair? sub) (eq? (car sub) 'refined))
      (and require-proof? (incompatible? (cadr sub) super)))
     ((and (pair? super) (eq? (car super) 'refined))
      (or require-proof? (incompatible? sub (cadr super))))
     (else
      (let ((a (optimizer-resolve-type-expression stx sub))
            (b (optimizer-resolve-type-expression stx super)))
        (cond
         ((!abort? a) #f)
         ((!forall? b)
          (or (not (!forall? a))
              (quantified-cast-mismatch stx b a)))
         ((!fn? b)
          (if (!fn? a)
            (find (cut arm-mismatch <> (!fn-arms a)) (!fn-arms b))
            (or require-proof? (!type-disjoint? a b))))
         (else (not (!type-subtype? a b))))))))
  (def (positional-mismatch (expected :- !fn-arm)
                            (actual :- !fn-arm)
                            (arity :- :fixnum))
    (let loop ((i 0) (xs expected.positional) (ys actual.positional))
      (and (< i arity)
           (let ((offered (if (pair? xs) (car xs) expected.rest))
                 (accepted (if (pair? ys) (car ys) actual.rest)))
             (if (incompatible? offered accepted)
               ['argument (fx1+ i) 'supplied offered 'accepts accepted]
               (loop (fx1+ i) (and (pair? xs) (cdr xs)) (and (pair? ys) (cdr ys))))))))
  ;; Keyword entries are (keyword required? type).
  (def (keyword-mismatch? (expected :- !fn-arm)
                          (actual :- !fn-arm))
    (or (and expected.other-keys? (not actual.other-keys?))
        (ormap (lambda (entry)
                 (let (other (assq (car entry) actual.keywords))
                   (if other
                     (incompatible? (caddr entry) (caddr other))
                     (not actual.other-keys?))))
               expected.keywords)
        (ormap (lambda (entry)
                 (and (cadr entry)
                      (let (other (assq (car entry) expected.keywords))
                        (not (and other (cadr other))))))
               actual.keywords)))
  (def (arm-mismatch (expected :- !fn-arm)
                     (arms :- List))
    (let* ((width (length expected.positional))
           (limit (if expected.rest
                    (fx1+ (foldl (lambda ((arm :- !fn-arm) (n :- :fixnum))
                                  (max n (length arm.positional)))
                                 width arms))
                    width)))
      (let loop ((n expected.minimum))
        (and (<= n limit)
             (let (actual (find (cut accepts-positional-arity? <> n) arms))
               (cond
                ((not actual) ['arity n])
                ((keyword-mismatch? expected actual) ['keywords n])
                ((positional-mismatch expected actual n))
                ((and expected.result (not (eq? expected.result 'void::t))
                      (let (provided (!fn-arm-result actual))
                        (cond
                         ((soft-type-term? expected.result)
                          (if (soft-type-term? provided)
                            (not (equal? (cdr (struct->list expected)) (cdr (struct->list actual))))
                            (incompatible? provided (cadr expected.result))))
                         ((soft-type-term? provided) (incompatible? 't::t expected.result))
                         (else (incompatible? (if (eq? provided 'void::t) '(unspecified) provided)
                                              expected.result)))))
                 ['result (!fn-arm-result actual) 'expected expected.result])
                (else (loop (fx1+ n)))))))))
  (ormap (cut arm-mismatch <> arms) expected-arms))

;; Compare both declarations at the same arbitrary types. A successful
;; comparison holds for every instantiation of the target.
(def (quantified-cast-mismatch stx (target :- !forall) (source :- !forall))
  (let (parameters target.parameters)
    (or (not (= (length parameters) (length source.parameters)))
        (if (or (variadic-quantified-type? target) (variadic-quantified-type? source))
          ;; A single instantiation cannot establish every length.
          (not (equal? target source))
          (callable-cast-mismatch stx
            (!fn-arms (instantiate-quantified-type stx target parameters))
            (!fn-arms (instantiate-quantified-type stx source parameters))
            #t)))))

(def (check-erased-callable! stx expr target)
  (let (source (apply-basic-expression-type expr))
    (unless (or (!abort? source)
                (and (!forall? target) (!forall? source)
                     (not (quantified-cast-mismatch stx target source)))
                (and (or (not (!fn? source)) (!fn-verified? source) (quantified-input? expr))
                     (not (!forall? source))
                     (not (and (!forall? target) (variadic-quantified-type? target)))
                     (alet (arms (cast-source-arms expr source))
                       (let (fn (if (!forall? target)
                                  (instantiate-quantified-type stx target (!forall-parameters target))
                                  target))
                         (not (callable-cast-mismatch stx (!fn-arms fn) arms #t))))))
      (raise-compile-error
       "Cannot prove the quantified Fn signature; supply a verified procedure or assert it with :-"
       stx 'unproven-quantified-fn))))

;; Only a quantified implementation has a conditional assumption about its
;; procedure argument. An ordinary Fn binding may have passed just procedure?.
(def (quantified-input? expr)
  (ast-case expr (%#ref)
    ((%#ref id)
     (and (not (mutable-binding? #'id))
          (alet* ((binding (compile-resolve-identifier #'id))
                  (properties (binding-properties binding)))
            (pgetq quantified-input: properties))))
    (_ #f)))

(def (operand-type-term expr)
  (alet (type (apply-basic-expression-type expr))
    (optimizer-type-expression type #t)))

(def (fn-call-arm stx arms args)
  (let-values (((pos keys)
                (if (ormap (lambda ((arm :- !fn-arm))
                             (or (pair? arm.keywords) arm.other-keys?)) arms)
                  (!kw-lambda-split-args stx args)
                  (values args []))))
    (make-!fn-arm (length pos) (map operand-type-term pos) #f
      (map (lambda (entry) [(car entry) #t (operand-type-term (cdr entry))]) keys)
      #f #f)))

;; Recover a result from a matching Fn arm only when the signature is verified
;; or supplied by the quantified context. A procedure? test alone cannot
;; establish what an arbitrary procedure returns.
(defmethod {return-type !fn}
  (lambda (self ctx stx args)
    (ast-case stx ()
      ((_ operator . _)
       (and (or self.verified? (quantified-input? #'operator))
            (let* ((arms self.arms)
                   (call (fn-call-arm stx arms args)))
              (alet* ((_ (not (callable-cast-mismatch stx [call] arms #t)))
                      (arm (find (cut accepts-positional-arity? <> (!fn-arm-minimum call)) arms))
                      (result (!fn-arm-result arm)))
                (if self.verified?
                  (optimizer-result-type stx result)
                  (and (!parameter? result) result))))))
      (_ #f))))

;; Infer a result variable from values supplied to this arm. A missing input,
;; opaque procedure argument, or incompatible signature leaves the result open.
;; The checked runtime call still executes in each case.
;; Only a result-only parameter is free for the caller to choose. A shared
;; parameter in two result positions must have the same instantiation.
(def (result-context-bindings pattern expected)
  (def bindings [])
  (def (collect term type)
    (cond
     ((!parameter? term)
      (cond ((assq term bindings) => (lambda (entry) (!invariant-argument=? (cdr entry) type)))
            (else (set! bindings (cons (cons term type) bindings)) #t)))
     (else
      (match term
        (['application family _ . fields]
         (alet (view (!application-view type family))
           (let (parts (!application-arguments view))
             (and (= (length fields) (length parts)) (andmap collect fields parts)))))
        (['values . fields]
         (and (!values? type)
              (= (length fields) (length (!values-components type)))
              (andmap collect fields (!values-components type))))
        (['nullable base] (and (!nullable? type) (collect base (!nullable-base type))))
        (else #t)))))
  (and expected (collect pattern expected) bindings))

(def (quantified-call-result stx (arm :- !fn-arm) args tail? result context operand-type
                             (domain? #f))
  (def evidence #f)
  (def accepted #f)
  (let/cc unknown
    (def (record! type)
      (unless type (unknown #f))
      (set! evidence (if evidence (greatest-common-type stx evidence type) type)))
    (def (term-contains? pred term)
      (or (pred term)
          (and (pair? term) (ormap (cut term-contains? pred <>) term))))
    (def (known-domain term)
      ;; During result inference a variable in the procedure argument's domain is still open.
      (and (not (term-contains? !parameter? term)) term))
    (def (mentions-result? term)
      (term-contains? (cut eq? <> result) term))
    (def (component-type component)
      (quantified-call-result stx arm args tail? component context operand-type))
    ;; An input to the returned procedure also has to be accepted by every
    ;; supplied procedure consuming it. Use the narrower domain, never a join.
    (def (accept! formal actual)
      (when (eq? formal result)
        (let (type (and actual (optimizer-resolve-type-expression stx actual)))
          (cond
           ((not type) (unknown #f))
           ((or (not accepted) (!type-subtype? type accepted)) (set! accepted type))
           ((not (!type-subtype? accepted type)) (unknown #f))))))
    (def (application-input! formal actual)
      (match formal
        (['nullable base]
         ;; An absent argument supplies no evidence for the payload type.
         (unless (and (!class? actual) (eq? (!type-id actual) 'false))
           (application-input! base (if (!nullable? actual) (!nullable-base actual) actual))))
        (['application family _ . fields]
         (let (view (!application-view actual family))
           (unless (and view (= (length fields) (length (!application-arguments view))))
             (unknown #f))
           (for-each application-input! fields (!application-arguments view))))
        (['values . fields]
         (unless (and (!values? actual) (= (length fields) (length (!values-components actual))))
           (unknown #f))
         (for-each application-input! fields (!values-components actual)))
        ((? (cut eq? <> result)) (record! actual))
        ((? mentions-result?) (unknown #f))
        (else (void))))
    (def (input! formal expr)
      (cond
       ((eq? formal result)
        (record! (and expr (operand-type expr))))
       ((soft-type-term? formal) (void))
       ((mentions-result? formal)
        (unless expr (unknown #f))
        (match formal
          (['refined base] (input! base expr))
          ([(? (cut memq <> '(application nullable))) . _]
           (application-input! formal (operand-type expr)))
          (['fn [minimum pos rest keywords others? output]]
           (when (or domain? (mentions-result? output))
             (let* ((actual (operand-type expr))
                    (arms (cast-source-arms expr
                            (and (or (not (!fn? actual)) (!fn-verified? actual)
                                     (quantified-input? expr)) actual)))
                    (keys (map (lambda (k) [(car k) (cadr k) (known-domain (caddr k))])
                            keywords))
                    (expected (make-!fn-arm minimum (map known-domain pos)
                                (and rest (or (known-domain rest) 't::t))
                                keys others? #f)))
               (unless (and (pair? arms)
                            (not (callable-cast-mismatch stx [expected] arms #f)))
                 (unknown #f))
               ;; The result of an application supplies the same evidence as
               ;; a direct argument, including components under Maybe or Values.
               (for-each
                (lambda ((candidate :- !fn-arm))
                  (when domain?
                    (let loop ((xs pos) (ys candidate.positional))
                      (when (pair? xs)
                        (accept! (car xs) (if (pair? ys) (car ys) candidate.rest))
                        (loop (cdr xs) (and (pair? ys) (cdr ys)))))
                    (for-each
                     (lambda (key)
                       (alet (entry (assq (car key) candidate.keywords))
                         (accept! (caddr key) (caddr entry))))
                     keywords)
                    (when rest (accept! rest candidate.rest)))
                  (when (mentions-result? output)
                    (let (provided candidate.result)
                      (when (or (not provided) (soft-type-term? provided)) (unknown #f))
                      (application-input! output (optimizer-result-type stx provided)))))
                (if (and (not rest) (= minimum (length pos)))
                  [(find (cut accepts-positional-arity? <> minimum) arms)]
                  arms)))))
          (else (unknown #f))))))
    (cond
     ((not result) #f)
     ((soft-type-term? result)
      (soft-call-result stx arm args tail?
        component-type))
     ((!parameter? result)
      (let-values (((pos keys)
                    (if (or (pair? arm.keywords) arm.other-keys?)
                      (!kw-lambda-split-args stx args)
                      (values args []))))
        (let loop ((types arm.positional) (values pos))
          (cond
           ((pair? types)
            (input! (car types) (and (pair? values) (car values)))
            (loop (cdr types) (if (pair? values) (cdr values) [])))
           (arm.rest
            (for-each (cut input! arm.rest <>) values)
            (when tail? (input! arm.rest #f)))))
        (for-each
         (lambda (key)
           (input! (caddr key) (alet (argument (assq (car key) keys)) (cdr argument))))
         arm.keywords)
        (when (and accepted evidence (not (!type-subtype? evidence accepted))) (unknown #f))
        (or evidence accepted
            (and (not (ormap mentions-result? arm.positional))
                 (not (mentions-result? arm.rest))
                 (not (ormap (lambda (key) (mentions-result? (caddr key))) arm.keywords))
                 (or (agetq result context) (optimizer-resolve-class stx 't::t))))))
     ;; Only a direct Fn return has an implementation proof from @return.
     ;; A component (e.g. the value in a table lookup's union with its
     ;; default) can have passed nothing more than procedure?.
     ((and (eq? result arm.result) (pair? result) (eq? (car result) 'fn))
      (def (resolve term input?)
        (cond
         ((!parameter? term)
          (let (type (quantified-call-result stx arm args tail? term context operand-type input?))
            (unless type (unknown #f))
            (optimizer-type-expression type #t)))
         (else (map-signature-type (cut resolve <> input?) term))))
      (def (resolve-arm entry)
        (map-fn-type-operands (cut resolve <> #t) entry (cut resolve <> #f)))
      (optimizer-resolve-type-expression stx (cons 'verified-fn (map resolve-arm (cdr result)))))
     ((and (pair? result) (eq? (car result) 'application))
      (with ([_ family runtime . components] result)
        (let (parts (map component-type components))
          (if (andmap identity parts)
            (application-type family (optimizer-resolve-type-expression stx runtime) parts)
            (optimizer-resolve-type-expression stx runtime)))))
     ((and (pair? result) (eq? (car result) 'values))
      (values-type
       (map (lambda (component)
              (or (component-type component)
                  (optimizer-resolve-class stx 't::t)))
         (cdr result))))
     ((and (pair? result) (eq? (car result) 'union))
      (union-type (map component-type (cdr result))))
     ((and (pair? result) (eq? (car result) 'nullable))
      (nullable-type (component-type (cadr result))))
     ((pair? result) #f)
     (else (optimizer-resolve-type-expression stx result)))))

(def (quantified-application-type stx (type :- !forall) args tail? (expected #f)
                                 (infer-operand apply-basic-expression-type))
  ;; Overlapping arms and compound results can ask for the same operand.
  ;; Share its type within this application, including an unknown result.
  (def (shared-operand-type)
    (let (types (make-hash-table-eq))
      (lambda (expr)
        (let (found (hash-ref types expr #!void))
          (if (eq? found #!void)
            (let (type (infer-operand expr))
              (hash-put! types expr type)
              type)
            found)))))
  (let* ((fn (instantiate-quantified-type stx type type.parameters))
         (candidates
          (filter-map
           (lambda ((arm :- !fn-arm))
             (let-values (((pos keys)
                           (if (or (pair? arm.keywords) arm.other-keys?)
                             (!kw-lambda-split-args stx args)
                             (values args []))))
               (if (ormap repeated-input? arm.positional)
                 (and (not tail?) (>= (length pos) arm.minimum)
                      (expand-variadic-arm arm (last type.parameters) (- (length pos) arm.minimum)))
                 (and (or tail? (>= (length pos) arm.minimum))
                      (or arm.rest (<= (length pos) (length arm.positional)))
                      (or tail? (andmap (lambda (key) (or (not (cadr key)) (assq (car key) keys)))
                                  arm.keywords))
                      (or arm.other-keys?
                          (andmap (lambda (key) (assq (car key) arm.keywords)) keys))
                      arm))))
           (!fn-arms fn))))
    (and (not (and tail? (variadic-quantified-type? type)))
         (pair? candidates)
         (let (operand-type (if (or (pair? (cdr candidates)) (pair? (!fn-arm-result (car candidates))))
                              (shared-operand-type)
                              infer-operand))
           (let loop ((arms candidates) (result #f))
             (if (null? arms) result
               (alet* ((arm (car arms))
                       (result-term (!fn-arm-result arm))
                       (context (if expected (result-context-bindings result-term expected) []))
                       (next (if (eq? result-term 'void::t) unspecified-result
                               (quantified-call-result stx arm args tail? result-term context operand-type))))
                 (loop (cdr arms) (if result (greatest-common-type stx result next) next)))))))))

;; Instantiate the selected arm from all the operands of a direct call.
(defmethod {return-type !forall}
  (lambda (self ctx stx args (infer-operand apply-basic-expression-type))
    (quantified-application-type stx self args #f #f infer-operand)))

;; The last operand of apply is a list of additional arguments. Use the fixed
;; prefix and tell inference that the remaining arity is open.
(defmethod {apply-return-type !forall}
  (lambda (self ctx stx args)
    (and (pair? args) (quantified-application-type stx self (drop-right args 1) #t))))

;; The quantified signature describes types. Resolve actual dispatch entries
;; through the immutable procedure binding, since another procedure can have the
;; same signature and different workers.
(defmethod {optimize-call !forall}
  (lambda (self ctx stx args)
    ;; The lifted worker has no quantifier of its own. Rewrite its operands
    ;; without comparing the caller's parameters to the worker's rigid ones.
    (def (direct entry args)
      (if (symbol-in-local-scope? entry)
        (xform-wrap-source
         ['%#call ['%#ref entry] (map (cut compile-e ctx <>) args) ...]
         stx)
        (xform-call% ctx stx)))
    (def (dispatch-call dispatch)
      (match dispatch
        ((!case-lambda _ _ clauses)
         (let (arm (find (cut !lambda-arity-match? <> args) clauses))
           (unless arm
             (raise-compile-error "Illegal case-lambda application; arity mismatch" stx))
           (direct (!lambda-dispatch arm) args)))
        ((!kw-lambda _ _ table entry)
         (match (optimizer-lookup-type entry)
           ((!kw-lambda-primary _ _ keys main)
            (let ((values pargs kwargs) (!kw-lambda-split-args stx args))
              (direct main (closed-keyword-arguments stx keys pargs kwargs))))
           (else (xform-call% ctx stx))))))
    (ast-case stx (%#ref)
      ((_ (%#ref id) . _)
       (cond
        ((and (not (mutable-binding? #'id))
              (hash-get (optimizer-case-dispatch) (identifier-symbol #'id)))
         => dispatch-call)
        (else (xform-call% ctx stx))))
      (_ (xform-call% ctx stx)))))

;; A named polymorphic procedure can implement one method at a particular
;; instantiation. Infer a substitution, then verify the resulting ordinary
;; arms with the same variance, keyword and arity checks as any other method.
(def (instantiate-method-implementation stx (source :- !forall) (call :- !fn-arm))
  (def bindings [])
  (def (operands term)
    (let (out [])
      (map-signature-type (lambda (t) (set! out (cons t out)) t) term)
      (reverse! out)))
  (def (infer! pattern type)
    (cond
     ((and type (memq pattern source.parameters) (not (assq pattern bindings)))
      (set! bindings (cons (cons pattern type) bindings)))
     ((and (pair? pattern) (pair? type) (eq? (car pattern) (car type)))
      (let loop ((xs (operands pattern)) (ys (operands type)))
        (when (and (pair? xs) (pair? ys))
          (infer! (car xs) (car ys))
          (loop (cdr xs) (cdr ys)))))))
  (let* ((open (instantiate-quantified-type stx source source.parameters))
         (candidate (find (lambda ((arm :- !fn-arm))
                            (and (<= arm.minimum call.minimum)
                                 (or arm.rest (<= call.minimum (length arm.positional)))))
                          (!fn-arms open))))
    (when candidate
      (infer! ['fn (cdr (struct->list candidate))] ['fn (cdr (struct->list call))]))
    (!fn-arms (instantiate-quantified-type stx source
                (map (cut agetq <> bindings 't::t) source.parameters)))))

(def (check-interface-implementation! stx expr method receiver proof)
  ;; Interface dispatch has already supplied every default and keyword and
  ;; replaced the wrapper with its raw receiver.
  (def (entry-predicates meta)
    (cond
     ((method-ref meta ':entry-contracts) => (lambda (get) (get meta entry-predicate-application)))
     ((method-ref meta ':entry-predicates) => (lambda (get) (get meta)))
     (else #f)))
  ;; The unchecked keyword dispatcher has the same public calling convention.
  ;; Its checked sibling owns the declaration, including the lifted predicates.
  (def source
    (ast-case expr (%#ref)
      ((%#ref id) (binding-implementation-type #'id))
      (_ #f)))
  (def (verified-inputs (arm :- !fn-arm))
    (def (base t) (match t (['refined type] type) (else t)))
    (make-!fn-arm arm.minimum (map base arm.positional) (and arm.rest (base arm.rest))
      (map (lambda (entry) (with ([key required? t] entry) [key required? (base t)]))
        arm.keywords)
      arm.other-keys? arm.result))
  (let* ((signature (runtime-binding-type (compile-resolve-identifier method)))
         (arm (car (call-method (or proof signature) ':implementation-signature
                     (cut optimizer-meta-type-expression stx <>))))
         (declared (apply make-!fn-arm arm))
         (positionals (cons (type-expression->datum receiver)
                            (cdr (!fn-arm-positional declared))))
         (keywords (map (lambda (entry) [(car entry) #t (caddr entry)])
                     (!fn-arm-keywords declared)))
         (call (make-!fn-arm (length positionals) positionals (!fn-arm-rest declared)
                 keywords (!fn-arm-other-keys? declared) (!fn-arm-result declared)))
         (actual (apply-basic-expression-type expr))
         ;; An Fn variable may have passed only the erased procedure? check.
         (arms (if (!forall? actual)
                 (instantiate-method-implementation stx actual call)
                 (or (and source (declared-implementation-arms stx source))
                     (cast-source-arms expr
                       (and (not (!fn? actual)) actual))))))
    (unless arms
      (raise-compile-error "Cannot verify interface implementation; supply a procedure with a known signature"
                           stx 'unknown-interface-implementation method))
    (alet (required (binding-result-predicate method))
      (unless (or (alet (klass (binding-predicate-class required))
                    (andmap
                     (lambda (arm)
                       (alet (result (!fn-arm-result arm))
                         (!type-subtype? (optimizer-result-type stx result) klass)))
                     arms))
                  (ast-case expr (%#ref)
                    ((%#ref id)
                     (alet (actual (binding-result-predicate #'id))
                       (and (identifier? required) (identifier? actual)
                            (compile-free-identifier=? required actual))))
                    (_ #f)))
        (raise-compile-error "Interface implementation must establish the declared result predicate"
                             stx 'incompatible-interface-result method required)))
    (alet (reason (callable-cast-mismatch stx [call] arms #t))
      (unless (and (null? (cdr arms)) source
                   (matching-entry-predicates? (entry-predicates signature) (entry-predicates source))
                   (not (callable-cast-mismatch stx [call] [(verified-inputs (car arms))] #t)))
        (raise-compile-error "Procedure does not satisfy the interface method declaration"
                             stx 'incompatible-interface-implementation method reason)))))

(def (check-callable-cast! stx expr (expected-arms :- List) (union #f))
  ;; Check each implementation before its signature is lost at a join.
  ;; With a single callable alternative, other values take the union test.
  (def (check expr)
    (ast-case expr (%#if %#begin-annotation @type.return)
      ((%#if test yes no)
       (begin (check #'yes) (check #'no)))
      ((%#begin-annotation (@type.return _) value) (check #'value))
      (_
       (let (type (apply-basic-expression-type expr))
         (cond
          ((cast-source-arms expr type)
           => (lambda (arms)
                (alet (reason (callable-cast-mismatch stx expected-arms arms #f))
                  (raise-compile-error "Incompatible procedure cast" expr 'incompatible-procedure-cast reason))))
          (union (check-expression-type! stx expr union))
          ((!type-disjoint? type (optimizer-resolve-class stx 'procedure::t))
           (raise-compile-error "Procedure cast requires a procedure" expr 'expected-procedure (!type-id type))))))))
  (check expr))

(def (fn-union? (type :? !type))
  (cond
   ((!nullable? type)
    (let (base (!nullable-base type))
      (or (!fn? base) (fn-union? base))))
   ((!union? type) (ormap !fn? (!union-members type)))
   (else #f)))

(def (single-fn-member type)
  (let (base (if (!nullable? type) (!nullable-base type) type))
    (cond
     ((!union? base)
      (match (filter !fn? (!union-members base))
        ([fn] fn)
        (else #f)))
     (else (and (!nullable? type) (!fn? base) base)))))

(def (check-fn-union-call! stx (type :- !type) (args :- List))
  (def (check-member (member :- !type))
    (unless (!fn? member)
      (raise-compile-error "Narrow the union to a procedure before calling it"
                           stx 'non-callable-union-member))
    (let* ((arms (!fn-arms member))
           (call (fn-call-arm stx arms args)))
      (alet (reason (callable-cast-mismatch stx [call] arms #t))
        (raise-compile-error "Arguments must satisfy every possible procedure in the union"
                             stx 'incompatible-fn-union-call reason))))
  (if (!nullable? type)
    (raise-compile-error "Narrow the nullable procedure before calling it"
                         stx 'non-callable-union-member)
    (for-each check-member (!union-members type))))

;; When procedure? cannot distinguish the alternatives, require evidence
;; about the implementation before accepting a procedure.
(def (check-fn-union-proof! stx expr target)
  (def (accepts? (type :- !type) (arms :- List))
    (cond
     ((!fn? type) (not (callable-cast-mismatch stx (!fn-arms type) arms #t)))
     ((!nullable? type) (accepts? (!nullable-base type) arms))
     ((!union? type) (ormap (cut accepts? <> arms) (!union-members type)))
     (else #f)))
  (let (procedure (optimizer-resolve-class stx 'procedure::t))
    (def (verified-type? (type :- !type))
      (cond
       ;; A checked single-Fn union only established the procedure tag.
       ;; It cannot serve as implementation evidence for a second cast.
       ((single-fn-member type) #f)
       ((!fn? type) (accepts? target (!fn-arms type)))
       ((!nullable? type) (verified-type? (!nullable-base type)))
       ((!union? type) (andmap verified-type? (!union-members type)))
       (else (or (!abort? type) (!type-disjoint? type procedure)))))
    (def (check expr)
      (ast-case expr (%#if %#begin-annotation @type.return @type)
        ((%#if test yes no)
         (begin (check #'yes) (check #'no)))
        ((%#begin-annotation (@type.return _) value) (check #'value))
        ((%#begin-annotation (@type declared) _)
         (verified-type? (basic-expression-type-annotation-typedecl expr #'(@type declared)))
         (void))
        (_
         (let (type (apply-basic-expression-type expr))
           (unless (or (and type (not (!fn? type)) (verified-type? type))
                       ;; A plain Fn annotation may only have checked procedure?.
                       ;; Use implementation arms, never such an erased binding.
                       (and (not (!fn? type))
                            (alet (arms (cast-source-arms expr type))
                              (accepts? target arms))))
             (raise-compile-error "Erased union member needs a statically verified procedure signature"
                                  expr 'unproven-fn-union))))))
    (check expr)))

;; Enter predicate assumptions while optimizing their body. The earlier verifier
;; has already consumed the evidence for procedure unions.
(def (optimize-call-annotation% self stx)
  (ast-case stx (@fn-union-proof @assume-predicates)
    ((_ ((key . args) . rest) _)
     (with-body-pragmas stx #'((key . args) . rest)
       (lambda () (xform-begin-annotation% self stx))))
    ((_ (@assume-predicates . _) _) (apply-path-type-annotation% self stx))
    ((_ (@fn-union-proof target) value)
     (compile-e self #'value))
    (_ (xform-begin-annotation% self stx))))

(def (verify-soft-return! stx body target premises)
  ;; First try the unconditional body type. Use entry evidence only for
  ;; observations made before another expression could mutate the input.
  (def (entry-expression expr)
    (ast-case expr (%#begin-annotation %#let-values %#call %#ref)
      ((%#let-values () inner) (entry-expression #'inner))
      ((%#begin-annotation _ inner) (entry-expression #'inner))
      ((%#call (%#ref _) arg ...) (and (andmap atomic-operand? #'(arg ...)) expr))
      (_ (and (atomic-operand? expr) expr))))
  (unless (!type-subtype? (apply-basic-expression-type body) target)
    (let ((entry (entry-expression body))
          (inputs
           (filter-map
            (lambda (premise)
              (ast-case premise ()
                ((id t)
                 (and (not (mutable-binding? #'id))
                      (cons (identifier-symbol #'id)
                            (basic-expression-type-annotation-typedecl stx #'(@type t)))))))
            premises)))
      (unless entry
        (raise-compile-error "Cannot prove the conditional result from the live input constraints" stx))
      (parameterize ((current-soft-inputs inputs)
                     (current-compile-path-type (append inputs (current-compile-path-type))))
        (check-return-type! stx entry target)))))

;; A newly allocated instance starts with #f in every slot. Track two sets
;; of obligations on normal exits: slots still missing on *every* path and
;; slots missing on *some* path. An opaque use of the receiver can discharge
;; any obligation, but proves none. A dead path has no state.
(defcompile-method #f (::initializer ::false)
  (aliases state klass setters sources fuel)
  (%#ref              initializer-ref%)
  (%#begin            initializer-begin%)
  (%#begin-annotation initializer-annotation%)
  (%#if               initializer-if%)
  (%#let-values       initializer-let%)
  (%#letrec-values    initializer-let%)
  (%#letrec*-values   initializer-let%)
  (%#lambda           initializer-escape%)
  (%#case-lambda      initializer-escape%)
  (%#set!             initializer-escape%)
  (%#call             initializer-call%)
  (%#call-unchecked   initializer-call%))

(def (initializer-slot-type stx contract)
  (and contract
       (optimizer-resolve-type-expression stx (optimizer-meta-type-expression stx contract))))

;; The generated constructor carries the class meta object. By this point all
;; method bindings in the module are known, including overrides declared later.
;; A parent can call a method that initializes the new slots, so only warn.
(def (check-inherited-initializer! stx meta)
  (alet* ((klass (optimizer-admit-type stx meta))
          (selector (!class-constructor klass))
          (_ (pair? (!class-slots klass)))
          (_ (not (!class-lookup-method klass selector)))
          (_ (lookup-constructor-method klass selector)))
    (def false-type (optimizer-resolve-class stx 'false::t))
    (def pending [])
    (for-each
     (lambda (field)
       (with ([slot _ contract] field)
         (when (and (memq slot (!class-slots klass))
                    (not (ormap (lambda (base)
                                  (memq slot (!class-fields (optimizer-resolve-class stx base))))
                                (!class-super klass))))
           (alet (target (initializer-slot-type stx contract))
             (when (!type-disjoint? false-type target)
               (set! pending (cons slot pending)))))))
     {:initializer-slots meta})
    (when (pair? pending)
      (compile-warning 'constructor "Cannot verify initialization of slots by inherited constructor"
                       stx (!type-id klass) pending))))

(def (check-initializer! stx receiver meta body sources)
  (def false-type (optimizer-resolve-class stx 'false::t))
  (def klass (optimizer-admit-type stx meta))
  (def missing [])
  (def pending [])
  (def setters [])
  (for-each
   (lambda (field)
     (with ([slot setter contract] field)
       (let (target (initializer-slot-type stx contract))
         (unless (and target (!type-subtype? false-type target))
           (set! pending (cons slot pending))
           (when (and target (!type-disjoint? false-type target))
             (set! missing (cons slot missing)))
           ;; Template setters can dispatch through the concrete instance.
           ;; Remember both entries by binding, even when neither is a raw store.
           (when setter
             (set! setters (cons (cons (identifier-symbol setter) slot) setters))
             (alet (entry (binding-unchecked-entry setter))
               (set! setters (cons (cons (identifier-symbol entry) slot) setters))))))))
   {:initializer-slots meta})
  (when (pair? pending)
    (force ::initializer-bind-methods!)
    (let (pass (::initializer aliases: [receiver] state: (cons missing pending)
                              klass: klass setters: setters sources: sources fuel: 16))
      (cond
       ((not (stx-e receiver)) (initializer-helper! pass body #f))
       ((mutable-binding? receiver) (initializer-unknown! pass))
       (else (compile-e pass body)))
      (alet (state (&::initializer-state pass))
        (cond
         ((pair? (car state))
          (raise-compile-error "Uninitialized constructor slots" stx (!type-id klass) (car state)))
         ((pair? (cdr state))
          (compile-warning 'constructor "Cannot verify initialization of slots"
                           stx (!type-id klass) (cdr state))))))))

(def (initializer-unknown! (self :- ::initializer))
  (when self.state (set! self.state (cons [] (cdr self.state))))
  #f)

(def (initializer-write! (self :- ::initializer) slot)
  (alet (state self.state)
    (set! self.state (cons (remq slot (car state)) (remq slot (cdr state)))))
  #f)

;; The value of the visitor is true only for a definite receiver alias.
(def (initializer-ref% (self :- ::initializer) stx)
  (ast-case stx ()
    ((_ id) (ormap (cut compile-free-identifier=? #'id <>) self.aliases))))

(def (initializer-escape% (self :- ::initializer) stx)
  (when (apply-find-var-refs stx ids: self.aliases)
    (initializer-unknown! self))
  #f)

(def (initializer-begin% (self :- ::initializer) stx)
  (let lp ((rest (stx-cdr stx)) (result #f))
    (if (and self.state (pair? rest) (pair? (cdr self.state)))
      (lp (cdr rest) (compile-e self (car rest)))
      result)))

(def (initializer-annotation% (self :- ::initializer) stx)
  (ast-case stx (@abort @template-argument %#let-values)
    ((_ (@template-argument _ _ setter . _)
        (%#let-values (((_) receiver) ((_) value)) _))
     (let ((owner? (compile-e self #'receiver))
           (type (optimizer-resolve-type (identifier-symbol #'setter))))
       (compile-e self #'value)
       (when owner?
         (if (!mutator? type)
           (initializer-write! self (!mutator-slot type))
           (initializer-unknown! self)))
       #f))
    ((_ (@abort) _) (begin (set! self.state #f) #f))
    ((_ _ body) (compile-e self #'body))))

(def (initializer-if% (self :- ::initializer) stx)
  (ast-case stx (%#quote)
    ((_ (%#quote val) yes no) (compile-e self (if (stx-e #'val) #'yes #'no)))
    ((_ test yes no)
     (begin
       (compile-e self #'test)
       (alet* ((in self.state))
         (let* ((a (compile-e self #'yes))
                (left self.state)
                (_ (set! self.state in))
                (b (compile-e self #'no))
                (right self.state))
           (cond
            ((not left) b)
            ((not right) (set! self.state left) a)
            (else
             (set! self.state
               (cons (filter (cut memq <> (car right)) (car left))
                     (filter (lambda (s) (or (memq s (cdr left)) (memq s (cdr right))))
                             (cdr in))))
             (if (eq? (not a) (not b)) a (initializer-unknown! self))))))))))

(def (initializer-let% (self :- ::initializer) stx)
  (ast-case stx ()
    ((_ ((hd rhs) ...) body)
     (let (outer self.aliases)
       (for-each
        (lambda (hd rhs)
          (when (compile-e self rhs)
            (ast-case hd ()
              ((id)
               (and (identifier? #'id) (not (mutable-binding? #'id)))
               (set! self.aliases (cons #'id self.aliases)))
              (_ (initializer-unknown! self)))))
        #'(hd ...) #'(rhs ...))
       (begin0 (compile-e self #'body)
         (set! self.aliases outer))))))

;; A helper can take the receiver explicitly or close over it. Bound the total
;; work across recursive calls, aliases and repeated invocations.
;; A named method starts with no call site and its first formal is self.
(def (initializer-helper! (self :- ::initializer) expr actuals)
  (ast-case expr (%#begin-annotation %#ref %#lambda)
    ((%#begin-annotation _ body) (initializer-helper! self #'body actuals))
    ((%#ref id)
     (let (rhs (and self.sources (fx> self.fuel 0)
                   (hash-get self.sources (identifier-symbol #'id))))
       (if rhs
         (begin
           (set! self.fuel (fx- self.fuel 1))
           (initializer-helper! self rhs actuals))
         (initializer-unknown! self))))
    ((%#lambda (arg ...) body)
     (if actuals (fx= (length actuals) (length #'(arg ...))) (pair? #'(arg ...)))
     (let* ((outer self.aliases)
            (ids (if actuals
                   (filter identity (map (lambda (id alias?) (and alias? id)) #'(arg ...) actuals))
                   [(car #'(arg ...))])))
       (if (ormap mutable-binding? ids)
         (initializer-unknown! self)
         (begin
           (set! self.aliases (append ids (if actuals outer [])))
           (begin0 (compile-e self #'body)
             (set! self.aliases outer))))))
    (_ (initializer-unknown! self))))

(def (initializer-bulk! (self :- ::initializer) proc args)
  (case proc
    ((struct-instance-init! __struct-instance-init!)
     (let lp ((slots (!class-fields self.klass)) (args args))
       (when (and (pair? slots) (pair? args))
         (initializer-write! self (car slots))
         (lp (cdr slots) (cdr args)))))
    (else
     (let lp ((args args))
       (ast-case args (%#quote)
         (() #f)
         (((%#quote key) _ . rest)
          (stx-keyword? #'key)
          (begin
            (initializer-write! self (keyword->symbol (stx-e #'key)))
            (lp #'rest)))
         (_ (initializer-unknown! self))))))
  #f)

;; The checked slot-set! entry binds the name and checks that it is a
;; symbol. Follow the normal result through immutable aliases to the literal.
(def (initializer-slot-name (self :- ::initializer) expr)
  (let loop ((expr expr) (fuel 16))
    (ast-case expr (%#quote)
      ((%#quote name) (symbol? (stx-e #'name)) (stx-e #'name))
      (_ (alet* ((_ self.sources)
                 (_ (fx> fuel 0))
                 (ref (proof-result-reference expr))
                 (rhs (hash-get self.sources ref)))
           (loop rhs (fx- fuel 1)))))))

(def (initializer-call% (self :- ::initializer) stx)
  (ast-case stx (%#ref)
    ((_ op arg ...)
     (let (aliases (map (cut compile-e self <>) #'(arg ...)))
       (cond
        ((not self.state) #f)
        ((!abort? (apply-basic-expression-type stx)) (set! self.state #f) #f)
        ((not (ormap identity aliases))
         ;; Local continuations (including match arms) may capture self.
         (ast-case #'op (%#ref %#lambda)
           ((%#ref id)
            (and self.sources (local-binding? (compile-resolve-identifier #'id))
                 (hash-get self.sources (identifier-symbol #'id)))
            (initializer-helper! self #'op aliases))
           ((%#lambda . _) (initializer-helper! self #'op aliases))
           (_ (begin (compile-e self #'op) #f))))
        (else
         (ast-case #'op (%#ref)
           ((%#ref id)
            (let (type (optimizer-resolve-type (identifier-symbol #'id)))
              (cond
               ((or (!predicate? type) (!accessor? type)) #f)
               ((and (car aliases) (!mutator? type))
                (initializer-write! self (!mutator-slot type)))
               ((and (car aliases) (agetq (identifier-symbol #'id) self.setters))
                => (cut initializer-write! self <>))
               ((and (car aliases) (memq (identifier-symbol #'id)
                                        '(struct-instance-init! class-instance-init!)))
                (initializer-bulk! self (identifier-symbol #'id) (cdr #'(arg ...))))
               ((runtime-identifier=? #'id '##apply)
                ;; Checked rest arguments are packed in a fresh list before
                ;; invoking the unchecked entry. Only use a visible list literal.
                (ast-case #'(arg ...) (%#ref %#call)
                  (((%#ref proc) _ (%#ref tail))
                   (and (cadr aliases) self.sources
                        (memq (identifier-symbol #'proc)
                              '(__struct-instance-init! __class-instance-init!)))
                   (ast-case (hash-get self.sources (identifier-symbol #'tail)) (%#call %#ref)
                     ((%#call (%#ref make) . args)
                      (runtime-identifier=? #'make 'list)
                      (initializer-bulk! self (identifier-symbol #'proc) #'args))
                     (_ (initializer-unknown! self))))
                  (_ (initializer-unknown! self))))
               ((and (car aliases) (pair? (cdr aliases))
                     (memq (identifier-symbol #'id)
                           '(slot-set! __slot-set! unchecked-slot-set!)))
                (cond
                 ((initializer-slot-name self (cadr #'(arg ...)))
                  => (cut initializer-write! self <>))
                 (else (initializer-unknown! self))))
               (else (initializer-helper! self #'op aliases)))))
           (_ (initializer-helper! self #'op aliases)))))))))

;; Interpret contracts at their annotation sites while the original expressions
;; are available. Erased procedure types and interface implementations need
;; static checks that a runtime tag test cannot perform.
(def (apply-check-return-type-begin-annotation% (self :- ::check-return-type) stx)
  (ast-case stx (@return @soft-return @type.return @checked-cast @quantified-cast @interface-implementation @fn-union-proof @assume-predicates @initializer)
    ((_ ((key . args) . rest) body)
     (with-body-pragmas stx #'((key . args) . rest)
       (lambda () (compile-e self #'body))))
    ((_ (@initializer receiver klass) body)
     (begin
       (check-initializer! stx #'receiver (stx-e #'klass) #'body self.sources)
       (compile-e self #'body)))
    ((_ (@assume-predicates . _) _) (apply-path-type-annotation% self stx))
    ((_ (@quantified-cast target) body)
     (let (target (basic-expression-type-annotation-typedecl stx #'(@quantified-cast target)))
       (if (or (!forall? target) (!fn? target))
         (check-erased-callable! stx #'body target)
         (check-return-type! stx #'body target))
       (compile-e self #'body)))
    ((_ (@interface-implementation method receiver . proof) body)
     (begin
       (check-interface-implementation! stx #'body #'method #'receiver
         (and (stx-pair? #'proof) (stx-e (stx-car #'proof))))
       (compile-e self #'body)))
    ((_ (@fn-union-proof target) body)
     (begin
       (check-fn-union-proof! stx #'body
         (optimizer-resolve-type-expression stx (type-expression->datum #'target)))
       (compile-e self #'body)))
    ((_ (@soft-return target premise ...) body)
     (begin
       (verify-soft-return! stx #'body (basic-expression-type-annotation-typedecl stx #'(@type target))
                            #'(premise ...))
       (compile-e self #'body)))
    ((_ (@return declared) body)
     (begin
       (check-return-type! stx #'body
         (optimizer-resolve-type-expression stx (type-expression->datum #'declared))
         self.projections)
       (compile-e self #'body)))
    ((_ (@checked-cast target) body)
     (let* ((target (basic-expression-type-annotation-typedecl stx #'(@checked-cast target)))
            (nullable? (!nullable? target))
            (base (if nullable? (!nullable-base target) target)))
       (unless (and nullable? (expression-type? #'body (optimizer-resolve-class stx 'false::t)))
         (cond
          ((single-fn-member target)
           => (lambda (fn) (check-callable-cast! stx #'body (!fn-arms fn) target)))
          ((callable-cast-arms base)
           => (lambda (arms) (check-callable-cast! stx #'body arms)))
          (else (check-expression-type! stx #'body base))))
       (compile-e self #'body)))
    ((_ (@type.return declared) body)
     (let ((type (optimizer-resolve-type-expression stx (type-expression->datum #'declared)))
           (expr-type (apply-basic-expression-type #'body)))
       (cond
        ((!nullable? type)
         ;; Check before adaptation, allowing false overlap and interface casts.
         (unless (and expr-type
                      (!type-subtype? (optimizer-resolve-class stx 'false::t) expr-type))
           (check-expression-type! stx #'body (!nullable-base type))))
        ((memq (!type-id type) '(t void)))
        ;; Preserve typed def/c's existing ordinary return assertions, except
        ;; that nullable evidence cannot prove an ordinary nonnullable result.
        ((and expr-type (!nullable? expr-type))
         (check-return-type! stx #'body type)))
       (compile-e self #'body)))
    ((_ ann body)
     (compile-e self #'body))))

;; Push the expected result through the lexical scopes around a tail call.
(defcompile-method (apply-contextual-result expected: expected projections: projections)
  (::contextual-result ::false) (expected (projections :? HashTable)) final:
  (%#begin            apply-last-begin%)
  (%#let-values       apply-body-last-let-values%)
  (%#letrec-values    apply-body-last-let-values%)
  (%#letrec*-values   apply-body-last-let-values%)
  (%#begin-annotation contextual-result-annotation%)
  (%#if               contextual-result-if%)
  (%#call             contextual-result-call%))

;; A projection established on one exit (for example a tuple returned
;; from a loop) must be checked on that path, before joining the exits.
(def (contextual-result-if% (self :- ::contextual-result) stx)
  (def (branch expr path)
    (or (not path)
        (parameterize ((current-compile-path-type path))
          (or (expression-type? expr self.expected) (compile-e self expr)))))
  (ast-case stx ()
    ((_ test yes no)
     (let-values (((then else) (split-expression-paths #'test)))
       (and (branch #'yes then) (branch #'no else))))))

;; Neither a receiver nor a predicate assumption changes the returned value.
;; Stop at other annotations that may impose their own contract.
(def (contextual-result-annotation% self stx)
  (ast-case stx (@receiver @assume-predicates @initializer)
    ((_ (@initializer . _) body) (compile-e self #'body))
    ((_ (@receiver _) body) (compile-e self #'body))
    ((_ (@assume-predicates . _) body) (compile-e self #'body))
    (_ #f)))

;; A fresh structural result can take the expected component types. For a stable
;; quantified procedure, use the expected result to constrain any remaining
;; result parameters.
(def (contextual-result-call% (self :- ::contextual-result) expr)
  (def type self.expected)
  ;; A fresh container has no prior owner to observe writes through a
  ;; wider result contract. Only its outer arguments can be widened.
  (def (fresh-result? id args)
    (and (!application? type)
         (alet (actual (or (element-result-type id (identifier-symbol id) args)
                           (fresh-operand-type id args soft-operand-type)))
           (and (!application? actual)
                (equal? (!application-constructor actual) (!application-constructor type))
                (= (length (!application-arguments actual)) (length (!application-arguments type)))
                (andmap !type-subtype? (!application-arguments actual) (!application-arguments type))))))
  (ast-case expr (%#ref)
    ((_ (%#ref id) . args)
     ;; check-return-type! already tried the common result of all local writes.
     ;; That result alone proves neither freshness nor that every replacement
     ;; supports the same instantiation from the expected type.
     (and (not (mutable-binding? #'id))
          (or (and self.projections
                   (alet (result (hash-get self.projections expr))
                     (!type-subtype? result type)))
              (fresh-result? #'id #'args)
              (alet (proc (optimizer-resolve-type (identifier-symbol #'id)))
                (and (!forall? proc)
                     (!type-subtype? (quantified-application-type expr proc #'args #f type) type))))))
    (_ #f)))

(def (check-return-type! stx expr type (projections #f))
  (cond
   ;; nothing declared as return type
   ((not type))

   ((eq? (!type-id type) 't))           ; happy!

   ((eq? (!type-id type) 'void))        ; uspecified!

   (else
    (let (expr-type (apply-basic-expression-type expr))
      (cond
       ((and expr-type (or (!abort? expr-type) (!type-subtype? expr-type type))))
       ;; A returned function can be a declared Fn or an inferred lambda.
       ;; Unlike a checked cast, a result declaration needs a complete proof.
       ((and (!fn? type)
             (or (not (!fn? expr-type)) (!fn-verified? expr-type))
             (alet (arms (cast-source-arms expr expr-type))
               (not (callable-cast-mismatch stx (!fn-arms type) arms #t)))))
       ((apply-contextual-result expr expected: type projections: projections))
       ((not expr-type)
        ;; no type information, we can't verify declaration
        (raise-compile-error "cannot verify procedure return type; no type information" stx type))
       ((eq? 't (!type-id expr-type))
        ;; unspecific type, we can't verity declaration
        (raise-compile-error "cannot verify procedure return type; unspecific type" stx type expr-type))
       (else
        ;; not happy; we can't verify type
        (raise-compile-error "procedure return type does not match signature" stx type expr-type)))))))

;; In a checked binding, the successful branch itself consumes the value.
;; Folding the guard then leaves even a primitive initializer in use.
(def (guarded-value test success)
  (ast-case test (%#call %#ref)
    ((%#call (%#ref pred) (%#ref id))
     (alet* ((proc (optimizer-resolve-type (identifier-symbol #'pred)))
             (_ (!primitive-predicate? proc))
             (_ (expression-type? #'(%#ref id) (optimizer-resolve-class test (!type-id proc)))))
       (def (uses-value? expr)
         (ast-case expr (%#ref)
           ((%#ref arg) (compile-free-identifier=? #'id #'arg))
           (_ #f)))
       (let (body (force success))
         (and (ast-case body (%#call %#call-unchecked)
                ((%#call _ . args) (ormap uses-value? #'args))
                ((%#call-unchecked _ . args) (ormap uses-value? #'args))
                (_ (uses-value? body)))
              body))))
    (_ #f)))

;; Simplify the test before forcing either branch. Rewrite only reachable
;; branches under their path facts and diagnose a contract failure if the
;; failure expression becomes unconditional.
(def (optimize-if% self stx)
  (check-contract-violation!
   stx
   (ast-case stx (%#call %#ref %#quote)
     ((_ (%#quote val) K E)
      (if (stx-e #'val)
	(compile-e self #'K)
	(compile-e self #'E)))
      ((_ (%#call (%#ref -not) expr) K E)
      (and (runtime-identifier=? #'-not 'not) (not (mutable-binding? #'-not)))
      (optimize-if%
       self
       (xform-wrap-source
	#'(%#if expr E K)
	stx)))
      ((_ test K E)
       (let-values (((true-path false-path) (split-expression-paths #'test)))
         (let ((test (compile-e self #'test))
               (K (delay (parameterize ((current-compile-path-type true-path))
                           (compile-e self #'K))))
               (E (delay (parameterize ((current-compile-path-type false-path))
                           (compile-e self #'E)))))
           (ast-case test (%#quote)
             ((%#quote val) (if (stx-e #'val) (force K) (force E)))
             ;; A compound test can have a known outcome and still have effects.
             (_ (not true-path) (xform-wrap-source ['%#begin test (force E)] stx))
             (_ (not false-path) (xform-wrap-source ['%#begin test (force K)] stx))
             (_ (guarded-value test K) (force K))
             (_ (xform-wrap-source ['%#if test (force K) (force E)] stx)))))))))

(def (check-contract-violation! stx expr)
  (ast-case expr (%#begin-annotation @contract-violation)
    ((%#begin-annotation (@contract-violation ctx expr value) _)
     (raise-compile-error "contract violation"
			  stx #'ctx #'expr #'value))
    (_ expr)))
