;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: contract and interface macros
;;;
prelude: :<root>
package: gerbil/core

;;; Reading this prelude
;;;
;;; Start at the public renames in gerbil/core.ss. For a definition, follow
;;; def/c in TypedDefinitions to the signature parser in Interface. The same
;;; parser serves ordinary procedures and interface methods. TypeReference
;;; resolves type syntax, TypeCast builds checks, and TypeInfo supplies the
;;; objects stored on bindings.
;;;
;;; For a use of that definition, start at %%app-dotted. Using handles dotted
;;; names and computes just enough type information to select a slot or method
;;; during expansion. The compiler can refine the result later, after it has
;;; seen the whole module.
;;;
;;; For a declaration that crosses a module boundary, follow :repr. For the
;;; information available to the optimizer, follow :type and the annotations
;;; around the generated code. The executable checks must also work when the
;;; caller has no access to the defining module's macros.
(import "module-sugar" (phi: +1 "module-sugar"))
(import "runtime"
        "sugar"
        (except-in "mop" @method)
        "match"
        "more-sugar"
        (phi: +1
              "runtime"
              "sugar"
              (except-in "mop" @method)
              "match"
              "more-sugar"
              "expander"
              "macro-object"
              "more-syntax-sugar")
        (phi: +2
              "runtime"
              "expander"))
(export  #t ; export the submodules themselves
         (except-out (import: TypeReference TypeCast Using ContractRules Interface TypedDefinitions Templates)
                     define-interface define-interface-extension)
         (phi: +1 (import: TypeInfo ClassMeta)))

;;; Expansion-time types and their clients
;;;
;;; A type name can have several uses. apply-type-expander interprets it in a
;;; type position. apply-macro-expander handles an expression such as (Writer
;;; obj). The same lexical binding can answer both requests.
;;;
;;; :type describes the type to the compiler, which builds its own shadow
;;; objects. :runtime-type gives the representation available to an ordinary
;;; runtime test. :repr emits syntax to reconstruct the expansion-time object in
;;; an importing module. :type-initializer lets the SSI writer compile that
;;; construction in a separate type section.
(module TypeInfo
  (import "expander"
          "mop"
          MOP-2 MOP-3)
  (export #t)

  ;; Keep the interface descriptor and the wrapper class distinct. The former
  ;; drives adaptation. An instance of the latter already contains the receiver
  ;; and its dispatch entries. The macro identifiers let a client inline the
  ;; call even when the procedure itself is defined in another module.
  (defclass (interface-info runtime-type-info)
    (namespace
     interface-mixin
     interface-methods
     interface-precedence-list
     interface-descriptor
     instance-constructor instance-try-constructor
     instance-predicate instance-satisfies-predicate
     implementation-methods
     unchecked-implementation-methods
     implementation-macros
     unchecked-implementation-macros
     prototype-call-macros
     extension-methods))

  ;; The template retains signatures in terms of its parameters. A concrete
  ;; instance has its own nominal identity and the substituted signatures.
  (defclass (template-interface-info interface-info) (method-signatures))
  (defclass (instantiated-interface-info interface-info) ())

  ;; Procedure bindings and explicit Fn types share the description of their
  ;; arms. They differ in what is known about the implementation. A procedure
  ;; tag test alone cannot establish its input and result contracts.
  (defclass procedure-type-info ())
  ;; A formal keeps its binder and contract syntax together. In particular a
  ;; predicate may mention earlier binders. Defaults belong to the executable
  ;; arm. Only their presence affects the callable type.
  (defstruct procedure-formal-info (name kind keyword contract))
  ;; A published predicate also has an executable entry in its provider.
  ;; The original contract remains available to macros and static analysis.
  (defstruct (predicate-formal-info procedure-formal-info) (helper))
  (def (procedure-formal-helper formal)
    (and (predicate-formal-info? formal) (predicate-formal-info-helper formal)))

  (defstruct procedure-arm-info (formals result))
  (defclass (lambda-type-info procedure-type-info) (arms))
  ;; Explicit Fn bindings check the erased procedure type on assignment.
  (defclass (fn-type-info lambda-type-info) ())

  ;; A parameter denotes one unknown type within its binder. A variadic
  ;; parameter denotes an ordered sequence of such types. The same sequence can
  ;; occur both in a repeated input and in the domain of a nested Fn.
  (defclass type-parameter-info ())
  (defclass (variadic-parameter-info type-parameter-info) (dots))
  (defclass (quantified-type-info procedure-type-info) (bindings signature))
  (defstruct scoped-signature (bindings signature))
  (def current-type-bindings (make-parameter []))

  ;; Allocate fresh parameter objects for this declaration and pair them with
  ;; their lexical identifiers. Only the final binder can carry an ellipsis.
  (def (type-parameter-bindings names)
    (let* ((dots (and (pair? names) (ellipsis? (last names)) (last names)))
           (ids (if dots (drop-right names 1) names)))
      (when (or (and dots (null? ids)) (ormap ellipsis? ids))
        (raise-syntax-error #f "Expected one trailing variadic type parameter" names))
      (let (pack (and dots (last ids)))
        (map (lambda (id)
               (cons id (if (eq? id pack) (make-variadic-parameter-info dots: dots)
                            (make-type-parameter-info))))
          ids))))

  (def (variadic-binding bindings)
    (find (lambda (p) (variadic-parameter-info? (cdr p))) bindings))

  (def (parameter-syntax bindings)
    (let (names (map car bindings))
      (cond
       ((variadic-binding bindings)
        => (lambda (p) (append names [(variadic-parameter-info-dots (cdr p))])))
       (else names))))

  (def (repeated-formal? f) (eq? (procedure-formal-info-kind f) 'repeat))

  (def (repeated-arm? arm)
    (ormap repeated-formal? (procedure-arm-info-formals arm)))

  ;; A repetition has one length, determined by the positional call arity.
  ;; Its variable can appear in the repeated type and in nested repetitions.
  (def (check-variadic-arm! stx arm pack)
    (def (contains? e)
      (if (stx-pair? e) (or (contains? (stx-car e)) (contains? (stx-cdr e)))
          (and (identifier? e) (bound-identifier=? (core-quote-syntax e) pack))))
    (def (check e)
      (syntax-case e ()
        ((item dots . tail)
         (ellipsis? #'dots)
         (begin
           (unless (contains? #'item)
             (raise-syntax-error #f "Repeated type must contain the variadic parameter" stx #'item))
           (check #'tail)))
        ((head . tail) (begin (check #'head) (check #'tail)))
        (_ (when (contains? e)
             (raise-syntax-error #f "Variadic type parameter requires an ellipsis" stx e)))))
    (for-each
     (lambda (formal)
       (let (contract (procedure-formal-info-contract formal))
         (case (procedure-formal-info-kind formal)
           ((repeat)
            (unless (contains? contract)
              (raise-syntax-error #f "Repeated type must contain the variadic parameter" stx contract)))
           ((required)
            (when (procedure-formal-info-keyword formal)
              (raise-syntax-error #f "Unexpected keyword in a variadic signature" stx))
            (check contract))
           (else (raise-syntax-error #f "Expected positional arguments in a variadic signature" stx)))))
     (procedure-arm-info-formals arm))
    (check (procedure-arm-info-result arm)))

  ;; Rebuild the binder when importing a quantified signature. Each import can
  ;; resolve references within the signature without sharing expander objects
  ;; with the producer.
  (def (restore-quantified-type names signature)
    (make-quantified-type-info bindings: (type-parameter-bindings (syntax->list names))
                               signature: signature))

  ;; Pass the compiler both the parameter identities and a signature that
  ;; remembers where those identities are bound.
  (defmethod {:type quantified-type-info}
    (lambda (self)
      (let (bindings (quantified-type-info-bindings self))
        ['forall (map cdr bindings)
         (make-scoped-signature bindings (quantified-type-info-signature self))])))

  ;; Project the signature under its original bindings. A nested quantifier may
  ;; reuse a parameter name from the surrounding scope.
  (defmethod {:cast-signature scoped-signature}
    (lambda (self project)
      (parameterize ((current-type-bindings
                      (append (scoped-signature-bindings self) (current-type-bindings))))
        (call-method (scoped-signature-signature self) ':cast-signature project))))

  ;; Serialize the binder names and the signature together. The importing
  ;; expander creates the fresh parameter objects.
  (defmethod {:repr quantified-type-info}
    (lambda (self (compact? #t))
      ['%#call ['%#ref (quote-syntax restore-quantified-type)]
       (signature-syntax-repr (parameter-syntax (quantified-type-info-bindings self)) #f)
       {:repr (quantified-type-info-signature self) compact?}]))

  ;; A method type also identifies the declaring interface and the particular
  ;; entry. A plain Fn of the same arity lacks that dispatch information.
  (defclass (interface-method-type-info lambda-type-info) (meta method checked? extension?))

  ;; A syntax binding can implement this method alongside its ordinary macro
  ;; method. Only the type expander invokes it in type position.
  (defclass type-macro (transformer))
  (defmethod {apply-type-expander type-macro}
    (lambda (self stx)
      ((type-macro-transformer self) stx)))

  ;; Type declarations denote themselves. A parameterized class or interface
  ;; can override this method to interpret its type arguments.
  (def (expand-type-value self stx)
    (when (stx-pair? stx)
      (raise-syntax-error #f "This type takes no arguments; use its name" stx))
    self)
  (defmethod {apply-type-expander runtime-type-info} expand-type-value)
  (defmethod {apply-type-expander procedure-type-info} expand-type-value)
  (defmethod {apply-type-expander type-parameter-info} expand-type-value)

  ;; The compiler treats a parameter as rigid when checking a generic body. At
  ;; runtime a parameter by itself supplies no test stronger than :t.
  (defmethod {:type type-parameter-info} (lambda (_) '(rigid)))
  (defmethod {:runtime-type type-parameter-info} (lambda (_) #':t))

  ;; Only a union with zero or multiple distinct members has a union object.
  ;; A singleton is the original member, including its ordinary cast behavior.
  (defclass union-type-info (members))
  (defmethod {apply-type-expander union-type-info} expand-type-value)

  (defclass values-type-info (components))
  (defmethod {apply-type-expander values-type-info} expand-type-value)

  ;; Match the value convention of the runtime. (Values T) is T itself. Zero and
  ;; multiple components retain their arity, even if a single binding receives
  ;; the entire bundle.
  (def (values-of components)
    (if (and (pair? components) (null? (cdr components)))
      (car components)
      (make-values-type-info components: components)))

  ;; Preserve component order when the compiler projects a destructured result.
  (defmethod {:type values-type-info}
    (lambda (self) (cons 'values (values-type-info-components self))))

  ;; Reconstruct through values-of so imports use the same unary reduction.
  (defmethod {:repr values-type-info}
    (lambda (self)
      ['%#call ['%#ref (quote-syntax values-of)]
       ['%#call ['%#ref (quote-syntax list)]
        (map (lambda (type) {:repr type})
          (values-type-info-components self)) ...]]))

  (defmethod {:type-initializer values-type-info}
    (lambda (self) {:repr self}))

  (defmethod {:runtime-type values-type-info} (lambda (_) #':values))

  ;; Operations are resolved against the receiver's constructor. Two types may
  ;; give the same procedure different component contracts.
  (defstruct type-operation (operator arity receiver value component))

  ;; A constructor describes a family before application. An application below
  ;; records the family ID, the erased runtime type and the resolved arguments
  ;; separately. A template additionally knows how to generate a named instance.
  (defstruct type-constructor-info (name arity runtime predicate reduction operations))
  (defstruct (template-info type-constructor-info) (builder backing parameters))
  (def (template-check-selector family index)
    (make-symbol family "::check-argument-" (number->string index)))

  (def (slot-set-selector slot) (make-symbol 'slot-set! "::" slot))
  ;; In a shared construction body the same name denotes a rigid result
  ;; type in contracts and the caller's concrete constructor in expressions.
  (defstruct construction-result (type constructor assertion))
  (defmethod {apply-type-expander construction-result}
    (lambda (self stx)
      (expand-type-value self stx)
      (construction-result-type self)))

  ;; In expression position, call the selected constructor and attach the result
  ;; type assumed by the shared generic body.
  (defmethod {apply-macro-expander construction-result}
    (lambda (self stx)
      (syntax-case stx ()
        ((_ . args)
         (with-syntax ((make (construction-result-constructor self))
                       (assert (construction-result-assertion self))
                       (type (construction-result-type self)))
           #'(assert (make . args) type))))))
  (defstruct (default-type-constructor-info type-constructor-info) (defaults))
  (defstruct type-application-info (id constructor runtime arguments))
  (def (applied-template? type)
    (and (type-application-info? type)
         (template-info? (type-application-info-constructor type))))
  ;; Apply F(F(T)) = F(T) for unary constructors declaring that law.
  (def (apply-type-constructor id constructor runtime args)
    (if (and (type-constructor-info-reduction constructor)
             (type-application-info? (car args))
             (eq? id (type-application-info-id (car args))))
      (car args)
      (make-type-application-info id constructor runtime args)))

  (defmethod {apply-type-expander type-application-info} expand-type-value)

  ;; Preserve the observer associated with a flattening constructor so the
  ;; compiler can apply the same reduction after substituting type arguments.
  (defmethod {:type type-application-info}
    (lambda (self)
      (let ((id (type-application-info-id self))
            (law (type-constructor-info-reduction (type-application-info-constructor self))))
        (cons* 'application (if law ['flatten law id] id)
               (type-application-info-runtime self) (type-application-info-arguments self)))))

  ;; Convert accessor and mutator declarations to rules on the existing
  ;; procedure bindings. For example, vector-set! takes its element from operand
  ;; 2 and its receiver from operand 0, regardless of the index.
  (defmethod {:type-operation-rules type-application-info}
    (lambda (self)
      (let (family (type-application-info-id self))
        (map
         (lambda (op)
           (let (value (type-operation-value op))
             [(type-operation-operator op) (if value 'call-argument 'call-result)
              (type-operation-arity op) 'component family
              (type-operation-receiver op) (type-operation-component op)
              (if value [value] []) ...]))
         (type-constructor-info-operations (type-application-info-constructor self))))))

  ;; Erasure follows the representation supplied by the constructor.
  (defmethod {:runtime-type type-application-info}
    (lambda (self) {:runtime-type (type-application-info-runtime self)}))

  ;; Refer to the constructor through its defining binding. Rebuilding the
  ;; application must also recover any declared operations on that family.
  (defmethod {:repr type-application-info}
    (lambda (self)
      (let (name (type-constructor-info-name (type-application-info-constructor self)))
        ['%#call ['%#ref (quote-syntax make-type-application-info)]
         ['%#quote (type-application-info-id self)]
         ['%#call ['%#ref (quote-syntax declaration-type-value)] ['%#quote-syntax name]]
         {:repr (type-application-info-runtime self)}
         ['%#call ['%#ref (quote-syntax list)]
          (map (lambda (type) {:repr type}) (type-application-info-arguments self)) ...]])))
  (defmethod {:type-initializer type-application-info} (lambda (self) {:repr self}))

  ;; Compare conditional receivers and the results of tail calls by type.
  (defmethod {:same-type? runtime-type-info}
    (lambda (self other) (same-type? self other)))
  (defmethod {:same-type? type-application-info}
    (lambda (self other) (same-type? self other)))

  ;; Compare types for normalization. Nominal identity comes from the type ID,
  ;; applications also compare arguments, and a union is independent of member
  ;; order. Compare identifiers inside Fn syntax by binding.
  (def (same-type? left right)
    (def (same-syntax? a b)
      (cond
       ((identifier? a) (and (identifier? b) (free-identifier=? a b)))
       ((stx-pair? a)
        (and (stx-pair? b)
             (same-syntax? (stx-car a) (stx-car b))
             (same-syntax? (stx-cdr a) (stx-cdr b))))
       (else (equal? (stx-e a) (stx-e b)))))
    (or (eq? left right)
        (and (type-application-info? left) (type-application-info? right)
             (eq? (type-application-info-id left) (type-application-info-id right))
             (andmap same-type? (type-application-info-arguments left)
                                (type-application-info-arguments right)))
        (and (runtime-type-info? left) (runtime-type-info? right)
             (eq? (!runtime-type-id left) (!runtime-type-id right)))
        (and (fn-type-info? left) (fn-type-info? right)
             (same-syntax? (signature-arms-syntax left #f) (signature-arms-syntax right #f)))
        (and (values-type-info? left) (values-type-info? right)
             (let ((a (values-type-info-components left))
                   (b (values-type-info-components right)))
               (and (fx= (length a) (length b))
                    (andmap same-type? a b))))
        (and (union-type-info? left) (union-type-info? right)
             (let ((a (union-type-info-members left))
                   (b (union-type-info-members right)))
               (and (fx= (length a) (length b))
                    (andmap (lambda (t) (member t b same-type?))
                      a))))))

  ;; Flatten nested alternatives and remove duplicates before choosing cast
  ;; behavior. For example, (U Writer Writer) is just Writer and can adapt a raw
  ;; object. A genuine union tests membership without adaptation.
  (def (union-of types)
    (let/cc return
      (def (add type members)
        (cond
         ((union-type-info? type) (foldl add members (union-type-info-members type)))
         ((and (class-type-info? type) (eq? (!class-type-id type) 't)) (return type))
         ((member type members same-type?) members)
         (else (cons type members))))
      (let (members (foldl add [] types))
        (if (and (pair? members) (null? (cdr members)))
          (car members)
          (make-union-type-info members: (reverse! members))))))

  ;; A union containing #f can be viewed as an optional payload. The remaining
  ;; members may themselves form a union.
  (def (nullable-base-type type)
    (and (union-type-info? type)
         (let (members (union-type-info-members type))
           (alet (false-type (find (lambda (member)
                                    (and (class-type-info? member)
                                         (eq? (!class-type-id member) 'false)))
                              members))
             (union-of (remq false-type members))))))

  ;; Use the compiler's compact nullable form when possible. The expander keeps
  ;; the same union representation for Maybe and U.
  (defmethod {:type union-type-info}
    (lambda (self)
      (cond
       ((nullable-base-type self) => (lambda (base) ['nullable base]))
       (else (cons 'union (union-type-info-members self))))))

  ;; Rebuild a union from the representations of its members so normalization
  ;; also applies when loading an interface.
  (defmethod {:repr union-type-info}
    (lambda (self)
      ['%#call ['%#ref (quote-syntax union-of)]
               ['%#call ['%#ref (quote-syntax list)]
                        (map (lambda (type) {:repr type})
                          (union-type-info-members self)) ...]]))

  (defmethod {:type-initializer union-type-info}
    (lambda (self) {:repr self}))

  ;; Existing casts and optimizer descriptors use the erased runtime type.
  ;; The declared binding retains the full object returned by resolve-type.
  (defmethod {:runtime-type runtime-type-info}
    (lambda (self) (!runtime-type-identifier self)))
  (defmethod {:runtime-type procedure-type-info}
    (lambda (self) #':procedure))

  ;; Reconstruct signature syntax at its definition site in the SSI. Quote
  ;; identifiers individually so a private predicate, or a sigil imported under
  ;; another name, retains its binding when the consumer reads the signature.
  (def (local-signature-syntax? e)
    (def anchor (core-quote-syntax 'signature #f (current-expander-context) []))
    (let recur ((e e))
      (cond
       ((identifier? e)
        (bound-identifier=? (core-quote-syntax e) (datum->syntax anchor (stx-e e))))
       ((stx-pair? e) (stx-andmap recur e))
       (else #t))))

  (def (local-signature-syntax datum)
    (datum->syntax (core-quote-syntax 'signature #f (current-expander-context) []) datum))

  (def (capture-signature-syntax e)
    (cond
     ((identifier? e) (core-quote-syntax e))
     ((stx-pair? e) (stx-map capture-signature-syntax e))
     (else e)))

  ;; Fn captures identifiers for metadata. If a binding publishes the type,
  ;; its helper must instead be built with the original open formal syntax.
  ;; The publisher is expansion-local and is never part of SSI.
  (defclass (source-fn-type-info fn-type-info) (publish))

  ;; Walk the type of a published binding looking for nested procedure contracts
  ;; that need a helper in the provider. Local types can keep the original
  ;; predicate syntax without lifting anything.
  (def (publish-binding-type type lift)
    (cond
     ((not lift) type)
     ((type-application-info? type)
      (make-type-application-info
       (type-application-info-id type) (type-application-info-constructor type)
       (type-application-info-runtime type)
       (map (cut publish-binding-type <> lift) (type-application-info-arguments type))))
     ((quantified-type-info? type)
      (let (bindings (quantified-type-info-bindings type))
        (parameterize ((current-type-bindings (append bindings (current-type-bindings))))
          (make-quantified-type-info bindings: bindings
            signature: (publish-binding-type (quantified-type-info-signature type) lift)))))
     ((values-type-info? type)
      (values-of (map (cut publish-binding-type <> lift) (values-type-info-components type))))
     ((source-fn-type-info? type) ((source-fn-type-info-publish type) lift))
     ((union-type-info? type)
      (union-of (map (cut publish-binding-type <> lift) (union-type-info-members type))))
     (else type)))

  ;; A helper receives the prefix through its candidate. It can therefore run
  ;; the predicate in a consumer without reconstructing the provider's scope.
  (def (declared-procedure-arm formals result predicate-sigil lift (capture? #f))
    (def (capture e) (if capture? (capture-signature-syntax e) e))
    (let loop ((rest formals) (prefix []) (out []))
      (if (null? rest)
        (make-procedure-arm-info (reverse! out) result)
        (let* ((formal (car rest))
               (name (procedure-formal-info-name formal))
               (contract (procedure-formal-info-contract formal))
               (helper
                (and lift (stx-pair? contract)
                     (free-identifier=? (stx-car contract) predicate-sigil)
                     (lift name (reverse prefix) (stx-list-ref contract 1))))
               (decl
                (cond
                 (helper
                  (make-predicate-formal-info (capture name) (procedure-formal-info-kind formal)
                                              (procedure-formal-info-keyword formal)
                                              (capture contract) helper))
                 (capture?
                  (make-procedure-formal-info (and name (capture name)) (procedure-formal-info-kind formal)
                                              (procedure-formal-info-keyword formal)
                                              (capture contract)))
                 (else formal))))
          (let (prior (and lift
                           (let (id (or name (genident 'arg)))
                             (cons (if (stx-null? contract) id (cons id contract))
                                   prefix))))
            (loop (cdr rest) prior (cons decl out)))))))

  (def (signature-syntax-repr stx (compact? #t))
    (let recur ((e stx))
      (cond
       ((identifier? e)
        (let* ((id (core-quote-syntax e))
               (ref ['%#quote-syntax id]))
          ;; A syntax binding is already named by its compiled identifier.
          ;; Replacing that name with the source spelling loses generated type
          ;; aliases. Preserve the spelling for formals matched by the signature.
          (if (and (interned-symbol? (stx-e id)) (pair? (core-identifier-key id))
                   (not (syntax-binding? (resolve-identifier id))))
            ['%#call ['%#ref (quote-syntax datum->syntax)] ref ['%#quote (stx-e id)]]
            ref)))
       ((stx-pair? e)
        (cond
         ((and compact? (local-signature-syntax? e))
          ;; Source-written signatures generally share one lexical context.
          ['%#call ['%#ref (quote-syntax local-signature-syntax)] ['%#quote (syntax->datum e)]])
         ((stx-list? e)
          ['%#call ['%#ref (quote-syntax list)] (stx-map recur e) ...])
         (else
          ['%#call ['%#ref (quote-syntax cons)] (recur (stx-car e)) (recur (stx-cdr e))])))
       (else ['%#quote (syntax->datum e)]))))

  ;; Store the shape as one datum where possible. SSI pays for a syntax
  ;; context once, rather than a constructor expression for every formal.
  (def (signature-arms-syntax sig (helpers? #t))
    (def (formal-e formal)
      (let (fields [(procedure-formal-info-name formal) (procedure-formal-info-kind formal)
                    (procedure-formal-info-keyword formal) (procedure-formal-info-contract formal)])
        (cond
         ((and helpers? (procedure-formal-helper formal)) => (lambda (id) (append fields [id])))
         (else fields))))
    (def (arm-e arm)
      [(map formal-e (procedure-arm-info-formals arm)) (procedure-arm-info-result arm)])
    (map arm-e (lambda-type-info-arms sig)))

  ;; Invert signature-arms-syntax. The optional helper identifier distinguishes
  ;; a predicate that can be invoked in the provider's scope.
  (def (restore-procedure-arms arms)
    (def (restore-formal formal)
      (syntax-case formal ()
        ((name kind key contract helper)
         (make-predicate-formal-info #'name (stx-e #'kind) (stx-e #'key) #'contract #'helper))
        ((name kind key contract)
         (make-procedure-formal-info (and (identifier? #'name) #'name) (stx-e #'kind)
                                     (stx-e #'key) #'contract))))
    (stx-map
     (lambda (arm)
       (syntax-case arm ()
         ((formals result)
          (make-procedure-arm-info (stx-map restore-formal #'formals)
                                   (and (stx-e #'result) #'result)))))
     arms))

  ;; Attach the declaration to the local procedure binding. Its SSI property
  ;; replays the registration with the original identifiers, independent of
  ;; how the client names the interface or imports the procedure.
  (defstruct interface-extension (interface method procedure receiver))

  (def (register-interface-extension! interface method procedure (receiver 0))
    ;; Reloading a module replaces its context. Distinct interactive
    ;; contexts, on the other hand, need not have distinct ids.
    (def (same-provider? a b)
      (or (eq? a b)
          (and (module-context? a) (module-context? b)
               (expander-context-id a)
               (eq? (expander-context-id a) (expander-context-id b)))))
    (let* ((info (declaration-type-value interface))
           (table (or (interface-info-extension-methods info)
                      (let (table (make-hash-table-eq))
                        (interface-info-extension-methods-set! info table)
                        table)))
           (provider (core-context-top))
           (entries (hash-ref table method []))
           (extension (make-interface-extension interface method procedure receiver)))
      (hash-put! table method
        (cons (cons provider extension)
              (filter (lambda (entry) (not (same-provider? provider (car entry)))) entries)))
      extension))

  (defmethod {:repr interface-extension}
    (lambda (self)
      ['%#call ['%#ref (quote-syntax register-interface-extension!)]
               ['%#quote-syntax (interface-extension-interface self)]
               ['%#quote (interface-extension-method self)]
               ['%#quote-syntax (interface-extension-procedure self)]
               ['%#quote (interface-extension-receiver self)]]))

  ;; Recover the kind of procedure as well as the shape of its calls. Interface
  ;; entries additionally need their owner, name and dispatch flags.
  (def (restore-signature arms local? kind (meta #f) (method #f) (checked? #f) (extension? #f))
    (let (arms (restore-procedure-arms (if local? (local-signature-syntax arms) arms)))
      (case kind
        ((Fn) (make-fn-type-info arms: arms))
        ((interface-method)
         (make-interface-method-type-info arms: arms meta: meta method: method
                                          checked?: checked? extension?: extension?))
        (else (make-lambda-type-info arms: arms)))))

  ;; Use a single quoted datum when every identifier has the declaring context.
  ;; Otherwise preserve the individual lexical references, including those
  ;; introduced by macros.
  (defmethod {:repr lambda-type-info}
    (lambda (sig (compact? #t))
      (let* ((arms (signature-arms-syntax sig))
             (local? (and compact? (local-signature-syntax? arms)))
             (kind (cond
                    ((interface-method-type-info? sig) 'interface-method)
                    ((fn-type-info? sig) 'Fn)
                    (else 'lambda))))
        ['%#call ['%#ref (quote-syntax restore-signature)]
                 (if local? ['%#quote (syntax->datum arms)] (signature-syntax-repr arms compact?))
                 ['%#quote local?] ['%#quote kind]
                 (if (eq? kind 'interface-method)
                   [{:repr (interface-method-type-info-meta sig)}
                    ['%#quote (interface-method-type-info-method sig)]
                    ['%#quote (interface-method-type-info-checked? sig)]
                    ['%#quote (interface-method-type-info-extension? sig)]]
                   []) ...])))

  ;; The SSI writer can move this constructor into the declaring module's
  ;; type section. Nominal types already have a canonical syntax binding.
  (defmethod {:type-initializer procedure-type-info}
    (lambda (self) {:repr self}))

  ;; A generated MOP operation refers to the expansion-time class or interface
  ;; it operates on. For Point-x, meta is the class-type-info for Point.
  ;; An ordinary procedure signature has no such relationship.
  (defclass (mop-procedure-type-info procedure-type-info) (meta))
  (defclass (predicate-type-info mop-procedure-type-info) ())
  (defclass (instance-predicate-type-info predicate-type-info) ())
  (defclass (interface-satisfiability-predicate-type-info mop-procedure-type-info) ())
  (defclass (accessor-type-info mop-procedure-type-info) (slot checked?))
  (defclass (mutator-type-info mop-procedure-type-info) (slot checked? contract?))

  ;; A successful class predicate establishes membership in its class.
  (defmethod {:type predicate-type-info}
    (lambda (self)
      ['predicate (mop-procedure-type-info-meta self)]))

  ;; A successful wrapper test also establishes the interface dispatch layout.
  (defmethod {:type instance-predicate-type-info}
    (lambda (self)
      ['instance-predicate (mop-procedure-type-info-meta self)]))

  ;; Satisfiability only establishes that adaptation is possible. The original
  ;; object can still be a raw implementation.
  (defmethod {:type interface-satisfiability-predicate-type-info}
    (lambda (self)
      ['interface-satisfiability-predicate (mop-procedure-type-info-meta self)]))

  ;; Retain the logical slot name until the compiler knows the receiver layout.
  (defmethod {:type accessor-type-info}
    (lambda (self)
      ['accessor (mop-procedure-type-info-meta self)
                 (accessor-type-info-slot self) (accessor-type-info-checked? self)]))

  ;; Checking the receiver and checking the incoming slot value are separate
  ;; obligations. An unchecked receiver does not discharge a value contract.
  (defmethod {:type mutator-type-info}
    (lambda (self)
      ['mutator (mop-procedure-type-info-meta self)
                (mutator-type-info-slot self) (mutator-type-info-checked? self)
                (mutator-type-info-contract? self)]))

  (def (make-slot-operation kind meta slot checked? contract?)
    (case kind
      ((predicate) (make-predicate-type-info meta: meta))
      ((instance-predicate) (make-instance-predicate-type-info meta: meta))
      ((interface-satisfiability-predicate)
       (make-interface-satisfiability-predicate-type-info meta: meta))
      ((accessor) (make-accessor-type-info meta: meta slot: slot checked?: checked?))
      ((mutator) (make-mutator-type-info meta: meta slot: slot checked?: checked?
                                         contract?: contract?))))

  ;; Serialize the owning type once together with the operation's kind and
  ;; flags. The loader reconstructs the corresponding operation object above.
  (defmethod {:repr mop-procedure-type-info}
    (lambda (self)
      (let* ((decl {:type self})
             (kind (car decl))
             (meta (cadr decl))
             (args (cddr decl)))
        ['%#call ['%#ref (quote-syntax make-slot-operation)]
                 ['%#quote kind] {:repr meta}
                 ['%#quote (and (pair? args) (car args))]
                 ['%#quote (and (pair? args) (cadr args))]
                 ['%#quote (and (eq? kind 'mutator) (caddr args))]])))

  ;; An open interface template supplies an abstract wrapper layout. A named
  ;; instance also supplies its own descriptor for adaptation and identifies the
  ;; template wrapper from which it inherits.
  (defmethod {:type interface-info}
    (lambda (self)
      (let ((id (!runtime-type-id self))
            (wrapper (!runtime-type-descriptor self))
            (methods (map car (interface-info-interface-methods self))))
        (if (template-interface-info? self)
          ['class id wrapper [(quote-syntax interface-instance::t)] methods #f #t #f #f #f]
          ['interface id wrapper (interface-info-interface-descriptor self)
                      (if (instantiated-interface-info? self)
                        (!runtime-type-descriptor (syntax-local-value (car (interface-info-interface-mixin self))))
                        (quote-syntax interface-instance::t))
                      methods]))))

  ;; A bare interface name denotes its descriptor. In operator position it
  ;; requests a cast and tells the compiler the type of the resulting wrapper.
  (defmethod {apply-macro-expander interface-info}
    (with-syntax ((cast (quote-syntax cast)))
      (lambda (self stx)
        (syntax-case stx ()
          ((_ obj)
           (with-syntax ((descriptor (interface-info-interface-descriptor self))
                         (klass      self))
             #'(begin-annotation (@type klass)
                 (cast descriptor obj))))
          (_ (identifier? stx)
             (with-syntax ((descriptor (interface-info-interface-descriptor self)))
               #'descriptor))))))

  (def (interface-identifier->precedence-list id)
    (cons id (interface-info-interface-precedence-list (syntax-local-value id))))

  ;; Linearize the interface mixins using lexical identity. Method lookup and
  ;; the generated wrapper must agree on inherited method order.
  (def (interface-mixin->precedence-list lst)
    (let ((values linearized _)
          (c4-linearize [] lst
                        get-precedence-list: interface-identifier->precedence-list
                        struct: false
                        eq: free-identifier=?
                        get-name: stx-e))
      linearized))

  ;; Keep the syntax of formals, results and any method-local type binders. Only
  ;; the selector and keyword labels become plain names.
  (def (make-interface-method-specs specs)
    (def (formal arg)
      (cond ((stx-pair? arg) (syntax->list arg))
            ((stx-keyword? arg) (stx-e arg))
            (else arg)))
    (stx-map (lambda (spec)
               (match (syntax->list spec)
                 ([name args result . binders]
                  [(stx-e name) (stx-map formal args) result binders ...])))
             specs))

  (def (interface-info-method-signature info method)
    (alet (sig (find (lambda (sig) (eq? method (car sig)))
                     (interface-info-interface-methods info)))
      (cdr sig)))

  ;; Method fields start at offset 2. Field 0 is the structure descriptor and
  ;; field 1 holds the wrapped object. Keep this order in sync with the wrapper
  ;; construction in Interface.
  (def (interface-info-method-offset info method)
    (let (methods (interface-info-interface-methods info))
     (let loop ((rest methods) (index 2))
       (match rest
         ([method-sig . rest]
          (if (eq? method (car method-sig))
            index
            (loop rest (fx+ index 1))))
         (else #f)))))

  (def (syntax-local-interface-info? stx (is? true))
    (and (identifier? stx)
         (alet (e (syntax-local-value stx false))
           (and (interface-info? e)
                (is? e))))))

;;; Type syntax and structural constructors
;;;
;;; resolve-type follows a type use to its expansion-time object. Type aliases
;;; can return more syntax, while a constructor resolves the supplied arguments
;;; and returns a type application. This is also the extension point for
;;; user-defined type macros.
(module TypeReference
  (import (phi: +1 TypeInfo (only-in "mop" @method)))
  (export (except-out #t pair-fields? box-field? vector-elements?) (phi: +1 #t))

  (begin-syntax
    (defclass type-reference (identifier))

    ;; Return the alias target as syntax so the next round of resolution uses
    ;; the target's lexical context.
    (defmethod {apply-type-expander type-reference}
      (lambda (self stx)
        (when (stx-pair? stx)
          (raise-syntax-error #f "This type alias takes no arguments; use its name" stx))
        (type-reference-identifier self)))

    (def (type-identifier? id)
      (and (identifier? id)
           (alet (value (syntax-local-value id false))
             (and (method-ref value 'apply-type-expander) #t))))

    ;; Both names and applications dispatch on the lexical syntax binding.
    ;; Follow emitted syntax to its type, preserving the original source for
    ;; errors. Embedded meta objects use the same expansion protocol.
    (def (resolve-type stx (type stx))
      (resolve-type-expression stx type #f))

    ;; Look for a bound type parameter before consulting ordinary syntax
    ;; bindings. Only a bare unresolved name can be deferred by a caller that
    ;; permits forward references. An application needs a constructor now.
    (def (resolve-type-expression stx type allow-forward?)
      (let loop ((type type) (aliases []))
        (let (head (if (stx-pair? type) (stx-car type) type))
          (cond
           ((and (identifier? type) (pair? (current-type-bindings))
                 (let (id (core-quote-syntax type))
                   (find (lambda (binding) (bound-identifier=? id (car binding)))
                     (current-type-bindings))))
            => cdr)
           ((identifier? head)
            (let (binding (syntax-local-e head false))
              (cond
               ((not binding)
                (if (and allow-forward? (identifier? type))
                  type
                  (raise-syntax-error #f "Expected a type name or type macro" stx head)))
               ((and (identifier? type)
                     (type-reference? (if (expander? binding) (expander-e binding) binding)))
                ;; A named alias always advances to its declared target. Track
                ;; binding identity so hygienically distinct names can coincide.
                (when (assq binding aliases)
                  (raise-syntax-error #f "Cyclic type alias" stx
                                      (reverse (cons head (map cdr aliases)))))
                (loop (core-apply-expander binding type 'apply-type-expander)
                      (cons (cons binding head) aliases)))
               (else
                (loop (core-apply-expander binding type 'apply-type-expander) [])))))
           ((object? (stx-e type))
            (stx-e (core-apply-expander (stx-e type) type 'apply-type-expander)))
           (else (raise-syntax-error #f "Expected a type or type macro application" stx type))))))

    ;; Resolve inherited slot contracts after the whole module has expanded.
    ;; A type alias may still be a forward reference at the defmethod site.
    ;; A procedural contract is opaque: never run its predicate in the compiler.
    ;; Its declared type, if any, still describes the slot.
    (defmethod {:initializer-slots class-type-info}
      (lambda (klass)
        (map (lambda (entry)
               (let ((slot (car entry)) (contract (cdr entry)))
                 [slot (agetq slot (!class-type-mutators klass))
                  (syntax-case contract (: ::- :~)
                    ((: type) (resolve-type #'type))
                    ((::- type) (resolve-type #'type))
                    ((:~ pred : type) (resolve-type #'type))
                    ((:~ pred ::- type) (resolve-type #'type))
                    (_ #f))]))
             (!class-type-slot-contracts klass))))

    (def (resolve-type->identifier stx type)
      (call-method (resolve-type stx type) ':runtime-type))

    ;; A bare constructor can supply declared defaults, as List does. Otherwise
    ;; require the exact arity and use the defining binding's ID as the family
    ;; identity, including through a renamed import.
    (defmethod {apply-type-expander type-constructor-info}
      (lambda (self stx)
        (syntax-case stx ()
          (name
           (and (identifier? #'name) (default-type-constructor-info? self))
           (with-syntax (((arg ...) (default-type-constructor-info-defaults self)))
             (resolve-type stx #'(name arg ...))))
          ((name arg ...)
           (= (stx-length #'(arg ...)) (type-constructor-info-arity self))
           (apply-type-constructor
            (binding-id (resolve-identifier #'name)) self
            (resolve-type stx (type-constructor-info-runtime self))
            (stx-map (cut resolve-type stx <>) #'(arg ...))))
          (_ (raise-syntax-error #f "Wrong number of type arguments" stx)))))

    ;; Consumers that lay out an object need a runtime descriptor. Resolve the
    ;; representation here, after the full type has been constructed.
    (def (resolve-type->type-descriptor stx type)
      (let* ((meta (resolve-type stx type))
             (base (if (runtime-type-info? meta) meta
                     (resolve-type stx (call-method meta ':runtime-type)))))
        (!runtime-type-descriptor base))))

  (defrules defsyntax-for-type ()
    ((_ (name stx) body ...)
     (defsyntax-for-type name (lambda (stx) body ...)))
    ((_ name transformer)
     (identifier? #'name)
     (defsyntax name (make-type-macro transformer: transformer))))

  ;; (:> Counters (make-hash-table ...)) selects the constructor associated with
  ;; Counters at the call site. The selector comes from the procedure binding,
  ;; so the procedure controls which instances are valid.
  (defsyntax (:> stx)
    (syntax-case stx ()
      ((_ instance (proc . args))
       (and (identifier? #'instance) (identifier? #'proc))
       (let* ((binding (resolve-identifier #'proc))
              (select (and (runtime-binding? binding) (pgetq instance-selector: (binding-properties binding)))))
         (unless select
           (raise-syntax-error #f "Procedure has no instance selection" stx #'proc))
         (with-syntax ((select select))
           #'(select instance call: . args))))
      (_ (raise-syntax-error #f "Expected (:> Instance (procedure arguments ...))" stx))))

  (defsyntax-for-type (U stx)
    (syntax-case stx ()
      ((_ member ...)
       (union-of (stx-map (cut resolve-type stx <>) #'(member ...))))
      (_ (raise-syntax-error #f "Expected (U Type ...)" stx))))

  (defsyntax-for-type (Values stx)
    (syntax-case stx ()
      ((_ component ...)
       (values-of (stx-map (cut resolve-type stx <>) #'(component ...))))
      (_ (raise-syntax-error #f "Expected (Values Type ...)" stx))))

  (defsyntax-for-type (Maybe stx)
    (syntax-case stx ()
      ((_ type) #'(U :false type))
      (_ (raise-syntax-error #f "Expected (Maybe Type)" stx))))

  ;; A type alias expands to its body. A structural declaration instead
  ;; describes a runtime representation, a membership test or both. Its
  ;; operation clauses describe existing procedures and leave their bindings
  ;; intact.
  (defsyntax (deftype stx)
    (def (constructor name params runtime pred operations (defaults #f) (law #f))
      (def formals (syntax->list params))
      (def (field-index field)
        (let (tail (and (identifier? field) (member field formals bound-identifier=?)))
          (unless tail (raise-syntax-error #f "Expected a type parameter" stx field))
          (- (length formals) (length tail))))

      ;; Encode the receiver, component and optional stored value as positions.
      ;; In (vector-set! Vector _ T), Vector marks the receiver and _ is an
      ;; operand unrelated to this component's type.
      (def (operation kind clause)
        (def (describe op operands result)
          (let* ((args (syntax->list operands))
                 (positions (iota (length args)))
                 (at (lambda (id) (and (identifier? id) (bound-identifier=? name id))))
                 (receivers (filter (lambda (i) (at (list-ref args i))) positions))
                 (fields (filter (lambda (i)
                                   (let (arg (list-ref args i))
                                     (not (or (at arg) (and (identifier? arg) (free-identifier=? arg '_))))))
                           positions)))
            (unless (and (identifier? op) (= (length receivers) 1)
                         (if result (null? fields) (= (length fields) 1)))
              (raise-syntax-error #f "Use the type name once for the receiver, _ for other operands, and a type parameter for the component" stx clause))
            (with-syntax ((op op) (arity (length args)) (receiver (car receivers))
                          (store (and (pair? fields) (car fields)))
                          (field (field-index (or result (list-ref args (car fields))))))
              #'(make-type-operation (quote-syntax op) arity receiver store field))))
        (case (stx-e kind)
          ((accessor:)
           (syntax-case clause (=>)
             ((op arg ... => type) (describe #'op #'(arg ...) #'type))
             (_ (raise-syntax-error #f "Expected accessor: (procedure operands ... => type-parameter)" stx clause))))
          ((mutator:)
           (syntax-case clause ()
             ((op arg ...) (describe #'op #'(arg ...) #f))
             (_ (raise-syntax-error #f "Expected mutator: (procedure operands ...)" stx clause))))
          (else (raise-syntax-error #f "Expected accessor: or mutator:" stx kind))))
      (def (operations->syntax clauses)
        (syntax-case clauses ()
          (() [])
          ((kind clause . rest)
           (cons (operation #'kind #'clause) (operations->syntax #'rest)))
          (_ (raise-syntax-error #f "Missing structural operation declaration" stx clauses))))
      (check-duplicate-identifiers params stx)
      (with-syntax (((operation ...) (operations->syntax operations))
                    (id name) (arity (length formals)) (base runtime) (reduction law)
                    (make (if defaults #'make-default-type-constructor-info #'make-type-constructor-info))
                    ((extra ...) (if defaults
                                   (with-syntax (((default ...) defaults)) [#'[(quote-syntax default) ...]])
                                   []))
                    (test
                     (and pred
                          (syntax-case pred ()
                            (id (identifier? #'id) #'(quote-syntax id))
                            ((test param ...) (identifier? #'test)
                             (with-syntax ((positions (stx-map field-index #'(param ...))))
                               #'(cons (quote-syntax test) 'positions)))
                            (_ (raise-syntax-error #f "Expected a membership predicate" stx pred))))))
        #'(defsyntax id
            (make (quote-syntax id) arity (quote-syntax base) test 'reduction [operation ...] extra ...))))
    (syntax-case stx ()
      ((_ (name param) runtime: base flatten: observer op ...)
       (identifier? #'observer)
       (constructor #'name #'(param) #'base #f #'(op ...) #f (binding-id (resolve-identifier #'observer))))
      ((_ (name param ...) runtime: base predicate: pred op ...)
       (constructor #'name #'(param ...) #'base #'pred #'(op ...)))
      ((_ (name param ...) runtime: base op ...)
       (constructor #'name #'(param ...) #'base #f #'(op ...)))
      ((_ (name param ...) predicate: pred default: (t ...) op ...)
       (= (stx-length #'(param ...)) (stx-length #'(t ...)))
       (constructor #'name #'(param ...) #':t #'pred #'(op ...) #'(t ...)))
      ((_ (name param ...) predicate: pred op ...)
       (constructor #'name #'(param ...) #':t #'pred #'(op ...)))
      ((_ (name param ...) body)
       (and (identifier? #'name) (identifier-list? #'(param ...)))
       (begin
         (check-duplicate-identifiers #'(param ...) stx)
         #'(defsyntax-for-type (name input)
             (syntax-case input ()
               ((_ param ...) #'body)
               (_ (raise-syntax-error #f "Wrong number of type arguments" input))))))
      ((_ name (head . args))
       (identifier? #'name)
       #'(defsyntax-for-type (name use)
           (if (identifier? use)
             #'(head . args)
             (raise-syntax-error #f "This type alias takes no arguments" use))))
      ((_ reference-id type-id)
       (and (identifier? #'reference-id) (identifier? #'type-id))
       #'(defsyntax reference-id
           (make-type-reference identifier: (quote-syntax type-id))))))

  ;; The runtime tag is already checked. A :t component needs no read.
  (defrules pair-fields? (true)
    ((_ true true p) #t)
    ((_ true b? p) (b? (cdr p)))
    ((_ a? true p) (a? (car p)))
    ((_ a? b? p) (and (a? (car p)) (b? (cdr p)))))
  (defrules box-field? (true)
    ((_ true b) #t)
    ((_ pred b) (pred (unbox b))))
  (defrules vector-elements? (true)
    ((_ true v) #t)
    ((_ pred v) (vector-of? pred v)))

  ;; Examples of the constructor protocol. Promise flattens nested applications,
  ;; Pair describes two independent components, and a bare List defaults its
  ;; element type to :t. AList expands entirely in terms of List and Pair.
  (deftype (Promise R) runtime: :promise flatten: force)
  (deftype (Box T) runtime: :box predicate: (box-field? T)
    accessor: (unbox Box => T)
    mutator: (set-box! Box T))
  (deftype (Pair A B) runtime: :pair predicate: (pair-fields? A B)
    accessor: (car Pair => A)
    accessor: (cdr Pair => B)
    mutator: (set-car! Pair A)
    mutator: (set-cdr! Pair B))
  (deftype (Vector T) runtime: :vector predicate: (vector-elements? T)
    accessor: (vector-ref Vector _ => T)
    mutator: (vector-set! Vector _ T))
  (deftype (List T) predicate: (list-of? T) default: (:t)
    accessor: (list-ref List _ => T)
    mutator: (set-car! List T)
    mutator: (list-set! List _ T))
  (deftype :list (List :t))
  (deftype (AList K V) (List (Pair K V)))
  (deftype (PList K V) predicate: (plist-of? K V)
    mutator: (set-car! PList K)))

;;; Callable contracts and casts
;;;
;;; An arm has three clients. The expander needs its argument shape to arrange
;;; the call, the verifier compares what implementations accept and return, and
;;; the generated entry enforces any runtime obligations. Keep predicate syntax
;;; even when a client asks only for the nominal type.
(module TypeCast
  (import TypeReference (phi: +1 TypeInfo (only-in "mop" @method)))
  (export #t (phi: +1 resolve-return-type->type-descriptor result-domain result-predicate unqualified-volatile-contract normalized-formal-contract erased-member? membership-predicate fixed-fn-domain single-fn-member))

  (begin-syntax
    ;; These domains admit a local check for every positional operand. Other
    ;; Fn shapes use the procedure's checked entry.
    (def (fixed-fn-domain fn)
      (and (fn-type-info? fn)
           (let* ((arm (car (lambda-type-info-arms fn)))
                  (formals (procedure-arm-info-formals arm))
                  (types (map (lambda (formal)
                                (and (eq? (procedure-formal-info-kind formal) 'required)
                                     (not (procedure-formal-info-keyword formal))
                                     (syntax-case (procedure-formal-info-contract formal) (:)
                                       ((: T) (identifier? #'T)
                                        (let (meta (resolve-type-expression #'T #'T #t))
                                          (and (class-type-info? meta) meta)))
                                       (_ #f))))
                           formals)))
             (and (andmap identity types) types))))

    ;; Parse the public Fn syntax into the same arm representation used for
    ;; procedure definitions. In (Fn (:string (optional: :fixnum)) :boolean)
    ;; the second operand can be omitted. Its default belongs to the
    ;; implementation.
    (def (expand-fn stx)
      ;; The result of a type macro is an object. The macro expander cannot
      ;; push its closing mark into syntax stored inside that object. Close
      ;; the saved identifiers while both use-site and introduction marks are live.
      (def (check-type! type)
        (unless (type-identifier? type)
          (resolve-type stx type)))
      ;; Preserve the predicate's syntax and formal names together. A predicate
      ;; may refer to a preceding argument or to a private definition.
      (def (formal kind key arg)
        (def (type-sigil? id)
          (and (identifier? id)
               (member id '(: :? :- ::-) free-identifier=?)))
        (syntax-case arg (:~)
          ((name :~ predicate . refinement)
           (identifier? #'name)
           (begin
             (syntax-case #'refinement ()
               (() (void))
               ((mode t) (type-sigil? #'mode) (check-type! #'t))
               (_ (raise-syntax-error #f "Expected a type after the Fn predicate" stx arg)))
             (make-procedure-formal-info #'name kind key (stx-cdr arg))))
          ((name mode t)
           (and (identifier? #'name) (identifier? #'mode)
                (or (type-sigil? #'mode) (free-identifier=? #'mode #':^)))
           (begin
             (check-type! #'t)
             (make-procedure-formal-info #'name kind key (stx-cdr arg))))
          (_
           (begin
             (check-type! arg)
             (make-procedure-formal-info #f kind key [#': arg])))))
      (def (parse-formals args)
        (let loop ((tail args) (optional? #f) (keys []) (result []))
          (def (next arg key tail)
            (when (and key (memq key keys))
              (raise-syntax-error #f "Duplicate Fn keyword" stx key))
            (when (and (not key) (pair? keys))
              (raise-syntax-error #f "Fn positional arguments must precede keywords" stx arg))
            (syntax-case arg ()
              ((optional: t)
               (loop tail (or optional? (not key)) (if key (cons key keys) keys)
                     (cons (formal 'optional key #'t) result)))
              (_
               (begin
                 (when (and optional? (not key))
                   (raise-syntax-error #f "Required Fn argument follows an optional" stx arg))
                 (loop tail optional? (if key (cons key keys) keys)
                       (cons (formal 'required key arg) result))))))
          (syntax-case tail ()
            (() (reverse! result))
            ((key arg . more) (stx-keyword? #'key)
             (next #'arg (stx-e #'key) #'more))
            ((arg dots . more)
             (ellipsis? #'dots)
             (begin
               (unless (and (variadic-binding (current-type-bindings))
                            (not optional?) (null? keys)
                            (not (find repeated-formal? result)))
                 (raise-syntax-error #f "Expected a single positional repetition with a variadic parameter" stx))
               (loop #'more #f [] (cons (formal 'repeat #f #'arg) result))))
            ((arg . more) (next #'arg #f #'more))
            (t (identifier? #'t)
               (reverse! (cons (formal 'rest #f #'t) result)))
            (_ (raise-syntax-error #f "Invalid Fn argument list" stx tail)))))
      (syntax-case stx (@method)
        ((head {param ...} args result)
         (begin
           (unless (and (stx-pair? #'(param ...)) (identifier-list? #'(param ...)))
             (raise-syntax-error #f "Expected type parameter names in braces" stx))
           (check-duplicate-identifiers #'(param ...) stx)
           (let (bindings (type-parameter-bindings (stx-map core-quote-syntax #'(param ...))))
             (parameterize ((current-type-bindings (append bindings (current-type-bindings))))
               (let (signature (expand-fn #'(head args result)))
                 (alet (pack (variadic-binding bindings))
                   (let (arm (car (lambda-type-info-arms signature)))
                     (unless (repeated-arm? arm)
                       (raise-syntax-error #f "Missing repeated argument for variadic type parameter" stx))
                     (check-variadic-arm! stx arm (car pack))))
                 (make-quantified-type-info bindings: bindings signature: signature))))))
        ((_ args result)
         (begin
           (alet (type (result-domain #'result)) (check-type! type))
           (let (formals (parse-formals #'args))
             (check-duplicate-identifiers (filter-map procedure-formal-info-name formals) stx)
             (let* ((result (capture-signature-syntax #'result))
                    (arms [(declared-procedure-arm formals result #':~ #f #t)]))
               (if (ormap (lambda (formal)
                            (let (contract (procedure-formal-info-contract formal))
                              (and (stx-pair? contract)
                                   (free-identifier=? (stx-car contract) #':~))))
                     formals)
                 (let ((marks (current-expander-marks))
                       (sigil #':~))
                   (make-source-fn-type-info
                    arms: arms
                    publish: (lambda (lift)
                               (parameterize ((current-expander-marks marks))
                                 (make-fn-type-info
                                  arms: [(declared-procedure-arm formals result sigil lift #t)])))))
                 (make-fn-type-info arms: arms))))))
        (_ (raise-syntax-error #f "Expected (Fn (argument ...) result)" stx))))

    ;; Volatility qualifies a binding. The declared arm retains the qualifier
    ;; in SSI, while ordinary contract construction checks the underlying type.
    (def (unqualified-volatile-contract contract)
      (syntax-case contract (: :~)
        ((: volatile: T . tail) #'(: T . tail))
        ((:~ pred : volatile: T . tail) #'(:~ pred : T . tail))
        (_ #f)))

    ;; Canonicalize the shorthand without resolving a possibly forward type.
    (def (normalized-formal-contract contract)
      (syntax-case contract (:? :~)
        ((:? T . tail) #'(: (Maybe T) . tail))
        ((:~ pred :? T . tail) #'(:~ pred : (Maybe T) . tail))
        (_ (or (unqualified-volatile-contract contract) contract))))

    ;; Keep the full declaration in the arm. Consumers of the nominal type
    ;; alone can leave a predicate-only result open for inference.
    (def (result-domain result)
      (syntax-case result (:~ : :- :^)
        ((:- type) #'type)
        ((:^ _) #f)
        ((:~ pred) #f)
        ((:~ pred : type) #'type)
        ((:~ pred :- type) #'type)
        ((:~ . _) (raise-syntax-error #f "Expected (:~ predicate [ : or :- Type ])" result))
        (_ (and (stx-e result) result))))

    (def (result-predicate result)
      (syntax-case result (:~)
        ((:~ pred . _) #'pred)
        (_ #f)))

    ;; Keep the predicate and its lexical binding for an interpreted result.
    ;; Explicit assertions and procedural postconditions already specify
    ;; exactly what to check. The compiler uses its own descriptor table.
    (def (resolve-return-type->type-descriptor stx result)
      (alet (type (result-domain result))
        (let (meta (resolve-type stx type))
          (cond
           ((not (runtime-type-info? meta)) meta)
           ((current-expander-compiling?) (!runtime-type-descriptor meta))
           (else
            (syntax-case result (:- :~)
              ((:- _) (!runtime-type-descriptor meta))
              ((:~ . _) (!runtime-type-descriptor meta))
              (_ meta)))))))

    ;; Project the callable domain when the compiler inspects a cast. The
    ;; binding retains the original predicate syntax; a predicate alone gives
    ;; no nominal evidence for narrowing an argument.
    (def (cast-signature sig project)
      (def (type-e t)
        (project (resolve-type t)))
      (def (contract-e contract)
        (syntax-case (normalized-formal-contract contract) (:~ := :^)
          ((:^ T) ['soft (type-e #'T)])
          ((:~ pred . refinement)
           ['refined (if (or (stx-null? #'refinement)
                             (free-identifier=? (stx-car #'refinement) #':=))
                       't::t
                       (contract-e #'refinement))])
          ((_ T . _) (type-e #'T))
          (_ 't::t)))
      (def (arm-e arm)
        (let loop ((args (procedure-arm-info-formals arm))
                   (minimum 0) (positional []) (rest #f) (keywords []) (other-keys? #f))
          (match args
            ([arg . tail]
             (let* ((kind (procedure-formal-info-kind arg))
                    (key (procedure-formal-info-keyword arg))
                    (required? (eq? kind 'required))
                    (type (contract-e (procedure-formal-info-contract arg))))
               (cond
                (key (loop tail minimum positional rest
                           (cons [key required? type] keywords) other-keys?))
                ((eq? kind 'keywords) (loop tail minimum positional rest keywords #t))
                ((eq? kind 'rest) (loop tail minimum positional type keywords other-keys?))
                ((eq? kind 'repeat) (loop tail minimum (cons ['repeat type] positional) rest keywords other-keys?))
                (else (loop tail (if required? (fx1+ minimum) minimum)
                            (cons type positional) rest keywords other-keys?)))))
            ([]
             [minimum (reverse! positional) rest (reverse! keywords) other-keys?
              (syntax-case (procedure-arm-info-result arm) (:^)
                ((:^ t) ['soft (type-e #'t)])
                (r (alet (t (result-domain #'r)) (type-e t))))]))))
      (map arm-e (lambda-type-info-arms sig)))

    ;; The verifier compares checked entries in declaration order. A checked
    ;; interface argument can replace the value seen by its predicate, so
    ;; leave that comparison to the ordinary signature check.
    (def (entry-predicates sig (describe #f))
      (def (application contract formals)
        (syntax-case contract (:~)
          ((:~ (op arg ...) . _)
           (and describe (andmap identifier? #'(op arg ...))
                (not (ormap (lambda (id)
                              (ormap (lambda (formal)
                                       (alet (name (procedure-formal-info-name formal))
                                         (bound-identifier=? name id)))
                                formals))
                       #'(op arg ...)))
                (describe (core-quote-syntax #'op) (map core-quote-syntax #'(arg ...)))))
          (_ #f)))
      (let (arms (lambda-type-info-arms sig))
        (and (null? (cdr arms))
             (let loop ((rest (procedure-arm-info-formals (car arms))) (prior []) (entries []))
               (if (null? rest) (reverse! entries)
                 (let* ((formal (car rest))
                        (contract (normalized-formal-contract (procedure-formal-info-contract formal)))
                        (helper (procedure-formal-helper formal)))
                   (and (syntax-case contract (:~ :)
                          ((:~ _ : T . _) (and helper (not (interface-info? (resolve-type #'T)))))
                          ((:~ . _) helper)
                          ((: T . _) (or (null? entries) (not (interface-info? (resolve-type #'T)))))
                          (_ #t))
                        (let (prefix (cons formal prior))
                          (loop (cdr rest) prefix
                            (cons (if describe
                                    [(procedure-formal-info-keyword formal) helper (application contract prefix)]
                                    [(procedure-formal-info-keyword formal) helper])
                              entries))))))))))

    ;; Expose the checks an implementation expects on entry. The compiler can
    ;; compare these against checks already performed by a caller.
    (defmethod {:entry-predicates lambda-type-info} entry-predicates)
    (defmethod {:entry-contracts lambda-type-info} entry-predicates)

    ;; Only implementation bindings certify a predicate. A value assigned to
    ;; an Fn binding may have passed just the erased procedure check.
    (defmethod {:result-predicate lambda-type-info}
      (lambda (sig)
        (let* ((arms (lambda-type-info-arms sig))
               (pred (result-predicate (procedure-arm-info-result (car arms)))))
          (and pred
               (not (and (identifier? pred)
                         (ormap (lambda (arm)
                                  (ormap (lambda (formal)
                                           (alet (name (procedure-formal-info-name formal))
                                             (bound-identifier=? name pred)))
                                    (procedure-arm-info-formals arm)))
                           arms)))
               (andmap (lambda (arm)
                         (let (other (result-predicate (procedure-arm-info-result arm)))
                           (and other
                                (or (eq? arm (car arms))
                                    (and (identifier? pred) (identifier? other)
                                         (free-identifier=? pred other))))))
                 arms)
               pred))))
    (defmethod {:result-predicate fn-type-info} (lambda (_) #f))

    ;; A fixed domain lets the expander check individual arguments at the use of
    ;; an Fn value. Richer shapes require the procedure's own dispatch.
    (defmethod {:fixed-domain fn-type-info} fixed-fn-domain)
    (defmethod {:cast-signature lambda-type-info} cast-signature)
    (defmethod {:implementation-signature lambda-type-info} cast-signature)

    ;; Retain the type binder while projecting the implementation for comparison
    ;; with a generic method signature.
    (defmethod {:implementation-signature quantified-type-info}
      (lambda (self project)
        (parameterize ((current-type-bindings
                        (append (quantified-type-info-bindings self) (current-type-bindings))))
          {:implementation-signature (quantified-type-info-signature self) project})))
    ;; A checked Fn binding can hold an opaque procedure after its runtime
    ;; check. Only a definition of an actual arm supplies implementation facts.
    (defmethod {:implementation-signature fn-type-info} (lambda (sig project) #f))

    ;; An assignment must enforce the same contract as the initial binding. A
    ;; nominal type can refer back to its name. For a synthetic type, embed the
    ;; resolved object so its parameters and lexical references survive.
    (defmethod {:check-assignment runtime-type-info}
      (lambda (self id expr)
        (with-syntax ((expr expr) (type (!runtime-type-identifier self)))
          #'(: expr type))))
    (def (check-synthetic-assignment self id expr)
      (with-syntax ((expr expr) (type self))
        #'(: expr type)))
    (defmethod {:check-assignment fn-type-info} check-synthetic-assignment)
    (defmethod {:check-assignment type-parameter-info} check-synthetic-assignment)
    (defmethod {:check-assignment quantified-type-info} check-synthetic-assignment)
    (defmethod {:check-assignment values-type-info} check-synthetic-assignment)
    (defmethod {:check-assignment type-application-info} check-synthetic-assignment)
    (defmethod {:check-assignment union-type-info} check-synthetic-assignment)

    ;; A generated operation carries an identity the compiler can inline.
    ;; Replacing it with an arbitrary procedure would invalidate that identity.
    (defmethod {:check-assignment mop-procedure-type-info}
      (lambda (self id expr)
        (raise-syntax-error #f "Cannot replace a declared MOP operation; bind a separate procedure" id))))

  (defsyntax-for-type Fn expand-fn)

  ;; A tuple contract checks its count before projecting any component. Reuse
  ;; exact membership for nested tuples and unions, including interface wrappers.
  (begin-syntax
    ;; A tag check can select one Fn only when no other member can be a
    ;; procedure. Use the same test for introducing and applying the union.
    (def (single-fn-member stx type)
      (def (procedure-alternative? t)
        (cond
         ((type-application-info? t)
          (procedure-alternative? (type-application-info-runtime t)))
         ((class-type-info? t)
          (or (eq? (!class-type-id t) 'procedure)
              (member (!runtime-type-identifier t)
                      (call-method (resolve-type stx #':procedure) 'precedence-list)
                      free-identifier=?)))
         (else (or (fn-type-info? t) (type-parameter-info? t) (quantified-type-info? t)))))
      (and (union-type-info? type)
           (let (members (union-type-info-members type))
             (alet (fn (find fn-type-info? members))
               (and (not (ormap procedure-alternative? (remq fn members))) fn)))))

    ;; Decide whether membership depends on information absent at runtime. A
    ;; container tag alone cannot establish an erased element contract.
    (def (erased-member? type)
      (cond
       ((type-application-info? type)
        (let* ((args (type-application-info-arguments type))
               (constructor (type-application-info-constructor type))
               (pred (type-constructor-info-predicate constructor))
               (indices (if (pair? pred) (cdr pred) [])))
          (or (template-info? constructor)
              (ormap (lambda (arg i)
                       (or (erased-member? arg)
                           (and (not (memv i indices))
                                (not (and (class-type-info? arg) (eq? (!class-type-id arg) 't))))))
                args (iota (length args))))))
       ((values-type-info? type) (ormap erased-member? (values-type-info-components type)))
       ((union-type-info? type) (ormap erased-member? (union-type-info-members type)))
       (else (or (fn-type-info? type) (quantified-type-info? type) (type-parameter-info? type)))))

    ;; Both evaluators use the ordinary checked cast for a component. An
    ;; interpreted procedure can use the same check on its result.
    ;; The compiler expands the check outside any macro application, in the
    ;; context of the module being checked. That module's prelude need not
    ;; bind lambda or :, so take both from gerbil/core.
    (def (value-contract type)
      (lambda ()
        (let (core (import-module ':gerbil/core))
          (with-syntax ((target type)
                        (lambda-id (core-quote-syntax 'lambda #f core []))
                        (cast-id (core-quote-syntax ': #f core [])))
            (core-expand #'(lambda-id (value) (cast-id value target)) #t)))))

    (defmethod {:return-contract runtime-type-info}
      (lambda (self)
        (and (not (memq (!runtime-type-id self) '(t void)))
             (value-contract self))))

    (defmethod {:component-contract type-application-info}
      (lambda (self index)
        (let (type (list-ref (type-application-info-arguments self) index))
          (and (not (erased-member? type))
               (cons type (value-contract type))))))

    ;; Build the test for an already evaluated candidate. A structural
    ;; constructor chooses which parameter predicates it needs and in what
    ;; order.
    (def (membership-predicate stx type)
      (cond
       ((type-application-info? type)
        (let* ((constructor (type-application-info-constructor type))
               (test (type-constructor-info-predicate constructor))
               (args (type-application-info-arguments type)))
          (def (field-predicate i) (membership-predicate stx (list-ref args i)))
          (with-syntax ((base (membership-predicate stx (type-application-info-runtime type)))
                        (((pred operand ...) ...)
                         (cond ((pair? test) [(cons (car test) (map field-predicate (cdr test)))])
                               (test [[test]])
                               (else []))))
            #'(lambda (val) (and (base val) (pred operand ... val) ...)))))
       ((interface-info? type) (interface-info-instance-predicate type))
       ((class-type-info? type) (!class-type-predicate type))
       ((fn-type-info? type) #'procedure?)
       ((union-type-info? type)
        (with-syntax (((pred ...) (map (cut membership-predicate stx <>) (union-type-info-members type))))
          #'(lambda (val) (or (pred val) ...))))
       ((values-type-info? type)
        (let (components (values-type-info-components type))
          (with-syntax ((count (length components))
                        ((pred ...) (map (cut membership-predicate stx <>) components))
                        ((index ...) (iota (length components))))
            #'(lambda (val)
                (and (fx= (values-count val) count)
                     (pred (values-ref val index)) ...)))))
       (else (raise-syntax-error #f "Type has no runtime membership predicate" stx type)))))

  ;; Give the proof pass a boundary around the complete structural check. Keep
  ;; one evaluation of the candidate and the original failure expression.
  (defsyntax (check-structural-type stx)
    (syntax-case stx ()
      ((_ expr type fail)
       (let (meta (stx-e #'type))
         (if (erased-member? meta)
           #'(checked-erased-type type expr)
           (with-syntax ((pred (membership-predicate stx meta)))
             #'(begin-annotation (@structural-check)
                 (begin-annotation (@type type)
                   (let (val expr)
                     (if (pred val) val (fail expr (pred val) val)))))))))))

  ;; Membership tests inspect the candidate once. In particular an interface
  ;; contributes its exact wrapper predicate, without consulting the raw object.
  (defsyntax (check-union stx)
    (syntax-case stx ()
      ;; A proven member satisfies the union without repeating its checks,
      ;; including a traversal of a structural member such as (List T).
      ((_ expr type fail)
       (not (erased-member? (stx-e #'type)))
       #'(check-structural-type expr type fail))
      ((_ expr type fail)
       (find (lambda (member)
               (or (type-parameter-info? member)
                   (and (or (values-type-info? member) (type-application-info? member))
                        (erased-member? member))))
         (union-type-info-members (stx-e #'type)))
       #'(checked-erased-type type expr))
      ((_ expr type fail)
       (let (members (union-type-info-members (stx-e #'type)))
         (def (literal? expr)
           (syntax-case expr (quote begin-annotation)
             ((quote datum) (not (procedure? (stx-e #'datum))))
             ((begin-annotation _ value) (literal? #'value))
             (_ (stx-datum? expr))))
         (let (fn (find fn-type-info? members))
           (with-syntax (((pred ...) (map (cut membership-predicate stx <>) members))
                         (value
                          (cond
                           ((or (not fn) (literal? #'expr)
                                (find (lambda (t)
                                        (and (class-type-info? t) (eq? (!class-type-id t) 'procedure)))
                                  members))
                            #'expr)
                           ((single-fn-member stx (stx-e #'type))
                            #'(begin-annotation (@checked-cast type) expr))
                           ((current-expander-compiling?)
                            #'(begin-annotation (@fn-union-proof type) expr))
                           (else
                            (raise-syntax-error #f
                              "Erased union member needs a statically verified procedure signature"
                              stx #'expr)))))
             #'(begin-annotation (@type type)
                 (let (val value)
                   (if (or (pred val) ...)
                     val
                     (fail expr (or (pred val) ...) val))))))))))

  ;; The predicate observes the actual returned value, including any adapter
  ;; selected by a checked nominal cast. Evaluate the producer exactly once.
  (defsyntax (return-contract stx)
    (syntax-case stx (:~ : :- :^)
      ((_ expr (:- type) . _) #'(:- expr type))
      ((_ expr (:^ type) . _) #'expr)
      ((_ expr (:~ pred : type) . _) #'(return-contract (: expr type) (:~ pred)))
      ((_ expr (:~ pred :- type) . _) #'(return-contract (:- expr type) (:~ pred)))
      ((_ expr (:~ pred) . _)
       #'(begin-annotation (@result-check)
           (:~ expr pred)))
      ((_ expr #f . _) #'expr)
      ((_ expr type . mode)
       (let (meta (resolve-type stx #'type))
         (with-syntax ((target meta))
           (cond
            ;; A quantified result is verified by @return. There is no
            ;; runtime predicate for a member supplied by the caller.
            ((and (union-type-info? meta)
                  (ormap type-parameter-info? (union-type-info-members meta)))
             #'expr)
            ((union-type-info? meta)
             #'(check-union (begin-annotation (@type.return target) expr)
                            target contract-violation!))
            ((type-application-info? meta)
             ;; With no field predicate the payload is erased. The compiler
             ;; verifies the producer against @return without observing it.
             (if (and (not (type-constructor-info-predicate (type-application-info-constructor meta)))
                      (erased-member? meta))
               #'expr
               #'(check-structural-type expr target contract-violation!)))
            ((stx-null? #'mode) #'expr)
            ((stx-e (stx-car #'mode)) #'(: expr target))
            (else #'(:- expr target))))))))

  ;; Dispatch can rely on postconditions enforced by registered methods.
  (defsyntax (dispatch-result stx)
    (syntax-case stx (:~ :-)
      ((_ expr (:- type)) #'(:- expr type))
      ((_ expr (:~ pred . rest))
       (with-syntax ((value (syntax-case #'rest ()
                              (() #'expr)
                              ((_ type) #'(:- expr type)))))
         (if (identifier? #'pred)
           #'(begin-annotation (@result-fact pred) value)
           #'value)))
      ((_ expr type) #'(:- expr type))))

  ;; A checked cast with no adequate runtime test needs compiler verification.
  ;; Reject it in contexts where neither the expander nor the compiler can
  ;; establish the contract.
  (defsyntax (checked-erased-type stx)
    (def (erased-application? type)
      (cond
       ((type-application-info? type)
        ;; Rechecking an exposed field may observe a different value. Opaque
        ;; applications have no field test; their declared type needs proof.
        (and (type-constructor-info-predicate (type-application-info-constructor type))
             (erased-member? type)))
       ((values-type-info? type) (ormap erased-application? (values-type-info-components type)))
       ((union-type-info? type) (ormap erased-application? (union-type-info-members type)))
       (else #f)))
    (syntax-case stx ()
      ((_ target expr)
       (cond
        ;; A previous check on a writable product cannot vouch for the
        ;; callable currently in a field. Its signature is erased at runtime.
        ((erased-application? (stx-e #'target))
         (raise-syntax-error #f "Cannot check erased structural arguments; supply a reifiable type or assert it with :-" stx))
        ((current-expander-compiling?)
         #'(begin-annotation (@type target)
             (begin-annotation (@quantified-cast target) expr)))
        (else (raise-syntax-error #f "This erased type requires compiler verification or an explicit :-" stx))))))

  ;; Choose a check from the resolved type. A nominal class uses its predicate,
  ;; an interface can adapt the object, and an Fn retains its signature for
  ;; verification even though the runtime test recognizes only procedures.
  ;; checked type cast
  (defsyntax (: stx)
    (syntax-case stx ()
      ((_ expr type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((or (values-type-info? meta) (type-application-info? meta))
           (with-syntax ((target meta))
             #'(check-structural-type expr target contract-violation!)))
          ((union-type-info? meta)
           (with-syntax ((target meta))
             #'(check-union expr target contract-violation!)))
          ((class-type-info? meta)
           (with-syntax ((klass meta)
                         (predicate (!class-type-predicate meta)))
             (if (memq (!class-type-id meta)
                       ;; everything is t, void we don't need to check.
                       '(t void))
               #'(begin-annotation (@type klass) expr)
               #'(begin-annotation (@type klass)
                 (let (val expr)
                   (if (predicate val)
                     val
                     (contract-violation! expr (predicate val) val)))))))
          ((interface-info? meta)
           (with-syntax ((klass meta)
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type klass)
                 (cast-it expr))))
          ((or (quantified-type-info? meta) (type-parameter-info? meta))
           (with-syntax ((target meta))
             #'(checked-erased-type target expr)))
          (else
           (with-syntax ((target meta) (base (call-method meta ':runtime-type)))
             #'(: (begin-annotation (@checked-cast target) expr) base))))))
      ((_ expr runtime: type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((or (values-type-info? meta) (type-application-info? meta))
           (with-syntax ((target meta))
             #'(check-structural-type expr target runtime-contract-violation!)))
          ((union-type-info? meta)
           (with-syntax ((target meta))
             #'(check-union expr target runtime-contract-violation!)))
          ((class-type-info? meta)
           (with-syntax ((klass meta)
                         (predicate (!class-type-predicate meta)))
             (if (memq (!class-type-id meta)
                       ;; everything is t, void we don't need to check.
                       '(t void))
               #'(begin-annotation (@type klass) expr)
               #'(begin-annotation (@type klass)
                   (let (val (begin-annotation (@type t::t) expr))
                     (if (predicate val)
                       val
                       (runtime-contract-violation! expr (predicate val) val)))))))
          ((interface-info? meta)
           (with-syntax ((klass meta)
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type klass)
                 (cast-it expr))))
          ((or (quantified-type-info? meta) (type-parameter-info? meta))
           (with-syntax ((target meta))
             #'(checked-erased-type target expr)))
          (else
           (with-syntax ((target meta) (base (call-method meta ':runtime-type)))
             #'(: (begin-annotation (@runtime-cast target) expr) runtime: base))))))))

  (defrule (:? expr type)
    (: expr (Maybe type)))

  ;; An unchecked cast is the programmer's assertion of the entire type.
  (defsyntax (:- stx)
    (syntax-case stx ()
      ((_ expr type)
       (with-syntax ((target (resolve-type stx #'type)))
         ;; A slot read can also carry @type for an erased Fn. Only an
         ;; explicit assertion vouches for its complete calling contract.
         (if (fn-type-info? (stx-e #'target))
           #'(begin-annotation (@assert-fn target) expr)
           #'(begin-annotation (@type target) expr))))))

  (defrules do-with-lock (:- :)
    ((_ lock :- type body rest ...)
     (:- (do-with-lock lock body rest ...)
         type))
    ((_ lock : type body rest ...)
     (: (do-with-lock lock body rest ...)
         type))
    ((_ lock body rest ...)
     (with-lock lock (lambda () body rest ...))))

    ;; predicate contract check
  (defrules :~ (:-)
    ((_ expr predicate)
     (let (val expr)
       (if (predicate val)
         val
         (contract-violation! expr predicate val))))
    ((_ expr predicate :- type)
     (:- (:~ expr predicate) type)))

  ;; uncasted interface, but checked interface method invocations
  (defrules ::- ())

  ;; A soft formal is evidence for a proven call. Its binding in the shared
  ;; implementation has the ordinary unchecked input domain.
  (defsyntax (:^ stx)
    (raise-syntax-error #f "Use :^ in a signature; use : or :- for an expression cast" stx))

  ;; default value
  (defrules := ())

  ;; nil checks
  (defrules check-nil! ()
    ((_ expr)
     (or expr (nil-dereference! expr))))

  (begin-syntax
    (def (contract-source-location ctx stx macro)
      (cond
       ((or (AST-locat ctx)
            (AST-locat stx)
            (AST-locat macro))
        => (lambda (locat)
             (call-with-output-string "" (cut ##display-locat locat #t <>))))
       (else (expander-context-id (core-context-top))))))

  ;; Retain the source of the failed check and its evaluated value. The compiler
  ;; can diagnose this failure when simplification makes it unconditional.
  (defsyntax (contract-violation! stx)
    (syntax-case stx ()
      ((macro ctx contract-expr value)
       (with-syntax ((src-ctx (contract-source-location #'ctx stx #'macro)))
         #'(begin-annotation (@contract-violation src-ctx contract-expr value)
             (abort!
              (__raise-contract-violation 'src-ctx 'contract-expr value)))))))

  (defsyntax (runtime-contract-violation! stx)
    (syntax-case stx ()
      ((macro ctx contract-expr value)
       (with-syntax ((src-ctx (contract-source-location #'ctx stx #'macro)))
         #'(abort!
            (__raise-contract-violation 'src-ctx 'contract-expr value))))))

  (defsyntax (nil-dereference! stx)
    (syntax-case stx ()
      ((macro expr)
       (with-syntax ((src-ctx (contract-source-location #'expr stx #'macro)))
         #'(abort!
            (raise-contract-violation-error
               "nil (#f) derefence"
               context: 'src-ctx contract: '(check-nil! expr) value: #f))))))

  (defrule (abort! expr)
    (begin-annotation (@abort)
      (begin
        expr
        ;; abort means the exception is not continuable
        ;; create a frame for the stack trace
        (void)))))

;;; Signatures for shallow inference
;;;
;;; These declarations let an inline lambda obtain its parameter types while the
;;; surrounding application is being expanded. The compiler's builtin rules live
;;; separately. Key the lookup by binding ID so a local procedure named map
;;; never inherits the builtin's signature.
(module BuiltinSignatures
  (import TypeCast TypeReference (phi: +1 TypeInfo))
  (export (phi: +1 builtin-signature))

  ;; Delay construction of each signature until its first use. Repeated lookups
  ;; share the resulting type object.
  (defsyntax (define-signatures stx)
    (syntax-case stx ()
      ((_ lookup (op type) ...)
       ;; Capture the entire signature in the prelude's scope, including
       ;; the binders. The first call may be in an unrelated macro body.
       (with-syntax (((decl ...) (stx-map (lambda (t) (call-method (resolve-type t) ':repr #f))
                                   #'(type ...))))
         #'(begin-syntax
             (def lookup
               (let ((op (delay decl)) ...)
                 (lambda (binding)
                   (case (binding-id binding)
                     ((op) op) ...
                     (else #f))))))))))

  ;; Shallow inference only. Keep the extern binding and its calling convention.
  ;; A is the required first sequence's element. T ranges over the others.
  (define-signatures builtin-signature
    (call-with-port           (Fn {R} (:port (Fn (:port) R)) R))
    (call-with-input-file     (Fn {R} (:t (Fn (:port) R)) R))
    (call-with-output-file    (Fn {R} (:t (Fn (:port) R)) R))
    (call-with-input-process  (Fn {R} (:t (Fn (:port) R)) R))
    (call-with-output-process (Fn {R} (:t (Fn (:port) R)) R))
    (call-with-input-string   (Fn {R} (:t (Fn (:string-port) R)) R))
    (call-with-input-u8vector (Fn {R} (:t (Fn (:u8vector-port) R)) R))
    (call-with-input-vector   (Fn {R} (:t (Fn (:vector-port) R)) R))
    (with-input-from-port     (Fn {R} (:port (Fn () R)) R))
    (with-output-to-port      (Fn {R} (:port (Fn () R)) R))
    (with-input-from-file     (Fn {R} (:t (Fn () R)) R))
    (with-output-to-file      (Fn {R} (:t (Fn () R)) R))
    (with-input-from-process  (Fn {R} (:t (Fn () R)) R))
    (with-output-to-process   (Fn {R} (:t (Fn () R)) R))
    (with-input-from-string   (Fn {R} (:t (Fn () R)) R))
    (with-input-from-u8vector (Fn {R} (:t (Fn () R)) R))
    (with-input-from-vector   (Fn {R} (:t (Fn () R)) R))

    (map               (Fn {R A T ...} ((Fn (A T ...) R) (List A) (List T) ...) (List R)))
    (for-each          (Fn {A T ...} ((Fn (A T ...) :t) (List A) (List T) ...) :void))
    (filter            (Fn {T} ((Fn (T) :t) (List T)) (List T)))
    (filter!           (Fn {T} ((Fn (T) :t) (List T)) (List T)))
    (remove            (Fn {T} ((Fn (T) :t) (List T)) (List T)))
    (remove!           (Fn {T} ((Fn (T) :t) (List T)) (List T)))
    (partition         (Fn {T} ((Fn (T) :t) (List T)) (Values (List T) (List T))))
    (partition!        (Fn {T} ((Fn (T) :t) (List T)) (Values (List T) (List T))))
    (list-sort         (Fn {T} ((Fn (T T) :t) (List T)) (List T)))
    (list-sort!        (Fn {T} ((Fn (T T) :t) (List T)) (List T)))
    (reverse           (Fn {T} ((List T)) (List T)))
    (reverse!          (Fn {T} ((List T)) (List T)))
    (any               (Fn {R A T ...} ((Fn (A T ...) R) (List A) (List T) ...) (Maybe R)))
    (every             (Fn {R A T ...} ((Fn (A T ...) R) (List A) (List T) ...) (U :boolean R)))
    (fold              (Fn {R I A T ...} ((Fn (A T ... (U I R)) R) I (List A) (List T) ...) (U I R)))
    (fold-right        (Fn {R I A T ...} ((Fn (A T ... (U I R)) R) I (List A) (List T) ...) (U I R)))
    (vector-map        (Fn {R A T ...} ((Fn (A T ...) R) (Vector A) (Vector T) ...) (Vector R)))
    (vector-for-each   (Fn {A T ...} ((Fn (A T ...) :t) (Vector A) (Vector T) ...) :void))
    (vector-any        (Fn {R A T ...} ((Fn (A T ...) R) (Vector A) (Vector T) ...) (Maybe R)))
    (vector-every      (Fn {R A T ...} ((Fn (A T ...) R) (Vector A) (Vector T) ...) (U :boolean R)))
    (vector-fold       (Fn {R I A T ...} ((Fn ((U I R) A T ...) R) I (Vector A) (Vector T) ...) (U I R)))
    (vector-fold-right (Fn {R I A T ...} ((Fn ((U I R) A T ...) R) I (Vector A) (Vector T) ...) (U I R)))))

;;; Typed bindings and dotted operations
;;;
;;; For a use such as p.owner.name, find the type of p, select the owner
;;; accessor and use its declared result to resolve name. The same walk can
;;; answer a type query without emitting a read. This matters when an enclosing
;;; let needs to type its binding before expanding its body.
(module Using
  (import TypeCast TypeReference BuiltinSignatures (phi: +1 TypeInfo (only-in "mop" @method)))
  (export #t (phi: +1 #t))

  ;; Scope the contract to the body. Several clauses nest in source order so a
  ;; dependent predicate can refer to an earlier checked binding.
  (defsyntax (using stx)
    (syntax-case stx (:~)
      ((_ (id template: family pred view) body ...)
       (identifier? #'id)
       #'(if (begin-annotation (@template-membership family) (pred id))
           (let ()
             ;; Later contracts can use dotted access on this argument.
             ;; Keep the operand's concrete type for call optimization.
             (%#bind-runtime-properties! (id) (inferred-type: 'view))
             body ...)
           (contract-violation! id (pred id) id)))
      ((_ (id sigil Type) body ...)
       (and (identifier? #'id) (identifier? #'sigil)
            (member #'sigil '(: :? :- ::-) free-identifier=?))
       (with-syntax* ((target (resolve-type stx (if (free-identifier=? #'sigil #':?)
                                                  #'(Maybe Type) #'Type)))
                      (unchecked? (free-identifier=? #'sigil #':-))
                      (value (if (member #'sigil '(:- ::-) free-identifier=?)
                               #'(begin-annotation (@type target) id)
                               #'(: id target))))
         #'(let-values (((id) value type: 'target unchecked-dots: unchecked?))
             body ...)))
      ((_ (id expr ~ contract) body ...)
       (and (identifier? #'id)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':~)
                (free-identifier=? #'~ #':?)))
       #'(let (id expr)
           (using (id ~ contract)
             body ...)))
      ((_ (id expr :~ contract ~ Type) body ...)
       (and (identifier? #'id)
            (or (identifier? #'Type) (stx-pair? #'Type))
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':?)))
       #'(let (id expr)
           (using (id :~ contract)
             (using (id ~ Type)
               body ...))))
      ((_ (id :~ pred) body ...)
       (identifier? #'id)
       #'(with-contract (id :~ pred) body ...))
      ((_ (id :~ pred ~ Type) body ...)
       (and (identifier? #'id)
            (or (identifier? #'Type) (stx-pair? #'Type))
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':?)))
       #'(using (id :~ pred)
           (using (id ~ Type)
             body ...)))
      ((_ ((hd . contract) . rest) body ...)
       (identifier? #'hd)
       #'(using (hd . contract) (using rest body ...)))
      ((_ () body ...)
       #'(let () body ...))))

  (defrules with-contract (:~)
    ((_ (id :~ predicate-expr) body ...)
     (identifier? #'id)
     (if (predicate-expr id)
       (let () body ...)
       (contract-violation! id predicate-expr id))))

  (begin-syntax
    (def (!class-slot-type klass slot)
      (cond
       ((!class-type-slot-types klass)
        => (lambda (slot-types)
             (agetq slot slot-types)))
       (else #f)))

    (def (!class-slot-default klass slot)
      (cond
       ((!class-type-slot-defaults klass)
        => (lambda (slot-defaults)
             (cond
              ((agetq slot slot-defaults) => syntax-local-introduce)
              (else #f))))
       (else #f)))

    (def (!class-slot-contract klass slot)
      (cond
       ((!class-type-slot-contracts klass)
        => (lambda (slot-contracts)
             (alet (contract (agetq slot slot-contracts))
               (syntax-local-introduce contract))))
       (else #f)))

    (def (!class-slot-checked-mutator-contract? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (syntax-case contract (:~ : :- ::- :?)
          ((~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr ~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           #t)
          ((:~ pred-expr)
           #t))))

    (def (dotted-identifier? id)
      (and (identifier? id)
           (let* ((str (symbol->string (stx-e id))) (ix (string-index str #\.)))
             (and ix (fx< (fx1+ ix) (string-length str))
                  (not (ormap string-empty? (cdr (string-split str #\.))))))))

    ;; Runtime evidence describes types, independently of method dispatch. The
    ;; parameters occupy the first indices. Compound input domains that change
    ;; under substitution share one additional entry per distinct domain.
    (def (template-domain-layout family domains)
      (let* ((parameters (template-info-parameters family))
             (rigids (map (lambda (_) (make-type-parameter-info)) parameters))
             (self (make-type-parameter-info))
             (bindings (cons (cons (template-info-backing family) self)
                             (map cons parameters rigids)))
             (indices (iota (length parameters)))
             (types rigids)
             (sources indices))
        (def (pattern type)
          (parameterize ((current-type-bindings (append bindings (current-type-bindings))))
            (resolve-type type)))
        (def (index type)
          (let (key (pattern type))
            (alet (tail (member key types same-type?)) (- (length types) (length tail)))))
        (for-each (lambda (type position)
                    (unless (or (same-type? (pattern type) (resolve-type type)) (index type))
                      (set! types (append types [(pattern type)]))
                      (set! sources (append sources [(cons 'domain position)]))))
                  domains (iota (length domains)))
        (values index sources)))

    (def (template-slot-domain family klass slot)
      (alet (type (!class-slot-type klass slot))
        (let ((values index _)
              (template-domain-layout family
                (filter-map (cut !class-slot-type klass <>) (!class-type-ordered-slots klass))))
          (index type))))

    ;; A write through an open template may depend on the concrete instance's
    ;; slot contract. Emit the receiver and domain information needed to decide
    ;; whether that check can be omitted.
    (def (template-slot-write stx view klass slot obj value member-type)
      (let* ((family (type-application-info-constructor view))
             (contract (!class-slot-contract klass slot))
             (raw (get-slot-mutator stx klass slot #f)))
        (let* ((type (and contract (syntax-case contract (:)
                                     ((: type) #'type)
                                     (_ #f))))
               (domain (and type (template-slot-domain family klass slot))))
          (cond
           ((not contract) [raw obj value])
           ;; A fixed type uses the ordinary inline contract. A procedural
           ;; predicate stays on the concrete mutator, even for a proven type.
           ((and type (not domain)) [raw obj [#': value type]])
           (else
            (with-syntax* ((object obj)
                           (value value)
                           (selector (slot-set-selector slot))
                           (store #'(let ((owner receiver) (candidate argument))
                                      (call-method owner 'selector candidate)))
                             (write (if domain
                                      (with-syntax ((family (type-application-info-id view))
                                                    (index domain)
                                                    (target (member-type (lambda () (resolve-type stx type))))
                                                    (raw (core-quote-syntax raw)))
                                        #'(begin-annotation (@template-argument family index raw target) store))
                                      #'store)))
                #'(let* ((receiver object) (argument value)) write)))))))

    ;; Select an accessor from class metadata. Preserve the receiver check when
    ;; the type is only a hint for choosing the operation.
    (def (get-slot-accessor stx klass-or-id slot (checked? #f))
      (let* ((klass (if (identifier? klass-or-id)
                      (resolve-type stx klass-or-id)
                      klass-or-id)))
        (cond
         ((agetq slot (if checked?
                       (!class-type-accessors klass)
                       (!class-type-unchecked-accessors klass))))
         ((agetq slot (or (!class-type-slot-offsets klass) []))
          => (lambda (offset)
               (with-syntax ((rtd (!runtime-type-descriptor klass))
                             (slot slot)
                             (offset offset)
                             (predicate (!class-type-predicate klass)))
                 ;; System classes have shadow descriptors, so check with their
                 ;; predicate rather than Gambit's structure type-id check.
                 (with-syntax ((object (if checked? #'(:~ $obj predicate) #'$obj)))
                   (syntax/loc stx
                     (lambda ($obj)
                       (##unchecked-structure-ref object offset rtd 'slot)))))))
         (else
          (raise-syntax-error #f "no accessor for slot" stx klass slot)))))

    ;; Select the writer for the same logical slot. The stored value can still
    ;; require a check even if the receiver's type is established.
    (def (get-slot-mutator stx klass-or-id slot checked?)
      (let* ((klass (if (identifier? klass-or-id)
                      (resolve-type stx klass-or-id)
                      klass-or-id))
             (mutators (if checked?
                         (!class-type-mutators klass)
                         (!class-type-unchecked-mutators klass))))
        (cond
         ((agetq slot mutators))
         ((agetq slot (or (!class-type-slot-offsets klass) []))
          => (lambda (offset)
               (with-syntax ((rtd (!runtime-type-descriptor klass))
                             (slot slot)
                             (offset offset)
                             (predicate (!class-type-predicate klass)))
                 (with-syntax ((object (if checked? #'(:~ $obj predicate) #'$obj)))
                   (syntax/loc stx
                     (lambda ($obj $val)
                       (##unchecked-structure-set! object $val offset rtd 'slot)))))))
         (else
          (raise-syntax-error #f "no mutator for slot" stx klass slot))))))

  (begin-syntax
    ;; An inferred type selects a checked operation. It is never an assignment
    ;; contract or authority for an unchecked read through a mutable binding.
    (def (binding-property binding key)
      (and (runtime-binding? binding) (pgetq key (or (binding-properties binding) []))))

    (def (binding-dot-type binding)
      (and (runtime-binding? binding)
           (or (runtime-binding-type binding)
               ;; Only a declared contract is enforced on subsequent writes.
               (alet (type (binding-property binding inferred-type:))
                 (and (not (runtime-binding-mutable? binding)) type)))))

    ;; Prefer a binding's own signature. Only extern bindings can fall back to
    ;; the signatures published by BuiltinSignatures.
    (def (call-signature binding type)
      (or type (and (extern-binding? binding) (builtin-signature binding))))

    ;; Consult projections only when shallow inference needs an expression type.
    (def (projection-result-type op args)
      (and (stx-list? args)
           (let ((arity (stx-length args)))
             (let loop ((rest args) (position 0))
               (and (stx-pair? rest)
                    (or (alet* ((type (shallow-type (stx-car rest)))
                                (_ (type-application-info? type))
                                (operations (type-constructor-info-operations (type-application-info-constructor type)))
                                (decl (find (lambda (decl)
                                              (and (= position (type-operation-receiver decl))
                                                   (not (type-operation-value decl))
                                                   (= arity (type-operation-arity decl))
                                                   (free-identifier=? op (type-operation-operator decl))))
                                        operations))
                                (component (list-ref (type-application-info-arguments type) (type-operation-component decl))))
                          (and (not (erased-member? component)) component))
                        (loop (stx-cdr rest) (fx1+ position))))))))

    (def (slot-result-type stx klass slot)
      (alet (decl (!class-slot-type klass slot))
        (resolve-type stx decl)))

    ;; A named accessor can implement an interface method directly. Its slot
    ;; declaration supplies the result type, including nullability.
    (defmethod {:implementation-signature accessor-type-info}
      (lambda (accessor project)
        (let* ((klass (mop-procedure-type-info-meta accessor))
               (slot (accessor-type-info-slot accessor))
               (result (slot-result-type slot klass slot)))
          [[1 [(project klass)] #f [] #f (and result (project result))]])))

    ;; Pair each formal with its supplied operands. An omitted optional has an
    ;; empty group. Keyword escapes have their usual keyword-dispatch meaning.
    (def (arm-call-operands arm args)
      (align-call-operands arm (syntax->list args) stx-e))

    (def (align-call-operands arm args token-of)
      (def formals (procedure-arm-info-formals arm))
      (def (align remaining pos keys groups)
        (match remaining
          ([formal . tail]
           (let ((kind (procedure-formal-info-kind formal))
                 (key (procedure-formal-info-keyword formal)))
             (cond
              (key
               (let (entry (assq key keys))
                 (and (or entry (eq? kind 'optional))
                      (align tail pos (remq entry keys)
                             (cons (if entry [(cdr entry)] []) groups)))))
              ((eq? kind 'keywords)
               (align tail pos [] (cons [] groups)))
              ((eq? kind 'rest)
               (align tail [] keys (cons pos groups)))
              ((eq? kind 'repeat)
               (let (n (- (length pos) (length tail)))
                 (and (>= n 0) (align tail (drop pos n) keys (cons (take pos n) groups)))))
              ((pair? pos)
               (align tail (cdr pos) keys (cons [(car pos)] groups)))
              ((eq? kind 'optional)
               (align tail [] keys (cons [] groups)))
              (else #f))))
          ([] (and (null? pos) (null? keys) (reverse! groups)))))
      (if (ormap (lambda (formal)
                   (or (procedure-formal-info-keyword formal)
                       (eq? (procedure-formal-info-kind formal) 'keywords)))
            formals)
        (let scan ((args args) (pos []) (keys []))
          (match args
            ([head . rest]
             (let (token (token-of head))
               (cond
                ((keyword? token)
                 (and (pair? rest) (not (assq token keys))
                      (scan (cdr rest) pos (cons (cons token (car rest)) keys))))
                ((eq? token #!key)
                 (and (pair? rest) (scan (cdr rest) (cons (car rest) pos) keys)))
                ((eq? token #!rest)
                 (align formals (foldl cons rest pos) keys []))
                (else (scan rest (cons head pos) keys)))))
            ([] (align formals (reverse! pos) keys []))))
        (align formals args [] [])))

    (def (arm-accepts-call? arm args)
      (and (arm-call-operands arm args) #t))

    (def (declared-arm-result arm)
      (alet (type (result-domain (procedure-arm-info-result arm)))
        (resolve-type type)))

    ;; A thunk uses the first accepting arm. For a procedure with a more
    ;; general domain, a result shared by every arm is still usable.
    (def (procedure-argument-result signature thunk?)
      (and (lambda-type-info? signature)
           (let (arms (lambda-type-info-arms signature))
             (if thunk?
               (alet (arm (find (cut arm-accepts-call? <> []) arms))
                 (declared-arm-result arm))
               (and (pair? arms)
                    (alet (type (declared-arm-result (car arms)))
                      (and (andmap (lambda (arm)
                                     (alet (other (declared-arm-result arm))
                                       (same-type? type other)))
                             (cdr arms))
                           type)))))))

    (def (formal-domain formal)
      (let loop ((contract (normalized-formal-contract (procedure-formal-info-contract formal))))
        (syntax-case contract (:~ :=)
          ((:~ pred . refinement) (loop #'refinement))
          ((:= . _) #f)
          ((_ type . _) (resolve-type #'type))
          (_ #f))))

    ;; Resolve the provider's formal types with its hygienic binders. Read
    ;; operand types in the caller's scope, even for nested calls to the same
    ;; generic procedure. Evidence is local to this application.
    (def (arm-type-evidence bindings arm operands type-of)
      (def evidence [])
      (def (record! parameter actual)
        (let (prior (assq parameter evidence))
          (if prior
            (unless (and (cdr prior) actual (same-type? (cdr prior) actual))
              (set-cdr! prior #f))
            (set! evidence (cons (cons parameter actual) evidence)))))
      (def (match-type! pattern actual)
        (cond
         ((type-parameter-info? pattern) (record! pattern actual))
         ((type-application-info? pattern)
          (let ((parts (type-application-info-arguments pattern))
                (view (if (runtime-type-info? actual)
                        (binding-property (resolve-identifier (!runtime-type-descriptor actual)) template-type:)
                        actual)))
            (if (and (type-application-info? view)
                     (eq? (type-application-info-id view) (type-application-info-id pattern)))
              (for-each match-type! parts (type-application-info-arguments view))
              (for-each (cut match-type! <> #f) parts))))
         ((nullable-base-type pattern)
          => (lambda (base)
               (unless (and (class-type-info? actual) (eq? (!class-type-id actual) 'false))
                 (match-type! base (or (nullable-base-type actual) actual)))))
         ((values-type-info? pattern)
          (let ((parts (values-type-info-components pattern))
                (known (and (values-type-info? actual) (values-type-info-components actual))))
            (if (and known (fx= (length known) (length parts)))
              (for-each match-type! parts known)
              (for-each (cut match-type! <> #f) parts))))
         ((union-type-info? pattern)
          ;; No unique input alternative. Leave its parameters unresolved.
          (for-each (cut match-type! <> #f) (union-type-info-members pattern)))
         ((fn-type-info? pattern)
          (let* ((formal-arm (car (lambda-type-info-arms pattern)))
                 (out (parameterize ((current-type-bindings bindings))
                        (declared-arm-result formal-arm))))
            (match-type! out (procedure-argument-result actual (null? (procedure-arm-info-formals formal-arm))))))))
      (def (collect formal args)
        (def (domain scope)
          (parameterize ((current-type-bindings scope)) (formal-domain formal)))
        (if (repeated-formal? formal)
          ;; Each occurrence gets a fresh variable. The nested Fn reuses
          ;; these bindings in order, even when some inputs are unknown.
          (let* ((pack (variadic-binding bindings))
                 (positions (map (lambda (_) (cons (car pack) (make-type-parameter-info))) args)))
            (set! evidence (cons (cons (cdr pack) positions) evidence))
            (for-each (lambda (p arg) (match-type! (domain (cons p bindings)) (type-of arg)))
              positions args))
          (let (pattern (domain bindings))
            (when (or (type-parameter-info? pattern) (fn-type-info? pattern)
                      (values-type-info? pattern) (union-type-info? pattern)
                      (type-application-info? pattern))
              (if (null? args)
                (match-type! pattern #f)
                (for-each (lambda (arg) (match-type! pattern (type-of arg)))
                  args))))))
      (for-each collect (procedure-arm-info-formals arm) operands)
      evidence)

    ;; Substitute only evidence obtained for this call. If a necessary type
    ;; parameter remains open, the caller cannot use it to resolve a slot.
    (def (instantiate-arm-type proc evidence type)
      ;; Fn retains signature syntax. A closed signature survives substitution
      ;; unchanged, but never let a callee's type parameter escape its scope.
      (def (closed? e)
        (cond
         ((identifier? e)
          (not (find (lambda (binding) (bound-identifier=? e (car binding)))
                     (quantified-type-info-bindings proc))))
         ((stx-pair? e) (stx-andmap closed? e))
         (else #t)))
      (def (substitute type)
        (cond
         ((type-parameter-info? type) (alet (entry (assq type evidence)) (cdr entry)))
         ((fn-type-info? type) (and (closed? (signature-arms-syntax type #f)) type))
         ((type-application-info? type)
          (let (parts (map substitute (type-application-info-arguments type)))
            (and (andmap identity parts)
                 (apply-type-constructor (type-application-info-id type)
                   (type-application-info-constructor type) (type-application-info-runtime type) parts))))
         ((values-type-info? type)
          (let (components (map substitute (values-type-info-components type)))
            (and (andmap identity components) (values-of components))))
         ((union-type-info? type)
          (let (members (map substitute (union-type-info-members type)))
            (and (andmap identity members) (union-of members))))
         ((runtime-type-info? type) type)
         (else #f)))
      (substitute type))

    (def (instantiated-arm-result proc arm operands type-of)
      (def bindings (append (quantified-type-info-bindings proc) (current-type-bindings)))
      (alet (result (parameterize ((current-type-bindings bindings))
                      (declared-arm-result arm)))
        (if (runtime-type-info? result)
          result
          (instantiate-arm-type proc (arm-type-evidence bindings arm operands type-of) result))))

    ;; Use the first arm accepting the supplied positional and keyword operands.
    ;; For a generic arm, infer the substitution before reading the result. A
    ;; generated accessor gets its result from the slot declaration.
    (def (call-result-type stx proc args (type-of shallow-type))
      (cond
       ((or (quantified-type-info? proc) (lambda-type-info? proc))
        (let (signature (if (quantified-type-info? proc) (quantified-type-info-signature proc) proc))
          (let loop ((arms (lambda-type-info-arms signature)))
            (and (pair? arms)
                 (let* ((arm (car arms))
                        (operands (arm-call-operands arm args)))
                   (cond
                    ((not operands) (loop (cdr arms)))
                    ((quantified-type-info? proc) (instantiated-arm-result proc arm operands type-of))
                    (else (declared-arm-result arm))))))))
       ((accessor-type-info? proc)
        (slot-result-type stx (mop-procedure-type-info-meta proc) (accessor-type-info-slot proc)))
       ((predicate-type-info? proc) (resolve-type stx #':boolean))
       (else #f)))

    ;; A declared producer can supply the write contract on its result. Fn
    ;; checks the procedure tag alone and cannot vouch for a producer.
    (defmethod {:declared-call-result lambda-type-info}
      (lambda (self stx args type-of)
        (and (not (fn-type-info? self)) (call-result-type stx self args type-of))))
    ;; A consumer may only mention the producer. Its SSI result declarations
    ;; also identify the operations on the returned type.
    (defmethod {:declared-results lambda-type-info}
      (lambda (self)
        (and (not (fn-type-info? self)) (filter-map declared-arm-result (lambda-type-info-arms self)))))

    ;; A reference to the accessor may be the only way its result type enters
    ;; the importing module.
    (defmethod {:declared-results accessor-type-info}
      (lambda (self)
        (let (result (slot-result-type (accessor-type-info-slot self) (mop-procedure-type-info-meta self)
                                       (accessor-type-info-slot self)))
          (and result [result]))))

    ;; Share the same result query between the compiler's declaration walk and
    ;; the expander's dotted lookup.
    (def (declared-operation-result self stx args type-of)
      (call-result-type stx self args type-of))
    (defmethod {:declared-call-result quantified-type-info} declared-operation-result)
    (defmethod {:declared-call-result accessor-type-info} declared-operation-result)

    ;; Inspect the written expression without running an arbitrary macro.
    (def (shallow-type expr)
      (syntax-case expr (: :- :? :> if begin)
        (#f (resolve-type expr #':false))
        (#!void (resolve-type expr #':void))
        ((:> instance (_ . _)) (resolve-type expr #'instance))
        ((begin . forms) (stx-pair? #'forms) (shallow-type (stx-last #'forms)))
        ((: _ t) (resolve-type expr #'t))
        ((:- _ t) (resolve-type expr #'t))
        ((:? _ t) (union-of [(resolve-type expr #':false) (resolve-type expr #'t)]))
        ((if _ yes no)
         (alet (left (shallow-type #'yes))
           (alet (right (shallow-type #'no))
             (and (same-type? left right) left))))
        (id (identifier? #'id)
            (or (binding-dot-type (resolve-identifier #'id))
                (and (dotted-identifier? #'id) (expand-dots expr #'id 'ref [] #t))))
        ((id . args)
         (and (identifier? #'id) (stx-list? #'args))
         (let (binding (resolve-identifier #'id))
           (cond
            ((runtime-binding? binding)
             (or (binding-property binding constructor-result:)
                 (call-result-type expr (force (call-signature binding (binding-dot-type binding))) #'args)
                 (projection-result-type #'id #'args)))
            ((syntax-binding? binding)
             (let (meta (syntax-local-value #'id false))
               (and (or (class-type-info? meta) (interface-info? meta)) meta)))
            ((dotted-identifier? #'id) (expand-dots expr #'id 'app #'args #t))
            (else #f))))
        (_ #f)))

    ;; An Fn binding may contain an opaque procedure. When its call shape is
    ;; known, enforce the reifiable parts of the signature at the application.
    (def (checked-fn-application stx type op args)
      (def fn (or (single-fn-member stx type) type))
      (and (fn-type-info? fn) (stx-list? args)
           (let* ((domain (fixed-fn-domain fn))
                  (call (if (and domain (= (length domain) (stx-length args)))
                          (checked-fn-operands op args domain)
                          (cons #'%%app (cons op args))))
                  (result (call-result-type stx fn args)))
             ;; An unknown procedure can enter through procedure?. Check its
             ;; reifiable result once so later uses can rely on the signature.
             (if (and result (not (erased-member? result))
                      (not (and (class-type-info? result)
                                (memq (!class-type-id result) '(t void)))))
               [#': call result]
               call))))

    (def (checked-fn-operands op args types)
      (with-syntax* (((tmp ...) (gentemps args))
                     ((arg ...) args)
                     ;; A temporary alias hides the quantified formal from
                     ;; result inference. Only capture computed operators.
                     (((bind ...) callee)
                      (if (identifier? op) [[] op]
                        [[[#'callee op]] #'callee]))
                     (op op)
                     ((type ...) types)
                     ((checked ...)
                      (map (lambda (tmp type)
                             (if (eq? (!class-type-id type) 't) tmp
                               [#': tmp type]))
                        #'(tmp ...) types)))
        (if (andmap (lambda (type) (eq? (!class-type-id type) 't)) types)
          #'(begin-annotation (@fn-application type ...) (%%app op arg ...))
          #'(let (bind ... (tmp arg) ...)
              (begin-annotation (@fn-application type ...)
                (%%app callee checked ...))))))

    ;; A single visible procedure binding proves eligibility directly.
    ;; With competing providers, prefer the shortest runtime import path
    ;; regardless of renaming, prefixing or the order of imports.
    (def (interface-extensions info part)
      (def (visible? entry ctx)
        (let (proc (interface-extension-procedure (cdr entry)))
          (alet (bind (resolve-identifier (stx-e proc) 0 ctx))
            (eq? bind (resolve-identifier proc 0)))))
      (let* ((table (interface-info-extension-methods info))
             (entries (if table (hash-ref table part []) []))
             (ctx (core-context-top)))
        (cond
         ((null? entries) [])
         ((not (module-context? ctx)) entries)
         ((and (null? (cdr entries)) (visible? (car entries) ctx)) entries)
         (else
          (let loop ((rest entries) (best #f) (nearest []))
            (match rest
              ([entry . rest]
               (let (provider (car entry))
                 (cond
                  ((eq? provider ctx) [entry])
                  ((core-runtime-module-distance ctx provider)
                   => (lambda (depth)
                        (cond
                         ((or (not best) (fx< depth best)) (loop rest depth [entry]))
                         ((fx= depth best) (loop rest best (cons entry nearest)))
                         (else (loop rest best nearest)))))
                  (else (loop rest best nearest)))))
              (else nearest)))))))

    ;; Only a procedure declared with keyword parameters takes pairs. Any
    ;; other procedure, or one without a known signature, receives a keyword
    ;; literal as an ordinary positional value.
    (def (extension-keywords? extension)
      (let* ((sig (binding-dot-type (resolve-identifier (interface-extension-procedure extension))))
             (sig (if (quantified-type-info? sig) (quantified-type-info-signature sig) sig)))
        (and (lambda-type-info? sig)
             (ormap (lambda (arm) (ormap procedure-formal-info-keyword (procedure-arm-info-formals arm)))
                    (lambda-type-info-arms sig)))))

    ;; Count positional arguments only. Share the untouched tail in the usual
    ;; case. If keywords precede the receiver, move the pairs behind the
    ;; positionals so a checked procedure can dispatch the same call.
    (def (extension-operands extension obj args)
      (let loop ((i (interface-extension-receiver extension)) (args args) (keys []))
        (cond
         ((and i (fxzero? i))
          (if (null? keys)
            (cons obj args)
            (alet (tail (loop #f args keys)) (cons obj tail))))
         ((not (stx-pair? args)) (and (not i) (reverse! keys)))
         ;; Only a keyword before the receiver needs a signature lookup.
         ;; Once we have collected a pair, the signature is known.
         ((and (stx-keyword? (stx-car args))
               (or (pair? keys) (extension-keywords? extension)))
          (let (rest (stx-cdr args))
            (and (stx-pair? rest)
                 (loop i (stx-cdr rest) (cons* (stx-car rest) (stx-car args) keys)))))
         (else
          (alet (tail (loop (and i (fx1- i)) (stx-cdr args) keys))
            (cons (stx-car args) tail))))))

    ;; Interpret a final Interface::method component using the interface binding
    ;; visible at the use site.
    (def (qualified-interface id part)
      (let* ((str (symbol->string part)) (colon (string-rindex str #\:)))
        (and colon (fx> colon 1) (fx< (fx1+ colon) (string-length str))
             (char=? (string-ref str (fx1- colon)) #\:)
             (let* ((name (stx-identifier id (substring str 0 (fx1- colon))))
                    (info (syntax-local-value name false)))
               (and (interface-info? info)
                    (cons info (string->symbol (substring str (fx1+ colon) (string-length str)))))))))

    ;; All three dotted operators walk slots the same way. Only an application
    ;; may select an interface, after looking for a slot with the complete name.
    ;; A binding for the complete dotted identifier takes priority. A leading
    ;; dot takes the receiver from the first operand, so (.owner.name p) follows
    ;; the same path as p.owner.name. In query mode return the type reached by
    ;; the walk.
    (def (expand-dots stx id mode operands query?)
      (let* ((names (string-split (symbol->string (stx-e id)) #\.))
             (leading? (string-empty? (car names))))
        (and (not (resolve-identifier id))
             (or (not leading?) (and (eq? mode 'app) (stx-pair? operands)))
             (let* ((root (if leading? (stx-car operands) (stx-identifier id (car names))))
                    (args (if leading? (stx-cdr operands) operands))
                    (bind (and (identifier? root) (resolve-identifier root)))
                    ;; After set!, an inferred class can still select a checked
                    ;; slot operation. It proves nothing about the current value.
                    (type (or (if leading? (shallow-type root) (binding-dot-type bind))
                              (alet (hint (binding-property bind inferred-type:))
                                (and (class-type-info? hint) hint)))))
               (def (fail message part)
                 (and (not query?) (raise-syntax-error #f message stx part)))
               (def (method-call info part obj direct?)
                 (cond
                  ((interface-info-method-offset info part)
                   => (lambda (offset)
                        (let* ((index (fx- offset 2))
                               (operands (cons obj args)))
                          (def (signature)
                            (binding-dot-type (resolve-identifier
                                               (list-ref (interface-info-implementation-methods info) index))))
                          (if query?
                            (call-result-type stx (signature) operands)
                            (let* ((macros (if direct?
                                             (interface-info-prototype-call-macros info)
                                             (interface-info-implementation-macros info)))
                                   (call (cons (list-ref macros index) operands)))
                              ;; Direct dispatch bypasses the quantified procedure binding.
                              (or (and direct? (pair? (cddr (interface-info-method-signature info part)))
                                       (alet (result (call-result-type stx (signature) operands))
                                         (with-syntax ((result result) (call call))
                                           #'(begin-annotation (@type result) call))))
                                  call))))))
                  (direct? (fail "Unknown interface method" part))
                  (else
                   ;; Fall back per selector. A concrete extension only
                   ;; overrides the template extension with the same name.
                   (let* ((local (interface-extensions info part))
                          (entries
                           (if (and (null? local) (instantiated-interface-info? info))
                             (interface-extensions
                              (syntax-local-value (car (interface-info-interface-mixin info))) part)
                             local)))
                     (match entries
                       ([[_ . extension]]
                        (let ((proc (interface-extension-procedure extension))
                              (operands (extension-operands extension obj args)))
                          (cond
                           ((not operands) (fail "Missing argument before extension receiver" part))
                           (query? (call-result-type stx (binding-dot-type (resolve-identifier proc)) operands))
                           (else (cons proc operands)))))
                       ([] (fail "Unknown interface method" part))
                       (providers
                        (and (not query?)
                             (raise-syntax-error #f "Ambiguous interface extension" stx part
                               (map (lambda (entry) (expander-context-id (car entry))) providers)))))))))
               (let loop ((parts (cdr names)) (obj root) (type type)
                          (checked? (not (binding-property bind unchecked-dots:)))
                          (guard? (or leading? (not (and (runtime-binding? bind)
                                                         (runtime-binding-type bind))))))
                 (let* ((name (car parts)) (tail (cdr parts))
                        (nil? (string-prefix? "?" name))
                        (part (string->symbol (if nil? (substring name 1 (string-length name)) name)))
                        (obj (if nil? [#'check-nil! obj] obj))
                        (maybe (nullable-base-type type))
                        (view (or maybe type))
                        (family (and (applied-template? view) (type-application-info-constructor view)))
                        (meta (if family (syntax-local-value (template-info-backing family)) view))
                        (obj (if (and family (or guard? maybe) (not query?))
                               [#': obj (type-application-info-runtime view)]
                               obj))
                        (last? (null? tail)))
                   ;; The backing declaration retains the lexical parameter names in
                   ;; its member signatures. Resolve them at this application.
                   (def (member-type thunk)
                     (if family
                       (parameterize ((current-type-bindings
                                       (cons (cons (template-info-backing family) view)
                                         (append (map cons (template-info-parameters family)
                                                           (type-application-info-arguments view))
                                                 (current-type-bindings)))))
                         (thunk))
                       (thunk)))
                   (cond
                    ((and (class-type-info? meta)
                          (or (assq part (or (!class-type-accessors meta) []))
                              (assq part (or (!class-type-slot-offsets meta) []))))
                     (cond
                      ((and last? (eq? mode 'set))
                       (if family
                         (template-slot-write stx view meta part obj (stx-car args) member-type)
                         [(get-slot-mutator stx meta part
                            (or guard? maybe (and checked? (!class-slot-contract meta part))))
                          obj (stx-car args)]))
                      (else
                       (let* ((read [(get-slot-accessor stx meta part (and (not family) (or guard? maybe))) obj])
                              (domain (and family (not query?) (identifier? obj)
                                           (template-slot-domain family meta part)))
                              (next (member-type (lambda () (slot-result-type stx meta part))))
                              (val (if domain
                                     (with-syntax ((owner (core-quote-syntax obj))
                                                   (family (type-application-info-id view))
                                                   (index domain) (target next) (read read))
                                       #'(begin-annotation (@template-result owner family index target) read))
                                     read)))
                         (cond
                          ((not last?)
                           (loop tail val next (!class-slot-checked-mutator-contract? meta part) #f))
                          ((and (eq? mode 'app) (not (and leading? (stx-null? args))))
                           (if query? (call-result-type stx next args)
                             (or (checked-fn-application stx next val args)
                                 (cons #'%%app (cons val args)))))
                          (query? next)
                          (next (with-syntax ((val val) (target next))
                                  #'(begin-annotation (@type target) val)))
                          (else val))))))
                    ((and last? (eq? mode 'app) (qualified-interface id part))
                     => (lambda (method) (method-call (car method) (cdr method) obj #t)))
                    ((and last? (eq? mode 'app) (interface-info? meta))
                     (if (not family)
                       (method-call meta part obj #f)
                       (let (sig (interface-info-method-signature meta part))
                         (if (not sig) (method-call meta part obj #f)
                           (let* ((locals (if (pair? (cddr sig))
                                            {:method-type-arguments meta sig args} []))
                                  (result (member-type (lambda ()
                                            (parameterize ((current-type-bindings (append locals (current-type-bindings))))
                                              (alet (domain (result-domain (cadr sig))) (resolve-type domain)))))))
                             (if query? result
                               (let (call {:template-call meta stx view part obj args locals})
                                 (if result
                                   (with-syntax ((target result) (call call))
                                     #'(begin-annotation (@type target) call))
                                   call))))))))
                    ((or meta leading? (not (eq? obj root)))
                     (fail "Cannot resolve dotted access; check the slot name and receiver type" part))
                    (else #f)))))))))

  ;; Fall back to the ordinary reference expander if this name has no dotted
  ;; interpretation.
  (defsyntax (%%ref-dotted stx)
    (syntax-case stx ()
      ((_ id)
       (or (and (dotted-identifier? #'id) (expand-dots stx #'id 'ref [] #f))
           #'(%%ref id)))))

  ;; A slot assignment uses the selected writer. Other places follow the general
  ;; assignment protocol in more-sugar.
  (defsyntax (%%set-dotted! stx)
    (syntax-case stx ()
      ((_ id value)
       (and (identifier? #'id) (dotted-identifier? #'id))
       (or (expand-dots stx #'id 'set #'(value) #f) (expand-set! stx)))
      (_ (expand-set! stx)))))

;;; Predicate constructors for procedural contracts
;;;
;;; (in-range? 0 n) builds a fixnum test with an exclusive upper bound.
;;; Expanding to ordinary expressions lets the compiler reason about the
;;; individual tests.
(module ContractRules
  (export #t box-of? pair-of? list-of? vector-of? plist-of?)

  (defrule (maybe pred)
    (? (or not pred)))

  ;; A literal #f lower endpoint leaves the lower side open.
  (defrules in-range? ()
    ((_ #f end)
     (lambda (o) (and (fixnum? o) (fx< o end))))
    ((_ start end)
     (lambda (o) (and (fixnum? o) (fx>= o start) (fx< o end)))))

  (defrules in-range-inclusive? ()
    ((_ #f end)
     (lambda (o) (and (fixnum? o) (fx<= o end))))
    ((_ start end)
     (lambda (o) (and (fixnum? o) (fx<= start o end)))))

  (defrule (one-of val ...)
    (lambda (o)
      (or (eq? o `val) ...))))

;;; Expansion-time class operations
;;;
;;; A macro can attach a method to a class's meta object with
;;; defmethod-for-meta. Lookup starts at the declaration itself and follows its
;;; class precedence list. These methods run during expansion, independently of
;;; dispatch on instances in the generated program.
(module ClassMeta
  (export #t)
  (import "expander" "mop" MOP-2 MOP-3)

  ;; Compute the C4 order lazily. Resolve each superclass through its syntax
  ;; binding so a macro can inspect the hierarchy before runtime descriptors
  ;; exist.
  (def (!class-precedence-list klass)
    (cond
     ((!class-type-precedence-list klass))
     (else
      (let* (((values precedence-list base-struct)
              (c4-linearize [] (!class-type-super klass)
                            get-precedence-list:
                            (lambda (klass-id)
                              (cons klass-id (!class-precedence-list (syntax-local-value klass-id))))
                            struct:
                            (lambda (klass-id)
                              (!class-type-struct? (syntax-local-value klass-id)))
                            eq: free-identifier=?
                            get-name: stx-e))
             (precedence-list
              (cond
               ((memq (!class-type-id klass) '(t object class))
                precedence-list)
               ((member ':object precedence-list free-identifier=?)
                precedence-list)
               ((!class-type-system? klass)
                (if (member ':t precedence-list free-identifier=?)
                  precedence-list
                  (append precedence-list [(core-quote-syntax ':t)])))
               (else
                (let loop ((tail precedence-list) (head []))
                  (match tail
                    ([hd . rest]
                     (if (free-identifier=? hd ':t)
                       (foldl cons (cons (core-quote-syntax ':object) tail) head)
                       (loop rest (cons hd head))))
                    (else
                     (foldl cons [(core-quote-syntax ':object)
                                  (core-quote-syntax ':t)]
                            head))))))))
        (set! (!class-type-precedence-list klass) precedence-list)
        precedence-list))))

  ;; Expose the cached order through the protocol used by meta method lookup.
  (defmethod {precedence-list class-type-info}
    !class-precedence-list)

  (begin-syntax
    (def (meta-object-methods! meta)
      (cond
       ((meta-object-methods meta))
       (else
        (let (tab (make-hash-table-eq))
          (set! (meta-object-methods meta) tab)
          tab)))))

  (def (meta-object-method-ref meta method)
    (alet (tab (meta-object-methods meta))
      (hash-get tab method)))

  (def (get-meta-object-method meta method)
    (or (meta-object-method-ref meta method)
        (get-meta-object-method-mixin meta method)))

  (def (get-meta-object-method-mixin meta method)
    (cond
     ((method-ref meta 'precedence-list)
      => (lambda (get-precedence-list)
           (let loop ((rest (get-precedence-list meta)))
             (match rest
               ([klass . rest]
                (let (meta (syntax-local-value klass))
                  (or (and (meta-object? meta)
                           (meta-object-method-ref meta method))
                      (loop rest))))
               (else #f)))))
     (else #f)))

  ;; Pass the original meta object as the receiver even when an ancestor
  ;; provided the method.
  (def (call-meta-object meta method . args)
    (cond
     ((get-meta-object-method meta method)
      => (lambda (proc)
           (apply proc meta args)))
     (else
      (error "missing meta object method" meta-object: meta method: 'method))))

  ;; meta object method dispatch
  (defsyntax-case @call-meta-object ()
    ((_ klass (method arg ...))
     (identifier? #'method)
     (let (meta (syntax-local-value #'klass false))
       (unless (meta-object? meta)
         (raise-syntax-error #f "not a meta-object" stx #'klass meta))
       #'(let (meta (syntax-local-value #'klass))
           (call-meta-object meta 'method arg ...)))))

  ;; Install the implementation at phase +1 on the named declaration's own
  ;; method table. Inheriting declarations consult it during lookup.
  (defsyntax-case defmethod-for-meta ()
    ((_ klass (method arg ...) body rest ...)
     (identifier? #'method)
     (let (meta (syntax-local-value #'klass false))
       (unless (meta-object? meta)
         (raise-syntax-error #f "not a meta-object" stx #'klass meta))
       #'(begin-syntax
           (let (tab (meta-object-methods! (syntax-local-value #'klass)))
             (hash-put! tab 'method (lambda (arg ...) body rest ...))))))))

;;; Interfaces and the shared procedure signature machinery
;;;
;;; Follow a signature through three representations. The source form includes
;;; defaults and predicates. procedure-arm records the callable shape for a
;;; binding. signature-arguments-in and signature-arguments-out generate the
;;; receiving lambda and the forwarding call respectively.
;;;
;;; For an interface, define-interface establishes selector order and the
;;; wrapper layout. definterface-method supplies the procedure entries and
;;; direct-call macros. interface-dispatch-method is where the wrapper is
;;; unpacked. To follow the implementation on the concrete receiver, see
;;; defmethod/c in TypedMOP.
(module Interface
  (import TypeCast TypeReference Using
          (phi: +1 TypeInfo ClassMeta (only-in "mop" @method)))
  (export #t (phi: +1 #t))

  (begin-syntax
    ;; With only rigid arguments there is no element contract to run at
    ;; entry. The shared implementation can rely on the representation alone.
    (def (parametric-argument-representation type)
      (and (type-application-info? type)
           (pair? (type-application-info-arguments type))
           (andmap type-parameter-info? (type-application-info-arguments type))
           (type-application-info-runtime type)))

    ;; A present instance supplies its open parameters. Family membership
    ;; alone cannot establish a concrete argument or an equality such as (F T T).
    (def (nullable-template-argument type)
      (alet (base (nullable-base-type type))
        (and (applied-template? base)
             (parametric-argument-representation base)
             (let distinct? ((args (type-application-info-arguments base)))
               (or (null? args)
                   (and (not (memq (car args) (cdr args))) (distinct? (cdr args)))))
             base)))

    ;; Validate the formal list before splitting it into a calling convention
    ;; and contracts. Report malformed declarations against the original
    ;; signature.
    (def (check-signature! stx args return
                           optionals: (optionals-allowed? #t)
                           keywords: (keywords-allowed? #t))
      (alet (type (result-domain return))
        (check-valid-type! stx type))
      (check-signature-spec! stx args
                             optionals: optionals-allowed?
                             keywords: keywords-allowed?))

    ;; Signature heads can precede their interface definitions. Check the
    ;; constructor binding here. Its application expands with the method body.
    (def (check-valid-type! stx type)
      (unless (type-identifier? (if (stx-pair? type) (stx-car type) type))
        (resolve-type stx type)))

    (def (check-signature-spec! stx signature
                                optionals: (optionals-allowed? #t)
                                keywords: (keywords-allowed? #t))
      (let lp ((rest signature) (have-optional? #f) (ids []) (kws []))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (cond
            (have-optional?
             (raise-syntax-error #f "invalid signature; required argument after optionals" stx signature #'id))
            ((not (null? kws))
             (raise-syntax-error #f "invalid signature; positional arguments must precede keyword arguments" stx signature #'id))
            ((find (cut bound-identifier=? <> #'id) ids)
             (raise-syntax-error #f "invalid signature; duplicate identifier" stx signature #'id))
            (else
             (lp #'rest have-optional? (cons #'id ids) kws))))
          (((id _) . rest)
           (identifier? #'id)
           (cond
            ((not optionals-allowed?)
             (raise-syntax-error #f "invalid signature; optionals not allowed" stx signature))
            ((not (null? kws))
             (raise-syntax-error #f "invalid signature; positional arguments must precede keyword arguments"))
            ((find (cut bound-identifier=? <> #'id) ids)
             (raise-syntax-error #f "invalid signature; duplicate identifier" stx signature #'id))
            (else
             (lp #'rest #t (cons #'id ids) kws))))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (cond
            ((not optionals-allowed?)
             (raise-syntax-error #f "invalid signature; optionals not allowed" stx signature))
            ((not (null? kws))
             (raise-syntax-error #f "invalid signature; positional arguments must precede keyword arguments"))
            ((find (cut bound-identifier=? <> #'id) ids)
             (raise-syntax-error #f "invalid signature; duplicate identifier" stx signature #'id))
            (else
             (syntax-case #'contract (:=)
               ((_ ... := default)
                (raise-syntax-error #f "invalid signature; duplicate default" stx signature))
               (_ (void)))
             (check-signature-contract-types! stx #'contract)
             (lp #'rest #t (cons #'id ids) kws))))
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (cond
            ((not optionals-allowed?)
             (syntax-case #'contract (:=)
               ((_ ... := default)
                (raise-syntax-error #f "invalid signature; optionals not allowed" stx signature))
               (_ (void))))
            ((not (null? kws))
             (raise-syntax-error #f "invalid signature; positional arguments must precede keyword arguments"))
            (have-optional?
             (syntax-case #'contract (:=)
               ((_ ... := default)
                (begin (check-signature-contract-types! stx #'contract)
                       (lp #'rest #t (cons #'id ids) kws)))
               (_
                (raise-syntax-error #f "invalid signature; expected optional argument" stx signature #'contract))))
            ((find (cut bound-identifier=? <> #'id) ids)
             (raise-syntax-error #f "invalid signature; duplicate identifier" stx signature #'id))
            (else
             (check-signature-contract-types! stx #'contract)
             (lp #'rest have-optional? (cons #'id ids) kws))))
          ((kw id . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (cond
            ((not keywords-allowed?)
             (raise-syntax-error #f "invalid signature; keywords not allowed" stx signature))
            ((find (cut bound-identifier=? <> #'id) ids)
             (raise-syntax-error #f "invalid signature; duplicate identifier" stx signature #'id))
            ((memq (stx-e #'kw) kws)
             (raise-syntax-error #f "invalid signature; duplicate keyword" stx signature #'kw))
            (else
             (lp #'rest have-optional? (cons #'id ids) (cons (stx-e #'kw) kws)))))
          ((kw (id _) . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (cond
            ((not keywords-allowed?)
             (raise-syntax-error #f "invalid signature; keywords not allowed" stx signature))
            ((find (cut bound-identifier=? <> #'id) ids)
             (raise-syntax-error #f "invalid signature; duplicate identifier" stx signature #'id))
            ((memq (stx-e #'kw) kws)
             (raise-syntax-error #f "invalid signature; duplicate keyword" stx signature #'kw))
            (else
             (lp #'rest have-optional? (cons #'id ids) (cons (stx-e #'kw) kws)))))
          ((kw (id default . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (syntax-case #'contract (:=)
             ((_ ... := other-default)
              (raise-syntax-error #f "invalid signature; duplicate default" stx signature))
             (_
              (with-syntax (((contract ...) #'contract))
                (lp #'(kw (id contract ... := default) . rest)
                    have-optional? ids kws)))))
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (cond
            ((not keywords-allowed?)
             (raise-syntax-error #f "invalid signature; keywords not allowed" stx signature))
            ((find (cut bound-identifier=? <> #'id) ids)
             (raise-syntax-error #f "invalid signature; duplicate identifier" stx signature #'id))
            ((memq (stx-e #'kw) kws)
             (raise-syntax-error #f "invalid signature; duplicate keyword" stx signature #'kw))
            (else
             (check-signature-contract-types! stx #'contract)
             (lp #'rest have-optional? (cons #'id ids) (cons (stx-e #'kw) kws)))))
          (id (identifier? #'id) #t)
          (() #t)
          (_ (raise-syntax-error #f "invalid signature" stx signature rest)))))

    ;; Recognize a contract suffix before treating an extra expression as an
    ;; optional argument's default.
    (def (signature-contract? contract)
      (syntax-case (normalized-formal-contract contract) (:~ :=)
        ((~ type)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)
                  (free-identifier=? #'~ #':^)))
         (or (identifier? #'type) (stx-pair? #'type)))
        ((~ type := default)
        (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)
                  (free-identifier=? #'~ #':^)))
        (or (identifier? #'type) (stx-pair? #'type)))
        ((:~ predicate-expr) #t)
        ((:~ predicate-expr := default) #t)
        ((:~ predicate-expr ~ type)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (or (identifier? #'type) (stx-pair? #'type)))
        ((:~ predicate-expr ~ type := default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (or (identifier? #'type) (stx-pair? #'type)))
        (_ #f)))

    ;; Normalize both optional-argument spellings before moving the
    ;; declaration into a binding. The ordinary lambda expander still owns
    ;; evaluation of defaults and the checked and unchecked entry points.
    (def (procedure-arm signature result (lift #f) (capture? #f))
      ;; The assertion belongs to the producer. Callers see its result type.
      (def return
        (let (decl (syntax-case result (:-)
                     ((:- type) #'type)
                     (_ result)))
          (if (and decl capture?) (capture-signature-syntax decl) decl)))
      (def (formal arg key)
        (syntax-case arg (:=)
          (id (identifier? #'id)
              (make-procedure-formal-info #'id 'required key []))
          ((id contract ... := default)
           (make-procedure-formal-info #'id 'optional key #'(contract ...)))
          ((id default . contract)
           (or (stx-null? #'contract) (signature-contract? #'contract))
           (make-procedure-formal-info #'id 'optional key #'contract))
          ((id . contract)
           (make-procedure-formal-info #'id 'required key #'contract))))
      (let loop ((rest signature) (args []))
        (syntax-case rest ()
          ((kw arg . tail)
           (stx-keyword? #'kw)
           (loop #'tail (cons (formal #'arg (stx-e #'kw)) args)))
          ((#!key id . tail)
           (loop #'tail (cons (make-procedure-formal-info #'id 'keywords #f []) args)))
          (((id . contract) dots)
           (ellipsis? #'dots)
           (declared-procedure-arm
            (reverse! (cons (make-procedure-formal-info #'id 'repeat #f #'contract) args))
            return #':~ lift capture?))
          ((arg . tail)
           (loop #'tail (cons (formal #'arg #f) args)))
          (id (identifier? #'id)
              (declared-procedure-arm
               (reverse! (cons (make-procedure-formal-info #'id 'rest #f []) args))
               return #':~ lift capture?))
          (() (declared-procedure-arm (reverse! args) return #':~ lift capture?)))))

    ;; Build the reconstruction expression for publishing a single procedure arm
    ;; on a binding.
    (def (procedure-type-repr signature return lift)
      (call-method (make-lambda-type-info arms: [(procedure-arm signature return lift)]) ':repr))

    ;; Both entry points implement the same declaration and predicate helpers.
    (def (method-type-reprs self interface method signature return lift (extension? #f))
      (with-syntax ((self self) (interface interface))
        (let ((arms [(procedure-arm (cons #'(self : interface) signature) return lift)])
              (meta (syntax-local-value #'interface)))
          (def (repr checked?)
            (call-method
             (make-interface-method-type-info meta: meta method: (stx-e method)
                                              checked?: checked? extension?: extension? arms: arms)
             ':repr))
          (values (repr #t) (repr #f)))))

    (def (check-signature-contract-types! stx contract)
      (syntax-case (normalized-formal-contract contract) (:~)
        ((~ type . maybe-default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)
                  (free-identifier=? #'~ #':^)))
         (check-valid-type! stx #'type))
        ((:~ predicate-expr ~ type . maybe-default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (check-valid-type! stx #'type))
        (_ (void))))

    (def (signature-arguments-in signature (quantified? #f))
      ;; An omitted value is supplied by the implementation. It must satisfy
      ;; the same erased contract we assume for an argument supplied by a caller.
      (def (optional id default contract)
        (def (checked-default contract)
          (syntax-case (normalized-formal-contract contract) (: :~)
            ((:~ pred . tail) (checked-default #'tail))
            ((: T)
             (let (target (resolve-type signature #'T))
               (if (or (type-parameter-info? target) (fn-type-info? target))
                 (with-syntax ((target target) (expr default))
                   #'(checked-erased-type target expr))
                 default)))
            (_ default)))
        [id (if quantified? (checked-default contract) default)])
      (let loop ((rest signature) (result []))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (loop #'rest (cons #'id result)))
          (((id default) . rest)
           (identifier? #'id)
           (loop #'rest (cons #'(id default) result)))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons (optional #'id #'default #'contract) result)))
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (syntax-case #'contract (:=)
             ((part ... := default)
              (loop #'rest (cons (optional #'id #'default #'(part ...)) result)))
             (_ (loop #'rest (cons #'id result)))))
          ((kw id . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest (cons* #'id #'kw result)))
          ((kw (id default) . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest (cons* #'(id default) #'kw result)))
          ((kw (id default . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons* (optional #'id #'default #'contract) #'kw result)))
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (syntax-case #'contract (:=)
             ((part ... := default)
              (loop #'rest (cons* (optional #'id #'default #'(part ...)) #'kw result)))
             (_ (loop #'rest (cons* #'id #'kw result)))))
          (id (identifier? #'id) (foldl cons #'id result))
          (_ (reverse! result)))))

    ;; A rest-only signature is an identifier, not a pair. Split explicitly:
    ;; the (in ... . tail) syntax pattern requires at least one input argument.
    (def (signature-arguments-in-split signature)
      (let-values (((head tail) (syntax-split-splice (signature-arguments-in signature) 0)))
        [head tail]))

    ;; Derive a forwarding argument list from the same formals as the entry
    ;; lambda. Keep keyword labels and bound values, dropping defaults and
    ;; contracts that the entry has already handled.
    (def (signature-arguments-out signature)
      (let loop ((rest signature) (result []))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (loop #'rest  (cons #'id result)))
          (((id _) . rest)
           (identifier? #'id)
           (loop #'rest  (cons #'id result)))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest  (cons #'id result)))
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest  (cons #'id result)))
          ((kw id . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest  (cons* #'id #'kw result)))
          ((kw (id default) . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest  (cons* #'id #'kw result)))
          ((kw (id default . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons* #'id #'kw result)))
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons* #'id #'kw result)))
          (id (identifier? #'id)
              (foldl cons [#'id] result))
          (_ (reverse! result)))))

    (def (signature-has-keywords? signature)
      (let loop ((rest signature))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (loop #'rest))
          (((id default) . rest)
           (identifier? #'id)
           (loop #'rest))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest))
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest))
          ((kw id . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           #t)
          ((kw (id default) . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           #t)
          ((kw (id default . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          (_ #f))))

    (def (checked-domain contract)
      (syntax-case (normalized-formal-contract contract) (: :~)
        ((: type) #'type)
        ((:~ _ : type) #'type)
        (_ #f)))

    ;; Enumerate the input domains that a concrete interface may need to check
    ;; on behalf of a call through its template.
    (def (template-domains info)
      (foldr append []
        (map (lambda (sig)
               (filter-map (lambda (f) (checked-domain (procedure-formal-info-contract f)))
                 (procedure-arm-info-formals (procedure-arm (cadr sig) #f))))
             (interface-info-interface-methods info))))

    (def (fn-result-domain type)
      (and (fn-type-info? type)
           (result-domain (procedure-arm-info-result (car (lambda-type-info-arms type))))))

    ;; Only the calling convention matters here. An erased or structural
    ;; argument type still occupies one positional argument.
    (def (fn-forward-formals fn)
      (let (formals (procedure-arm-info-formals (car (lambda-type-info-arms fn))))
        (and (andmap (lambda (formal)
                       (and (eq? (procedure-formal-info-kind formal) 'required)
                            (not (procedure-formal-info-keyword formal))))
                     formals)
             (map (lambda (_) (genident 'arg)) formals))))

    ;; A checked generic entry establishes each dependent input once. Retain the
    ;; receiver in the proof: two wrappers can belong to distinct instantiations.
    (def (template-input-relations signature)
      (let (inputs
            (filter-map (lambda (formal)
                          (alet (domain (checked-domain (procedure-formal-info-contract formal)))
                            (cons (procedure-formal-info-name formal) (resolve-type domain))))
                        (procedure-arm-info-formals (procedure-arm signature #f))))
        (def (relations input)
          (let* ((nullable (nullable-template-argument (cdr input)))
                 (view (or nullable (cdr input)))
                 (owner (if nullable [(car input)] (car input))))
            (if (applied-template? view)
              (let (args (type-application-info-arguments view))
                (foldr append []
                  (map (lambda (parameter index)
                         (if (type-parameter-info? parameter)
                           (filter-map (lambda (other)
                                         (alet (position
                                                (cond ((eq? parameter (cdr other)) index)
                                                      ((alet (result (fn-result-domain (cdr other)))
                                                         (eq? parameter (resolve-type result)))
                                                       [result: index])
                                                      (else #f)))
                                           (cons* owner (type-application-info-id view)
                                                  position (car other)
                                                  (if (pair? position)
                                                    [(fn-forward-formals (cdr other))]
                                                    []))))
                                       inputs)
                           []))
                       args (iota (length args)))))
              [])))
        (foldr append [] (map relations inputs))))

    ;; Instantiate method-local parameters separately at each call. For a table
    ;; lookup the default argument can have a type unrelated to either table
    ;; parameter. Use :t when the operands supply no more precise answer.
    (defmethod {:method-type-arguments template-interface-info}
      (lambda (_ sig args)
        (let* ((params (type-parameter-bindings (stx-map core-quote-syntax (caddr sig))))
               (arm (procedure-arm (car sig) (cadr sig)))
               (operands (arm-call-operands arm args))
               (found (if operands
                        (arm-type-evidence (append params (current-type-bindings)) arm operands shallow-type)
                        [])))
          (map (lambda (p) (cons (car p) (or (agetq (cdr p) found) (resolve-type #':t)))) params))))

    ;; A generic receiver has a known dispatch layout but its actual type
    ;; arguments may be unknown. Ask the concrete instance only for checks that
    ;; depend on those arguments. Use the ordinary interface slots for the call
    ;; itself.
    (defmethod {:template-call template-interface-info}
      (lambda (info stx view method obj args locals)
        (let* ((family (type-application-info-constructor view))
               (sig (interface-info-method-signature info method))
               (signature (car sig))
               ((values index _) (template-domain-layout family (template-domains info)))
               (wrapper (genident 'instance)))
          (def (check item)
            (syntax-case item (: :~)
              ((id : type)
               (let (domain (resolve-type stx #'type))
                 (cond
                  ((and (identifier? #'type)
                        (ormap (lambda (p) (free-identifier=? #'type (car p))) locals))
                   ;; A method-local argument supplies its type at this call.
                   #'(id :- :t))
                  ((fn-type-info? domain)
                   ;; Resolve the saved Fn formal types in the receiver's
                   ;; instantiation when the compiler verifies the application.
                   (with-syntax* ((target (make-scoped-signature
                                          (cons (cons (template-info-backing family) view)
                                            (append locals
                                              (map cons (template-info-parameters family)
                                                   (type-application-info-arguments view))))
                                          domain))
                                  (proc #'(: (begin-annotation (@checked-cast target) id) :procedure))
                                  (value
                                   (cond ((alet (result (fn-result-domain domain)) (index result))
                                          => (lambda (i)
                                               [#'begin #'proc
                                                [#'template-argument wrapper (type-application-info-id view)
                                                 [result: i] #'id (fn-forward-formals domain)]]))
                                         (else #'proc))))
                     #'(id value ::- :t)))
                  ((index #'type)
                   => (lambda (position)
                        [#'id [#'template-argument wrapper (type-application-info-id view) position #'id] #'::- #':t]))
                  (else #f))))
              ((id :~ pred : type)
               (alet (position (index #'type))
                 [#'id [#'using #'(id :~ pred)
                        [#'template-argument wrapper (type-application-info-id view) position #'id]] #'::- #':t]))
              (_ item)))
          (with-syntax* ((wrapper wrapper)
                         (obj obj)
                         ((arg ...) args)
                         (Interface (template-info-backing family))
                         (method method)
                         (in (signature-arguments-in signature))
                         ((out ...) (signature-arguments-out signature))
                         (checks (map (lambda (item) (or (check item) item))
                                      (make-procedure-contract stx signature #t)))
                         (dispatch (if (stx-list? signature)
                                     #'(interface-dispatch-method Interface method (wrapper out ...))
                                     (with-syntax (((fixed ... tail) #'(out ...)))
                                       #'(interface-dispatch-method Interface method (wrapper fixed ... :: tail)))))
                         (call #'(with-dispatch-arguments ((wrapper . in) (obj arg ...))
                                   (using checks dispatch))))
            (or (alet* ((_ (identifier? #'obj))
                        (type (result-domain (cadr sig)))
                        (position (index type)))
                  (with-syntax ((owner (core-quote-syntax #'obj))
                                (family (type-application-info-id view))
                                (position position))
                    #'(begin-annotation (@template-result owner family position) call)))
                #'call)))))

    ;; Include the wrapper as the first formal. The checked entry can adapt a
    ;; receiver, while the unchecked entry expects a wrapper already in hand.
    (def (make-interface-method-contract stx self Interface signature checked?)
      (make-procedure-contract stx (cons [self (if checked? ': '::-) Interface] signature) checked? #f #t))

    ;; Translate a signature into ordered using clauses. For a quantified
    ;; argument, check the runtime representation that is available at entry. A
    ;; soft input supplies no guard. Keep predicates in source order since later
    ;; checks can depend on earlier arguments.
    (def (make-procedure-contract stx signature checked? (quantified? #f) (interface-call? #f))
      (def (procedure-result-check type)
        (and checked? interface-call?
             (alet* ((fn (resolve-type stx type))
                     (result (fn-result-domain fn))
                     (target (resolve-type stx result)))
               (and (not (erased-member? target))
                    (not (and (class-type-info? target) (memq (!class-type-id target) '(t void))))
                    [result (fn-forward-formals fn)]))))
      (def (residual-type sigil type)
        (and quantified? (free-identifier=? sigil #':)
             (let (decl (resolve-type stx type))
               (cond
                ((parametric-argument-representation decl)
                 (type-constructor-info-runtime (type-application-info-constructor decl)))
                ((nullable-template-argument decl)
                 => (lambda (view) [#'Maybe (template-info-backing (type-application-info-constructor view))]))
                (else #f)))))
      (def (contract-e id contract)
        (with-syntax ((id id))
          (syntax-case (normalized-formal-contract contract) (: :~ :- ::- := :^)
            ((:^ _ . _) #f)
            ((~ type . maybe-default)
             (or (free-identifier=? #'~ #'::-)
                 (free-identifier=? #'~ #':))
             (cond
              ((and (free-identifier=? #'~ #':) (procedure-result-check #'type))
               => (lambda (check)
                    (with-syntax (((target formals) check))
                      #'(id (begin (: id type) (check-procedure-result id target formals))
                            ::- type))))
              ((residual-type #'~ #'type)
               => (lambda (base)
                    (with-syntax ((base base))
                      (cond
                       ((applied-template? (resolve-type stx #'type))
                        (if checked?
                          (let* ((view (resolve-type stx #'type))
                                 (runtime (type-application-info-runtime view)))
                            (with-syntax ((view view)
                                          (family (type-application-info-id view))
                                          (pred (membership-predicate stx runtime)))
                              #'(id template: family pred view)))
                          #'(id ::- type)))
                       ((eq? quantified? 'dispatch)
                        ;; This check returns the original operand. Preserve
                        ;; its more precise type for the unchecked application.
                        (with-syntax ((pred (membership-predicate stx (resolve-type stx #'base))))
                          #'(id :~ pred)))
                       (checked? #'(id : base))
                       (else #'(id ::- base))))))
              ((not checked?) #'(id ::- type))
              ((and quantified? (free-identifier=? #'~ #':))
               (let (meta (resolve-type stx #'type))
                 (cond
                  ((type-parameter-info? meta)
                   (and (not (eq? quantified? 'dispatch)) #'(id ::- type)))
                  ((fn-type-info? meta)
                   (if (eq? quantified? 'dispatch) #'(id :~ procedure?) #'(id :~ procedure? ::- type)))
                  (else #'(id ~ type)))))
              (else #'(id ~ type))))
            ((:- type . maybe-default)
             (and (not (eq? quantified? 'dispatch)) #'(id :- type)))
            ((:~ predicate-expr ~ type . maybe-default)
             (or (free-identifier=? #'~ #'::-)
                 (free-identifier=? #'~ #':))
             (cond
              ((residual-type #'~ #'type)
               => (lambda (base)
                    (with-syntax ((base base))
                      (cond
                       ((eq? quantified? 'dispatch)
                        (with-syntax ((pred (membership-predicate stx (resolve-type stx #'base))))
                          #'(id :~ (lambda (value) (and (predicate-expr value) (pred value))))))
                       (checked? #'(id :~ predicate-expr : base))
                       (else #'(id ::- base))))))
              ((not checked?) #'(id ::- type))
              ((and quantified? (free-identifier=? #'~ #':)
                    (type-parameter-info? (resolve-type stx #'type)))
               (if (eq? quantified? 'dispatch)
                 #'(id :~ predicate-expr)
                 #'(id :~ predicate-expr ::- type)))
              (else #'(id :~ predicate-expr ~ type))))
            ((:~ predicate-expr :- type . maybe-default)
             (if checked?
               (if (eq? quantified? 'dispatch) #'(id :~ predicate-expr) #'(id :~ predicate-expr :- type))
               #'(id :- type)))
            ((:~ predicate-expr . maybe-default)
             (if checked?
               #'(id :~ predicate-expr)
               #'(id :- :t))))))

      (let loop ((rest signature) (result []))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (loop #'rest result))
          (((id default) . rest)
           (identifier? #'id)
           (loop #'rest result))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons (contract-e #'id #'contract) result)))
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons (contract-e #'id #'contract) result)))
          ((kw id . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest result))
          ((kw (id _) . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest result))
          ((kw (id default . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons (contract-e #'id #'contract) result)))
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest (cons (contract-e #'id #'contract) result)))
          (_ (reverse! (filter identity result))))))

    ;; Earlier arguments have already passed their contracts. Expose their
    ;; types to dotted expansion in the lifted predicate without checking again.
    (def (with-contract-helpers id expand (params []))
      (if (not (module-context? (current-expander-context)))
        (expand #f)
        (let ((marks (current-expander-marks)) (definitions []) (index 0))
          (def (lift name prior predicate)
            (set! index (fx+ index 1))
            (let* ((helper (stx-identifier id "@contract-" id "-" name "-" index))
                   (signature (filter stx-pair? prior))
                   (bindings (make-procedure-contract id signature #f))
                   (parameters (map (lambda (arg) (if (identifier? arg) arg (stx-car arg)))
                                    prior))
                   (check [predicate name])
                   (rhs [#'%#lambda [parameters ... name]
                          (if (null? bindings) check [#'using bindings check])])
                   ;; Helpers live outside the procedure's lexical scope.
                   ;; Rebind its type parameters for the earlier formals.
                   (body (syntax-local-unwrap
                          (if (null? params) rhs
                            (with-syntax (((param ...) (filter (lambda (p) (not (ellipsis? p))) params))
                                          (rhs rhs))
                              #'(let-syntax ((param (make-type-parameter-info)) ...) rhs))))))
              (parameterize ((current-expander-marks marks))
                (set! definitions
                  (cons [#'%#define-values [helper] (syntax-local-rewrap body)]
                        definitions))
                (core-quote-syntax helper))))
          (let (form (expand lift))
            (if (null? definitions) form
              [#'%#begin (reverse! definitions) ... form])))))

    ;; Compare method-local parameters by position. Give corresponding binders
    ;; the same fresh rigid type so a mere renaming cannot affect compatibility.
    (def (compatible-signatures? left right)
      (def (parameters sig)
        (match (syntax->list sig)
          ([_ _ _ params] (stx-map core-quote-syntax params))
          (_ [])))
      (let ((a (parameters left)) (b (parameters right)))
        (and (= (length a) (length b))
             (let (rigids (map (lambda (_) (make-type-parameter-info)) a))
               (parameterize ((current-type-bindings
                               (append (map cons a rigids) (map cons b rigids) (current-type-bindings))))
                 (compatible-method-domains? left right))))))

    ;; A shared selector needs a compatible call shape and contracts. Compare
    ;; positional arity and keyword sets before comparing the input domains and
    ;; the result promised to callers.
    (def (compatible-method-domains? left right)
      (let ((left (syntax->list left))
            (right (syntax->list right)))
        (let ((left-args (cadr left))
              (left-return (caddr left))
              (right-args (cadr right))
              (right-return (caddr right)))
          (let/cc return
            (let ((left-arity (signature-arity left-args))
                  (right-arity (signature-arity right-args)))
              (unless (equal? left-arity right-arity)
                (return #f)))
            (let ((left-kws (signature-keywords left-args))
                  (right-kws (signature-keywords right-args)))
              (unless (equal? left-kws right-kws)
                (return #f)))
            (let (((values left-positional-contract left-kw-contract)
                   (signature-type-contract left-args))
                  ((values right-positional-contract right-kw-contract)
                   (signature-type-contract right-args)))
              (let ((left-contract
                     (append left-positional-contract
                             (foldr (lambda (kwc r) (cons (cdr kwc) r))
                                    [] left-kw-contract)))
                    (right-contract
                     (append right-positional-contract
                             (foldr (lambda (kwc r) (cons (cdr kwc) r))
                                    [] right-kw-contract))))
                (unless (compatible-signature-type-contract? left-contract right-contract)
                  (return #f))))
            (unless (and (let ((a (result-predicate left-return)) (b (result-predicate right-return)))
                           (or (and (not a) (not b))
                               (and (identifier? a) (identifier? b) (free-identifier=? a b))))
                         (let ((left-return (or (result-domain left-return) #':t))
                               (right-return (or (result-domain right-return) #':t)))
                           (or (and (identifier? left-return) (identifier? right-return)
                                    (free-identifier=? left-return right-return))
                               (same-type? (resolve-type left left-return)
                                           (resolve-type right right-return)))))
              (return #f))
            #t))))

    (def (compatible-signature-type-contract? left right)
      (def (parts contract)
        (syntax-case (normalized-formal-contract contract) (:~)
          ((:~ pred _ T) (values #'pred #'T))
          ((:~ pred) (values #'pred #':t))
          ((_ T) (values #f #'T))
          (() (values #f #':t))))
      (def (compatible? a b)
        (let (((values pa ta) (parts a))
              ((values pb tb) (parts b)))
          (and (or (not pb)
                   (and pa (identifier? pa) (identifier? pb) (free-identifier=? pa pb))
                   (and pa (equal? pa pb)))
               (contract-type-subtype? ta tb))))
      (and (= (length left) (length right))
           (andmap compatible? left right)))

    ;; Inherited declarations can mention forward aliases. Compare unresolved
    ;; names by binding, and resolved declarations by their actual types.
    (def (contract-type-subtype? type-a type-b)
      (def (type-value spec)
        (resolve-type-expression spec spec #t))
      (def (subtype? a b exact?)
        (cond
         ((same-type? a b) #t)
         ((and (identifier? a) (identifier? b)) (free-identifier=? a b))
         ((and (class-type-info? b) (eq? (!class-type-id b) 't)) #t)
         ((union-type-info? a)
          (andmap (cut subtype? <> b #t) (union-type-info-members a)))
         ((union-type-info? b)
          (ormap (cut subtype? a <> #t) (union-type-info-members b)))
         ((and (class-type-info? a) (class-type-info? b))
          (ormap (lambda (super) (same-type? (type-value super) b))
            (!class-precedence-list a)))
         ((and (not exact?) (interface-info? a) (interface-info? b))
          (ormap (lambda (super) (same-type? (type-value super) b))
            (interface-info-interface-precedence-list a)))
         (else #f)))
      (cond
       ((not type-a) (not type-b))
       ((not type-b) #f)
       ((and (identifier? type-a) (identifier? type-b) (free-identifier=? type-a type-b)) #t)
       (else (subtype? (type-value type-a) (type-value type-b) #f))))

    (def (signature-type-contract signature)
      (let loop ((formals (procedure-arm-info-formals (procedure-arm signature #f)))
                 (positionals []) (keywords []))
        (match formals
          ([formal . rest]
           (let ((key (procedure-formal-info-keyword formal))
                 (contract (procedure-formal-info-contract formal)))
             (if key
               (loop rest positionals (cons (cons key contract) keywords))
               (loop rest (cons contract positionals) keywords))))
          ([] (values (reverse! positionals)
                      (list-sort (lambda (a b) (keyword<? (car a) (car b)))
                        keywords))))))

    (def (signature-arity spec)
      (let lp ((rest spec) (required 0) (optional 0))
        (syntax-case rest (:=)
          ((id . rest)
           (identifier? #'id)
           (lp #'rest (1+ required) optional))
          (((id default) . rest)
           (identifier? #'id)
           (lp #'rest required (1+ optional)))
          (((_ ... := default) . rest)
           (lp #'rest required (1+ optional)))
          (((id . _) . rest)
           (identifier? #'id)
           (lp #'rest (1+ required) optional))
          ((kw _ . rest)
           (stx-keyword? #'kw)
           (lp #'rest required optional))
          (id
           (identifier? #'id)
           [required optional '...])
          (()
           [required optional]))))

    (def (signature-keywords spec)
      (let lp ((rest spec) (keywords []))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (lp #'rest keywords))
          (((id . _) . rest)
           (identifier? #'id)
           (lp #'rest keywords))
          ((kw _ . rest)
           (stx-keyword? #'kw)
           (lp #'rest (cons (stx-e #'kw) keywords)))
          (_  (list-sort keyword<? keywords)))))

    (def (symbol<? x y)
      (string<? (symbol->string (stx-e x)) (symbol->string (stx-e y))))
    (def (keyword<? x y)
      (string<? (keyword->string (stx-e x)) (keyword->string (stx-e y)))))

  (defrule (interface . declaration)
    (define-interface #f . declaration))

  ;; Build the expansion-time interface information and the runtime layout from
  ;; one ordered collection of methods. The signatures-only path also serves the
  ;; verification of parameterized declarations.
  (defsyntax (define-interface stx)
    ;; Fresh lexical type names survive in the method's SSI. Scope them over
    ;; just this signature, even when two methods use the same parameter name.
    (def (scope-method header specs)
      (let loop ((tail specs) (before []))
        (syntax-case tail (@method =>)
          (((method {param ...} . args) => result . after)
           (begin
             (unless (and (stx-pair? #'(param ...)) (identifier-list? #'(param ...)))
               (raise-syntax-error #f "Expected method type parameters" stx #'(param ...)))
             (check-duplicate-identifiers #'(param ...) stx)
             (with-syntax* (((rigid ...) (gentemps #'(param ...)))
                            ((inputs output)
                             (stx-substitute (map cons #'(param ...) #'(rigid ...)) #'(args result)))
                            ((head ...) header)
                            ((before ...) (reverse before)))
               #'(begin
                   (defsyntax rigid (make-type-parameter-info)) ...
                   (head ... before ... (method . inputs) => output parameters: (rigid ...) . after)))))
          (((method {param ...} . args) . after)
           (loop #'((method {param ...} . args) => :t . after) before))
          ((item . rest) (loop #'rest (cons #'item before)))
          (() #f))))

    ;; Merge inherited and direct methods by selector. Sorting the result gives
    ;; the wrapper constructor and every call site the same offsets.
    (def (fold-methods mixin specs)
      (let* ((methods (fold-specs specs))
             (methods (fold-mixins mixin methods)))
        ;; processinng:
        ;; - verify method compatibility
        ;; - remove duplicates from mixins
        ;; - sort lexicographically
        (let lp ((rest methods) (methods []))
          (match rest
            ([method . rest]
             (cond
              ((find (lambda (other) (stx-eq? (stx-car method) (stx-car other))) rest)
               => (lambda (duplicate)
                    (if (compatible-signatures? duplicate method)
                      (lp rest methods)
                      (raise-syntax-error #f "invalid interface specification; incompatible method signatures" stx method duplicate))))
              (else
               (lp rest (cons method methods)))))
            (else
             (list-sort (lambda (x y) (symbol<? (stx-car x) (stx-car y)))
                        methods))))))

    (def (fold-mixins mixin methods)
      (foldl
        (lambda (mixin methods)
          (cond
           ((syntax-local-value mixin false)
            => (lambda (info)
                 (if (interface-info? info)
                   (foldl cons methods (map syntax-local-introduce (interface-info-interface-methods info)))
                   (raise-syntax-error #f "invalid mixin; not an interface type" stx mixin info))))
           (else
            (raise-syntax-error #f "invalid mixin; unknown type" stx mixin))))
        methods mixin))

    (def (fold-specs specs)
      (let loop ((rest specs) (methods []))
        (syntax-case rest (=>)
          (((id . args) => result parameters: (param ...) . rest)
           (begin
             (check-signature! stx #'args #'result)
             (loop #'rest (cons [#'id #'args #'result #'(param ...)] methods))))
          (((id . args) => return-type . rest)
           (identifier? #'id)
           (begin
             (check-signature! stx #'args #'return-type)
             (loop #'rest (cons [#'id #'args #'return-type] methods))))
          (((id . args) . rest)
           (identifier? #'id)
           (begin
             (check-signature! stx #'args #f)
             (loop #'rest (cons [#'id #'args (core-quote-syntax ':t)] methods))))
          (() methods)
          (bad (raise-syntax-error #f "invalid interface specification" stx #'bad)))))

    (def (make-method-defs Interface)
      (lambda (method prototype-call)
        (with-syntax ((Interface Interface) (method method) (prototype-call prototype-call))
          (syntax/loc stx
            (definterface-method Interface method prototype-call)))))

    (def (make-interface-namespace name)
      (let (ctx (current-expander-context))
        (if (module-context? ctx)
          (let (name (module-type-name name ctx))
            (cond
             ((module-context-ns ctx)
              => (lambda (ns) (make-symbol ns "::" name)))
             (else name)))
          (make-symbol (gensym name)))))

    ;; Try the current interface's namespaced selector first, then the mixins
    ;; that declare this method, in precedence order.
    (def (make-method-name-spec method-name namespace mixin)
      (let loop ((rest mixin) (result [(make-symbol namespace "::" method-name)]))
        (match rest
          ([info . rest]
           (if (find (lambda (ms) (eq? method-name (car ms)))
                     (interface-info-interface-methods info))
             (loop rest
                   (cons (make-symbol (interface-info-namespace info) "::" method-name)
                         result))
             (loop rest result)))
          (else
           (reverse! result)))))

    (syntax-case stx ()
      ((_ signatures: id hd spec ...)
       (or (scope-method #'(define-interface signatures: id hd) #'(spec ...))
           (with-syntax (((method ...)
                      (fold-methods (if (identifier? #'hd) [] (syntax->list (stx-cdr #'hd)))
                                    #'(spec ...))))
         #'(begin-syntax
             (def id
               (make-interface-method-specs
                (core-apply-user-macro (lambda (_) #'(method ...)) #'id
                  (current-expander-context) (current-expander-phi) 'apply-macro-expander)))))))
      ((_ mode hd spec ...)
       (or (identifier? #'hd)
           (identifier-list? #'hd))
       (or (scope-method #'(define-interface mode hd) #'(spec ...))
           (with-syntax* ((name (if (identifier? #'hd) #'hd (stx-car #'hd)))
                      (namespace (make-interface-namespace (stx-e #'name)))
                      (klass (stx-identifier #'name #'name "::t"))
                      (klass-quoted (core-quote-syntax #'klass))
                      (klass-type-id (make-class-type-id #'name))
                      (descriptor (stx-identifier #'name #'name "::interface"))
                      (make (stx-identifier #'name "make-" #'name))
                      (try-make (stx-identifier #'name "try-" #'name))
                      (predicate (stx-identifier #'name #'name "?"))
                      (instance-predicate (stx-identifier #'name "is-" #'name "?"))
                      ((values backing)
                       (syntax-case #'mode ()
                         ((instance: id) #'id)
                         (_ #f)))
                      (wrapper-super (if backing (!runtime-type-descriptor (syntax-local-value backing))
                                       #'interface-instance::t))
                      ((values abstract?)
                       (syntax-case #'mode () ((template: _) #t) (_ #f)))
                      (final? (not abstract?))
                      ((mixin ...)
                       (cond (backing [backing])
                             ((identifier? #'hd) [])
                             (else (syntax->list (stx-cdr #'hd)))))
                      ;; Specialize inherited signatures through the applied parents.
                      ;; Implementations still follow the concrete interface's sole backing mixin.
                      ((method ...)
                       (fold-methods (if (identifier? #'hd) [] (syntax->list (stx-cdr #'hd)))
                                     #'(spec ...)))
                      ((method-name ...)
                       (map stx-car #'(method ...)))
                      ((mixin-precedence-list ...)
                       (interface-mixin->precedence-list #'(mixin ...)))
                      ((values linearized-mixins)
                       (map syntax-local-value #'(mixin-precedence-list ...)))
                      ((info-constructor option ...)
                       (syntax-case #'mode ()
                         ((template: signatures)
                          #'(make-template-interface-info method-signatures: signatures))
                         ((instance: _) #'(make-instantiated-interface-info))
                         (_ #'(make-interface-info))))
                      ((method-name-spec ...)
                       (map (cut make-method-name-spec <> (stx-e #'namespace) linearized-mixins)
                            (map stx-e #'(method-name ...))))
                      ((method-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name "::" #'name "-" method-name))
                            #'(method-name ...)))
                      ((unchecked-method-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name "__" #'name "-" method-name))
                            #'(method-name ...)))
                      ((macro-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name #'name "-" method-name))
                            #'(method-name ...)))
                      ((unchecked-macro-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name "&" #'name "-" method-name))
                            #'(method-name ...)))
                      ((prototype-call ...)
                       (map (lambda (method)
                              (stx-identifier #'name "@" #'name "-" method "-prototype"))
                         #'(method-name ...)))
                      ((defmethod-impl ...)
                       (map (make-method-defs #'name)
                         #'(method ...) #'(prototype-call ...)))
                      (defdescriptor
                        #'(def descriptor
                            (begin-annotation (@interface klass-quoted (method-name ...))
                              (make-interface-descriptor klass '(method-name-spec ...))))) ; constructor (none)
                      ((direct-slot ...) (if backing [] #'(method-name ...)))
                      (class-properties (if abstract? '((abstract: . #t) (struct: . #t))
                                          '((final: . #t) (struct: . #t))))
                      ((abstract-decl ...)
                       (if abstract? #'((%#bind-runtime-properties! (klass) (abstract: #t))) #'()))
                      (defklass
                        #'(def klass
                            (begin-annotation (@mop.class klass-type-id
                                                          (wrapper-super)
                                                          (direct-slot ...)
                                                          #f #t final? #f)
                              (make-class-type 'klass-type-id ; type id
                                               'name          ; name
                                               [wrapper-super]
                                               '(direct-slot ...)
                                               'class-properties
                                               #f))))
                      (putdesc
                       #'(class-type-properties-put! klass interface-descriptor: descriptor))
                      (defmake
                        #'(def (make obj)
                            (begin-annotation (@effect cast)
                              (begin-annotation (@return klass-quoted)
                                (with-formal-bindings ((obj : :t)) #t
                                  (cast descriptor obj))))))
                      (deftry-make
                        #'(def (try-make obj)
                            (begin-annotation (@effect cast)
                              (begin-annotation (@return (nullable klass-quoted))
                                (with-formal-bindings ((obj : :t)) #t
                                  (begin-annotation (@type (nullable klass-quoted))
                                    (try-cast descriptor obj)))))))
                      (instance-test (if abstract? #'struct-instance? #'direct-instance?))
                      (defpred
                        #'(def predicate
                            (begin-annotation (@interface.predicate klass-quoted)
                              (lambda (obj)
                                (instance-test klass obj)))))
                      (defpred-instance
                        #'(def (instance-predicate obj)
                            (and (satisfies? descriptor obj) #t)))
                      (definfo
                        #'(defsyntax name
                            (info-constructor option ...
                             name: 'name
                             type-identifier: (quote-syntax name)
                             type-descriptor: (quote-syntax klass)
                             id: 'klass-type-id
                             namespace: 'namespace
                             interface-mixin: [(quote-syntax mixin) ...]
                             interface-precedence-list: [(quote-syntax mixin-precedence-list) ...]
                             interface-methods:
                             (make-interface-method-specs
                              (core-apply-user-macro (lambda (_) #'(method ...)) #'name
                                (current-expander-context) (current-expander-phi)
                                'apply-macro-expander))
                             interface-descriptor: (quote-syntax descriptor)
                             instance-constructor: (quote-syntax make)
                             instance-try-constructor: (quote-syntax try-make)
                             instance-predicate: (quote-syntax predicate)
                             instance-satisfies-predicate: (quote-syntax instance-predicate)
                             implementation-methods: [(quote-syntax method-impl-name) ...]
                             unchecked-implementation-methods: [(quote-syntax unchecked-method-impl-name) ...]
                             implementation-macros: [(quote-syntax macro-impl-name) ...]
                             unchecked-implementation-macros: [(quote-syntax unchecked-macro-impl-name) ...]
                             prototype-call-macros: [(quote-syntax prototype-call) ...]))))
         #'(begin defklass abstract-decl ... defdescriptor putdesc defmake deftry-make defpred defpred-instance definfo
                  (%#bind-runtime-properties! (predicate)
                    (type: (make-instance-predicate-type-info
                            meta: (declaration-type-value (quote-syntax name)))))
                  (%#bind-runtime-properties! (instance-predicate)
                    (type: (make-interface-satisfiability-predicate-type-info
                            meta: (declaration-type-value (quote-syntax name)))))
                  defmethod-impl ...))))))

  ;; Resolve a domain checker through the concrete receiver. The family and
  ;; domain index identify a method installed by link-template.
  (defsyntax (template-input-check stx)
    (syntax-case stx ()
      ((_ owner (family arg ...) index)
       (let (applied (resolve-type stx #'(family arg ...)))
         (unless (applied-template? applied)
           (raise-syntax-error #f "Expected a template application" stx #'(family arg ...)))
         (with-syntax ((id (type-application-info-id applied)))
           #'(template-input-check owner id index))))
      ((_ owner family index)
       (with-syntax ((selector (template-check-selector (stx-e #'family) (stx-e #'index))))
         ;; Only retrieval of the captured checker is pure.
         #'(let (obj owner)
             (begin-annotation (@effect pure)
               (call-method obj 'selector)))))))

  ;; Wrap the procedure without calling it. Check its result when invoked, using
  ;; a fixed-arity lambda whenever the formals are known.
  (defrules wrap-procedure-result ()
    ((_ (arg ...) proc check extra ...)
     (lambda (arg ...) (check (proc arg ...) extra ...)))
    ((_ #f proc check extra ...)
     (lambda args (check (apply proc args) extra ...))))

  ;; Mark the whole wrapper so a proof of the procedure's result can eliminate
  ;; the allocation as well as the check.
  (defsyntax (check-procedure-result stx)
    (syntax-case stx ()
      ((_ value type formals)
       (with-syntax ((target (resolve-type stx #'type)))
         #'(begin-annotation (@procedure-result target)
             (let (proc value) (wrap-procedure-result formals proc : type)))))))

  ;; Only an unresolved input contract needs to consult the concrete instance.
  (defrules template-argument ()
    ((_ wrapper family (result: index) value formals)
     (begin-annotation (@template-procedure-result family index)
       (let ((owner wrapper) (candidate value))
         (let (check (template-input-check owner family index))
           (if (eq? check identity) candidate
             (wrap-procedure-result formals candidate check))))))
    ((_ wrapper family index value)
     (begin-annotation (@template-argument family index)
       (let ((owner wrapper) (candidate value))
         ((template-input-check owner family index)
          candidate)))))

  ;; Run checks in order and rebind the argument to the value returned by each
  ;; check. A nullable owner can impose its contract only when present.
  (defrules with-template-inputs ()
    ((_ () body) body)
    ((_ (((owner) family index id backing ...) rest ...) body)
     (let (id (if owner (template-argument owner family index id backing ...) id))
       (with-template-inputs (rest ...) body)))
    ((_ ((owner family index id backing ...) rest ...) body)
     (let (id (template-argument owner family index id backing ...))
       (with-template-inputs (rest ...) body))))

  ;; Make the relationship between each checked value and its owner visible to
  ;; the proof pass. Membership in the same family alone does not relate two
  ;; owners' arguments.
  (defsyntax (assume-template-inputs stx)
    (syntax-case stx ()
      ((_ () body) #'body)
      ((_ (relation ...) body)
       ;; An interface cast can adapt its operand. If several wrappers
       ;; constrain the same input, its last cast supplies the value in scope.
       (let (relations
             (foldr (lambda (r rest)
                      (let (id (stx-list-ref r 3))
                        (if (ormap (lambda (other) (free-identifier=? id (stx-list-ref other 3))) rest)
                          rest (cons r rest))))
                    [] (syntax->list #'(relation ...))))
         ;; An absent owner established no input contract at entry.
         (with-syntax* ((((owner family index id . _) ...)
                         (filter (lambda (r) (identifier? (stx-car r))) relations))
                        ((receiver ...) (map core-quote-syntax #'(owner ...)))
                        ((value ...) (map core-quote-syntax #'(id ...))))
           #'(begin-annotation (@template-inputs (receiver family index value) ...) body))))))

  (begin-syntax

    ;; For a qualified call such as (obj.Reader::read ...), obtain the prototype
    ;; and its receiver together. This gives direct access to the method field
    ;; even when the caller starts with a raw implementation.
    (def (make-prototype-call-expander descriptor offset signature contract return)
      (with-syntax* ((descriptor descriptor)
                     (offset offset)
                     (contract contract)
                     (return return)
                     (in (signature-arguments-in signature))
                     ((out ...) (signature-arguments-out signature))
                     (call (if (stx-list? #'in)
                             #'(implementation receiver out ...)
                             #'(apply implementation receiver out ...))))
        (lambda (stx)
          (syntax-case stx ()
            ((_ . actuals)
             #'(with-dispatch-arguments ((self . in) actuals)
                 (let ((values prototype receiver) (resolve-interface-prototype descriptor self))
                   (using contract
                     (let (implementation (##unchecked-structure-ref prototype offset #f #f))
                       (dispatch-result call return))))))))))

    ;; One syntax binding serves both uses. A reference produces the procedure
    ;; as a value. An application expands the dispatch body at the use site.
    (def (make-dispatch-expander proc formals body)
      (lambda (stx)
        (if (identifier? stx) proc
            (cons* (quote-syntax with-dispatch-arguments)
                   [formals (stx-cdr stx)] body))))

    ;; The contract is resolved in the defining module. Build the common dispatch
    ;; syntax here so every exported method need only quote its own operands.
    (def (make-interface-dispatch-expander proc interface method in return contract quantified-entry)
      (with-syntax* ((Interface interface)
                     (method method)
                     (self (genident 'self))
                     (return return)
                     ((out ...) (signature-arguments-out in))
                     ((entry ...) (if quantified-entry [quantified-entry] []))
                     (dispatch
                      (if (stx-list? in)
                        #'(interface-dispatch-method Interface method (self out ...) entry ...)
                        (with-syntax (((fixed ... tail) #'(out ...)))
                          #'(interface-dispatch-method Interface method (self fixed ... :: tail) entry ...))))
                     (invoke (cond
                              ((not quantified-entry) #'(dispatch-result dispatch return))
                              ((result-predicate #'return)
                               => (lambda (pred)
                                    (with-syntax ((pred pred)) #'(dispatch-result dispatch (:~ pred)))))
                              (else #'dispatch))))
        (make-dispatch-expander proc (cons #'self in)
          [(if contract
             (with-syntax (((check ...) contract))
               #'(using ((self : Interface) check ...) invoke))
             #'invoke)]))))

  ;; Each method exposes callable procedures as well as application macros.
  ;; Keeping the common transformer in this module avoids emitting a copy of the
  ;; dispatch expander for every method in a client module.
  ;; syntax for defining interface (extension) methods
  (defsyntax (definterface-method stx)

    ;; An erased formal can still have a predicate. Run it and let the slot's
    ;; quantified signature see the actual operand type through the check.
    (def (preserve-erased-argument check)
      (syntax-case check (: :~ :- ::- :t)
        ((id sigil :t) (member #'sigil '(: :- ::-) free-identifier=?) #f)
        ((id :~ pred sigil :t) (member #'sigil '(: :- ::-) free-identifier=?) #'(id :~ pred))
        (_ check)))

    ;; Keep a macro on the unchecked entry too. A direct unchecked call
    ;; can unpack the wrapper in place, while a first-class reference still
    ;; needs the actual procedure.
    (def (make-unchecked-method-def Interface unchecked-method-name unchecked-macro-name method signature return declaration)
      (with-syntax* ((Interface        Interface)
                     (unchecked-method unchecked-method-name)
                     (unchecked-macro  unchecked-macro-name)
                     (method           method)
                     (return           return)
                     (signature        signature)
                     ($self            (syntax-local-temp 'self))
                     (decl             declaration)
                     (((in ...) tail)  (signature-arguments-in-split #'signature))
                     ((out ...)        (signature-arguments-out #'signature)))
        (if (stx-null? #'tail)
          (syntax/loc stx
            (define-values (unchecked-method)
              (lambda ($self in ...)
                (with-interface-method-signature $self (Interface signature return #f) dispatch-result
                  (interface-dispatch-method Interface method ($self out ...))))
              macro: unchecked-macro type: decl))
          (with-syntax (((out ... tail-out) #'(out ...)))
            (syntax/loc stx
              (define-values (unchecked-method)
                (lambda ($self in ... . tail)
                  (with-interface-method-signature $self (Interface signature return #f) dispatch-result
                    (interface-dispatch-method Interface method ($self out ... :: tail-out))))
                macro: unchecked-macro type: decl))))))

    ;; Generate the public procedure with its argument checks and attach the
    ;; direct-call transformer to the same binding.
    (def (make-checked-method-def Interface checked-method-name checked-macro-name unchecked-method-name method signature return declaration)
      (with-syntax* ((Interface        Interface)
                     (checked-method   checked-method-name)
                     (checked-macro    checked-macro-name)
                     (unchecked-method unchecked-method-name)
                     (method           method)
                     (signature        signature)
                     (return           return)
                     ($self            (syntax-local-temp 'self))
                     (decl             declaration)
                     ((option ...)     (if checked-macro-name [macro: checked-macro-name] []))
                     (((in ...) tail)  (signature-arguments-in-split #'signature))
                     ((out ...)        (signature-arguments-out #'signature)))
        (if (stx-null? #'tail)
          (syntax/loc stx
            (define-values (checked-method)
              (lambda ($self in ...)
                (with-interface-method-signature $self (Interface signature return unchecked-method) dispatch-result
                  (interface-dispatch-method Interface method ($self out ...))))
              option ... type: decl
              unchecked-entry: (quote-syntax unchecked-method)))
          (with-syntax (((out ... tail-out) #'(out ...)))
            (syntax/loc stx
              (define-values (checked-method)
                (lambda ($self in ... . tail)
                  (with-interface-method-signature $self (Interface signature return unchecked-method) dispatch-result
                    (interface-dispatch-method Interface method ($self out ... :: tail-out))))
                option ... type: decl
                unchecked-entry: (quote-syntax unchecked-method)))))))

      (syntax-case stx ()
        ((_ Interface (method signature return (param ...)) prototype-call)
         ;; Dispatch has one erased implementation. Its two procedure bindings
         ;; publish the quantified signature so each caller instantiates it anew.
         (with-contract-helpers #'method
           (lambda (lift)
             (let ((values c u) (method-type-reprs (genident 'self) #'Interface #'method #'signature #'return lift))
               (with-syntax (((inputs output)
                              (stx-substitute (map (lambda (p) (cons p #':t)) #'(param ...))
                                              #'(signature return)))
                             (checked c) (unchecked u)
                             (names (signature-syntax-repr (capture-signature-syntax #'(param ...)) #f)))
                 #'(definterface-method Interface (method inputs output) prototype-call
                     (restore-quantified-type names checked)
                     (restore-quantified-type names unchecked)))))))
        ((_ Interface (method signature return) prototype-call . supplied)
         (and (syntax-local-interface-info? #'Interface)
              (identifier? #'method))
         (let* ((info (syntax-local-value #'Interface))
                (interface-name (interface-info-name info))
                (method-name
                 (stx-identifier #'Interface interface-name "-" #'method))
                (checked-macro-name method-name)
                (unchecked-macro-name
                 (stx-identifier #'Interface "&"  method-name))
                (checked-method-name
                 (stx-identifier #'Interface "::" method-name))
                (unchecked-method-name
                 (stx-identifier #'Interface "__" method-name))
                (method-id (stx-e #'method)))
           (check-signature! stx #'signature #'return)
           (with-contract-helpers method-name
             (lambda (lift)
               (define-values (checked-decl unchecked-decl)
                 (if (stx-pair? #'supplied)
                   (values (stx-car #'supplied) (stx-list-ref #'supplied 1))
                   (method-type-reprs (syntax-local-temp 'self) #'Interface method-id #'signature #'return lift)))
               (with-syntax* ((in (signature-arguments-in #'signature))
                              (contract (let (checks (make-procedure-contract stx #'signature #t #f #t))
                                          (if (stx-pair? #'supplied)
                                            (filter-map preserve-erased-argument checks)
                                            checks)))
                              (checked-macro checked-macro-name)
                              (unchecked-macro unchecked-macro-name)
                              (checked-method checked-method-name)
                              (unchecked-method unchecked-method-name)
                              (entry (if (stx-pair? #'supplied) #'(quote-syntax unchecked-method) #f))
                              (defprototype-macro
                                (with-syntax ((descriptor (interface-info-interface-descriptor info))
                                              (offset (interface-info-method-offset info method-id)))
                                  #'(defsyntax prototype-call
                                      (make-prototype-call-expander #'descriptor offset #'in #'contract #'return))))
                              (defunchecked-macro
                                #'(defsyntax unchecked-macro
                                    (make-interface-dispatch-expander #'unchecked-method #'Interface #'method
                                                                      #'in #'return #f entry)))
                              (defchecked-macro
                                #'(defsyntax checked-macro
                                    (make-interface-dispatch-expander #'checked-method #'Interface #'method
                                                                      #'in #'return #'contract entry)))
                              (defunchecked-method
                                (make-unchecked-method-def
                                 #'Interface
                                 unchecked-method-name
                                 unchecked-macro-name
                                 method-id
                                 #'signature
                                 #'return unchecked-decl))
                              (defchecked-method
                                (make-checked-method-def
                                 #'Interface
                                 checked-method-name
                                 checked-macro-name
                                 unchecked-method-name
                                 method-id
                                 #'signature
                                 #'return checked-decl)))
                 #'(begin defprototype-macro defunchecked-macro defchecked-macro
                          defunchecked-method defchecked-method))))))))

  ;; The receiver must already be a wrapper at this point. Load its object from
  ;; field 1 and the implementation from the method's fixed offset. The
  ;; implementation receives the object as its first argument.
  (defsyntax (interface-dispatch-method stx)
    ;; The slot takes the raw object where the procedure entry takes a wrapper.
    ;; Keep the same quantified arguments and result for the indirect call.
    (def (implementation-type entry object)
      (let* ((decl (runtime-binding-type (resolve-identifier entry)))
             (arm (car (lambda-type-info-arms (quantified-type-info-signature decl))))
             (receiver (make-procedure-formal-info object 'required #f []))
             (raw-arm (make-procedure-arm-info (cons receiver (cdr (procedure-arm-info-formals arm)))
                                               (procedure-arm-info-result arm))))
        (make-quantified-type-info bindings: (quantified-type-info-bindings decl)
                                   signature: (make-fn-type-info arms: [raw-arm]))))

    (syntax-case stx ()
      ((_ Interface method (self . args) . entry)
       (let* ((info (syntax-local-value #'Interface))
              (offset (or (interface-info-method-offset info (stx-e #'method))
                          (raise-syntax-error #f "unknown interface method" #'Interface #'method))))
         (with-syntax* ((instance::t (!runtime-type-descriptor info))
                        (self-quoted (core-quote-syntax #'self))
                        ($object (syntax-local-temp 'object))
                        ($method (syntax-local-temp 'method))
                        (offset offset)
                        (read-method #'(##unchecked-structure-ref self offset #f 'method))
                        (implementation
                         (if (stx-null? #'entry) #'read-method
                           (with-syntax ((target (implementation-type (stx-car #'entry) #'$object)))
                             #'(begin-annotation (@type target) read-method))))
                        (invoke (syntax-case #'args ()
                                  ((arg ... :: rest) #'(##apply $method $object arg ... rest))
                                  ((arg ...) #'($method $object arg ...)))))
           #'(begin-annotation (@interface-dispatch instance::t method self-quoted)
               (let ()
                 (declare (not safe))
                 (let (($object (##unchecked-structure-ref self 1 #f 'method))
                       ($method implementation))
                   invoke))))))))

  (defrule (defdispatch-rule (macro . in) lift: proc body rest ...)
    (defsyntax macro
      (make-dispatch-expander #'proc #'in #'(body rest ...))))

  ;; Bind the actual expressions once, then match positional, optional, keyword
  ;; and rest arguments to the formals used by the dispatch body.
  (defsyntax (with-dispatch-arguments stx)
    (def (explode sig)
      (let loop ((rest sig) (required []) (optional []) (keywords []))
        (syntax-case rest ()
          ((key spec . rest)
           (stx-keyword? #'key)
           (let (key (stx-e #'key))
             (if (memq key keywords)
               (raise-syntax-error #f "bad signature: duplicate keyword" stx key)
               (loop #'rest required optional (cons* #'spec key keywords)))))
          (((id default) . rest)
           (identifier? #'id)
           (if (null? keywords)
             (loop #'rest required (cons [#'id #'default] optional) keywords)
             (raise-syntax-error #f "bad signature: optional after keyword" stx #'id)))
          ((id . rest)
           (identifier? #'id)
           (if (null? optional)
             (loop #'rest (cons #'id required) optional keywords)
             (raise-syntax-error #f "bad signature: required argument after optionals" stx #'id)))
          (tail
           (let (tail
                 (cond
                  ((identifier? #'tail) #'tail)
                  ((stx-null? #'tail)  [])
                  (else
                   (raise-syntax-error #f "bad signature: invalid tail" stx #'tail))))
             (values
              (reverse! required)
              (reverse! optional)
              (reverse! keywords)
              tail))))))

    (syntax-case stx ()
      ((_ (sig (arg ...)) body rest ...)
       (let ((values required optional keywords tail)
             (explode #'sig))

         (def (implode bindings)
           (with-syntax ((bind (reverse! bindings)))
             #'(let* bind body rest ...)))

         (def (pack-tail bindings rest)
           (if (null? tail)
             (if (null? rest)
               bindings
               (raise-syntax-error #f "unexpected arguments" stx rest))
             (if (null? rest)
               (cons [tail '(quote ())] bindings)
               (cons [tail (cons 'list rest)] bindings))))

         (def (implode-tail bindings rest)
           (implode (pack-tail bindings rest)))

         (def (implode-keywords-tail bindings fullfilled rest)
           (let loop ((keywords-rest keywords) (bindings bindings))
             (match keywords-rest
               ([key spec . keywords-rest]
                (if (memq key fullfilled)
                  (loop keywords-rest bindings)
                  (if (stx-list? spec)
                    (loop keywords-rest (cons spec bindings))
                    (raise-syntax-error #f "missing value for required keyword" stx key))))
               (else
                (implode-tail bindings rest)))))

         (def (implode-keywords bindings args-rest)
           (let loop ((args-rest args-rest)
                      (fullfilled [])
                      (bindings bindings))
             (match args-rest
               ([first . rest]
                (if (stx-keyword? first)
                  (let (key (stx-e first))
                    (cond
                     ((memq key fullfilled)
                      (raise-syntax-error #f "duplicate keyword" stx first))
                     ((pgetq key keywords)
                      => (lambda (spec)
                           (match rest
                             ([arg . args-rest]
                              (let* ((id (if (stx-list? spec) (stx-car spec) spec))
                                     (bindings (cons [id arg] bindings)))
                                (loop args-rest (cons key fullfilled) bindings)))
                             (else
                              (raise-syntax-error #f "missing value for keyword argument" stx first)))))
                     (else
                      (raise-syntax-error #f "unexpected keyword" stx first))))
                  ;; no more keyword call args
                  (implode-keywords-tail bindings fullfilled args-rest)))
               (else
                ;; no more call args
                (implode-keywords-tail bindings fullfilled [])))))

         ;; process positionals first
         (let loop ((required-rest required)
                    (args-rest    #'(arg ...))
                    (bindings    []))
           (match required-rest
             ([id . required-rest]
              (match args-rest
                ([arg . args-rest]
                 (if (and (stx-keyword? arg) (not (null? keywords)))
                   (raise-syntax-error #f "keyword argument instead of positional argument" stx arg id)
                   (let (bindings (cons [id arg] bindings))
                     (loop required-rest args-rest bindings))))
                (else
                 (raise-syntax-error #f "missing required argument" stx id))))
             (else
              ;; no more required arguments, process optionals
              (let loop ((args-rest args-rest) (optional-rest optional) (bindings bindings))
                (match optional-rest
                  ;; we have more optionals
                  ([next . rest]
                   (match args-rest
                     ([arg . args-rest*]
                      (if (and (pair? keywords) (stx-keyword? arg))
                        ;; keyword arguments start
                        (let (bindings (fold cons bindings optional-rest))
                          (implode-keywords bindings args-rest))
                        ;; an optional argument
                        (let (bindings (cons [(car next) arg] bindings))
                          (loop args-rest* rest bindings))))
                     (else
                      ;; no more call arguments
                      (let (bindings (fold cons bindings optional-rest))
                        (implode-keywords bindings [])))))
                  ;; A positional rest parameter receives literal keywords as data.
                  (else
                   (if (null? keywords)
                     (implode-tail bindings args-rest)
                     (implode-keywords bindings args-rest))))))))))))

  ;; An extension method adds a procedure over an existing interface without
  ;; adding a field to its wrappers. It can therefore live in a different module
  ;; from the interface declaration.
  (defsyntax-case define-interface-extension (=>)
    ((_ Interface (method self . signature) => return body ...)
     (syntax-local-interface-info? #'Interface)
     (let* ((info           (syntax-local-value #'Interface))
            (interface-name (interface-info-name info)))
       (with-identifiers ((method-name      #'method interface-name "-" #'method)
                          (unchecked-macro  #'method "&"  #'method-name)
                          (checked-method   #'method "::" #'method-name)
                          (unchecked-method #'method "__" #'method-name))
         (with-contract-helpers #'method-name
           (lambda (lift)
             (define-values (checked-declaration unchecked-declaration)
               (method-type-reprs #'self #'Interface #'method #'signature #'return lift #t))
             (with-syntax ((((in ...) tail)    (signature-arguments-in-split #'signature))
                           ((out ...)          (signature-arguments-out #'signature))
                           (checked-contract   (make-interface-method-contract stx #'self #'Interface #'signature #t))
                           (unchecked-contract (make-interface-method-contract stx #'self #'Interface #'signature #f))
                           (checked-macro      #'method-name)
                           (checked-decl       checked-declaration)
                           (unchecked-decl     unchecked-declaration))
               (if (stx-null? #'tail)
                 #'(begin
                     (defdispatch-rule (unchecked-macro self in ...)
                       lift: unchecked-method
                       (using unchecked-contract
                         (unchecked-method self out ...)))
                     (defdispatch-rule (checked-macro self in ...)
                       lift: checked-method
                       (using checked-contract
                         (unchecked-method self out ...)))
                     (def (unchecked-method self in ...)
                       (with-interface-unchecked-method-signature self (Interface signature return)
                         body ...))
                     (%#bind-runtime-properties! (unchecked-method) (type: unchecked-decl))
                     (define-values (checked-method)
                       (lambda (self in ...)
                         (with-interface-checked-method-signature self (Interface signature return unchecked-method)
                           (unchecked-method self out ...)))
                       macro: checked-macro type: checked-decl
                       extension: (register-interface-extension!
                                    (quote-syntax Interface) 'method (quote-syntax checked-method))
                       unchecked-entry: (quote-syntax unchecked-method)))
                 (with-syntax (((out ... tail-out) #'(out ...)))
                   #'(begin
                       (defdispatch-rule (unchecked-macro self in ... . tail)
                         lift: unchecked-method
                         (using unchecked-contract
                           (apply unchecked-method self out ... tail-out)))
                       (defdispatch-rule (checked-macro self in ... . tail)
                         lift: checked-method
                         (using checked-contract
                           (apply unchecked-method self out ... tail-out)))
                       (def (unchecked-method self in ... . tail)
                         (with-interface-unchecked-method-signature self (Interface signature return)
                           body ...))
                       (%#bind-runtime-properties! (unchecked-method) (type: unchecked-decl))
                       (define-values (checked-method)
                         (lambda (self in ... . tail)
                           (with-interface-checked-method-signature self (Interface signature return unchecked-method)
                             (apply unchecked-method self out ... tail-out)))
                         macro: checked-macro type: checked-decl
                         extension: (register-interface-extension!
                                      (quote-syntax Interface) 'method (quote-syntax checked-method))
                         unchecked-entry: (quote-syntax unchecked-method)))))))))))
    ((_ Interface (method self . signature) => return body ...)
     (raise-syntax-error #f "Expected an interface" stx #'Interface))
    ((_ Interface (method self . signature) body ...)
     #'(define-interface-extension Interface (method self . signature) => #f body ...)))

  ;; Remember the complete predicate expression on the formal. The compiler
  ;; can check its nominal component independently, but must retain the
  ;; checked entry until it can prove the predicate as well.
  (begin-syntax
    (defmethod {:argument-type procedure-formal-info}
      (lambda (formal project)
        (def (declared-type)
          (alet (type (runtime-binding-type (resolve-identifier (procedure-formal-info-name formal))))
            (project type)))
        (def (domain contract)
          (syntax-case contract (:~ :- ::- :^)
            ((:^ _)
             (let (binding (resolve-identifier (procedure-formal-info-name formal)))
               ['soft (project (pgetq soft-type: (binding-properties binding)))]))
            ((:~ pred . tail) ['refined (or (domain #'tail) 't::t)])
            ((:- _) 't::t)
            ((::- _) 't::t)
            (() #f)
            (_ (declared-type))))
        (domain (procedure-formal-info-contract formal)))))

  ;; The incoming binding describes a caller obligation. After using has
  ;; checked or adapted the value, its body may see a different binding.
  ;; Attach the declaration there too, so expansion and set! see the contract.
  (defsyntax (with-formal-bindings stx)
    (def (declarations arg incoming? rest)
      (let (contract (normalized-formal-contract (procedure-formal-info-contract arg)))
        (if (stx-null? contract) rest
          (let* (((values pred refinement)
                  (syntax-case contract (:~)
                    ((:~ p . tail) (values #'p #'tail))
                    (_ (values #f contract))))
                 (name (procedure-formal-info-name arg))
                 (decl (syntax-case refinement ()
                         ((_ T) (resolve-type stx #'T))
                         (() #f)))
                 ;; The shared entry checks only the representation. Keep the
                 ;; original family for proving what a checked read returns.
                 (base (and (eq? incoming? 'quantified:) decl
                            (free-identifier=? (stx-car refinement) #':)
                            (not (applied-template? decl))
                            (parametric-argument-representation decl))))
            (with-syntax ((id name)
                          ((property ...)
                           (append (if (eq? incoming? 'quantified:) '(quantified-input: #t) [])
                                   (if base [erased-type: [#'quote decl]] [])
                                   (if (and incoming? (free-identifier=? (stx-car contract) #':-))
                                     '(asserted-input: #t) [])
                                   (if (unqualified-volatile-contract (procedure-formal-info-contract arg))
                                     '(volatile: #t) [])))
                          (type (or base decl))
                          (formal (make-procedure-formal-info
                                   (core-quote-syntax name)
                                   (procedure-formal-info-kind arg)
                                   (procedure-formal-info-keyword arg)
                                   (capture-signature-syntax contract))))
              (cond
               ((free-identifier=? (stx-car contract) #':^)
                (cons #'(%#bind-runtime-properties! (id) (formal: 'formal soft-type: 'type)) rest))
               ((and (not (eq? incoming? #t)) pred)
                (with-syntax ((check (genident name)) (pred pred))
                  (cons* #'(defrules check () (_ (lambda (value) (:~ value pred))))
                         #'(%#bind-runtime-properties! (id)
                             (formal: 'formal type: 'type property ... check-assignment: (quote-syntax check)))
                         rest)))
               (else
                (cons #'(%#bind-runtime-properties! (id) (formal: 'formal type: 'type property ...))
                      rest))))))))

    (syntax-case stx ()
      ((_ signature incoming? body ...)
       (let* ((arm (procedure-arm #'signature #f))
              (decls (foldr (cut declarations <> (stx-e #'incoming?) <>)
                            [] (procedure-arm-info-formals arm))))
         (if (null? decls)
           #'(let () body ...)
           (with-syntax (((decl ...) decls))
             #'(let () decl ... (let () body ...))))))))

  ;; Annotate the result around the complete method entry. Bind incoming formals
  ;; before the contract and the checked or adapted names inside it.
  (defsyntax-case with-interface-method-signature ()
    ((_ self (Interface signature return unchecked-proc) result-form body ...)
     (let (checked? (and (stx-e #'unchecked-proc) #t))
       (with-syntax ((return-type (resolve-return-type->type-descriptor stx #'return))
                     (contract (make-interface-method-contract stx
                                 #'self #'Interface #'signature checked?))
                     (args (cons #'(self : Interface) #'signature)))
         #'(begin-annotation (@return return-type)
             (with-formal-bindings args #t
               (result-form
                 (using contract (with-formal-bindings args #f body ...))
                 return)))))))

  ;; The checked entry checks its inputs and calls the unchecked entry, which
  ;; runs the body once and enforces the result contract there.
  (defrule (checked-entry-result expr return) expr)

  (defrule (with-interface-checked-method-signature self (Interface signature return unchecked-method)
             body ...)
    (with-interface-method-signature self (Interface signature return unchecked-method) checked-entry-result body ...))

  (defrule (with-interface-unchecked-method-signature self (Interface signature return)
             body ...)
    (with-interface-method-signature self (Interface signature return #f) return-contract body ...))

  ;; Export the descriptor, constructors, tests and method bindings as a group.
  ;; Include their application macros so clients can expand direct calls. The
  ;; unchecked entries can be withheld with unchecked: #f.
  (defsyntax-for-export (interface-out stx)
    (def (expand body unchecked?)
      (syntax-case body ()
        ((id ...)
         (identifier-list? #'(id ...))
         (let lp ((rest #'(id ...)) (ids []))
           (syntax-case rest ()
             ((id . rest)
              (let (info (syntax-local-value #'id false))
                (unless (interface-info? info)
                  (raise-syntax-error #f "not an interface type" stx #'id))
                (with ((interface-info type-descriptor: type
                                       interface-descriptor: descriptor
                                       instance-constructor: constructor
                                       instance-try-constructor: try-constructor
                                       instance-predicate: predicate
                                       instance-satisfies-predicate: satisfies-predicate
                                       implementation-methods: method-impl
                                       unchecked-implementation-methods: unchecked-impl
                                       implementation-macros: macro-impl
                                       unchecked-implementation-macros: unchecked-macro-impl)
                       info)
                  (lp #'rest [#'id type descriptor constructor try-constructor predicate satisfies-predicate method-impl ... (if unchecked? unchecked-impl []) ... macro-impl ... (if unchecked? unchecked-macro-impl []) ... ids ...]))))
             (_ (cons begin: ids)))))))

    (syntax-case stx ()
      ((_ unchecked: unchecked? body ...)
       (expand #'(body ...) (stx-e #'unchecked?)))
      ((_ body ...)
       (expand #'(body ...) #t)))))

;;; Typed definitions and applications
;;;
;;;   (def (size (s : :string))
;;;     => :fixnum
;;;     (string-length s))
;;;
;;; A reference to size yields a procedure that checks its input. A direct
;;; call can expand the check at the use site and invoke the unchecked
;;; implementation. The implementation owns the result contract in both cases.
;;;
;;; Follow def/c for the choice of entries, ProcedureContracts for the bindings
;;; and annotations inside a lambda, and %%app-dotted for the use of an existing
;;; signature. TypedMOP uses the same machinery for constructors and methods.
(module TypedDefinitions
  (import TypeCast Using ContractRules TypeReference Interface
          (phi: +1 TypeInfo ClassMeta))
  (export (except-out #t ProcedureContracts instance-entry typed-call call-case-procedure declare-case-entries declare-procedure-specializer quantified-entry unchecked-quantified-entry
                      with-quantified-call-contract with-entry-preconditions ~cond-receive/c)
          (import: TypedMOP)
          (phi: +1 #t))

  (begin-syntax
    (def (inline-lambda? arg)
      (and (stx-pair? arg)
           (let (head (stx-car arg))
             (and (identifier? head) (free-identifier=? head #'lambda/c)))))

    ;; A domain suggests checked dotted operations in the body. It does
    ;; not declare a contract on the lambda or establish a compiler proof.
    (def (contextual-lambda arg fn bindings evidence instantiate)
      (def (hint id input)
        (alet* ((formal (car input))
                (_ (memq (procedure-formal-info-kind formal) '(required repeat)))
                (_ (not (procedure-formal-info-keyword formal)))
                (domain (parameterize ((current-type-bindings (cdr input))) (formal-domain formal)))
                (type (instantiate domain)))
          (with-syntax ((id id) (type type))
            #'(%#bind-runtime-properties! (id) (inferred-type: 'type)))))
      (def (inputs formal rest)
        (if (repeated-formal? formal)
          (let (pack (variadic-binding bindings))
            (foldr (lambda (p tail) (cons (cons formal (cons p bindings)) tail))
              rest (agetq (cdr pack) evidence [])))
          (cons (cons formal bindings) rest)))
      (let (formals (foldr inputs [] (procedure-arm-info-formals (car (lambda-type-info-arms fn)))))
        (syntax-case arg ()
          ((head ids . body)
           (and (identifier-list? #'ids) (= (stx-length #'ids) (length formals)))
           (let (props (filter identity (map hint (syntax->list #'ids) formals)))
             (and (pair? props)
                  (with-syntax (((prop ...) props))
                    (syntax-case #'body (=>)
                      ((=> result . tail)
                       (syntax/loc arg (head ids => result prop ... . tail)))
                      (_ (syntax/loc arg (head ids prop ... . body))))))))
          (_ #f))))

    ;; Pair actual arguments with a declared arm before expanding inline
    ;; lambdas. In (map (lambda (p) p.x) points), a known (List Point) input
    ;; supplies Point as a hint for expanding p.x.
    (def (contextual-arguments proc args)
      (def generic? (quantified-type-info? proc))
      (def signature (if generic? (quantified-type-info-signature proc) proc))
      (def bindings (if generic? (append (quantified-type-info-bindings proc) (current-type-bindings))
                       (current-type-bindings)))
      ;; A declared result can also occur in the input domain, as in a fold.
      ;; Read the signature without expanding the body to infer its arguments.
      (def (operand-type arg)
        (syntax-case arg (lambda/c =>)
          ((lambda/c ids => result . _)
           (identifier-list? #'ids)
           (make-lambda-type-info arms: [(procedure-arm #'ids #'result)]))
          (_ (shallow-type arg))))
      (def (expand arm operands)
        (def evidence
          (and generic? (arm-type-evidence bindings arm operands (lambda (cell) (operand-type (unbox cell))))))
        (def (instantiate type)
          (if generic? (instantiate-arm-type proc evidence type) type))
        (def (expand-arg formal group)
          (when (and (pair? group) (memq (procedure-formal-info-kind formal) '(required optional)))
            (alet* ((arg (unbox (car group)))
                    (_ (inline-lambda? arg))
                    (fn (parameterize ((current-type-bindings bindings)) (formal-domain formal)))
                    (_ (fn-type-info? fn))
                    (expanded (contextual-lambda arg fn bindings evidence instantiate)))
              (set-box! (car group) expanded))))
        (for-each expand-arg (procedure-arm-info-formals arm) operands))
      ;; Match in formal order but rewrite in place in a private copy of the
      ;; call. Keep keyword markers and escapes, even when a macro supplies
      ;; the same lambda syntax in two positions with different domains.
      (and (lambda-type-info? signature)
           (let (cells (stx-map box args))
             (let loop ((arms (lambda-type-info-arms signature)))
               (and (pair? arms)
                    (let* ((arm (car arms))
                           (operands (align-call-operands arm cells (lambda (cell) (stx-e (unbox cell))))))
                      (if operands
                        (begin (expand arm operands) (map unbox cells))
                        (loop (cdr arms)))))))))

    (def (make-variadic-call-expander checked unchecked signature params)
      ;; Keep the actual positions visible to the compiler. Packing the tail
      ;; into a list for ##apply would erase the arity of a direct call.
      (let-values (((fixed _) (syntax-split-splice signature 0)))
        (make-typed-call-expander checked unchecked
          (lambda (args)
            (let (n (- (stx-length args) (length fixed)))
              (when (< n 0) (raise-syntax-error #f "Missing required arguments" args))
              (append fixed (map (lambda (_) (genident 'arg)) (iota n)))))
          params)))

    ;; Keep the declaration's signature with the transformer. A later MOP
    ;; declaration can give the checked binding a more specific operation type.
    (def (make-typed-call-expander checked unchecked signature (params []))
      (lambda (stx)
        (if (identifier? stx) checked
            (let (args (stx-cdr stx))
              (cons* (quote-syntax typed-call) unchecked
                (if (procedure? signature) (signature args) signature) params
                (or (and (stx-ormap inline-lambda? args)
                         (contextual-arguments (binding-dot-type (resolve-identifier checked)) args))
                    args))))))

    (def (entry-predicate formal)
      (syntax-case (procedure-formal-info-contract formal) (:~)
        ((:~ pred . _) #'pred)
        (_ #f))))

  ;; Resolve dotted calls first. For an ordinary named call, consult contextual
  ;; signatures only if there is an inline lambda. A computed operator can still
  ;; have an Fn contract that needs a checked application.
  (defsyntax (%%app-dotted stx)
    (syntax-case stx (%%ref-dotted)
      ((_ id . args) (identifier? #'id)
       #'(%%app-dotted (%%ref-dotted id) . args))
      ((_ (%%ref-dotted id) . args)
       (or (and (dotted-identifier? #'id) (expand-dots stx #'id 'app #'args #f))
           (let* ((binding (resolve-identifier #'id))
                  (type (binding-dot-type binding))
                  (args (or (alet* ((proc (call-signature binding type))
                                    (_ (stx-ormap inline-lambda? #'args)))
                              (contextual-arguments (force proc) #'args))
                            #'args)))
             (or (checked-fn-application stx type #'id args)
                 (cons* #'%%app #'id args)))))
      ((_ op . args)
       (or (checked-fn-application stx (shallow-type #'op) #'op #'args)
           #'(%%app op . args)))))

  ;; Bind actuals according to the public signature and run its input checks at
  ;; the call site. Call the implementation with the resulting values. A
  ;; quantified call introduces fresh lexical names for its type parameters.
  (defsyntax (typed-call stx)
    (syntax-case stx ()
      ((_ unchecked signature (param ...) . actuals)
       (with-syntax* ((in (signature-arguments-in #'signature))
                      ((out ...) (signature-arguments-out #'signature))
                      (call (if (stx-list? #'in)
                              #'(unchecked out ...)
                              #'(##apply unchecked out ...))))
         (if (stx-null? #'(param ...))
           (with-syntax ((contract (make-procedure-contract stx #'signature #t)))
             #'(with-dispatch-arguments (in actuals) (using contract call)))
           #'(let-syntax ((param (make-type-parameter-info)) ...)
               (with-dispatch-arguments (in actuals)
                 (with-quantified-call-contract signature call))))))))

  ;; Record the checks established by the caller on the actual entry binders.
  ;; Ordinary procedures share their declaration's helpers with the checked
  ;; entry. Raw methods use the interface's helpers and omit its wrapper.
  (defsyntax (with-entry-preconditions stx)
    (def (adapts? formal)
      (let (contract (normalized-formal-contract (procedure-formal-info-contract formal)))
        (syntax-case contract (:~ :)
          ((:~ _ : T . _) (interface-info? (resolve-type stx #'T)))
          ((: T . _) (interface-info? (resolve-type stx #'T)))
          (_ #f))))
    (def (annotate formals actuals helpers prefix body)
      (def keywords (filter procedure-formal-info-keyword actuals))
      (def positional (filter (lambda (f) (not (procedure-formal-info-keyword f))) actuals))
      (let loop ((rest formals) (pos positional) (helpers helpers) (prefix prefix) (checks []))
        (if (null? rest)
          (if (null? checks) body
            [#'begin-annotation ['@assume-predicates (reverse! checks) ...] body])
          (let* ((formal (car rest))
                 (key (procedure-formal-info-keyword formal))
                 (actual (if key (find (lambda (a) (eq? key (procedure-formal-info-keyword a))) keywords)
                           (and (pair? pos) (car pos))))
                 (name (and actual (core-quote-syntax (procedure-formal-info-name actual))))
                 (args (cons name prefix))
                 (helper (car helpers)))
            (loop (cdr rest) (if (or key (null? pos)) pos (cdr pos)) (cdr helpers) args
              (cond
               ;; Adapter code runs after the check and may replace the value.
               ((adapts? formal) [])
               ((and (identifier? helper) name) (cons [helper (reverse args) ...] checks))
               ;; A local definition has no provider helper. A named predicate
               ;; can still contribute its unary call. An opaque expression may
               ;; invalidate earlier checks, so keep only subsequent evidence.
               ((entry-predicate formal)
                => (lambda (pred)
                     (let (target (and (identifier? pred) (resolve-identifier pred)))
                       (if (and name (runtime-binding? target) (not (runtime-binding-macro target)))
                         (cons [(core-quote-syntax pred) name] checks)
                         []))))
               (else checks)))))))
    (syntax-case stx ()
      ((_ (helper ...) head body)
       (let (formals (procedure-arm-info-formals (procedure-arm #'head #f)))
         (annotate formals formals #'(helper ...) [] #'body)))
      ((_ method head body)
       (let* ((binding (resolve-identifier #'method))
              (type (and (runtime-binding? binding) (runtime-binding-type binding)))
              (signature (if (quantified-type-info? type) (quantified-type-info-signature type) type))
              (formals (and (interface-method-type-info? signature)
                            (procedure-arm-info-formals (car (lambda-type-info-arms signature))))))
         (if (and formals (ormap procedure-formal-helper formals))
           (let ((inputs (cdr formals))
                 (actuals (cdr (procedure-arm-info-formals (procedure-arm #'head #f)))))
             (annotate inputs actuals (map procedure-formal-helper inputs) [#f] #'body))
           #'body)))))

  ;; Only the outer implementation of a quantified definition can assume
  ;; its erased inputs. A nested lambda must check its own callers.
  (defsyntax (quantified-entry stx)
    (raise-syntax-error #f "Misplaced quantified entry marker" stx))

  (defsyntax (unchecked-quantified-entry stx)
    (raise-syntax-error #f "Misplaced unchecked quantified entry marker" stx))

  (begin-syntax
    (def (is-signature? formals)
      (let lp ((rest formals))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (lp #'rest))
          (((id _) . rest)
           (lp #'rest))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          ((kw id . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id))
           (lp #'rest))
          ((kw (id _) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id))
           (lp #'rest))
          ((kw (id default . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          (_ #f)))))

  ;; The runtime procedure already owns the case-lambda dispatch table. Emit a
  ;; terminal call to that binding so its application macro does not run again.
  (defsyntax (call-case-procedure stx)
    ;; Expand operands at the call site so its implicit %%ref and %%app apply.
    (def (expand-operand arg)
      (let (arg (syntax-local-introduce arg))
        (parameterize ((current-expander-marks (cdr (current-expander-marks))))
          (core-expand arg #t))))
    (syntax-case stx ()
      ((_ proc arg ...)
       (let (args (or (and (stx-ormap inline-lambda? #'(arg ...))
                           (contextual-arguments (binding-dot-type (resolve-identifier #'proc)) #'(arg ...)))
                      #'(arg ...)))
         (core-quote-syntax
          [#'%#call (core-expand #'(%#ref proc) #t) (stx-map expand-operand args) ...]
          (stx-source stx))))))

  ;; A template extension is an ordinary quantified definition. Use the
  ;; same binding for a direct call and a dotted call, including when a library
  ;; already provides a named procedure with a different argument order.
  (defsyntax (definterface-extension-method stx)
    (syntax-case stx ()
      ((_ Interface method proc)
       (and (identifier? #'method) (identifier? #'proc))
       #'(definterface-extension-method Interface method proc receiver: 0))
      ((_ Interface method proc receiver: index)
       (and (identifier? #'method) (identifier? #'proc))
       (let* ((type (syntax-local-value #'Interface false))
              (owner (if (template-info? type) (template-info-backing type) #'Interface)))
         (unless (and (fixnum? (stx-e #'index)) (fx>= (stx-e #'index) 0))
           (raise-syntax-error #f "Expected a nonnegative receiver position" stx #'index))
         (unless (syntax-local-interface-info? owner)
           (raise-syntax-error #f "Expected an interface or interface template" stx #'Interface))
         (unless (runtime-binding? (core-resolve-identifier #'proc))
           (raise-syntax-error #f "Expected a local procedure binding" stx #'proc))
         (with-syntax ((owner owner))
           #'(%#bind-runtime-properties! (proc)
               (extension: (register-interface-extension!
                             (quote-syntax owner) 'method (quote-syntax proc) index))))))
      ((_ (Template param ...) (method self . args) . body)
       (and (identifier? #'Template) (identifier-list? #'(param ...)))
       (let (type (syntax-local-value #'Template false))
         (unless (and (template-info? type)
                      (syntax-local-interface-info? (template-info-backing type))
                      (= (type-constructor-info-arity type) (stx-length #'(param ...))))
           (raise-syntax-error #f "Expected an interface template and its parameters" stx #'Template))
         (for-each
          (lambda (id)
            (when (or (type-identifier? id) (string-prefix? ":" (symbol->string (stx-e id))))
              (raise-syntax-error #f "Expected a fresh type parameter, not a concrete type" stx id)))
          #'(param ...))
         (with-syntax ((proc (stx-identifier #'method (type-constructor-info-name type) "-" #'method)))
           #'(begin
               (def/c {param ...} (proc (self : (Template param ...)) . args) . body)
               (definterface-extension-method Template method proc)))))
      ((_ Interface . rest)
       #'(define-interface-extension Interface . rest))))

  ;; A specializer is a lexical declaration. Only a compiler which has proved
  ;; its input signature may enter its implementation.
  (defsyntax (defspecializer stx)
    (syntax-case stx (@method : =>)
      ((_ {param ...} (name (arg : domain) ...) for: generic => result body ...)
       (and (identifier? #'name) (identifier? #'generic) (identifier-list? #'(param ... arg ...)))
       (with-syntax ((worker (genident #'name)))
         #'(begin
             (defrules name ())
             ;; The worker has no public checked entry. Its caller proves the domains.
             (def/c {param ...} (worker (arg :- domain) ...) => result body ...)
             (declare-procedure-specializer name generic worker))))))

  ;; Record the relationship between the public target and the worker for the
  ;; compiler. Visibility of the declaration controls where it can be selected.
  (defsyntax (declare-procedure-specializer stx)
    (syntax-case stx ()
      ((_ name generic worker)
       (with-syntax ((public (core-quote-syntax #'name))
                     (target (core-quote-syntax #'generic))
                     (entry (core-quote-syntax #'worker)))
         #'(begin-annotation (@procedure-specializer public target entry) (quote #!void))))))

  ;; Preserve the correspondence between a public case procedure and the entries
  ;; generated for its individual arms.
  (defsyntax (declare-case-entries stx)
    (syntax-case stx ()
      ((_ id entry ...)
       [#'begin-annotation
        ['@case-entries (core-quote-syntax #'id)
         (map (lambda (entry) (and (identifier? entry) (core-quote-syntax entry))) #'(entry ...)) ...]
        #'(quote #!void)])))

  ;; Choose the representation of a definition here. A plain definition can use
  ;; the underlying sugar directly. A contracted procedure may need a public
  ;; entry, a private worker and a use-site transformer sharing one signature.
  (defsyntax (def/c stx)
    ;; Expose the checked dispatcher of a fixed arity arm at a direct call.
    ;; Keep dynamic calls on the ordinary case-lambda and match arms in order.
    (def (case-definition id params clauses arms decl)
      (def (checked-formal? formal)
        (syntax-case (normalized-formal-contract (procedure-formal-info-contract formal)) (: :~)
          ((: type) #t)
          ((:~ . _) #t)
          (_ #f)))
      (def (finish body rules definitions entries)
        (with-syntax* ((id id)
                       (decl decl)
                       ((arm ...) (reverse body))
                       (init (if params
                               (with-syntax (((param ...) params))
                                 #'(let-syntax ((param (make-type-parameter-info)) ...)
                                     (case-lambda/c quantified-entry arm ...)))
                               #'(case-lambda/c arm ...))))
          (if (null? definitions)
            #'(%#define-values (id) init type: decl)
            (with-syntax ((dispatch (stx-identifier #'id "@" #'id))
                          ((rule ...) (reverse rules))
                          ((definition ...) (reverse definitions))
                          ((entry ...) (reverse entries)))
              #'(begin
                  definition ...
                  (defrules dispatch ()
                    rule ...
                    ((_ . actuals) (call-case-procedure id . actuals))
                    (ref (identifier? #'ref) id))
                  (%#define-values (id) init type: decl macro: dispatch)
                  (declare-case-entries id entry ...))))))

      (let loop ((clauses clauses) (arms arms) (index 0)
                 (body []) (rules []) (definitions []) (entries []))
        (if (null? clauses)
          (finish body rules definitions entries)
          (syntax-case (car clauses) ()
            ((args . exprs)
             (let-values (((fixed rest) (syntax-split-splice #'args 0)))
               (with-syntax (((arg ...) (map (lambda (_) (genident 'arg)) fixed)))
                 (if (and (stx-null? rest)
                          (ormap checked-formal? (procedure-arm-info-formals (car arms))))
                   (begin
                     (check-signature! stx #'args #f keywords: #f optionals: #f)
                     (with-syntax ((entry (stx-identifier id id "__case" (number->string index)))
                                   ((binder ...) (if params [(cons #'@method params)] [])))
                       (loop (cdr clauses) (cdr arms) (fx+ index 1)
                             (cons #'((arg ...) (%#call (%#ref entry) arg ...)) body)
                             (cons #'((_ arg ...) (entry arg ...)) rules)
                             (cons #'(def/c binder ... (entry . args) . exprs) definitions)
                             (cons #'entry entries))))
                   (with-syntax ((proc id))
                     (loop (cdr clauses) (cdr arms) (fx+ index 1)
                           (cons (car clauses) body)
                           (cons (if (stx-null? rest)
                                   #'((_ arg ...) (call-case-procedure proc arg ...))
                                   #'((_ arg ... extra (... ...))
                                      (call-case-procedure proc arg ... extra (... ...))))
                                 rules)
                           definitions (cons #f entries)))))))))))

    ;; A repeated soft parameter is a Scheme rest list in the implementation.
    ;; A repeated Fn domain has no fixed arity inside that implementation.
    ;; Keep its procedure check and publish the full relation on the binding.
    (def (variadic-clause clause pack)
      (def (erase arg)
        (syntax-case arg (: Fn)
          ((id : (Fn inputs result))
           (and (stx-list? #'inputs) (stx-ormap ellipsis? #'inputs))
           #'(id :~ procedure? :- :procedure))
          (_ arg)))
      (syntax-case clause ()
        (((arg ... (rest mode type) dots) . body)
         (ellipsis? #'dots)
         (begin
           (unless (or (free-identifier=? #'mode #':^)
                       (and (free-identifier=? #'mode #':) (identifier? #'type)
                            (bound-identifier=? (core-quote-syntax #'type) pack)))
             (raise-syntax-error #f "Use :^ for a repeated structural argument" stx #'type))
           (with-syntax (((arg ...) (stx-map erase #'(arg ...))))
             #'((arg ... . rest) . body))))
        (_ clause)))

    ;; The implementation sees ordinary lexical type bindings. Its exported
    ;; declaration scopes the same source names over every arm of the signature.
    (def (quantified-definition id params clauses case?)
      (unless (and (stx-pair? params) (identifier-list? params))
        (raise-syntax-error #f "Expected type parameter names in braces" stx params))
      (check-duplicate-identifiers params stx)
      (with-contract-helpers id
        (lambda (lift)
          (def arms
            (stx-map
             (lambda (clause)
               (syntax-case clause (=>)
                 ((args => result . _) (procedure-arm #'args #'result lift #t))
                 ((args . _) (procedure-arm #'args #f lift #t))))
             clauses))
          (let* ((type (restore-quantified-type (capture-signature-syntax params)
                         (make-lambda-type-info arms: arms)))
                 (pack (variadic-binding (quantified-type-info-bindings type)))
                 (params (if pack (drop-right params 1) params))
                 (clauses (if pack (stx-map (cut variadic-clause <> (car pack)) clauses) clauses))
                 (initializer (if case?
                                (cons* #'case-lambda/c #'quantified-entry clauses)
                                (cons* #'lambda/c #'quantified-entry (car clauses)))))
            (cond
             (pack
              (unless (ormap repeated-arm? arms)
                (raise-syntax-error #f "Missing repeated argument for variadic type parameter" stx))
              (for-each (cut check-variadic-arm! stx <> (car pack)) arms))
             ((ormap repeated-arm? arms)
              (raise-syntax-error #f "Repeated argument requires a variadic type parameter" stx)))
            (with-syntax ((id id) ((param ...) params) (initializer initializer)
                          (decl (call-method type ':repr)))
              (syntax-case #'initializer (lambda/c case-lambda/c quantified-entry => :^)
                ((case-lambda/c quantified-entry . _)
                 (case-definition #'id params clauses arms #'decl))
                ((lambda/c quantified-entry args => (:^ result) . body)
                 #'(%#define-values (id)
                     (let-syntax ((param (make-type-parameter-info)) ...) initializer)
                     type: decl))
                ((lambda/c quantified-entry args . body)
                 (is-signature? #'args)
                 (let* (((values result body)
                         (syntax-case #'body (=>)
                           ((=> type . exprs) (values [#'=> #'type] #'exprs))
                           (exprs (values [] #'exprs))))
                        ((values macro body) (definition-body body))
                        (formals (procedure-arm-info-formals (car arms)))
                        (helpers (map procedure-formal-helper formals)))
                   (with-syntax* ((make-expander (if pack #'make-variadic-call-expander #'make-typed-call-expander))
                                  (raw (stx-identifier #'id "__" #'id))
                                  (dispatch (or macro (stx-identifier #'id "@" #'id)))
                                  ((out ...) (signature-arguments-out #'args))
                                  (call (if (stx-list? #'args)
                                          #'(raw out ...)
                                          #'(##apply raw out ...)))
                                  ((raw-body ...)
                                   (append result (quantified-entry-body #'args body helpers)))
                                  (define-dispatch
                                    (if macro #'(begin)
                                      #'(defsyntax dispatch
                                          (make-expander #'id #'raw #'args #'(param ...))))))
                     #'(begin
                         define-dispatch
                         (%#define-values (raw)
                           (let-syntax ((param (make-type-parameter-info)) ...)
                             (lambda/c unchecked-quantified-entry args raw-body ...))
                           type: decl checked-entry: (quote-syntax id))
                         (%#define-values (id)
                           (let-syntax ((param (make-type-parameter-info)) ...)
                             (lambda/c quantified-entry args call))
                           macro: dispatch type: decl unchecked-entry: (quote-syntax raw))))))
                (_
                 #'(%#define-values (id)
                     (let-syntax ((param (make-type-parameter-info)) ...) initializer)
                     type: decl))))))
        params))
    (def (quantified-entry-body args body helpers)
      (if (ormap identity helpers)
        (with-syntax (((helper ...) helpers) (args args) ((expr ...) body))
          #'((with-entry-preconditions (helper ...) args (let () expr ...))))
        body))

    ;; Build both procedure entries from the same normalized formals. Keep any
    ;; predicate helpers with their defining module.
    (def (make-definition id args return body lift)
      (check-signature! stx args return)
      (let* (((values macro body) (definition-body body))
             (arm (procedure-arm args return lift))
             (formals (procedure-arm-info-formals arm))
             (helpers (and (ormap entry-predicate formals) (map procedure-formal-helper formals))))
        (with-identifier (unchecked-proc  id "__" id)
          (with-syntax*
              ((checked-macro
                (if macro
                  macro
                  (stx-identifier id "@" id)))
               (defchecked-macro
                 (if macro
                   '(begin)
                   (with-syntax ((id id) (signature args))
                     #'(defsyntax checked-macro
                         (make-typed-call-expander #'id #'unchecked-proc #'signature)))))
               (defunchecked-proc
                 (make-unchecked-proc #'unchecked-proc id formals args return
                   (if helpers
                     (with-syntax (((helper ...) helpers) (head args) ((expr ...) body))
                       #'((with-entry-preconditions (helper ...) head (let () expr ...))))
                     body)))
               (defchecked-proc
                 (make-checked-proc id #'unchecked-proc #'checked-macro
                                    args return arm)))
            #'(begin defchecked-macro defunchecked-proc defchecked-proc)))))

    (def (definition-body body)
      (syntax-case body ()
        ((macro: macro body rest ...)
         (values #'macro #'(body rest ...)))
        (_
         (values #f body))))

    ;; Distinguish the type of the expression from the obligation to prove its
    ;; result. Only the implementation needs the latter.
    (def (annotate-return type expr check?)
      (if (stx-e type)
        ;; The implementation proves its result at @return. The checked
        ;; entry forwards that same result through the argument checks.
        (with-syntax ((annotation (if (fn-type-info? (stx-e type)) #'@assert-fn #'@type))
                      (type type)
                      (expr expr))
          (if check?
            #'(begin-annotation (annotation type)
                (begin-annotation (@return type) expr))
            #'(begin-annotation (annotation type) expr)))
        expr))

    ;; The unchecked entry assumes its input contracts. The original procedure
    ;; body and its result contract live here, so all ways of calling it agree
    ;; on the result.
    (def (make-unchecked-proc unchecked-proc checked-proc formals signature return body)
      (with-syntax* ((unchecked-proc  unchecked-proc)
                     (checked-proc    checked-proc)
                     ((prop ...)      (if (or (result-predicate return) (ormap procedure-formal-helper formals)
                                                (ormap procedure-formal-info-keyword formals))
                                        #'(checked-entry: (quote-syntax checked-proc))
                                        []))
                     (signature       signature)
                     (return          return)
                     (wrapper-return  (if (result-predicate #'return) #f #'return))
                     (return-type     (resolve-return-type->type-descriptor stx #'return))
                     (in              (signature-arguments-in #'signature))
                     ((body ...)      body)
                     (result
                      (annotate-return #'return-type
                        #'(return-contract
                            (with-procedure-unchecked-contract signature body ...)
                            return)
                        #t)))
        (syntax/loc stx
          (define-values (unchecked-proc)
            (lambda in
              (with-procedure-signature (signature wrapper-return)
                result))
            prop ...))))

    ;; A first-class use enters through this procedure. Publish the arm and the
    ;; link to the unchecked implementation on its binding so separate
    ;; compilation can recover the same choices as a local call.
    (def (make-checked-proc checked-proc unchecked-proc checked-macro signature return arm)
      (with-syntax* ((checked-proc   checked-proc)
                     (unchecked-proc unchecked-proc)
                     (checked-macro  checked-macro)
                     (signature      signature)
                     (return         return)
                     (wrapper-return (if (result-predicate #'return) #f #'return))
                     (decl           (call-method (make-lambda-type-info arms: [arm]) ':repr))
                     (return-type    (resolve-return-type->type-descriptor stx #'return))
                     (in             (signature-arguments-in #'signature))
                     ((out ...)      (signature-arguments-out #'signature))
                     (call           (if (stx-list? #'in)
                                       #'(unchecked-proc out ...)
                                       #'(##apply unchecked-proc out ...)))
                     (result
                      (annotate-return #'return-type
                        #'(with-procedure-contract signature call)
                        #f)))
        (syntax/loc stx
          (define-values (checked-proc)
            (lambda in
              (with-procedure-signature (signature wrapper-return)
                result))
            macro: checked-macro type: decl
            unchecked-entry: (quote-syntax unchecked-proc)))))

    (def (expand lift)
      (syntax-case stx (: :^ => lambda/c case-lambda/c)
        ((_ (id . args) => (:^ result) body ...)
         (with-syntax ((decl (procedure-type-repr #'args #'(:^ result) lift)))
           #'(%#define-values (id) (lambda/c args => (:^ result) body ...) type: decl)))
        ((_ (id . args) => return body ...)
         (identifier? #'id)
         (if (is-signature? #'args)
           (make-definition #'id #'args #'return #'(body ...) lift)
           (with-syntax ((decl (procedure-type-repr #'args #'return lift)))
             #'(begin
                 (def (id . args)
                   (with-procedure-signature (#f return)
                     body ...))
                 (%#bind-runtime-properties! (id) (type: decl))))))
        ((_ (id . args) body ...)
         (identifier? #'id)
         (if (is-signature? #'args)
           #'(def/c (id . args) => #f body ...)
           (if (identifier-list? #'args)
             #'(def (id . args) body ...)
             (with-syntax ((decl (procedure-type-repr #'args #f lift)))
               #'(begin
                   (def (id . args) body ...)
                   (%#bind-runtime-properties! (id) (type: decl)))))))
        ((_ ((head . rest) . args) body ...)
         #'(def/c (head . rest)
             (lambda/c args body ...)))
        ((_ id (lambda/c hd body ...))
         (identifier? #'id)
         #'(def/c (id . hd) body ...))
        ((_ id (case-lambda/c clause ...))
         (identifier? #'id)
         (let (arms
               (map (lambda (clause)
                      (syntax-case clause (=>)
                        ((args => result . _) (procedure-arm #'args #'result lift))
                        ((args . _) (procedure-arm #'args #f lift))))
                    #'(clause ...)))
           (case-definition #'id #f #'(clause ...) arms
             (call-method (make-lambda-type-info arms: arms) ':repr))))
        ((_ id expr maybe type)
         (and (identifier? #'id) (identifier? #'maybe) (free-identifier=? #'maybe #':?))
         #'(def/c id expr : (Maybe type)))
        ((_ id expr : type)
         (and (identifier? #'id) (stx-pair? #'type))
         (let (meta (publish-binding-type (resolve-type stx #'type) lift))
           (with-syntax ((decl   (call-method meta ':repr))
                         (target meta))
             #'(%#define-values (id) (: expr target) type: decl))))
        ((_ id expr : type)
         (and (identifier? #'id) (identifier? #'type))
         #'(%#define-values (id) (: expr type)
             type: (declaration-type-value (quote-syntax type) resolve-type)))
        ((_ id expr)
         (identifier? #'id)
         (if (or (identifier? #'expr)
                 (and (stx-pair? #'expr) (identifier? (stx-car #'expr))))
           #'(%#define-values (id) expr
               inferred-type: (declaration-type-value (quote-syntax expr) shallow-type))
           #'(def id expr)))))

    (syntax-case stx (@method case-lambda/c :> : := =>)
      ((_ {param ... :> result : family := default} (id . args) => out . body)
       (and (identifier? #'id) (identifier-list? #'(param ...)) (identifier? #'result)
            (identifier? #'default))
       (begin
         (check-duplicate-identifiers #'(param ... result) stx)
         (with-syntax ((select (stx-identifier #'id #'id "::select"))
                       (work (stx-identifier #'id "__" #'id "::construct"))
                       ((arg ...) (filter identifier? (signature-arguments-out #'args))))
           #'(begin
               (def/c {param ... result} (work make arg ...) => out
                 (let-syntax ((result (make-construction-result (quote-syntax result) (quote-syntax make)
                                                               (quote-syntax :-))))
                   (with-formal-bindings args #t . body)))
               (defrules select ()
                 ((_ instance mode . actuals)
                  (instance-entry (param ...) (result out) family instance args work mode . actuals)))
               (select default define: id)
               (%#bind-runtime-properties! (id) (instance-selector: (quote-syntax select)))))))
      ((_ {param ...} (id . args) . body)
       (identifier? #'id)
       (quantified-definition #'id #'(param ...) #'((args . body)) #f))
      ((_ {param ...} id (case-lambda/c clause ...))
       (identifier? #'id)
       (quantified-definition #'id #'(param ...) #'(clause ...) #t))
      ((_ (id . _) . _) (identifier? #'id) (with-contract-helpers #'id expand))
      ((_ id . _) (identifier? #'id) (with-contract-helpers #'id expand))
      (_ (expand #f))))

  ;; A def factory shares its worker. A definline factory expands its short
  ;; body at direct calls, where the selected instance and arguments are known.
  ;; Validate the requested instance against the declared family before passing
  ;; its concrete constructor to the shared implementation.
  (defsyntax (instance-entry stx)
    (syntax-case stx ()
      ;; Previously compiled selectors use the selected instance as their result.
      ((_ params result family instance args work mode . actuals)
       (identifier? #'result)
       #'(instance-entry params (result result) family instance args work mode . actuals))
      ((_ (param ...) (result out) family instance args work mode . actuals)
       (let* ((meta (resolve-type stx #'instance))
              (application (and (runtime-type-info? meta)
                                (binding-property (resolve-identifier (!runtime-type-descriptor meta))
                                                  template-type:)))
              (params (type-parameter-bindings (stx-map core-quote-syntax #'(param ...))))
              (pattern (parameterize ((current-type-bindings (append params (current-type-bindings))))
                         (resolve-type stx #'family)))
              (bindings []))
         (def (match-argument pattern actual)
           (cond
            ((type-parameter-info? pattern)
             (cond ((assq pattern bindings) => (lambda (entry) (same-type? (cdr entry) actual)))
                   (else (set! bindings (cons (cons pattern actual) bindings)) #t)))
            ((and (type-application-info? pattern) (type-application-info? actual))
             (and (eq? (type-application-info-id pattern) (type-application-info-id actual))
                  (andmap match-argument (type-application-info-arguments pattern)
                                         (type-application-info-arguments actual))))
            (else (same-type? pattern actual))))
         (unless (and (applied-template? pattern) (applied-template? application)
                      (match-argument pattern application))
           (raise-syntax-error #f "Selected instance does not match the template constraint" stx #'instance))
         (with-syntax* (((type ...) (map (lambda (param)
                                           (let (actual (agetq (cdr param) bindings))
                                             (unless actual
                                               (raise-syntax-error #f "Type parameter is absent from the instance constraint"
                                                                   stx (car param)))
                                             (call-method actual ':repr)))
                                         params))
                        (make (or (if (interface-info? meta)
                                    (interface-info-instance-constructor meta)
                                    (!class-type-constructor meta))
                                  (raise-syntax-error #f "Selected instance has no constructor" stx #'instance)))
                        (concrete (!runtime-type-identifier meta))
                        ((arg ...) (filter identifier? (signature-arguments-out #'args)))
                        ((aliases ...)
                         #'((defsyntax param type) ...
                            (defalias result concrete)))
                        (invoke (syntax-case #'work ()
                                  ((inline: body ...)
                                   (if (and (identifier? #'out) (free-identifier=? #'out #'result))
                                     #'(:- (let () body ...) concrete)
                                     #'(return-contract (let () body ...) out #t)))
                                  (_ #'(:- (work make arg ...) out)))))
           (syntax-case #'(mode . actuals) ()
             ((define: id)
              (if (stx-pair? #'work)
                #'(begin aliases ... (definline (id . args) => out invoke))
                #'(begin aliases ... (def/c (id . args) => out invoke))))
             ((call: actual ...)
              (with-syntax ((in (signature-arguments-in #'args)))
                #'(let () aliases ...
                    (with-dispatch-arguments (in (actual ...))
                      (with-procedure-contract args invoke)))))))))))

  ;; Install a transformer that expands the body at direct calls. Indirect uses
  ;; retain a callable binding with the same contracts.
  (defsyntax-case definline (=> @method :> : :=)
    ((_ {param ... :> result : family := default} (id . args) => out body ...)
     (and (identifier? #'id) (identifier-list? #'(param ...)) (identifier? #'result)
          (identifier? #'default))
     (begin
       (check-duplicate-identifiers #'(param ... result) stx)
       (with-identifier (select #'id #'id "::select")
         #'(begin
             (defrules select ()
               ((_ instance mode . actuals)
                (instance-entry (param ...) (result out) family instance args (inline: body ...) mode . actuals)))
             (select default define: id)
             (%#bind-runtime-properties! (id) (instance-selector: (quote-syntax select)))))))
    ((_ (proc . signature) => return body rest ...)
     (identifier? #'proc)
     (with-identifier (macro #'proc "@" #'proc)
       (with-syntax ((in        (signature-arguments-in #'signature))
                     ((out ...) (signature-arguments-out #'signature))
                     (contract  (make-procedure-contract stx #'signature #t)))
         #'(begin
             (defdispatch-rule (macro . in)
               lift: proc
               (return-contract (using contract body rest ...) return #t))
             (def/c (proc . signature)
               => return
               macro: macro
               body rest ...)))))
    ((_ (proc . signature) body rest ...)
     (and (identifier? #'proc)
          (is-signature? #'signature))
     #'(definline (proc . signature) => #f body rest ...)))

  ;; Keep the public syntax bindings here. Their expansion procedures run at
  ;; phase +1 and share the enclosing quantified-entry markers.
  (module ProcedureContracts
    (export (phi: +1 #t))
    (begin-syntax

      ;; Use @return for an ordinary result. For a conditional result,
      ;; @soft-return lists the soft inputs that must hold before the caller can
      ;; rely on it. The compiler recovers formal types from their bindings.
      (def (expand-with-procedure-signature stx)
        (syntax-case stx (:^)
          ((_ (signature (:^ result)) body ...)
           (let* ((arm (procedure-arm #'signature #f))
                  (premises
                   (filter-map
                    (lambda (formal)
                      (syntax-case (procedure-formal-info-contract formal) (:^)
                        ((:^ type) [(core-quote-syntax (procedure-formal-info-name formal)) (resolve-type stx #'type)])
                        (_ #f)))
                    (procedure-arm-info-formals arm))))
             (with-syntax ((((arg type) ...) premises) (target (resolve-type stx #'result)))
               #'(with-formal-bindings signature #t
                   (begin-annotation (@soft-return target (arg type) ...)
                     (let () body ...))))))
          ((_ (#f return) body ...)
           (with-syntax ((result (resolve-return-type->type-descriptor stx #'return)))
             #'(begin-annotation (@return result)
                 (return-contract (let () body ...) return))))
          ((_ (signature return) body ...)
           (with-syntax ((result (resolve-return-type->type-descriptor stx #'return)))
             #'(begin-annotation (@return result)
                 (with-formal-bindings signature #t
                   (return-contract (let () body ...) return)))))))

      ;; Lift the runtime guards without ascribing a rigid type variable to
      ;; the caller's value. The unchecked call can then infer its instantiation.
      (def (expand-with-quantified-call-contract stx)
        (syntax-case stx ()
          ((_ signature call)
           (with-syntax ((contract (make-procedure-contract stx #'signature #t 'dispatch))
                         (relations (template-input-relations #'signature)))
             #'(using contract (with-template-inputs relations call))))))

      ;; Enforce the entry contract and make checked values visible to the body
      ;; under their original names.
      (def (expand-with-procedure-contract stx)
        (syntax-case stx (quantified-entry unchecked-quantified-entry)
          ((_ unchecked-quantified-entry signature body ...)
           (with-syntax ((contract (make-procedure-contract stx #'signature #f 'unchecked))
                         (relations (template-input-relations #'signature)))
             #'(using contract
                 (with-formal-bindings signature quantified:
                   (assume-template-inputs relations (let () body ...))))))
          ((_ quantified-entry signature body ...)
           (with-syntax ((contract (make-procedure-contract stx #'signature #t #t))
                         (relations (template-input-relations #'signature)))
             #'(using contract
                 (with-template-inputs relations (with-formal-bindings signature quantified: body ...)))))
          ((_ signature body ...)
           (with-syntax ((contract (make-procedure-contract stx #'signature #t)))
             #'(using contract (with-formal-bindings signature #f body ...))))))

      ;; Establish the bindings promised by the caller without executing the
      ;; entry checks a second time.
      (def (expand-with-procedure-unchecked-contract stx)
        (syntax-case stx ()
          ((_ signature body ...)
           (with-syntax ((contract (make-procedure-contract stx #'signature #f)))
             #'(using contract (with-formal-bindings signature #f body ...))))))))

  (import ProcedureContracts)
  (defsyntax with-procedure-signature expand-with-procedure-signature)
  (defsyntax with-quantified-call-contract expand-with-quantified-call-contract)
  (defsyntax with-procedure-contract expand-with-procedure-contract)
  (defsyntax with-procedure-unchecked-contract expand-with-procedure-unchecked-contract)

  ;; Anonymous procedures have no definition binding to carry an arm. Keep
  ;; argument information on the formals and result information around the body.
  (defsyntax (lambda/c stx)
    (def (make-lambda signature return body (options []))
      (check-signature! stx signature return)
      (with-syntax ((in (signature-arguments-in signature (stx-pair? options)))
                    (signature signature)
                    (return return)
                    ((option ...) options)
                    ((body ...) body))
        (syntax/loc stx
          (lambda in
            (with-procedure-signature (signature return)
              (with-procedure-contract option ... signature
                body ...))))))

    (syntax-case stx (=> quantified-entry unchecked-quantified-entry)
      ((_ unchecked-quantified-entry args => return body ...)
       (make-lambda #'args #'return #'(body ...) #'(unchecked-quantified-entry)))
      ((_ unchecked-quantified-entry args body ...)
       (make-lambda #'args #f #'(body ...) #'(unchecked-quantified-entry)))
      ((_ quantified-entry args => return body ...)
       (make-lambda #'args #'return #'(body ...) #'(quantified-entry)))
      ((_ quantified-entry args body ...)
       (make-lambda #'args #f #'(body ...) #'(quantified-entry)))
      ((_ args => return body ...)
       (if (is-signature? #'args)
         (make-lambda #'args #'return #'(body ...))
         #'(lambda args
             (with-procedure-signature (#f return)
               body ...))))
      ((_ args body ...)
       (if (is-signature? #'args)
         #'(lambda/c args => #f body ...)
         #'(lambda args body ...)))))

  (defrules def*/c (@method)
    ((_ {param ...} id clause ...)
     (def/c {param ...} id (case-lambda/c clause ...)))
    ((_ id clause ...)
     (def/c id (case-lambda/c clause ...))))

  ;; Expand each arm with its own signature and preserve the original order of
  ;; arity dispatch.
  (defsyntax (case-lambda/c stx)
    (def (is-clause-signature? clause)
      (syntax-case clause (=>)
        ((args => return body ...) #t)
        ((args body ...)
         (is-signature? #'args))))

    (def (clause-e clause (options []))
      (syntax-case clause (=>)
        ((args => return body ...)
         (if (is-signature? #'args)
           (begin
             (check-signature! stx #'args #'return keywords: #f optionals: #f)
             (with-syntax ((in (signature-arguments-in #'args)) ((option ...) options))
               #'(in
                  (with-procedure-signature (args return)
                    (with-procedure-contract option ... args
                      body ...)))))
           #'(args
              (with-procedure-signature (#f return)
                body ...))))
        ((args body ...)
         (if (is-signature? #'args)
           (clause-e #'(args => #f body ...) options)
           clause))))

    (syntax-case stx (quantified-entry)
      ((_ quantified-entry clause ...)
       (with-syntax (((clause ...) (stx-map (cut clause-e <> #'(quantified-entry)) #'(clause ...))))
         #'(case-lambda clause ...)))
      ((_ clause ...)
       (ormap is-clause-signature? #'(clause ...))
       (with-syntax (((clause ...) (map clause-e #'(clause ...))))
         #'(case-lambda clause ...)))
      ((_ clause ...)
       #'(case-lambda clause ...))))

  (defsyntax (@method stx)
    (syntax-case stx ()
      ((_ id arg ...)
       (dotted-identifier? #'id)
       (let* ((str (symbol->string (stx-e #'id)))
              (ix  (string-rindex str #\.)))
         (with-syntax ((receiver (stx-identifier #'id (substring str 0 ix)))
                       (method   (string->symbol
                                  (substring str (fx1+ ix) (string-length str)))))
           #'(call-method (%%ref-dotted receiver) 'method arg ...))))
      ((_ method receiver arg ...)
       (identifier? #'method)
       #'(call-method receiver 'method arg ...))))

  (begin-syntax
    ;; All four forms use the same binding syntax. The values form determines
    ;; which bindings are visible in each initializer and when it runs.
    (def (expand-let/c stx form)
      (def (head? hd)
        (syntax-case hd (values)
          ((values . ids) (stx-andmap identifier? #'ids))
          (_ (identifier? hd))))

      ;; A typed let both checks or asserts the initializer and gives its
      ;; binding a type. Later assignments consult the binding even after the
      ;; initializer's syntax is gone.
      (def (declared-binding clause id expr contract properties)
        (with-syntax ((id id) (expr expr) (properties properties))
          (syntax-case (normalized-formal-contract contract) ()
            (() #'((id) expr . properties))
            ((mode type)
             (and (identifier? #'mode)
                  (member #'mode '(: :-) free-identifier=?))
             (with-syntax ((target (resolve-type stx #'type)))
               #'((id) (mode expr target) type: 'target . properties)))
            (_ (raise-syntax-error #f "Expected : Type or :- Type after the binding expression or predicate"
                                   stx clause)))))

      (def (add-binding clause rest)
        (syntax-case clause (:~ values)
          ((id expr :~ pred . contract)
           (identifier? #'id)
           ;; The setter's check is a sibling, so its free variables have
           ;; exactly the initializer's scope, even when a write shadows pred.
           ;; Check the initializer inline: a letrec sibling may still be unbound.
           (with-syntax ((check (genident #'id)))
             (cons* #'((check) (lambda (value) (:~ value pred)))
                    (declared-binding clause #'id #'(:~ expr pred) #'contract
                                      #'(check-assignment: (quote-syntax check)))
                    rest)))
          (((values . ids) expr)
           (stx-andmap identifier? #'ids)
           (cons #'(ids expr) rest))
          ((id expr)
           (identifier? #'id)
           (let (type (and (not (memq (stx-e form) '(letrec-values letrec*-values)))
                            (shallow-type #'expr)))
             (if type
               (with-syntax ((type type)) (cons #'((id) expr inferred-type: 'type) rest))
               (cons #'((id) expr) rest))))
          ((id expr . contract)
           (identifier? #'id)
           (cons (declared-binding clause #'id #'expr #'contract []) rest))
          (_ (raise-syntax-error #f "Expected a name and initializer, optionally followed by a contract, or a values binding"
                                 stx clause))))

      (syntax-case stx ()
        ((_ hd body rest ...)
         (with-syntax ((form form)
                       ((clause ...)
                        (syntax-case #'hd ()
                          ((head expr . tail)
                           (head? #'head)
                           (add-binding #'hd []))
                          (clauses
                           (stx-list? #'clauses)
                           (stx-foldr add-binding [] #'clauses)))))
           #'(form (clause ...) body rest ...))))))

  ;; A named let is an immediate application of a recursive procedure. Use typed
  ;; formals for annotated loop variables and keep @loop around the entire
  ;; application so the compiler can identify the initial arguments.
  (defsyntax (let/c stx)
    (syntax-case stx (=>)
      ((_ id ((var init contract ...) ...) => return body ...)
       (identifier? #'id)
       (with-syntax ((proc
                      (let loop ((rest #'((var contract ...) ...)) (formals []))
                        (syntax-case rest ()
                          (((id) . rest)
                           (identifier? #'id)
                           (loop #'rest (cons #'id formals)))
                          (((id contract ...) . rest)
                           (loop #'rest (cons #'(id contract ...) formals)))
                          (tail
                           (with-syntax (((formal ...) (reverse! formals)))
                             (syntax/loc stx
                               (lambda/c (formal ... . tail) => return body ...))))))))
         #'(begin-annotation @loop
             ((letrec ((id proc)) id)
              init ...))))
      ((_ id ((var init contract ...) ...) body ...)
       (and (identifier? #'id)
            (is-signature? #'((var init contract ...) ...)))
       #'(let/c id ((var init contract ...) ...) => #f body ...))
      ((_ id hd body ...)
       (identifier? #'id)
       #'(let id hd body ...))
      (_ (expand-let/c stx #'let-values))))

  ;; Nest successive lets so each contract and initializer can see the bindings
  ;; to its left.
  (defsyntax (let*/c stx)
    ;; A type macro in the next clause can inspect an earlier binding.
    (syntax-case stx (values)
      ((_ ((values . ids) expr) body ...)
       (stx-andmap identifier? #'ids)
       (expand-let/c stx #'let-values))
      ((_ ((head . tail) more ...) body ...)
       #'(let/c ((head . tail))
           (let*/c (more ...) body ...)))
      (_ (expand-let/c stx #'let-values))))

  (defsyntax (letrec/c stx)
    (expand-let/c stx #'letrec-values))

  (defsyntax (letrec*/c stx)
    (expand-let/c stx #'letrec*-values))

  ;; Reuse the control-flow macros in sugar with the typed binding forms. This
  ;; also carries inferred types through successful tests.
  (defrule (cond/c . clauses)
    (~cond ~cond-receive/c . clauses))

  (defrule (alet/c . args)
    (~alet let/c . args))

  (defrule (alet*/c . args)
    (~alet* alet/c . args))

  (defalias and-let*/c alet*/c)

  ;; Give a plain receiver the test's inferred type for dotted access.
  ;; Keep its argument local to the successful branch and preserve explicit
  ;; lambda contracts by applying all other receivers as usual.
  (defrules ~cond-receive/c (lambda/c)
    ((_ test (lambda/c (arg) first . body) tail)
     (and (identifier? #'arg)
          (not (and (identifier? #'first) (free-identifier=? #'first #'=>))))
     (let/c ($e test)
       (if $e (let/c (arg $e) first . body) tail)))
    ((_ test K tail)
     (~cond-receive test K tail)))

  ;; MOP expansions use the enclosing procedure syntax for typed methods,
  ;; constructors and slot operations.

  ;;; Typed classes, structs and methods
  ;;;
  ;;; The low-level MOP owns layout and runtime identity. This layer checks
  ;;; declarations and generates the typed procedures and binding properties
  ;;; through which ordinary code uses that layout.
  (module TypedMOP
    (import (rename-in (only-in "mop" @method) (@method @method~)))
    (export defmethod/c with-receiver defclass/c defstruct/c declare-class/c)

    (defsyntax-case with-method-result ()
      ((_ method expr)
       (let* ((type (runtime-binding-type (resolve-identifier #'method)))
              (signature (if (quantified-type-info? type) (quantified-type-info-signature type) type))
              (result (procedure-arm-info-result (car (lambda-type-info-arms signature)))))
         (with-syntax ((result result))
           #'(return-contract expr result)))))

    ;; An interface method gets its selector and calling contract from the
    ;; interface. An ordinary class method takes its signature from the
    ;; implementation. Both ultimately register a method through the MOP.
    (defsyntax (defmethod/c stx)
      (def (interface-declaration? body)
        (syntax-case body ()
          ((interface: _ . rest) #t)
          ((key _ . rest)
           (stx-keyword? #'key)
           (interface-declaration? #'rest))
          (() #f)
          (_ (raise-syntax-error #f "illegal method definition attributes" stx body))))

      (def (interface-declaration body)
        (let loop ((rest body) (pre []))
          (syntax-case rest ()
            ((interface: Interface . rest)
             (begin
               (unless (identifier? #'Interface)
                 (raise-syntax-error #f "bad interface specification" stx #'Interface))
               (when (interface-declaration? #'rest)
                 (raise-syntax-error #f "duplicate interface declaration" stx))
               (let* ((meta (syntax-local-value #'Interface false))
                      (id (if (template-info? meta) (template-info-backing meta) #'Interface)))
                 (unless (syntax-local-interface-info? id)
                   (raise-syntax-error #f "not defined as an interface" stx #'Interface))
                 [id (reverse! pre) ... (syntax->list #'rest) ...])))
            ((key detail . rest)
             (stx-keyword? #'key)
             (loop #'rest (cons* #'detail #'key pre))))))

      ;; A method shared by a template's instances must satisfy the generic
      ;; declaration. Check it with the original type parameters even though the
      ;; runtime wrapper has an erased layout.
      (def (generate-interface-method method-id type-id impl rest)
        (with-syntax (((Interface rest ...) (interface-declaration rest))
                      (Type type-id))
          (let* ((info        (syntax-local-value #'Interface))
                 (method-name (stx-e method-id))
                 (template?   (template-interface-info? info))
                 (method-sig  (if template?
                                (agetq method-name (template-interface-info-method-signatures info))
                                (interface-info-method-signature info method-name))))
            (unless method-sig
              (raise-syntax-error #f "unknown interface method" stx #'Interface method-id))
            (with-syntax ((interface-method-name
                           (generate-interface-method-name info method-id))
                          (method-implementation
                           (generate-interface-method-implementation type-id method-id impl method-sig info template?)))
              #'(defmethod (@method~ interface-method-name Type)
                  method-implementation
                  rest ...)))))

      (def (generate-interface-method-name info method-id)
        (stx-identifier method-id (interface-info-namespace info) "::" method-id))

      ;; For a literal lambda, supply the interface's argument contracts to the
      ;; body and verify its result there. For a named implementation, leave the
      ;; procedure intact and ask the compiler to compare the two signatures.
      (def (generate-interface-method-implementation type-id method-id impl method-sig info template?)
        (syntax-case impl ()
          ((form (self . args) body ...)
           (and (identifier? #'form)
                (or (free-identifier=? #'form #'lambda/c)
                    (free-identifier=? #'form #'lambda))
                (method-receiver? #'self))
           (with-syntax* (((receiver . head)
                           (generate-interface-lambda-head #'self #'args type-id method-id (car method-sig)))
                          (method (list-ref (interface-info-implementation-methods info)
                                    (fx- (interface-info-method-offset info (stx-e method-id)) 2)))
                          (result (syntax-local-introduce (cadr method-sig)))
                          (return-type (resolve-return-type->type-descriptor stx #'result))
                          ((body ...)
                           (method-body #'receiver #'(body ...) #t))
                          (entry (if (result-predicate #'result)
                                   #'(with-method-result method (with-entry-preconditions method head (let () body ...)))
                                   #'(with-entry-preconditions method head (let () body ...)))))
             ;; Verify the actual body before trusting its result in dispatch.
             #'(lambda/c head
                 (begin-annotation (@return return-type)
                   entry))))
          (_
           (let (index (fx- (interface-info-method-offset info (stx-e method-id)) 2))
             (with-syntax ((method (core-quote-syntax
                                     (list-ref (interface-info-implementation-methods info) index)))
                           ((signature ...)
                            (if (or template? (pair? (cddr method-sig)))
                              [(make-lambda-type-info
                                arms: [(procedure-arm (cons (genident 'self) (car method-sig))
                                                      (cadr method-sig))])]
                              []))
                           (receiver (resolve-type stx type-id))
                           (implementation impl))
               #'(begin-annotation (@interface-implementation method receiver signature ...) implementation))))))

      (def (generate-interface-lambda-head self args type-id method-id sig)
        (let* ((receiver (lambda-receiver self))
               ((values positionals keywords tail)
                (lambda-signature-explode sig))
               (head (lambda-head self args positionals keywords tail type-id)))
          [receiver . head]))

      (def (method-receiver? self)
        (syntax-case self ()
          ((id ~ type)
           (and (identifier? #'id)
                (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-))))
          (_ (identifier? self))))

      ;; Give the receiver its class type without a second adaptation on method
      ;; entry. An explicit receiver declaration must name that same class.
      (def (method-receiver self type-id)
        (if (identifier? self)
          [self '::- type-id]
          (syntax-case self ()
            ((id ~ type)
             (if (eq? (resolve-type stx #'type)
                      (resolve-type stx type-id))
               (if (or (free-identifier=? #'~ #':)
                       (free-identifier=? #'~ #'::-))
                 [#'id '::- type-id]
                 [#'id ':-  type-id])
               (raise-syntax-error #f "unexpected self type" stx self type-id))))))

      (def (method-body receiver body interface?)
        (with-syntax ((receiver receiver))
          (syntax-case body (=>)
            ((=> return-type body ...)
             (if interface?
               (raise-syntax-error #f "unexpected return type" stx #'return-type)
               [#'=> #'return-type (syntax/loc stx (with-receiver receiver body ...))]))
            ((body ...)
             [(syntax/loc stx (with-receiver receiver body ...))]))))

      (def (lambda-receiver self)
        (if (identifier? self)
          self
          (stx-car self)))

      (def (lambda-signature-explode sig)
        (let loop ((rest sig) (args []) (kws []))
          (match rest
            ([(? keyword? key) hd . rest]
             (loop rest args (cons* (argument-type hd) key kws)))
            ([hd . rest]
             (loop rest (cons (argument-type hd) args) kws))
            (tail
             (values (reverse! args)
                     (reverse! kws)
                     (stx-e tail))))))

      (def (argument-type arg)
        (match arg
          ((? identifier?) '(:- :t))
          ([id default] '(:- :t))
          ([id . contract]
           (cond
            ((signature-contract? contract)
             (extract-type contract))
            ((and (pair? contract) (signature-contract? (cdr contract)))
             ;; The leading element is an alternate-spelling default value.
             (extract-type (cdr contract)))
            (else
             (raise-syntax-error #f "BUG: unexpected argument contract in signature" stx arg))))
          (else
           (raise-syntax-error #f "BUG: unexpected argument in signature" stx arg))))

      (def (extract-type contract)
        (match contract
          ([sigil detail . rest]
           (cond
             ((or (free-identifier=? sigil #':) (free-identifier=? sigil #'::-))
              ['::- (syntax-local-introduce detail)])
             ((free-identifier=? sigil #':-) [':- (syntax-local-introduce detail)])
             ((free-identifier=? sigil #':^) [':^ (syntax-local-introduce detail)])
             ((free-identifier=? sigil #':?)
              (with-syntax ((T (syntax-local-introduce detail))) [#'::- #'(Maybe T)]))
             ((or (free-identifier=? sigil #':~) (free-identifier=? sigil #':=))
              (extract-type rest))
             (else
              (raise-syntax-error #f "BUG: unexpected contract sigil in signature" stx sigil))))
          ([] '(:- :t))))

      (def (lambda-argument? arg)
        (or (identifier? arg)
            (syntax-case arg ()
              ((id contract ...)
               (identifier? #'id))
              (_ #f))))

      (def (lambda-argument-contract arg sig-contract)
        (def (verify-type type sig-type)
          (unless (same-type? (resolve-type stx type)
                              (resolve-type stx sig-type))
            (raise-syntax-error #f "invalid interface method implementation; unexpected argument type" stx arg type sig-type)))

        (if (identifier? arg)
          (cons arg sig-contract)
          (syntax-case arg ()
            ((id contract ...)
             (let loop ((rest #'(contract ...)))
               (syntax-case rest (:-)
                 ((:- Type . _)
                  (begin
                    (verify-type #'Type (cadr sig-contract))
                    #'(id :- Type)))
                 ((~ Type . _)
                  (or (free-identifier=? #'~ #':)
                      (free-identifier=? #'~ #'::-)
                      (free-identifier=? #'~ #':?))
                  (begin
                    (verify-type #'Type (cadr sig-contract))
                    (cons #'id sig-contract)))
                 ((sigil what . rest)
                  (loop #'rest))
                 (_ (raise-syntax-error #f stx "invalid interface method implementation; unexpected argument contract" stx arg))))))))

      ;; Walk the implementation's lambda list and the interface signature
      ;; together. Keep the implementation's parameter names and defaults while
      ;; matching the argument positions and keyword labels.
      (def (lambda-head self args positionals keywords tail type-id)
        (def (syntax-error! what detail)
          (raise-syntax-error #f
            (string-append "invalid interface method implementation; " what)
            stx args detail))

        (def (finish pos kws tail)
          (let loop ((rest keywords))
            (match rest
              ([key _ . rest]
               (if (memq key kws)
                 (loop rest)
                 (syntax-error! "missing keyword argument" key)))
              (else
               [(method-receiver self type-id)
                (reverse! pos) ...
                (reverse! kws) ...
                . tail]))))

        (let loop ((rest-args args) (rest-pos positionals) (pos []) (kws []))
          (syntax-case rest-args ()
            ((arg . rest-args)
             (lambda-argument? #'arg)
             (match rest-pos
               ([contract . rest-pos]
                (loop #'rest-args rest-pos
                      (cons (lambda-argument-contract #'arg contract) pos)
                      kws))
               (else
                (syntax-error! "unexpected positional argument" #'arg))))
            ((key arg . rest-args)
             (and (stx-keyword? #'key)
                  (lambda-argument? #'arg))
             (let (key (stx-e #'key))
               (cond
                ((memq key kws)
                 (syntax-error! "duplicate keyword argument" key))
                ((pgetq key keywords)
                 => (lambda (contract)
                      (loop #'rest-args rest-pos pos
                            (cons* (lambda-argument-contract #'arg contract) key kws))))
                (else
                 (syntax-error! "unexpected keyword argument" key)))))
            (last
             (and (identifier? #'last) (pair? rest-pos))
             (syntax-error! "missing positional arguments" #'last))
            (last
             (identifier? #'last)
             (if (symbol? tail)
               (finish pos kws #'last)
               (syntax-error! "unexpected tail argument" #'last)))
            (() (pair? rest-pos)
             (syntax-error! "missing positional arguments" rest-pos))
            (()
             (if (null? tail)
               (finish pos kws [])
               (syntax-error! "missing tail argument" tail)))
            (_ (syntax-error! "unexpected formal in lambda" rest-args)))))

      ;; A class with constructor: :init! gets a constructor that applies
      ;; {:init! self arg ...} to its arguments, so the class's constructor
      ;; method gives the constructor its signature, without self. The
      ;; method may come after the class, so declare it here, when the
      ;; constructor is defined in this module.
      (def (constructor-declaration method-id type-id args)
        (let (klass (syntax-local-value type-id false))
          (if (and (class-type-info? klass)
                   (eq? (stx-e method-id) (!class-type-constructor-method klass))
                   (!class-type-constructor klass)
                   ;; the class is defined here, and so its constructor, if its
                   ;; name doesn't resolve to an import: core-resolve-identifier
                   ;; doesn't follow imports
                   (not (import-binding? (core-resolve-identifier type-id))))
            (with-syntax ((make (!class-type-constructor klass))
                          (decl (procedure-type-repr args type-id #f)))
              [#'(%#bind-runtime-properties! (make) (type: decl))])
            [])))

      (def (generate-class-method method-id type-id impl rest)
        (def info
          (alet* ((_ (current-expander-compiling?))
                  (klass (syntax-local-value type-id false))
                  (_ (class-type-info? klass))
                  (_ (eq? (stx-e method-id) (!class-type-constructor-method klass)))
                  (_ (pair? (!class-type-slot-contracts klass))))
            klass))
        (def (class-body receiver body)
          (method-body (if info [receiver info] receiver) body #f))
        (syntax-case impl ()
          ((form (self . args) body ...)
           (and (identifier? #'form)
                (or (free-identifier=? #'form #'lambda/c)
                    (free-identifier=? #'form #'lambda))
                (method-receiver? #'self))
           (with-syntax* ((receiver (lambda-receiver #'self))
                          (self     (method-receiver #'self type-id))
                          ((body ...)
                           (class-body #'receiver #'(body ...)))
                          (procedure
                           (syntax/loc stx
                             (lambda/c (self . args) body ...)))
                          ((rest ...) rest)
                          (method method-id)
                          (Type type-id)
                          ((constructor-decl ...)
                           (constructor-declaration method-id type-id #'args)))
             #'(begin
                 (defmethod (@method~ method Type)
                   procedure rest ...)
                 constructor-decl ...)))
          ((form ((self . args) body ...) ...)
           (and (identifier? #'form)
                (or (free-identifier=? #'form #'case-lambda/c)
                    (free-identifier=? #'form #'case-lambda))
                (stx-map method-receiver? #'(self ...)))
           (with-syntax* (((receiver ...) (stx-map lambda-receiver #'(self ...)))
                          (((body ...) ...) (stx-map class-body
                                                     #'(receiver ...)
                                                     #'((body ...) ...)))
                          ((self ...) (stx-map (cut method-receiver <> type-id)
                                               #'(self ...)))
                          (procedure
                           (syntax/loc stx
                             (case-lambda/c ((self . args) body ...) ...)))
                          ((rest ...) rest)
                          (method method-id)
                          (Type type-id))
             #'(defmethod (@method~ method Type)
                 procedure rest ...)))
          (_
           (with-syntax ((method method-id)
                         (Type type-id)
                         (procedure
                          (if info
                            (with-syntax ((expr impl) (klass info))
                              (syntax/loc stx (begin-annotation (@initializer #f klass) expr)))
                            impl))
                         ((rest ...) rest))
             #'(defmethod (@method~ method Type)
                 procedure rest ...)))))

      (syntax-case stx (@method)
        ((_ {method Type} impl rest ...)
         (and (identifier? #'method)
              (identifier? #'Type))
         (let (klass (syntax-local-value #'Type))
           (if (runtime-type-info? klass)
             (if (interface-declaration? #'(rest ...))
               (generate-interface-method #'method #'Type #'impl #'(rest ...))
               (generate-class-method #'method #'Type #'impl #'(rest ...)))
            (raise-syntax-error #f "not a valid class type" stx #'Type klass))))))

    ;; Preserve the lexical receiver across generated wrappers. The compiler's
    ;; method specializer uses this marker to recognize operations on self.
    (defsyntax (with-receiver stx)
      (syntax-case stx (declare)
        ;; An initializer's own declarations also govern its exit diagnostic.
        ((recur receiver (declare clause ...) body ...)
         #'(let () (declare clause ...) (recur receiver body ...)))
        ((_ (receiver klass) expr)
         (with-syntax* ((receiver (core-quote-syntax #'receiver))
                        (checked (syntax/loc stx (begin-annotation (@initializer receiver klass) expr))))
           #'(begin-annotation (@receiver receiver) checked)))
        ((_ receiver expr)
         (with-syntax ((receiver (core-quote-syntax #'receiver)))
           #'(begin-annotation (@receiver receiver) expr)))
        ((recur receiver expr rest ...)
         #'(recur receiver (let () expr rest ...)))))

    ;; Coordinate class declaration, inherited slot contracts and generated
    ;; operations. A template declaration supplies the common layout, while a
    ;; concrete instantiation supplies the substituted types.
    (defsyntax (declare-class/c stx)
      (def mode (stx-car (stx-cdr stx)))
      (def (generate hd slots body)
        (syntax-case hd ()
          ((id super ...)
           (and (identifier? #'id)
                (andmap syntax-local-class-type-info? #'(super ...)))
           (generate-defclass #'id #'(super ...) slots body))
          (id
           (identifier? #'id)
           (generate-defclass #'id [] slots body))
          (_ (raise-syntax-error #f "bad class head" stx hd))))

      (def (check-typedef-body! body)
        (def (body-opt? key)
          (memq (stx-e key)
                '(id: struct: name: constructor: transparent: final: print: equal: metaclass: acyclic: abstract:)))
        (unless (stx-plist? body body-opt?)
          (raise-syntax-error #f "invalid defclass body" stx body)))

      (def (slot-name slot-spec)
        (stx-e
         (if (identifier? slot-spec)
           slot-spec
           (stx-car slot-spec))))

      (def (slot-contract slot-spec)
        (syntax-case slot-spec ()
          (id (identifier? #'id) #f)
          ((id defult) #f)
          ((id . contract) #'contract)))

      (def (contract-normalize contract)
        (syntax-case contract (:~ :? := :-)
          ((pre ... := _)
           (contract-normalize #'(pre ...)))
          ((:- type) #f)
          (_ (normalized-formal-contract contract))))

      (def (slot-contract-type slot-spec)
        (alet (contract (slot-contract slot-spec))
          (contract-type contract)))

      (def (contract-type contract)
        (syntax-case (normalized-formal-contract contract) (:~)
          ((~ type . maybe-default)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':?)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)))
           #'type)
          ((:~ pred ~ type . maybe-default)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':?)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)))
           #'type)
          (_ #f)))

      (def (contract-predicate contract)
        (syntax-case contract (:~)
          ((:~ pred . contract-rest)
           #'pred)
          (_ #f)))

      (def (slot-default slot-spec)
        (syntax-case slot-spec (:=)
          ((id default) #'default)
          ((id ... := default) #'default)
          (_ #f)))

      ;; Any parent mutator can write an instance of the child. Keep the
      ;; storage type, checking convention and procedural predicate invariant.
      (def (check-slot-declarations! slot a ac b bc)
        (def (sigil contract)
          (and contract
               (syntax-case contract (:~)
                 ((:~ pred mode _) #'mode)
                 ((:~ pred) #f)
                 ((mode _) #'mode))))
        (def (same-id? a b)
          (if a
            (and (identifier? a) (identifier? b) (free-identifier=? a b))
            (not b)))
        (let ((a-mode (sigil ac)) (b-mode (sigil bc)))
          (unless (and (same-id? a-mode b-mode)
                       (same-id? (and ac (contract-predicate ac))
                                 (and bc (contract-predicate bc)))
                       (contract-type-subtype? (or a #':t) (or b #':t))
                       (contract-type-subtype? (or b #':t) (or a #':t)))
            (raise-syntax-error #f "Writable slot must keep its inherited type and contract"
                                stx slot (or ac a) (or bc b)))))

      ;; Collect each logical slot once and compare declarations reached through
      ;; different parents. Keep the predicate's defining scope when a subclass
      ;; reuses its check.
      ;; Slot tables are serialized into the class metadata in iteration order.
      (def (collect-slots id slots super)
        (def types (make-hash-table-eq seed: 0))
        (def contracts (make-hash-table-eq seed: 0))
        (def inherited [])
        (def guards [])
        (def (record! slot type contract)
          (cond
           ((hash-key? types slot)
            (check-slot-declarations! slot (hash-get types slot) (hash-get contracts slot)
                                      type contract))
           (else
            (hash-put! types slot type)
            (when contract
              (hash-put! contracts slot contract)))))
        (def (visit super)
          (let (klass (resolve-type stx super))
            ;; An immediate parent's slot table already includes its inherited contracts.
            (for-each
              (lambda (slot)
                (unless (hash-key? types slot)
                  (set! inherited (cons slot inherited)))
                (record! slot (!class-slot-type klass slot) (!class-slot-contract klass slot)))
              (or (!class-type-ordered-slots klass)
                  (order-slots (!class-type-slots klass) (!class-type-super klass))))))
        ;; Give a compound predicate a hygienic name. Inheriting its macro
        ;; preserves its lexical scope and identity, including through a diamond.
        (def (name-predicate slot contract)
          (syntax-case contract (:~)
            ((:~ pred . rest)
             (not (identifier? #'pred))
             (with-syntax ((guard (stx-identifier #'defclass/c "@slot-" id "-" slot)))
               (set! guards (cons #'(defrule (guard value) (pred value)) guards))
               #'(:~ guard . rest)))
            (_ contract)))
        (for-each visit super)
        (for-each
          (lambda (spec)
            (let* ((slot (slot-name spec))
                   (type (slot-contract-type spec))
                   (contract (and (slot-contract spec) (contract-normalize (slot-contract spec)))))
              ;; A bare redeclaration or a new default inherits the whole contract.
              (when (or type contract (not (hash-key? types slot)))
                (record! slot type (and contract (name-predicate slot contract))))))
          slots)
        (values (reverse! inherited) types contracts (reverse! guards)))

      (def (get-slot-table slots mixin-slots super contract-e getf mixf)
        (def tab (make-hash-table-eq seed: 0))
        (for-each
          (lambda (slot)
            (for-each
              (lambda (super-type)
                (let (klass (syntax-local-value super-type))
                  (cond
                   ((hash-get tab slot)
                    => (lambda (a)
                         (cond
                          ((getf klass slot)
                           => (lambda (b)
                                (hash-put! tab slot (mixf slot a b)))))))
                   ((getf klass slot)
                    => (lambda (a)
                         (hash-put! tab slot a))))))
              super))
          mixin-slots)
        (for-each
          (lambda (slot-spec)
            (let ((slot (slot-name slot-spec))
                  (a (contract-e slot-spec)))
              (when a
                (cond
                 ((hash-get tab slot)
                  => (lambda (b)
                       (hash-put! tab slot (mixf slot a b))))
                 (else
                  (hash-put! tab slot a))))))
          slots)
        tab)

      (def (get-slot-defaults slots mixin-slots super)
        (get-slot-table slots mixin-slots super
                        slot-default
                        !class-slot-default
                        (lambda (slot a b) a)))

      (def (syntax-local-value/context id)
        (syntax-local-value
         id
         (lambda (id) (raise-syntax-error #f "not a class meta type binding" stx id))))

      ;; The generated ##structure call writes fields positionally. Use the
      ;; descriptor's layout algorithm, including its ordering of sibling mixins.
      (def (order-slots slots super)
        (let-values (((precedence base-struct)
                      (c4-linearize [] super
                        get-precedence-list:
                        (lambda (id)
                          (cons id (!class-precedence-list (syntax-local-value/context id))))
                        struct: (lambda (id) (!class-type-struct? (syntax-local-value/context id)))
                        eq: free-identifier=?
                        get-name: stx-e)))
          (c4-compute-class-slots precedence slots
            (lambda (id) (!class-type-slots (syntax-local-value/context id)))
            (lambda (layout offsets) (cdr layout)))))

      (def (wrap e-stx)
        (stx-wrap-source e-stx (stx-source stx)))

      (def (generate-defclass id declared-supers slots body)
        (def (make-id . args)
          (apply stx-identifier id args))
        (check-duplicate-identifiers (map slot-name slots) stx)
        (check-signature-spec! stx slots keywords: #f)
        (check-typedef-body! body)
        (let* ((super-ref (syntax-case mode ()
                            ((instance: backing) [#'backing])
                            (_ declared-supers)))
               ((values mixin-slots slot-type-table slot-contract-table guards)
                (collect-slots id slots declared-supers))
               (slot-default-table (get-slot-defaults slots mixin-slots declared-supers))
               (ordered-slots (order-slots (map slot-name slots) super-ref)))
          (with-syntax* (((values slots)
                          (map slot-name slots))
                         ((values mixin-slots)
                          (filter (lambda (slot) (not (memq slot slots)))
                                  mixin-slots))
                         ((values name)
                          (stx-e id))
                         ((values super)
                          (map syntax-local-value super-ref))
                         ((values struct?)
                          (stx-e (stx-getq struct: body)))
                         (type id)
                         (type::t   (make-id name "::t"))
                         (make-type (make-id "make-" name))
                         (type?     (make-id name "?"))
                         (type-super
                          (map !class-type-descriptor super))
                         ((slot ...)
                          slots)
                         ((ordered-slot ...) ordered-slots)
                         ((getf ...)      ; no contract
                          (stx-map (cut make-id name "-" <>) slots))
                         ((setf ...)      ; with contract, if any
                          (stx-map (cut make-id name "-" <> "-set!") slots))
                         ((rawsetf ...) ; without contract, defclass-type
                          (stx-map (cut make-id name "-unchecked-" <> "-set!") slots))
                         ((mixin-slot ...)
                          mixin-slots)
                         ((mixin-getf ...)
                          (stx-map (cut make-id name "-" <>) mixin-slots))
                         ((mixin-setf ...)
                          (stx-map (cut make-id name "-" <> "-set!") mixin-slots))
                         ((mixin-rawsetf ...)
                          (stx-map (cut make-id name "-unchecked-" <> "-set!") mixin-slots))
                         ((ugetf ...)
                          (stx-map (cut make-id "&" <>) #'(getf ...)))
                         ((usetf ...)
                          (stx-map (cut make-id "&" <>) #'(setf ...)))
                         ((mixin-ugetf ...)
                          (stx-map (cut make-id "&" <>) #'(mixin-getf ...)))
                         ((mixin-usetf ...)
                          (stx-map (cut make-id "&" <>) #'(mixin-setf ...)))
                         ((values type-slots)
                          (cond
                           ((stx-null? slots) [])
                           (else
                            [slots:
                             (map (lambda (slot getf setf rawsetf)
                                    (with-syntax ((slot slot)
                                                  (getf getf)
                                                  (setf setf)
                                                  (rawsetf rawsetf))
                                      (if (hash-get slot-contract-table (stx-e #'slot))
                                        #'(slot getf rawsetf)
                                        #'(slot getf setf))))
                                  #'(slot ...)
                                  #'(getf ...)
                                  #'(setf ...)
                                  #'(rawsetf ...))])))
                         ((values type-mixin-slots)
                          (cond
                           ((stx-null? mixin-slots) [])
                           (else
                            [mixin:
                             (map
                               (lambda (slot getf setf rawsetf)
                                 (with-syntax ((slot slot)
                                               (getf getf)
                                               (setf setf)
                                               (rawsetf rawsetf))
                                   (if (hash-get slot-contract-table (stx-e #'slot))
                                     #'(slot getf rawsetf)
                                     #'(slot getf setf))))
                               #'(mixin-slot ...)
                               #'(mixin-getf ...)
                               #'(mixin-setf ...)
                               #'(mixin-rawsetf ...))])))
                         ((values type-name)
                          [name: (or (stx-getq name: body) id)])
                         ((values type-id)
                          [id: (or (stx-getq id: body) (make-class-type-id #'type))])
                         ((values type-constructor)
                          (or (alet (e (or (stx-getq constructor: body)
                                           (ormap !class-type-constructor-method super)))
                                [constructor: e])
                              []))
                         ((values abstract?)
                          (stx-e (stx-getq abstract: body)))
                         ((values properties)
                          (let* ((properties
                                  (cond
                                   ((stx-plist-assq transparent: body)
                                    => (lambda (a) [a]))
                                   (else [])))
                                 (properties
                                  (cond
                                   ((stx-plist-assq print: body)
                                    => (lambda (a) [a . properties]))
                                   (else properties)))
                                 (properties
                                  (cond
                                   ((stx-plist-assq equal: body)
                                    => (lambda (a) [a . properties]))
                                   (else properties)))
                                 (properties
                                  (cond
                                   ((stx-plist-assq acyclic: body)
                                    => (lambda (a) [a . properties]))
                                   (else properties))))
                            (if abstract? (cons '(abstract: . #t) properties) properties)))
                         ((values type-properties)
                          (if (null? properties)
                            []
                            (with-syntax ((properties properties))
                              [properties: #'(quote properties)])))
                         ((values metaclass)
                          (cond
                           ((stx-getq metaclass: body)
                            => (lambda (metaclass)
                                 (and (identifier? metaclass) metaclass)))
                           (else #f)))
                         ((values final?)
                          (stx-e (stx-getq final: body)))
                         ((values type-struct)
                          [struct: struct?])
                         ((values type-final)
                          [final: final?])
                         ((values type-metaclass)
                          (if metaclass
                            ['metaclass: metaclass]
                            []))
                         ((type-body ...)
                          [type-id ...
                                   type-name ...
                                   type-constructor ...
                                   type-struct ...
                                   type-final ...
                                   type-metaclass ...
                                   type-properties ...
                                   type-slots ...
                                   type-mixin-slots ...])
                         (raw-make
                          (if (and (not abstract?)
                                   (or (not (null? type-constructor))
                                       (and (zero? (hash-length slot-contract-table))
                                            (zero? (hash-length slot-default-table)))
                                       metaclass))
                            #'make-type
                            #f))
                         (defklass
                           (wrap
                            #'(defclass-type type::t type-super
                                raw-make type?
                                type-body ...)))
                         (meta-type-id
                          (with-syntax (((id: id) type-id))
                            #'(quote id)))
                         (meta-type-name
                          (with-syntax ((type-name (stx-car (stx-cdr type-name))))
                            #'(quote type-name)))
                         (meta-type-super
                          (with-syntax (((super-id ...) super-ref))
                            #'[(quote-syntax super-id) ...]))
                         (meta-type-slots #'(quote (slot ...)))
                         (meta-type-ordered-slots #'(quote (ordered-slot ...)))
                         (meta-type-slot-types
                          (with-syntax* ((((slot . type) ...)
                                          (filter (lambda (st) (cdr st))
                                            (hash->list slot-type-table)))
                                         ((repr ...)
                                          (stx-map (lambda (type) (signature-syntax-repr type #f))
                                            #'(type ...))))
                            #'[['slot :: repr] ...]))
                         (meta-type-slot-contracts
                          (with-syntax* ((((slot . contract) ...) (hash->list slot-contract-table))
                                         ((repr ...)
                                          (stx-map (lambda (contract) (signature-syntax-repr contract #f))
                                            #'(contract ...))))
                            #'[['slot :: repr] ...]))
                         (meta-type-slot-defaults
                          (with-syntax ((((slot . default) ...)
                                         (hash->list slot-default-table)))
                            #'[['slot :: 'default] ...]))
                         (meta-type-struct? struct?)
                         (meta-type-final? final?)
                         (meta-type-metaclass
                          (if metaclass
                            (with-syntax ((metaclass metaclass))
                              #'(quote-syntax metaclass))
                            #f))
                         (meta-type-constructor-method
                          (if (null? type-constructor)
                            #f
                            (with-syntax (((constructor: kons) type-constructor))
                              #'(quote kons))))
                         (meta-type-descriptor #'(quote-syntax type::t))
                         (meta-type-constructor (and (not abstract?) #'(quote-syntax make-type)))
                         (meta-type-predicate #'(quote-syntax type?))
                         (meta-type-accessors
                          #'[['slot :: (quote-syntax getf)] ...
                             ['mixin-slot :: (quote-syntax mixin-getf)]...])
                         (meta-type-unchecked-accessors
                          #'[['slot :: (quote-syntax ugetf)] ...
                             ['mixin-slot :: (quote-syntax mixin-ugetf)]...])
                         (meta-type-mutators
                          #'[['slot :: (quote-syntax setf)] ...
                             ['mixin-slot :: (quote-syntax mixin-setf)]...])
                         ((values map-slot-usetf)
                          (lambda (slot setf rawsetf)
                            ['cons `(quote ,slot)
                                   (if (hash-get slot-contract-table (stx-e slot))
                                     `(quote-syntax ,(stx-identifier rawsetf "&" rawsetf))
                                     `(quote-syntax ,setf))]))
                         (meta-type-unchecked-mutators
                          (with-syntax (((slot-usetf ...)
                                         (map map-slot-usetf
                                              #'(slot ...)
                                              #'(usetf ...)
                                              #'(rawsetf ...)))
                                        ((mixin-slot-usetf ...)
                                         (map map-slot-usetf
                                              #'(mixin-slot ...)
                                              #'(mixin-usetf ...)
                                              #'(mixin-rawsetf ...))))
                            #'[slot-usetf ... mixin-slot-usetf ...]))
                         (defmeta
                           (wrap
                            #'(defsyntax type
                                (make-class-type-info
                                 id: meta-type-id
                                 name: meta-type-name
                                 type-identifier: (quote-syntax type)
                                 slots: meta-type-slots
                                 ordered-slots: meta-type-ordered-slots
                                 super: meta-type-super
                                 struct?: meta-type-struct?
                                 final?: meta-type-final?
                                 metaclass: meta-type-metaclass
                                 constructor-method: meta-type-constructor-method
                                 type-descriptor: meta-type-descriptor
                                 constructor: meta-type-constructor
                                 predicate: meta-type-predicate
                                 accessors: meta-type-accessors
                                 mutators: meta-type-mutators
                                 unchecked-accessors: meta-type-unchecked-accessors
                                 unchecked-mutators: meta-type-unchecked-mutators
                                 slot-types: meta-type-slot-types
                                 slot-contracts: meta-type-slot-contracts
                                 slot-defaults: meta-type-slot-defaults))))
                         (defmake
                           (cond
                            ((or abstract? (stx-e #'raw-make))
                             #'(begin))
                            ;; synthesize struct constructor procedure
                            ((and struct? (zero? (hash-length slot-default-table)))
                             ;; no defaults -- define plain struct constructor
                             (with-syntax ((contract
                                            (foldr
                                              (lambda (slot r)
                                                (cond
                                                 ((hash-get slot-contract-table (stx-e slot))
                                                  => (lambda (contract)
                                                       (with-syntax ((slot slot)
                                                                     ((contract ...) contract))
                                                         (cons #'(slot contract ... )
                                                               r))))
                                                 (else
                                                  (cons slot r))))
                                              []
                                              #'(ordered-slot ...)))
                                           (type::t (core-quote-syntax #'type::t)))
                               (wrap
                                #'(def/c (make-type . contract) => type
                                    (begin-annotation (@type type::t)
                                      (##structure type::t ordered-slot ...))))))
                            (else
                             ;; define keyword constructor
                             (with-syntax ((contract
                                            (foldr
                                              (lambda (slot r)
                                                (let (default (hash-get slot-default-table (stx-e slot)))
                                                  (cond
                                                   ((hash-get slot-contract-table (stx-e slot))
                                                    => (lambda (contract)
                                                         (with-syntax ((slot slot)
                                                                       ((contract ...) contract)
                                                                       ((default ...)
                                                                        (if default
                                                                          [':= default]
                                                                          [])))
                                                           (cons* (symbol->keyword (stx-e #'slot))
                                                                  #'(slot contract ... default ...)
                                                                  r))))
                                                   (else
                                                    (cons* (symbol->keyword (stx-e slot))
                                                           [slot default]
                                                           r)))))
                                              []
                                              #'(ordered-slot ...)))
                                           (type::t (core-quote-syntax #'type::t)))
                               (wrap
                                #'(def/c (make-type . contract) => type
                                    (begin-annotation (@type type::t)
                                      (##structure type::t ordered-slot ...))))))))
                         ((defsetf ...)
                          (filter
                           identity
                           (map
                             (lambda (slot setf rawsetf)
                               (alet (contract (hash-get slot-contract-table (stx-e slot)))
                                 (with-syntax ((slot-spec (cons slot contract))
                                               (slot slot)
                                               (setf setf)
                                               (dispatch (stx-identifier setf "@" setf))
                                               (usetf (stx-identifier rawsetf "&" rawsetf)))
                                   (wrap
                                    (syntax-case mode ()
                                      ((template: _)
                                       (with-syntax ((selector (slot-set-selector (stx-e #'slot))))
                                         #'(def/c (setf ($obj : type) slot) => :void
                                             (call-method $obj 'selector slot)
                                             (void))))
                                      ;; The call macro checks both arguments. Its target
                                      ;; can be the raw mutator, which retains the slot
                                      ;; identity needed for direct stores across modules.
                                      (_ #'(begin
                                             (defsyntax dispatch
                                               (make-typed-call-expander
                                                #'setf #'usetf #'(($obj : type) slot-spec)))
                                             (def/c (setf ($obj : type) slot-spec) => :void
                                               macro: dispatch
                                               (usetf $obj slot)))))))))
                             #'(slot ... mixin-slot ...)
                             #'(setf ... mixin-setf ...)
                             #'(rawsetf ... mixin-rawsetf ...)))))

            ;; Publish the operation and its declaring class on the generated
            ;; binding. The compiler can then recognize a slot access even
            ;; through an imported name.
            (def (operation id kind slot checked? contract?)
              (with-syntax ((id id) (kind kind) (slot slot)
                            (checked? checked?) (contract? contract?))
                #'(%#bind-runtime-properties! (id)
                    (type: (make-slot-operation 'kind (declaration-type-value (quote-syntax type))
                                                'slot checked? contract?)))))
            (def (slot-operations slot get set raw uget uset)
              (let* ((contract? (and (hash-get slot-contract-table (stx-e slot)) #t))
                     (actual (if contract? raw set))
                     (uactual (if contract? (stx-identifier raw "&" raw) uset)))
                [(operation get 'accessor slot #t #f)
                 (operation uget 'accessor slot #f #f)
                 (operation actual 'mutator slot #t #f)
                 (operation uactual 'mutator slot #f #f)
                 :: (if contract? [(operation set 'mutator slot #t #t)] [])]))
            (with-syntax (((guard ...) guards)
                          (constructor-decl
                           (if (stx-e #'raw-make)
                             #'(%#bind-runtime-properties! (make-type)
                                 (constructor-result: (declaration-type-value (quote-syntax type))))
                             #'(begin)))
                          (pred-decl (operation #'type? 'predicate #f #f #f))
                          ((slot-decl ...)
                           (apply append
                             (map slot-operations
                                  #'(slot ... mixin-slot ...) #'(getf ... mixin-getf ...)
                                  #'(setf ... mixin-setf ...) #'(rawsetf ... mixin-rawsetf ...)
                                  #'(ugetf ... mixin-ugetf ...) #'(usetf ... mixin-usetf ...)))))
              #'(begin guard ... defklass defmeta defmake defsetf ... constructor-decl pred-decl slot-decl ...)))))

      (syntax-case stx ()
        ((_ mode hd (slot ...) . body)
         (generate #'hd #'(slot ...) #'body))))

    (defrule (defclass/c hd slots . body)
      (declare-class/c #f hd slots . body))

    (defrule (defstruct/c hd slots . body)
      (defclass/c hd slots struct: #t . body)))

  (import TypedMOP)

  ;; Lower do to a typed named let so initial values and recursive updates
  ;; follow the same contract as an explicitly written loop.
  (defsyntax (do/c stx)
    (syntax-case stx ()
      ((_ ((var/c init step ...) ...)
          (test fini ...)
          body ...)
       (with-syntax (((var ...)
                      (map (lambda (b) (if (identifier? b) b (stx-car b)))
                           #'(var/c ...))))
         #'(let/c $loop ((var/c init) ...)
             (if test
               (do-loop-result fini ...)
               (let () body ... ($loop (do-loop-step var step ...) ...))))))))

  (defrules do-loop-result ()
    ((_) #!void)
    ((_ expr) expr)
    ((_ expr rest ...)
     (begin expr rest ...)))

  (defrules do-loop-step ()
    ((_ var) var)
    ((_ var expr) expr)
    ((_ var expr rest ...)
     (begin expr rest ...)))

  ;; Use the same typed loop expansion with the termination test after the body.
  (defsyntax (do-while/c stx)
    (syntax-case stx ()
      ((_ ((var/c init step ...) ...)
          (test fini ...)
          body ...)
       (with-syntax (((var ...)
                      (map (lambda (b) (if (identifier? b) b (stx-car b)))
                           #'(var/c ...))))
         #'(let/c $loop ((var/c init) ...)
                  body ...
                  (if test
                    ($loop (do-loop-step var step ...) ...)
                    (do-loop-result fini ...)))))))

  ;; Expose a getter and a checked setter over a separate storage binding.
  (defsyntax (defmutable* stx)
    (syntax-case stx ()
      ((_ var value . declaration)
       (identifier? #'var)
       (with-syntax* ((__var (stx-identifier #'var "__" #'var))
                      (var-set! (stx-identifier #'var #'var "-set!"))
                      (storage
                       (syntax-case #'declaration (: :? :~)
                         ((: type)  #'(def/c __var value : type))
                         ((:? type) #'(def/c __var value :? type))
                         ((: . _)   #'(def __var value))
                         ((:? . _)  #'(def __var value))
                         ((:~ . _)  #'(def __var value))
                         (()        #'(def __var value))))
                      (contract (if (stx-null? #'declaration) #'(: :t) #'declaration)))
         #'(begin
             storage
             (def (var) __var)
             (def/c (var-set! (new-value . contract))
               (set! __var new-value)))))))


  ;; Provide variable syntax for reads, calls and assignments. Both assignment
  ;; spellings route the new value through the generated setter.
  (defsyntax (defmutable stx)
    (syntax-case stx ()
      ((_ var value ~ . contract)
       (and (identifier? #'var)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':?)
                (free-identifier=? #'~ #':~)))
       (with-syntax ((__var (stx-identifier #'var "__" #'var))
                     (var-set! (stx-identifier #'var #'var "-set!")))
         #'(begin
             (def __var value)
             (def/c (var-set! (new-value ~ . contract))
               (set! __var new-value))
             (defsyntax var
               (identifier-rules (set! %%set-dotted!)
                 ((set! the-var new-value)
                  (var-set! new-value))
                 ((%%set-dotted! the-var new-value)
                  (var-set! new-value))
                 (the-var
                  (identifier? #'the-var)
                  __var)
                 ((the-var . args)
                  (__var . args)))))))
      ((_ var value)
       #'(defmutable var value : :t)))))

;;; Nominal templates
;;;
;;;   (deftemplate {T} Entry (struct () ((value : T))))
;;;   (definstance Count (Entry :fixnum))
;;;
;;; The first form defines the abstract Entry::template and a builder. Count
;;; uses that builder to declare a concrete type whose value slot holds a
;;; fixnum. A second definstance with the same arguments still introduces a
;;; distinct nominal type.
;;;
;;; A generic procedure can use the common layout through (Entry T). A concrete
;;; constructor or a write may need the identity of the selected instance. The
;;; ordinary class hierarchy supplies inherited methods, and link-template
;;; publishes the information needed for checks on open parameters.
(module Templates
  (import TypeReference Interface (only-in Using template-domain-layout)
          (only-in TypeCast erased-member?) (only-in TypedDefinitions declare-class/c)
          (phi: +1 TypeInfo))
  (export deftemplate definstance struct class)

  (defrules struct ())
  (defrules class ())

  ;; A nominal family in a concrete slot introduces a witness in the owner's
  ;; namespace. Repeated applications share the witness and expose both names.
  (defsyntax (declare-template-class stx)
    (syntax-case stx ()
      ((_ struct? (template: sigs) hd slots . opts)
       #'(declare-class/c (template: sigs) hd slots struct: struct? abstract: #t final: #f . opts))
      ((_ struct? (instance: backing) hd (slot ...) . opts)
       (let ((owner (if (identifier? #'hd) #'hd (stx-car #'hd)))
             (witnesses [])
             (definitions []))

         ;; A nested template application in a slot gets a concrete type owned
         ;; by the outer instance. For example, Inbox::queue names the queue
         ;; admitted by Inbox. Reuse an equal application within this instance
         ;; only.
         (def (project name type)
           (and (stx-pair? type) (identifier? (stx-car type))
                (let* ((head (stx-car type))
                       (constructor (syntax-local-value head false))
                       (args (stx-cdr type)))
                  (cond
                   ((template-info? constructor)
                    (let* ((view (resolve-type stx type))
                           (id (stx-identifier owner owner "::" name))
                           (prior (assoc view witnesses same-type?)))
                      (with-syntax ((id id) (application type))
                        (set! definitions
                          (cons (if prior
                                  (with-syntax ((prior (cdr prior))) #'(deftype id prior))
                                  #'(definstance id application))
                            definitions)))
                      (unless prior (set! witnesses (cons (cons view id) witnesses)))
                      id))
                   ;; These forms take only types as arguments. Other type macros
                   ;; may contain expressions (for example Fn contract predicates).
                   ((or (type-constructor-info? constructor)
                        (member head (list #'Maybe #'U #'Values) free-identifier=?))
                    (let* ((args (syntax->list args))
                           (single? (and (pair? args) (null? (cdr args))))
                           (parts (map (lambda (arg pos)
                                         (project (if single? name (stx-identifier name name "::" pos))
                                                  arg))
                                       args (map number->string (iota (length args))))))
                      (and (ormap identity parts)
                           (cons head (map (lambda (part arg) (or part arg)) parts args)))))
                   (else #f)))))
         (def (project-slot slot)
           (syntax-case slot (:~)
             ((name :~ pred sigil type . rest)
              (member #'sigil '(: :? :- ::-) free-identifier=?)
              (cond ((project #'name #'type)
                     => (lambda (id) [#'name #':~ #'pred #'sigil id :: #'rest]))
                    (else slot)))
             ((name sigil type . rest)
              (and (identifier? #'sigil) (member #'sigil '(: :? :- ::-) free-identifier=?))
              (cond ((project #'name #'type)
                     => (lambda (id) [#'name #'sigil id :: #'rest]))
                    (else slot)))
             (_ slot)))
         (with-syntax* (((field ...) (stx-map project-slot #'(slot ...)))
                        ((definition ...) (reverse definitions)))
           #'(begin definition ...
                    (declare-class/c (instance: backing) hd (field ...) struct: struct? . opts)))))))

  ;; Tie the concrete descriptor binding to its type application. Install slot
  ;; writers for class instances and domain checkers for uses where the compiler
  ;; cannot establish the concrete input type. The universal domain uses
  ;; identity.
  (defsyntax (link-template stx)
    (syntax-case stx ()
      ((_ instance backing application)
       (let* ((instance (syntax-local-value #'instance))
              (backing (syntax-local-value #'backing))
              (applied (resolve-type stx #'application)))
         (def (checker type)
           (with-syntax ((target type))
             (cond ((and (class-type-info? type) (eq? (!class-type-id type) 't)) #'identity)
                   ((and (erased-member? type) (not (fn-type-info? type)))
                    #'(lambda (x)
                        (raise-contract-violation-error "Template argument requires static type evidence" value: x)))
                   (else #'(lambda (x) (: x target))))))
         (let* ((family (type-application-info-constructor applied))
                (args (type-application-info-arguments applied))
                (operations
                 (if (interface-info? instance)
                   (let* ((domains (template-domains instance))
                          ((values _ sources) (template-domain-layout family (template-domains backing))))
                     (map (lambda (source)
                            (checker (if (pair? source)
                                       (resolve-type (list-ref domains (cdr source)))
                                       (list-ref args source))))
                          sources))
                   (map checker args)))
                (selectors (map (cut template-check-selector (type-application-info-id applied) <>)
                                (iota (length operations))))
                (klass (!runtime-type-descriptor instance)))
           (with-syntax ((klass klass)
                         (applied applied)
                         ((operation ...) operations)
                         ((check-selector ...) selectors)
                         (all-selectors (append selectors (or (pgetq template-checks:
                           (binding-properties (resolve-identifier klass))) [])))
                         (((selector setter) ...)
                          (if (interface-info? instance) []
                            (map (lambda (entry)
                                   [(slot-set-selector (car entry)) (cdr entry)])
                                 (!class-type-mutators instance)))))
             #'(begin
               (%#bind-runtime-properties! (klass)
                 (template-type: 'applied template-checks: 'all-selectors))
               (bind-method! klass 'selector setter) ...
               (let (check operation)
                 (bind-method! klass 'check-selector (lambda (_) check))) ...)))))))

  ;; A concrete descendant inherits the abstract layout. Its specialized parent
  ;; declarations supply the contracts for calls through each ancestor family.
  (defsyntax (inherit-template-checks stx)
    (syntax-case stx ()
      ((_ instance parent ...)
       (let ((klass (!runtime-type-descriptor (syntax-local-value #'instance)))
             (checks []))
         (for-each (lambda (parent)
                     (let (base (!runtime-type-descriptor (syntax-local-value parent)))
                       (for-each (lambda (selector)
                                   (unless (assq selector checks)
                                     (set! checks (cons (cons selector base) checks))))
                         (pgetq template-checks: (binding-properties (resolve-identifier base)) []))))
                   (syntax->list #'(parent ...)))
         (with-syntax ((klass klass) (selectors (map car checks))
                       (((selector . base) ...) checks))
           #'(begin
               (%#bind-runtime-properties! (klass) (template-checks: 'selectors))
               (bind-method! klass 'selector (direct-method-ref base #f 'selector)) ...))))))

  ;; Resolve applied parents in the mode required by the declaration. Abstract
  ;; classes inherit the shared base layouts. Concrete declarations also need
  ;; the parents' substituted contracts. Interface signature collection can
  ;; request those contracts without emitting another runtime interface.
  (defsyntax (emit-template-declaration stx)
    (syntax-case stx ()
      ((_ (emit ...) instance () . body)
       #'(emit ... instance . body))
      ((_ (emit ...) instance (super ...) . body)
       (let* ((supers (syntax->list #'(super ...)))
              (abstract-class? (syntax-case #'(emit ...) ()
                                 ((_ _ (template: _)) #t)
                                 (_ #f)))
              (parents (map (lambda (super index)
                              (cond ((identifier? super) super)
                                    (abstract-class?
                                     (template-info-backing (syntax-local-value (stx-car super))))
                                    (else (stx-identifier #'instance #'instance "::parent" (number->string index)))))
                            supers (iota (length supers))))
              (signatures? (syntax-case #'(emit ...) ()
                             ((_ signatures: _) #t)
                             (_ #f))))
         (with-syntax (((parent ...) parents)
                       (inherit (syntax-case #'(emit ...) ()
                                  ((_ _ (instance: _))
                                   (with-syntax (((schema ...)
                                                  (filter-map (lambda (super parent)
                                                                (and (stx-pair? super) parent))
                                                              supers parents)))
                                     #'(inherit-template-checks instance schema ...)))
                                  (_ #'(begin))))
                       ((definition ...)
                        (filter-map (lambda (super parent)
                                      (and (not abstract-class?) (not (identifier? super))
                                           (with-syntax ((parent parent) (application super))
                                             (if signatures?
                                               #'(instantiate-template signatures: parent application)
                                               #'(definstance parent application)))))
                                    supers parents)))
           #'(begin definition ... (emit ... (instance parent ...) . body) inherit))))))

  ;; Capture the declaration as a hygienic builder. Expand it once with erased
  ;; arguments for the shared layout. Inside a concrete expansion, a recursive
  ;; use with the same parameters denotes the instance being defined.
  (defsyntax (deftemplate stx)
    (syntax-case stx (@method struct class interface)
      ((_ (@method param ...) name (kind (super ...) . body))
       (and (identifier? #'name) (identifier-list? #'(param ...)))
       (begin
         (check-duplicate-identifiers #'(name param ...) stx)
         (unless (free-identifier=? #'kind #'interface)
           (syntax-case #'body ()
             ((_ . options)
              (when (stx-getq id: #'options)
                (raise-syntax-error #f "Each template instance needs its own class id" stx)))
             (_ (raise-syntax-error #f "Expected template slots" stx))))
         (with-syntax* ((declare
                         (syntax-case #'kind (struct class interface)
                           (struct #'(declare-template-class #t mode))
                           (class #'(declare-template-class #f mode))
                           (interface #'(define-interface mode))
                           (_ (raise-syntax-error #f "Expected struct, class or interface" stx #'kind))))
                        (builder (stx-identifier #'name #'name "::instantiate"))
                        (backing (stx-identifier #'name #'name "::template"))
                        (predicate (stx-identifier #'name #'name "::instance?"))
                        (backing? (stx-identifier #'name #'backing "?"))
                        ((actual ...) (gentemps #'(param ...)))
                        ((erased ...) (gentemps #'(param ...)))
                        (signatures (genident 'template-methods))
                        ((rigid ...) (gentemps #'(param ...)))
                        (abstract-self (genident 'self))
                        ;; Verify the same method declarations with arbitrary
                        ;; type arguments and a distinct nominal self. Only
                        ;; the erased backing declaration emits runtime methods.
                        ((define-signatures ...)
                         (if (free-identifier=? #'kind #'interface)
                           #'((defsyntax rigid (make-type-parameter-info)) ...
                              (defsyntax abstract-self (make-type-parameter-info))
                              (builder build: (define-interface signatures: signatures)
                                       abstract-self name rigid ...))
                           #'()))
                        (arity (stx-length #'(param ...))))
           ;; Each expansion binds the formal types around the original body.
           ;; The ordinary declaration macros see the provider's lexical names
           ;; and the caller's concrete type arguments in their own contexts.
           #'(begin
               (defrules builder ()
                 ((_ build: (emit (... ...)) instance family actual ...)
                  (begin
                    (deftype param actual) ...
                    (deftype self instance)
                    (defsyntax-for-type (name use)
                      (syntax-case use (param ...)
                        ((_ param ...) #'self)
                        ((_ . args) #'(family . args))))
                    (emit-template-declaration (emit (... ...)) instance (super ...) . body)))
                 ((_ instance family mode actual ...)
                  (builder build: declare instance family actual ...)))
               (deftype erased :t) ...
               (defsyntax name
                 (make-template-info (quote-syntax name) arity (quote-syntax backing)
                                     #f #f [] (quote-syntax builder) (quote-syntax backing)
                                     [(quote-syntax erased) ...]))
               define-signatures ...
               (builder backing name (template: signatures) erased ...)
               (def predicate backing?)))))
      (_ (raise-syntax-error #f "Expected template parameters, a name and a declaration" stx))))

  ;; A named instance invokes the template's own builder. Each declaration
  ;; supplies its own nominal identity, even with identical arguments.
  (defrule (definstance instance application)
    (instantiate-template #f instance application))

  ;; Validate the family and argument count before invoking the builder. The
  ;; signatures-only mode is used when inheriting interface contracts. Ordinary
  ;; instantiation also links the new descriptor to the family.
  (defsyntax (instantiate-template stx)
    (syntax-case stx ()
      ((_ mode instance (family arg ...))
       (and (identifier? #'instance) (identifier? #'family))
       (let (meta (syntax-local-value #'family false))
         (unless (template-info? meta)
           (raise-syntax-error #f "Expected a nominal template" stx #'family))
         (unless (= (type-constructor-info-arity meta) (stx-length #'(arg ...)))
           (raise-syntax-error #f "Wrong number of template arguments" stx))
         (stx-for-each (cut resolve-type stx <>) #'(arg ...))
         (with-syntax ((builder (template-info-builder meta))
                       (backing (template-info-backing meta)))
           (syntax-case #'mode ()
             (signatures:
              (begin
                (unless (syntax-local-interface-info? #'backing)
                  (raise-syntax-error #f "Expected an interface template mixin" stx #'family))
                (with-syntax ((signatures (genident 'method-signatures))
                              (abstract-self (genident 'self)))
                  #'(begin
                      (defsyntax abstract-self (make-type-parameter-info))
                      (builder build: (define-interface signatures: signatures)
                               abstract-self family arg ...)
                      (defsyntax instance (make-interface-info interface-methods: signatures))))))
             (#f
              #'(begin
                  (builder instance family (instance: backing) arg ...)
                  (link-template instance backing (family arg ...))))))))
      (_ (raise-syntax-error #f "Expected an instance name and a template application" stx)))))

(import TypeReference TypeCast Using ContractRules Interface TypedDefinitions Templates
        (phi: +1 TypeInfo ClassMeta))
