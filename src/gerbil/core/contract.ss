;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: contract and interface macros
;;;
prelude: :<root>
package: gerbil/core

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
         (import: TypeReference TypeCast Using ContractRules Interface TypedDefinitions)
         (phi: +1 (import: InterfaceInfo TypeEnv ClassMeta)))

(module InterfaceInfo
  (import "expander"
          "mop"
          MOP-2 MOP-3)
  (export #t)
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
     unchecked-implementation-macros))

  (defmethod {apply-macro-expander interface-info}
    (with-syntax ((cast (quote-syntax cast)))
      (lambda (self stx)
        (syntax-case stx ()
          ((_ obj)
           (with-syntax ((descriptor (interface-info-interface-descriptor self))
                         (klass      (!runtime-type-descriptor self)))
             #'(begin-annotation (@type klass)
                 (cast descriptor obj))))
          (_ (identifier? stx)
             (with-syntax ((descriptor (interface-info-interface-descriptor self)))
               #'descriptor))))))

  (def (interface-identifier->precedence-list id)
    (cons id (interface-info-interface-precedence-list (syntax-local-value id))))

  (def (interface-mixin->precedence-list lst)
    (let ((values linearized _)
          (c4-linearize [] lst
                        get-precedence-list: interface-identifier->precedence-list
                        struct: false
                        eq: free-identifier=?
                        get-name: stx-e))
      linearized))

  (def (interface-info-method-signature info method)
    (alet (sig (find (lambda (sig) (eq? method (car sig)))
                     (interface-info-interface-methods info)))
      (cdr sig)))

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

(module TypeReference
  (import (phi: +1 InterfaceInfo))
  (export #t (phi: +1 #t))

  (defrules Maybe ())

  (begin-syntax
    (defclass type-reference (identifier))

    (def (type-identifier? id)
      (and (identifier? id)
           (alet (t (syntax-local-value id false))
             (or (class-type-info? t)
                 (interface-info? t)
                 (type-reference? t)))))

    (def (resolve-type stx id)
      (let loop ((t (syntax-local-value id false)))
        (cond
         ((class-type-info? t) t)
         ((interface-info? t) t)
         ((type-reference? t)
          (loop (syntax-local-value (type-reference-identifier t) false)))
         ((not t)
          (raise-syntax-error #f "unresolved type" stx id))
         (else
          (raise-syntax-error #f "unexpected type; expected class, interface or type reference" stx id t)))))

    (def (resolve-type->identifier stx id)
      (let loop ((id id) (t (syntax-local-value id false)))
        (cond
         ((class-type-info? t) id)
         ((interface-info? t) id)
         ((type-reference? t)
          (let (id (type-reference-identifier t))
            (loop id (syntax-local-value id false))))
         ((not t)
          (raise-syntax-error #f "unresolved type" stx id))
         (else
          (raise-syntax-error #f "unexpected type; expected class, interface or type reference" stx id t)))))

    (def (resolve-type->type-descriptor stx id)
      (let (t (resolve-type stx id))
        (cond
         ((class-type-info? t)
          (!class-type-descriptor t))
         ((interface-info? t)
          (!runtime-type-descriptor t))
         (else
          (raise-syntax-error #f "unexpected type; expected class, interface or type reference" stx id t)))))

    ;; Return expressions only: other type positions still require identifiers.
    (def (resolve-return-type stx type)
      (let loop ((type type) (maybe? #f))
        (syntax-case type (Maybe)
          ((Maybe base) (loop #'base #t))
          ((Maybe . _)
           (raise-syntax-error #f "invalid Maybe return type; expected (Maybe Type)" stx type))
          (id (identifier? #'id)
              (if (type-identifier? #'id)
                (values #'id maybe?)
                (raise-syntax-error #f "invalid return type; expected class, interface or type reference" stx type)))
          (_ (raise-syntax-error #f "invalid return type; expected type identifier or (Maybe Type)" stx type)))))

    (def (resolve-return-type->type-descriptor stx type)
      (let* (((values base maybe?) (resolve-return-type stx type))
             (descriptor (resolve-type->type-descriptor stx base)))
        (if maybe? ['nullable descriptor] descriptor))))

  (defrules deftype ()
    ((_ reference-id type-id)
     (and (identifier? #'reference-id)
          (identifier? #'type-id))
     (defsyntax reference-id
       (make-type-reference identifier: (quote-syntax type-id))))))

(module TypeCast
  (import TypeReference (phi: +1 InterfaceInfo))
  (export #t)

  ;; Internal return adapter. Maybe always checks/adapts nonfalse results,
  ;; including calls through unchecked interface dispatch wrappers.
  (defsyntax (return-contract stx)
    (syntax-case stx ()
      ((_ expr type checked?)
       (let ((values base maybe?) (resolve-return-type stx #'type))
         (with-syntax ((base base))
           (cond
            (maybe? #'(return-contract expr type))
            ((stx-e #'checked?) #'(: expr base))
            (else #'(:- expr base))))))
      ((_ expr type)
       (let ((values base maybe?) (resolve-return-type stx #'type))
         (if maybe?
           (let (meta (resolve-type stx base))
             (with-syntax ((base base)
                           (klass (resolve-type->type-descriptor stx base)))
               (if (and (class-type-info? meta) (eq? (!class-type-id meta) 'void))
                 (with-syntax ((predicate (!class-type-predicate meta)))
                   #'(begin-annotation (@type (nullable klass))
                       (let (val (begin-annotation (@type.return (nullable klass)) expr))
                         (if (or (not val) (predicate val))
                           val
                           (contract-violation! expr (predicate val) val)))))
                 #'(:? (begin-annotation (@type.return (nullable klass)) expr) base))))
           #'expr)))))

  ;; checked type cast
  (defsyntax (: stx)
    (syntax-case stx ()
      ((_ expr type)
       (identifier? #'type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((class-type-info? meta)
           (with-syntax ((klass (!class-type-descriptor meta))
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
           (with-syntax ((klass (!runtime-type-descriptor meta))
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type klass)
                 (cast-it expr))))
          (else
           (raise-syntax-error #f "not a class type or interface" stx #'type)))))
      ((_ expr runtime: type)
       (identifier? #'type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((class-type-info? meta)
           (with-syntax ((klass (!class-type-descriptor meta))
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
           (with-syntax ((klass (!runtime-type-descriptor meta))
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type klass)
                 (cast-it expr))))
          (else
           (raise-syntax-error #f "not a class type or interface" stx #'type)))))))

  ;; OrFalse type assertion; #f is allowed (the null pointer, oh boy)
  (defsyntax (:? stx)
    (syntax-case stx ()
      ((_ expr type)
       (identifier? #'type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((class-type-info? meta)
           (with-syntax ((klass (!class-type-descriptor meta))
                         (predicate (!class-type-predicate meta)))
             (if (memq (!class-type-id meta)
                       ;; everything is t, void we don't need to check.
                       '(t void))
               #'(begin-annotation (@type (nullable klass)) expr)
               #'(begin-annotation (@type (nullable klass))
                   (let (val expr)
                     (if (or (not val) (predicate val))
                       val
                       (contract-violation! expr (predicate val) val)))))))
          ((interface-info? meta)
           (with-syntax ((klass (!runtime-type-descriptor meta))
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type (nullable klass))
                 (let (val expr)
                   (and val (cast-it val))))))
          (else
           (raise-syntax-error #f "not a class type or interface" stx #'type)))))))

  ;; type assertion (unchecked cast)
  (defsyntax (:- stx)
    (syntax-case stx ()
      ((_ expr type)
       (identifier? #'type)
       (with-syntax ((klass (resolve-type->type-descriptor stx #'type)))
         #'(begin-annotation (@type klass) expr)))))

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

  ;; default value
  (defrules := ())

  ;; nil checks
  (defrules check-nil! ()
    ((_ expr)
     (or expr (nil-dereference! expr))))

  (defsyntax (contract-violation! stx)
    (syntax-case stx ()
      ((macro ctx contract-expr value)
       (with-syntax ((src-ctx
                      (cond
                       ((or (stx-source #'ctx)
                            (stx-source stx)
                            (stx-source #'macro))
                        => (lambda (locat)
                             (call-with-output-string ""
                               (cut ##display-locat locat #t <>))))
                       (else
                        (expander-context-id (core-context-top))))))
         #'(begin-annotation (@contract-violation src-ctx contract-expr value)
             (abort!
              (raise-contract-violation-error
               "contract violation"
               context: 'src-ctx contract: 'contract-expr value: value)))))))

  (defsyntax (runtime-contract-violation! stx)
    (syntax-case stx ()
      ((macro ctx contract-expr value)
       (with-syntax ((src-ctx
                      (cond
                       ((or (stx-source #'ctx)
                            (stx-source stx)
                            (stx-source #'macro))
                        => (lambda (locat)
                             (call-with-output-string ""
                               (cut ##display-locat locat #t <>))))
                       (else
                        (expander-context-id (core-context-top))))))
         #'(abort!
            (raise-contract-violation-error
             "contract violation"
             context: 'src-ctx contract: 'contract-expr value: value))))))

  (defsyntax (nil-dereference! stx)
    (syntax-case stx ()
      ((macro expr)
       (with-syntax ((src-ctx
                      (cond
                       ((or (stx-source #'expr)
                            (stx-source stx)
                            (stx-source #'macro))
                        => (lambda (locat)
                             (call-with-output-string ""
                               (cut ##display-locat locat #t <>))))
                       (else
                        (expander-context-id (core-context-top))))))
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

(module TypeEnv
  (import "expander")
  (export #t)
  (defstruct type-env (var type checked? nullable? super)
    final: #t)

  (def (current-type-env)
    (syntax-local-value (syntax-local-introduce '@@type) false))

  (def (type-env-lookup var)
    (let loop ((te (current-type-env)))
      (cond
       ((not te) #f)
       ((free-identifier=? var (type-env-var te)) te)
       (else (loop (type-env-super te)))))))

(module Using
  (import TypeCast TypeReference (phi: +1 InterfaceInfo TypeEnv))
  (export #t (phi: +1 #t))

  (defsyntax (using stx)
    (syntax-case stx (:~)
      ((_ (id sigil Type flag) body ...)
       (and (identifier? #'sigil)
            (free-identifier=? #'sigil #':?)
            (eq? (stx-e #'flag) 'unchecked:))
       (if (interface-info? (resolve-type stx #'Type))
         #'(with-interface (id :? Type unchecked:) body ...)
         #'(with-class (id :? Type unchecked:) body ...)))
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
            (identifier? #'Type)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':?)))
       #'(let (id expr)
           (using (id :~ contract)
             (using (id ~ Type)
               body ...))))
      ((_ (id ~ Type) body ...)
       (and (identifier? #'id)
            (identifier? #'Type)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':?)))
       (let (meta (resolve-type stx #'Type))
         (cond
          ((interface-info? meta)
           #'(with-interface (id ~ Type) body ...))
          ((class-type-info? meta)
           #'(with-class (id ~ Type) body ...))
          (else
           (raise-syntax-error #f "unexpected type; must be a class type or interface" stx #'Type meta)))))
      ((_ (id :~ pred) body ...)
       (identifier? #'id)
       #'(with-contract (id :~ pred) body ...))
      ((_ (id :~ pred ~ Type) body ...)
       (and (identifier? #'id)
            (identifier? #'Type)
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
             (cond
              ((agetq slot slot-contracts) => syntax-local-introduce)
              (else #f))))
       (else #f)))

    (def (!class-slot-checked-method-contract? klass slot)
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
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr)
           #f))))

    (def (!class-slot-nullable? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (stx-ormap (lambda (x)
                    (and (identifier? x) (free-identifier=? x #':?)))
                  contract)))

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
           (let (str (symbol->string (stx-e id)))
             (alet (index (string-index str #\.))
               (and (fx> index 0)
                    (not (ormap string-empty? (string-split str #\.))))))))

    (def (split-dotted-identifier stx id)
      (let (parts (string-split (symbol->string (stx-e id)) #\.))
        (if (find string-empty? parts)
          (raise-syntax-error #f "bad dotted identifier" stx id)
          (cons (stx-identifier id (car parts))
                (map string->symbol (cdr parts))))))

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

  (defsyntax (with-class stx)
    (def (expand-body klass var Type body checked? maybe?)
      (with-syntax ((@@type (syntax-local-introduce '@@type))
                    (Type::t (if maybe?
                              ['nullable (!class-type-descriptor klass)]
                              (!class-type-descriptor klass)))
                    (var var)
                    (klass klass)
                    (checked? checked?)
                    (nullable? maybe?)
                    (cte (current-type-env))
                    ((body ...) body))
        #'(let (var (begin-annotation (@type Type::t) var))
            (let-syntax ((@@type
                          (make-type-env (quote-syntax var)
                                         'klass
                                         checked?
                                         nullable?
                                         'cte)))
              (let () body ...)))))

    (def (expand var Type body checked? checked-mutators? maybe?)
      (let* ((klass (syntax-local-value Type false))
             (expr-body (expand-body klass var Type body (or checked? checked-mutators?) maybe?)))
        (if checked?
          (with-syntax ((predicate
                         (let (instance? (!class-type-predicate klass))
                           (if maybe?
                             `(? (or not ,instance?))
                             instance?)))
                        (var var)
                        (expr-body expr-body))
            #'(with-contract (var :~ predicate)
                expr-body))
          expr-body)))

    (syntax-case stx (: :? :- ::-)
      ((_ (var :? Type flag) body ...)
       (eq? (stx-e #'flag) 'unchecked:)
       (expand #'var (resolve-type->identifier stx #'Type) #'(body ...) #f #t #t))
      ((_ (var ~ @Type) body ...)
       (type-reference? (syntax-local-value #'@Type false))
       (with-syntax ((Type (type-reference-identifier (syntax-local-value #'@Type))))
         #'(with-class (var ~ Type) body ...)))
      ((_ (var : Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #t #t #f))
      ((_ (var :? Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #t #t #t))
      ((_ (var :- Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #f #f #f))
      ((_ (var ::- Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #f #t #f))))

  (defsyntax (with-interface stx)
    (def (expand-body var Interface body checked? maybe?)
      (let (type (resolve-type stx Interface))
        (with-syntax ((@@type (syntax-local-introduce '@@type))
                      (type type)
                      (Instance::t (if maybe?
                                    ['nullable (!runtime-type-descriptor type)]
                                    (!runtime-type-descriptor type)))
                      (var var)
                      (checked? checked?)
                      (nullable? maybe?)
                      (cte (current-type-env))
                      ((body ...) body))
          #'(let (var (begin-annotation (@type Instance::t) var))
              (let-syntax ((@@type
                            (make-type-env (quote-syntax var)
                                           'type
                                           checked?
                                           nullable?
                                           'cte)))
                (let () body ...))))))

    (def (expand var Interface body checked? checked-methods? maybe?)
      (with-syntax ((expr-body (expand-body var Interface body (or checked? checked-methods?) maybe?)))

        (if checked?
          (if maybe?
            (with-syntax ((var var)
                          (Interface Interface))
              #'(let (var (and var (Interface var)))
                  expr-body))
            (with-syntax ((var var) (Interface Interface))
              #'(let (var (Interface var))
                  expr-body)))
          #'expr-body)))

    (syntax-case stx (: :? :- ::-)
      ((_ (var :? Interface flag) body ...)
       (eq? (stx-e #'flag) 'unchecked:)
       (expand #'var (resolve-type->identifier stx #'Interface) #'(body ...) #f #t #t))
      ((_ (var ~ @Type) body ...)
       (type-reference? (syntax-local-value #'@Type false))
       (with-syntax ((Type (type-reference-identifier (syntax-local-value #'@Type))))
         #'(with-interface (var ~ Type) body ...)))
      ((_ (var : Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #t #t #f))
      ((_ (var :? Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #t #t #t))
      ((_ (var :- Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #f #f #f))
      ((_ (var ::- Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #f #t #f))))

  (defsyntax (%%app-dotted stx)
    (syntax-case stx (%%ref-dotted)
      ((_ id rand ...)
       (identifier? #'id)
       #'(%%app-dotted (%%ref-dotted id) rand ...))
      ((_ (%%ref-dotted id) rand ...)
       (if (dotted-identifier? #'id)
         (with ([var . parts] (split-dotted-identifier stx #'id))
           (cond
            ((type-env-lookup var)
             => (lambda (te)
                  (let loop ((parts parts)
                             (type (type-env-type te))
                             (object var)
                             (checked-method? (type-env-checked? te))
                             (checked-receiver? (type-env-nullable? te))
                             (nil-check? #f))
                    (match parts
                      ([part . rest]
                       (cond
                        ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                         (let (str (symbol->string part))
                           (loop (cons (string->symbol
                                        (substring str 1 (string-length str)))
                                       rest)
                                 type object checked-method? checked-receiver? #t)))
                        ((class-type-info? type)
                         (with-syntax ((object
                                        (if nil-check?
                                          ['check-nil! object]
                                          object))
                                       (accessor (get-slot-accessor stx type part checked-receiver?)))
                           (cond
                            ((null? rest)
                             #'(%%app (accessor object) rand ...))
                            ((!class-slot-type type part)
                             => (lambda (slot-type)
                                  (let (slot-type (resolve-type stx slot-type))
                                    (loop rest slot-type
                                          #'(accessor object)
                                          (!class-slot-checked-method-contract? type part)
                                          (!class-slot-nullable? type part)
                                          #f))))
                            (else
                             (raise-syntax-error #f "unresolved dotted reference value; unknown type for slot" stx #'id part)))))
                        ((interface-info? type)
                         (if (null? rest)
                           (with-syntax ((object
                                          (if nil-check?
                                            ['check-nil! object]
                                            object))
                                         (method
                                          (stx-identifier #'id
                                            (if checked-method? "" "&")
                                            (interface-info-name type)
                                            "-" part)))
                             #'(method object rand ...))
                           (raise-syntax-error #f "illegal dotted reference; interface has no slots" stx #'id part)))
                        (else
                         (raise-syntax-error #f "unexpected type" stx type))))
                      (else
                       (with-syntax ((rator object))
                         #'(%%app rator rand ...)))))))
            (else
             ;; no type info for base of dots, dispatch to %%app
             #'(%%app id rand ...))))
         #'(%%app id rand ...)))
      ((_ arg ...)
       #'(%%app arg ...))))

  (defsyntax (%%ref-dotted stx)
    (syntax-case stx ()
      ((_ id)
       (dotted-identifier? #'id)
       (with ([var . parts] (split-dotted-identifier stx #'id))
         (cond
          ((type-env-lookup var)
           => (lambda (te)
                (let loop ((parts parts) (type (type-env-type te)) (object var)
                           (checked-receiver? (type-env-nullable? te)) (nil-check? #f))
                  (match parts
                    ([part . rest]
                     (cond
                      ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                       (let (str (symbol->string part))
                         (loop (cons (string->symbol
                                      (substring str 1 (string-length str)))
                                     rest)
                               type object checked-receiver? #t)))
                      ((class-type-info? type)
                       (with-syntax ((object
                                      (if nil-check?
                                        `(check-nil! ,object)
                                        object))
                                     (accessor (get-slot-accessor stx type part checked-receiver?)))
                         (cond
                          ((null? rest)
                           (cond
                            ((!class-slot-type type part)
                             => (lambda (slot-type)
                                   (with-syntax ((slot-type
                                                  (let (descriptor (resolve-type->type-descriptor stx slot-type))
                                                    (if (!class-slot-nullable? type part)
                                                      ['nullable descriptor]
                                                      descriptor))))
                                    #'(begin-annotation (@type slot-type)
                                        (accessor object)))))
                            (else
                             #'(accessor object))))
                          ((!class-slot-type type part)
                           => (lambda (next-type)
                                (loop rest (resolve-type stx next-type)
                                      #'(accessor object)
                                      (!class-slot-nullable? type part)
                                      #f)))
                          (else
                           (raise-syntax-error #f "unresolved dotted reference; unknown type for slot" stx #'id part)))))
                      ((interface-info? type)
                       (raise-syntax-error #f "illegal dotted reference; interface has no slots" stx #'id))
                      (else
                       (raise-syntax-error #f "unexpected type" stx type))))
                    (else object)))))
          (else
           ;; no type info for base of dots, dispatch to %%ref
           #'(%%ref id)))))
      ((_ id)
       #'(%%ref id))))

  (defsyntax (%%set-dotted! stx)
    (syntax-case stx ()
      ((_ id value)
       (dotted-identifier? #'id)
       (with ([var . parts] (split-dotted-identifier stx #'id))
         (cond
          ((type-env-lookup var)
           => (lambda (te)
                (let loop ((parts parts)
                           (type (type-env-type te))
                           (object var)
                           (checked-mutator? (type-env-checked? te))
                           (checked-receiver? (type-env-nullable? te))
                           (nil-check? #f))
                  (match parts
                    ([part . rest]
                     (cond
                      ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                       (let (str (symbol->string part))
                         (loop (cons (string->symbol
                                      (substring str 1 (string-length str)))
                                     rest)
                               type object checked-mutator? checked-receiver? #t)))
                      ((class-type-info? type)
                       (cond
                        ((null? rest)
                         (with-syntax ((object object)
                                       (mutator
                                        (get-slot-mutator
                                         stx type part
                                         ;; Check nullable receivers even for slots
                                         ;; without a value contract.
                                         (or checked-receiver?
                                             (and checked-mutator?
                                                  (!class-slot-contract type part))))))
                           (if nil-check?
                             #'(mutator (check-nil! object) value)
                             #'(mutator object value))))
                        ((!class-slot-type type part)
                         => (lambda (next-type)
                              (let (next-type (resolve-type stx next-type))
                                (with-syntax ((object
                                               (if nil-check?
                                                 `(check-nil! ,object)
                                                 object))
                                              (accessor (get-slot-accessor stx type part checked-receiver?)))
                                  (loop rest next-type
                                        #'(accessor object)
                                        (!class-slot-checked-mutator-contract? type part)
                                        (!class-slot-nullable? type part)
                                        #f)))))
                        (else
                         (raise-syntax-error #f "unresolved dotted setter; unknown type for slot" stx #'id part))))
                      ((interface-info? type)
                       (raise-syntax-error #f "illegal dotted setter; interface has no slots" stx #'id))
                      (else
                       (raise-syntax-error #f "unexpected type" stx type))))))))
          (else
           ;; no type info for base of dots, dispatch to set!
           (expand-set! stx)))))
      ((_ target value)
       (expand-set! stx)))))

(module ContractRules
  (export #t)

  (defrule (maybe pred)
    (? (or not pred)))

  (defrule (in-range? start end)
    (lambda (o)
      (and (fixnum? o)
           (fx>= o start)
           (fx< o end))))

  (defrule (in-range-inclusive? start end)
    (lambda (o)
      (and (fixnum? o)
           (fx<= start o end))))

  (defrule (list-of? pred)
    (lambda (o)
      (and (list? o)
           (andmap pred o))))

  (defrule (one-of val ...)
    (lambda (o)
      (or (eq? o `val) ...))))

(module ClassMeta
  (export #t)
  (import "expander" "mop" MOP-2 MOP-3)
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

  (defsyntax-case defmethod-for-meta ()
    ((_ klass (method arg ...) body rest ...)
     (identifier? #'method)
     (let (meta (syntax-local-value #'klass false))
       (unless (meta-object? meta)
         (raise-syntax-error #f "not a meta-object" stx #'klass meta))
       #'(begin-syntax
           (let (tab (meta-object-methods! (syntax-local-value #'klass)))
             (hash-put! tab 'method (lambda (arg ...) body rest ...))))))))

(module Interface
  (import TypeCast TypeReference Using
          (phi: +1 InterfaceInfo TypeEnv ClassMeta))
  (export #t (phi: +1 #t))

  (begin-syntax
    (def (check-signature! stx args return
                           optionals: (optionals-allowed? #t)
                           keywords: (keywords-allowed? #t))
      (when (stx-e return)
        (resolve-return-type stx return))
      (check-signature-spec! stx args
                             optionals: optionals-allowed?
                             keywords: keywords-allowed?))

    (def (check-valid-type! stx id)
      (let (info (syntax-local-value id false))
        (cond
         ((or (class-type-info? info)
              (interface-info? info)
              (type-reference? info)))
         ((not info)
          (raise-syntax-error #f "invalid signature; unknown type" stx id))
         (else
          (raise-syntax-error #f "invalid signature; not a a class type or interface" stx id info)))))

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
             (raise-syntax-error #f "invalid signature; positional arguments must precede keyword arguments"))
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

    (def (signature-contract? contract)
      (syntax-case contract (:~ :=)
        ((~ type)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (identifier? #'type))
        ((~ type := default)
        (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
        (identifier? #'type))
        ((:~ predicate-expr) #t)
        ((:~ predicate-expr := default) #t)
        ((:~ predicate-expr ~ type)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (identifier? #'type))
        ((:~ predicate-expr ~ type := default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (identifier? #'type))
        (_ #f)))

    (def (check-signature-contract-types! stx contract)
      (syntax-case contract (:~)
        ((~ type . maybe-default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (check-valid-type! stx #'type))
        ((:~ predicate-expr ~ type . maybe-default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)
                  (free-identifier=? #'~ #':?)))
         (check-valid-type! stx #'type))
        (_ (void))))

    (def (signature-arguments-in signature)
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
           (loop #'rest (cons #'(id default) result)))
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (syntax-case #'contract (:=)
             ((_ ... := default)
              (loop #'rest (cons #'(id default) result)))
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
           (loop #'rest (cons* #'(id default) #'kw result)))
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (syntax-case #'contract (:=)
             ((_ ... := default)
              (loop #'rest (cons* #'(id default) #'kw result)))
             (_ (loop #'rest (cons* #'id #'kw result)))))
          (id (identifier? #'id) (foldl cons #'id result))
          (_ (reverse! result)))))

    ;; A rest-only signature is an identifier, not a pair. Split explicitly:
    ;; the (in ... . tail) syntax pattern requires at least one input argument.
    (def (signature-arguments-in-split signature)
      (let-values (((head tail) (syntax-split-splice (signature-arguments-in signature) 0)))
        [head tail]))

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

    (def (make-interface-method-lambda-signature stx self Interface signature return unchecked-proc)
      (if (stx-e unchecked-proc)
        (make-procedure-lambda-signature stx
          (cons [self ': Interface] signature)
          return
          unchecked-proc)
        (let (return-type (resolve-return-type->type-descriptor stx return))
          [return: return-type])))

    (def (make-interface-method-contract stx self Interface signature checked?)
      (make-procedure-contract stx (cons [self (if checked? ': '::-) Interface] signature) checked?))

    (def (make-procedure-lambda-signature stx signature return unchecked)
      (def (type-e contract)
        (syntax-case contract (: :? :~ :- ::- :=)
          ((:? type . maybe-default)
           ['nullable (resolve-type->type-descriptor stx #'type)])
          ((: type . maybe-default)
           (resolve-type->type-descriptor stx #'type))
          ((~ type . maybe-default)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)))
           (core-quote-syntax 't::t))
          ((:~ pred-expr : type . maybe-default)
           #f)
          ((:~ pred-expr ~ type . maybe-default)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)))
           #f)
          (_ #f)))

      (let loop ((rest signature) (has-keywords? #f) (result []))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (loop #'rest #f (cons (core-quote-syntax 't::t) result)))
          (((id default) . rest)
           (identifier? #'id)
           (loop #'rest #f (cons (core-quote-syntax 't::t) result)))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest #f (cons (type-e #'contract) result)))
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest #f (cons (type-e #'contract) result)))
          ((kw id . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest #t (cons (core-quote-syntax 't::t) result)))
          ((kw (id _) . rest)
           (and (stx-keyword? #'kw) (identifier? #'id))
           (loop #'rest #t (cons (core-quote-syntax 't::t) result)))
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           (loop #'rest #t (cons (type-e #'contract) result)))
          (id
           (identifier? #'id)
           (let* ((arguments (if has-keywords?
                               (core-quote-syntax 't::t)
                               (foldl cons (core-quote-syntax 't::t) result)))
                  (return-type (resolve-return-type->type-descriptor stx return))
                  (unchecked (and (not has-keywords?)
                                  (stx-e unchecked)
                                  (core-quote-syntax unchecked))))
             [arguments: arguments
                         return: return-type
                         unchecked: unchecked]))
          (()
           (let* ((arguments (if has-keywords? (core-quote-syntax 't::t) (reverse! result)))
                  (return-type (resolve-return-type->type-descriptor stx return))
                  (unchecked (and (not has-keywords?)
                                  (stx-e unchecked)
                                  (core-quote-syntax unchecked))))
             [arguments: arguments return: return-type unchecked: unchecked])))))

    (def (make-procedure-contract stx signature checked?)
      (def (contract-e id contract)
        (with-syntax ((id id))
          (syntax-case contract (: :? :~ :- ::- :=)
            ((:? type . maybe-default)
             (if checked? #'(id :? type) #'(id :? type unchecked:)))
            ((:~ predicate-expr :? type . maybe-default)
             (if checked?
               #'(id :~ predicate-expr :? type)
               #'(id :? type unchecked:)))
            ((~ type . maybe-default)
             (or (free-identifier=? #'~ #'::-)
                 (free-identifier=? #'~ #':)
                 (free-identifier=? #'~ #':?))
             (if checked?
               #'(id ~ type)
               #'(id ::- type)))
            ((:- type . maybe-default)
             #'(id :- type))
            ((:~ predicate-expr ~ type . maybe-default)
             (or (free-identifier=? #'~ #'::-)
                 (free-identifier=? #'~ #':)
                 (free-identifier=? #'~ #':?))
             (if checked?
               #'(id :~ predicate-expr ~ type)
               #'(id ::- type)))
            ((:~ predicate-expr ~ type . maybe-default)
             (or (free-identifier=? #'~ #'::-)
                 (free-identifier=? #'~ #':)
                 (free-identifier=? #'~ #':?))
             (if checked?
               #'(id :~ predicate-expr ~ type)
               #'(id ::- type)))
            ((:~ predicate-expr :- type . maybe-default)
             (if checked?
               #'(id :~ predicate-expr :- type)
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

    (def (compatible-signatures? left right)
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
            (let (((values left-base left-maybe?) (resolve-return-type left left-return))
                  ((values right-base right-maybe?) (resolve-return-type right right-return)))
              (unless (and (eq? left-maybe? right-maybe?)
                           (free-identifier=? (resolve-type->identifier left left-base)
                                              (resolve-type->identifier right right-base)))
                (return #f)))
            #t))))

    (def (compatible-signature-type-contract? left right)
      (let loop ((left-rest left) (right-rest right))
        (match left-rest
          ([left . left-rest]
           (match right-rest
             ([right . right-rest]
              (and (compatible-type-contract? left right)
                   (loop left-rest right-rest)))
             (else #f)))
          (else (null? right-rest)))))

    (def (compatible-type-contract? left right)
      (andmap
       (lambda (a b)
         (syntax-case a (: :? :- :~ :=)
           ((~ type-a . _)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-))
            (syntax-case b (:~)
              ((~ type-b . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred ~ type-b . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred := _) #t)))
           ((:? type-a . _)
            (syntax-case b (:~ :?)
              ((:? type-b . _)
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred :? type-b . _)
               (contract-type-subtype? #'type-a #'type-b))
              (_ #f)))
           ((:- type-a . _)
            (syntax-case b (:~ :=)
              ((~ type-b . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred ~ type-b . rest)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred := _) #t)))
           ((:~ pred-a : type-a . _)
            (syntax-case b (:~)
              ((~ type-b . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred-b ~ type-b . _)
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred := _) #t)))
           ((:~ pred-a :? type-a . _)
            (syntax-case b (:? :~)
              ((:? type-b . _)
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred-b :? type-b . _)
               (contract-type-subtype? #'type-a #'type-b))
              (_ #f)))
           ((:~ pred-a :- type-a . _)
            (syntax-case b (:~)
              ((~ type-b . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred-b ~ type-b . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               (contract-type-subtype? #'type-a #'type-b))
              ((:~ pred-b := _) #t)))
           ((:~ pred-a . _)
            (syntax-case b (: :? :- :~)
              ((~ . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               #f)
              ((:~ pred-b ~ . _)
               (or (free-identifier=? #'~ #':)
                   (free-identifier=? #'~ #':?)
                   (free-identifier=? #'~ #':-))
               #f)
              (_ #t)))))
       left right))

    (def (contract-type-subtype? type-a type-b)
      (cond
       ((not type-a) (not type-b))
       ((not type-b) #f)
       ((free-identifier=? type-a type-b) #t)
       (else
        (let again ((klass-a (syntax-local-value type-a))
                    (klass-b (syntax-local-value type-b)))
          (cond
           ((eq? klass-a klass-b) #t)
           ((class-type-info? klass-a)
            (cond
             ((class-type-info? klass-b)
              (cond
               ((eq? (!class-type-id klass-a) (!class-type-id klass-b))
                #t)
               ((member type-b (!class-precedence-list klass-a) free-identifier=?)
                #t)
               (else #f)))
             ((type-reference? klass-b)
              (cond
               ((syntax-local-value (type-reference-identifier klass-b) false)
                => (lambda (klass-b) (again klass-a klass-b)))
               ;; the type reference cannot be resolved at this time, maybe it is
               ;; a (mutually) recursive type reference.
               ;; best we can do is ensure that it refers to the same type
               ((free-identifier=? type-a (type-reference-identifier klass-b))
                #t)
               (else #f)))
             (else #f)))
           ((interface-info? klass-a)
            (cond
             ((interface-info? klass-b)
              (cond
               ((member type-b (interface-info-interface-precedence-list klass-a)
                        free-identifier=?)
                #t)
               (else #f)))
             ((type-reference? klass-b)
              (cond
               ((syntax-local-value (type-reference-identifier klass-b) false)
                => (lambda (klass-b) (again klass-a klass-b)))
               ;; the type reference cannot be resolved at this time, maybe it is
               ;; a (mutually) recursive type reference.
               ;; best we can do is ensure that it refers to the same type
               ((free-identifier=? type-a (type-reference-identifier klass-b))
                #t)
               (else #f)))
             (else #f)))
           ((type-reference? klass-a)
            (cond
             ((syntax-local-value (type-reference-identifier klass-a) false)
              => (lambda (klass-a) (again klass-a klass-b)))
             ((type-reference? klass-b)
              (cond
               ((syntax-local-value (type-reference-identifier klass-b) false)
                => (lambda (klass-b) (again klass-a klass-b)))
               ;; the best we can do is check that they refer to the same type
               ((free-identifier=? (type-reference-identifier klass-a) (type-reference-identifier klass-b))
                #t)
               (else #f)))
             ;; the type reference cannot be resolved at this time, maybe it is
             ;; a (mutually) recursive type reference.
             ;; best we can do is ensure that it refers to the same type
             ((free-identifier=? type-b (type-reference-identifier klass-a))
              #t)
             (else #f)))
           (else #f))))))

    (def (signature-type-contract signature)
      (let loop ((rest signature) (positionals []) (keywords []))
        (syntax-case #'rest ()
          ((id . rest)
           (identifier? #'id)
           (loop #'rest (cons #'(:- :t) positionals) keywords))
          (((id default) . rest)
           (identifier? #'id)
           (loop #'rest (cons #'(:- :t) positionals) keywords))
          ((id . contract)
           (identifier? #'id)
           (loop #'rest (cons #'contract positionals) keywords))
          ((kw id . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id))
           (loop #'rest positionals
                 (cons (cons* (stx-e #'kw) #'id #'(:- :t))
                       keywords)))
          ((kw (id default) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id))
           (loop #'rest positionals
                 (cons (cons* (stx-e #'kw) #'id #'(:- :t))
                       keywords)))
          ((kw (id . contract) . rest)
           (loop #'rest positionals
                 (cons (cons* (stx-e #'kw) #'id #'contract)
                       keywords)))
          (_ (values (reverse! positionals)
                     (list-sort (lambda (a b) (keyword<? (stx-car a) (stx-car b)))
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

  (defsyntax (interface stx)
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
      (lambda (method)
        (let (signature (stx-car (stx-cdr method)))
          (with-syntax ((Interface Interface)
                        (method method)
                        (method-name (stx-car method)))
            (syntax/loc stx
              (definterface-method Interface method))))))

    (def (make-interface-namespace name)
      (if (module-context? (current-expander-context))
        (cond
         ((module-context-ns (current-expander-context))
          => (lambda (ns) (make-symbol ns "::" name)))
         (else name))
        (make-symbol (gensym name))))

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
           (reverse! (cons method-name result))))))

    (syntax-case stx ()
      ((_ hd spec ...)
       (or (identifier? #'hd)
           (identifier-list? #'hd))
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
                      ((mixin ...)
                       (if (identifier? #'hd) [] (syntax->list (stx-cdr #'hd))))
                      ((method ...)
                       (fold-methods #'(mixin ...) #'(spec ...)))
                      ((method-name ...)
                       (map stx-car #'(method ...)))
                      ((mixin-precedence-list ...)
                       (interface-mixin->precedence-list #'(mixin ...)))
                      ((values linearized-mixins)
                       (map syntax-local-value #'(mixin-precedence-list ...)))
                      ((method-name-spec ...)
                       (map (cut make-method-name-spec <> (stx-e #'namespace) linearized-mixins)
                            (map stx-e #'(method-name ...))))
                      ((method-signature ...)
                       (map stx-cdr #'(method ...)))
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
                      ((defmethod-impl ...)
                       (map (make-method-defs #'name)
                            #'(method ...)))
                      (defdescriptor
                        #'(def descriptor
                            (begin-annotation (@interface klass-quoted (method-name ...))
                              (make-interface-descriptor klass '(method-name-spec ...))))) ; constructor (none)
                      (defklass
                        #'(def klass
                            (begin-annotation (@mop.class klass-type-id
                                                          (interface-instance::t)
                                                          (method-name ...)
                                                          #f #t #t #f)
                              (make-class-type 'klass-type-id ; type id
                                               'name          ; name
                                               [interface-instance::t] ; super
                                               '(method-name ...) ; direct slots
                                               '((final: . #t) (struct: . #t)) ; plist
                                               #f))))
                      (putdesc
                       #'(class-type-properties-put! klass interface-descriptor: descriptor))
                      (defmake
                        #'(def (make obj)
                            (begin-annotation (@type.signature return: klass-quoted
                                                               effect: (cast)
                                                               arguments: (t::t))
                              (cast descriptor obj))))
                      (deftry-make
                        #'(def (try-make obj)
                            (begin-annotation (@type.signature return: (nullable klass-quoted)
                                                               effect: (cast)
                                                               arguments: (t::t))

                              (begin-annotation (@type (nullable klass-quoted))
                                (try-cast descriptor obj)))))
                      (defpred
                        #'(def predicate
                            (begin-annotation (@mop.predicate klass-quoted)
                              (lambda (obj)
                                (direct-instance? klass obj)))))
                      (defpred-instance
                        #'(def (instance-predicate obj)
                            (begin-annotation (@type.signature return: boolean::t
                                                               effect: (pure)
                                                               arguments: (t::t))
                              (and (satisfies? descriptor obj) #t))))
                      (definfo
                        #'(defsyntax name
                            (make-interface-info
                             name: 'name
                             type-descriptor: (quote-syntax klass)
                             id: 'klass-type-id
                             namespace: 'namespace
                             interface-mixin: [(quote-syntax mixin) ...]
                             interface-precedence-list: [(quote-syntax mixin-precedence-list) ...]
                             interface-methods: '(method ...)
                             interface-descriptor: (quote-syntax descriptor)
                             instance-constructor: (quote-syntax make)
                             instance-try-constructor: (quote-syntax try-make)
                             instance-predicate: (quote-syntax predicate)
                             instance-satisfies-predicate: (quote-syntax instance-predicate)
                             implementation-methods: [(quote-syntax method-impl-name) ...]
                             unchecked-implementation-methods: [(quote-syntax unchecked-method-impl-name) ...]
                             implementation-macros: [(quote-syntax macro-impl-name) ...]
                             unchecked-implementation-macros: [(quote-syntax unchecked-macro-impl-name) ...]))))
         #'(begin defklass defdescriptor putdesc defmake deftry-make defpred defpred-instance definfo
                  defmethod-impl ...)))))

  ;; syntax for defining interface (extension) methods
  (defsyntax (definterface-method stx)
    (def (make-unchecked-macro Interface unchecked-macro-name unchecked-method-name method signature return)
      (let (info (syntax-local-value Interface))
        (with-syntax ((Interface       Interface)
                      (unchecked-macro  unchecked-macro-name)
                      (unchecked-method unchecked-method-name)
                      (method           method)
                      (return           return)
                      ($self           (syntax-local-temp 'self))
                      (((in ...) tail) (signature-arguments-in-split signature))
                      ((out ...)       (signature-arguments-out signature)))
          (if (stx-null? #'tail)
            (syntax/loc stx
              (defdispatch-rule (unchecked-macro $self in ...)
                  lift: unchecked-method
                  (return-contract (interface-dispatch-method Interface method ($self out ...))
                    return #f)))
            (with-syntax (((out ... tail-out) #'(out ...)))
              (syntax/loc stx
                (defdispatch-rule (unchecked-macro $self in ... . tail)
                    lift: unchecked-method
                    (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out))
                      return #f))))))))

    (def (make-checked-macro Interface macro-name checked-method-name method signature return)
      (let (info   (syntax-local-value Interface))
        (with-syntax* ((Interface        Interface)
                       (macro            macro-name)
                       (method           method)
                       (checked-method   checked-method-name)
                       (return           return)
                       ($self            (syntax-local-temp 'self))
                       (((in ...) tail)  (signature-arguments-in-split signature))
                       ((out ...)        (signature-arguments-out signature))
                       (contract         (make-interface-method-contract stx #'$self #'Interface signature #t)))
          (if (stx-null? #'tail)
            (syntax/loc stx
              (defdispatch-rule (macro $self in ...)
                lift: checked-method
                (using contract
                  (if __DEBUG
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #t)
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #f)))))
            (with-syntax (((out ... tail-out) #'(out ...)))
              (syntax/loc stx
                (defdispatch-rule (macro $self in ... . tail)
                  lift: checked-method
                  (using contract
                    (if __DEBUG
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #t)
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #f))))))))))

    (def (make-unchecked-method-def Interface unchecked-method-name unchecked-macro-name method signature return)
      (with-syntax ((Interface Interface)
                    (unchecked-method unchecked-method-name)
                    (unchecked-macro  unchecked-macro-name)
                    (method           method)
                    (return           return)
                    (signature        signature)
                    ($self            (syntax-local-temp 'self))
                    (((in ...) tail)  (signature-arguments-in-split signature))
                    ((out ...)        (signature-arguments-out signature)))
        (if (stx-null? #'tail)
          (syntax/loc stx
            (define-values (unchecked-method)
              (lambda ($self in ...)
                (with-interface-unchecked-method-signature $self (Interface signature return)
                  (return-contract (interface-dispatch-method Interface method ($self out ...))
                    return #f)))
              macro: unchecked-macro))
          (with-syntax (((out ... tail-out) #'(out ...)))
            (syntax/loc stx
              (define-values (unchecked-method)
                (lambda ($self in ... . tail)
                  (with-interface-unchecked-method-signature $self (Interface signature return)
                    (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out))
                      return #f)))
                macro: unchecked-macro))))))

    (def (make-checked-method-def Interface checked-method-name checked-macro-name unchecked-method-name method signature return)
      (with-syntax ((Interface Interface)
                    (checked-method   checked-method-name)
                    (checked-macro    checked-macro-name)
                    (unchecked-method unchecked-method-name)
                    (method           method)
                    (signature        signature)
                    (return           return)
                    ($self            (syntax-local-temp 'self))
                    (((in ...) tail)  (signature-arguments-in-split signature))
                    ((out ...)        (signature-arguments-out signature)))
        (if (stx-null? #'tail)
          (syntax/loc stx
            (define-values (checked-method)
              (lambda ($self in ...)
                (with-interface-checked-method-signature $self (Interface signature return unchecked-method)
                  (if __DEBUG
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #t)
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #f))))
              macro: checked-macro))
          (with-syntax (((out ... tail-out) #'(out ...)))
            (syntax/loc stx
              (define-values (checked-method)
                (lambda ($self in ... . tail)
                  (with-interface-checked-method-signature $self (Interface signature return unchecked-method)
                    (if __DEBUG
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #t)
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #f))))
                macro: checked-macro))))))

      (syntax-case stx ()
        ((_ Interface (method signature return))
         (and (syntax-local-interface-info? #'Interface)
              (identifier? #'method))
         (let* ((info (syntax-local-value #'Interface))
                (interface-name (interface-info-name info))
                (method-name
                 (stx-identifier #'method interface-name "-" #'method))
                (checked-macro-name method-name)
                (unchecked-macro-name
                 (stx-identifier #'method "&"  method-name))
                (checked-method-name
                 (stx-identifier #'method "::" method-name))
                (unchecked-method-name
                 (stx-identifier #'method "__" method-name))
                (method (stx-e #'method)))
           (check-signature! stx #'signature #'return)
           (with-syntax ((defunchecked-macro
                           (make-unchecked-macro
                            #'Interface
                            unchecked-macro-name
                            unchecked-method-name
                            method
                            #'signature
                            #'return))
                         (defchecked-macro
                           (make-checked-macro
                            #'Interface
                            checked-macro-name
                            checked-method-name
                            method
                            #'signature
                            #'return))
                         (defunchecked-method
                           (make-unchecked-method-def
                            #'Interface
                            unchecked-method-name
                            unchecked-macro-name
                            method
                            #'signature
                            #'return))
                         (defchecked-method
                           (make-checked-method-def
                            #'Interface
                            checked-method-name
                            checked-macro-name
                            unchecked-method-name
                            method
                            #'signature
                            #'return)))
             #'(begin defunchecked-macro defchecked-macro
                      defunchecked-method defchecked-method))))))

  (defsyntax-case interface-dispatch-method ()
    ((_ Interface method (self arg ... :: rest))
     (and (syntax-local-interface-info? #'Interface)
          (identifier? #'method))
     (let* ((info (syntax-local-value #'Interface))
            (offset (or (interface-info-method-offset info (stx-e #'method))
                        (raise-syntax-error #f "unknown interface method"
                                            #'Interface #'method))))
       (with-syntax ((instance::t (!runtime-type-descriptor info))
                     (self-quoted (core-quote-syntax #'self))
                     ($object      (syntax-local-temp 'object))
                     ($method      (syntax-local-temp 'method))
                     (offset       offset))
         #'(begin-annotation (@interface-dispatch instance::t method self-quoted)
             (let ()
               (declare (not safe))
               (let (($object (##unchecked-structure-ref self 1 #f 'method))
                     ($method (##unchecked-structure-ref self offset #f 'method)))
                 (##apply $method $object arg ... rest)))))))
    ((_ Interface method (self arg ...))
     (and (syntax-local-interface-info? #'Interface)
          (identifier? #'method))
     (let* ((info (syntax-local-value #'Interface))
            (offset (or (interface-info-method-offset info (stx-e #'method))
                        (raise-syntax-error #f "unknown interface method"
                                            #'Interface #'method))))
       (with-syntax ((instance::t (!runtime-type-descriptor info))
                     (self-quoted (core-quote-syntax #'self))
                     ($object     (syntax-local-temp 'object))
                     ($method     (syntax-local-temp 'method))
                     (offset       offset))
         #'(begin-annotation (@interface-dispatch instance::t method self-quoted)
             (let ()
               (declare (not safe))
               (let (($object (##unchecked-structure-ref self 1 #f 'method))
                     ($method (##unchecked-structure-ref self offset #f 'method)))
                 ($method $object arg ...))))))))

  (begin-syntax
    ;; Shared closure factory for defdispatch-rule so typed functions, struct
    ;; constructors, and setters do not duplicate full syntax-case dispatch
    ;; templates per definition. Lazy immutable vector publication keeps module
    ;; load O(1) and SMP-safe.
    (def (make-dispatch-rule thunk)
      (let (cached #f)
        (lambda (stx)
          (cond
           ((stx-pair? stx)
            (let (args (stx-cdr stx))
              (if (stx-list? args)
                (let (spec (or cached
                               (let (v (thunk))
                                 (set! cached v)
                                 v)))
                  (stx-wrap-source
                   (cons (##vector-ref spec 0)
                         (cons (list (##vector-ref spec 2) args)
                               (##vector-ref spec 3)))
                   (stx-source stx)))
                (raise-syntax-error #f "Bad syntax; invalid match target" stx))))
           ((identifier? stx)
            (let (spec (or cached
                           (let (v (thunk))
                             (set! cached v)
                             v)))
              (##vector-ref spec 1)))
           (else
            (raise-syntax-error #f "Bad syntax; invalid match target" stx)))))))

  (defrule (defdispatch-rule (macro . in) lift: proc body rest ...)
    (defsyntax macro
      (make-dispatch-rule
       (lambda ()
         #'#(with-dispatch-arguments proc in (body rest ...))))))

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
                      (if (stx-keyword? arg)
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
                  ;; we don't expect any more optionals, process keywords
                  (else
                   (implode-keywords bindings args-rest)))))))))))

  (defsyntax-case definterface-extension-method (=>)
    ((_ Interface (method self . signature) => return body ...)
     (syntax-local-interface-info? #'Interface)
     (let* ((info           (syntax-local-value #'Interface))
            (interface-name (interface-info-name info)))
       (with-identifiers ((method-name      #'method interface-name "-" #'method)
                          (unchecked-macro  #'method "&"  #'method-name)
                          (checked-method   #'method "::" #'method-name)
                          (unchecked-method #'method "__" #'method-name))
         (with-syntax ((((in ...) tail)    (signature-arguments-in-split #'signature))
                       ((out ...)          (signature-arguments-out #'signature))
                       (checked-contract   (make-interface-method-contract stx #'self #'Interface #'signature #t))
                       (unchecked-contract (make-interface-method-contract stx #'self #'Interface #'signature #f))
                       (checked-macro       #'method-name))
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
                 (def checked-method
                   (lambda (self in ...)
                     (with-interface-checked-method-signature self (Interface signature return unchecked-method)
                       body ...))
                   macro: checked-macro))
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
                   (define-values (checked-method)
                     (lambda (self in ... . tail)
                       (with-interface-checked-method-signature self (Interface signature return unchecked-method)
                         body ...))
                     macro: checked-macro))))))))
    ((_ Interface (method self . signature) body ...)
     #'(definterface-extension-method Interface (method self . signature) => :t body ...)))

  (defsyntax-case with-interface-method-signature ()
    ((_ self (Interface signature return unchecked-proc) body ...)
     (let (checked? (and (stx-e #'unchecked-proc) #t))
       (with-syntax ((lambda-signature
                      (make-interface-method-lambda-signature stx
                        #'self #'Interface #'signature #'return #'unchecked-proc))
                     (contract
                      (make-interface-method-contract stx
                        #'self #'Interface #'signature checked?)))
         #'(begin-annotation (@type.signature . lambda-signature)
             (return-contract (using contract body ...) return))))))

  (defrule (with-interface-checked-method-signature self (Interface signature return unchecked-method)
             body ...)
    (with-interface-method-signature self (Interface signature return unchecked-method) body ...))

  (defrule (with-interface-unchecked-method-signature self (Interface signature return)
             body ...)
    (with-interface-method-signature self (Interface signature return #f) body ...))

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

(module TypedDefinitions
  (import TypeCast Using ContractRules TypeReference Interface
          (phi: +1 InterfaceInfo TypeEnv ClassMeta)
          (rename-in (only-in "mop" @method) (@method @method~)))
  (export #t (phi: +1 #t))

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

  (defsyntax (def/c stx)
    (def (make-definition id args return body)
      (check-signature! stx args return)
      (let ((values macro body)
            (definition-body body))
        (with-identifier (unchecked-proc  id "__" id)
          (with-syntax*
              ((checked-macro
                (if macro
                  macro
                  (stx-identifier id "@" id)))
               (defchecked-macro
                 (if macro
                   '(begin)
                   (make-checked-macro #'checked-macro id #'unchecked-proc
                                       args return)))
               (defunchecked-proc
                 (make-unchecked-proc #'unchecked-proc
                                      args return body))
               (defchecked-proc
                 (make-checked-proc id #'unchecked-proc #'checked-macro
                                    args return)))
            #'(begin defchecked-macro defunchecked-proc defchecked-proc)))))

    (def (definition-body body)
      (syntax-case body ()
        ((macro: macro body rest ...)
         (values #'macro #'(body rest ...)))
        (_
         (values #f body))))

    (def (make-unchecked-proc unchecked-proc signature return body)
      (with-syntax ((unchecked-proc  unchecked-proc)
                    (signature       signature)
                    (return          return)
                    (return-type     (resolve-return-type->type-descriptor stx return))
                    (in              (signature-arguments-in signature))
                    ((body ...)       body))
        (syntax/loc stx
          (define-values (unchecked-proc)
            (lambda in
              (with-procedure-signature (#f return #f)
                (begin-annotation (@type return-type)
                  (begin-annotation (@type.return return-type)
                    (return-contract
                      (with-procedure-unchecked-contract signature body ...)
                      return)))))))))

    (def (make-checked-proc checked-proc unchecked-proc checked-macro signature return)
      (with-syntax ((checked-proc   checked-proc)
                    (unchecked-proc unchecked-proc)
                    (checked-macro  checked-macro)
                    (signature      signature)
                    (return         return)
                    (return-type    (resolve-return-type->type-descriptor stx return))
                    (in             (signature-arguments-in signature))
                    ((out ...)      (signature-arguments-out signature)))
        (if (stx-list? #'in)
          (syntax/loc stx
            (define-values (checked-proc)
              (lambda in
                (with-procedure-signature (signature return unchecked-proc)
                  (begin-annotation (@type return-type)
                    (with-procedure-contract signature
                      (unchecked-proc out ...)))))
              macro: checked-macro))
          (syntax/loc stx
            (define-values (checked-proc)
              (lambda in
                (with-procedure-signature (signature return unchecked-proc)
                  (begin-annotation (@type return-type)
                    (with-procedure-contract signature
                      (##apply unchecked-proc out ...)))))
              macro: checked-macro)))))

    (def (make-checked-macro checked-macro checked-proc unchecked-proc signature return)
      (with-syntax ((checked-macro  checked-macro)
                    (checked-proc   checked-proc)
                    (unchecked-proc unchecked-proc)
                    (in             (signature-arguments-in signature))
                    ((out ...)      (signature-arguments-out signature))
                    (contract       (make-procedure-contract stx signature #t)))
        (if (stx-list? #'in)
          (syntax/loc stx
            (defdispatch-rule (checked-macro . in)
              lift: checked-proc
              (using contract
                (unchecked-proc out ...))))
          (syntax/loc stx
            (defdispatch-rule (checked-macro . in)
              lift: checked-proc
              (using contract
                (##apply unchecked-proc out ...)))))))

    (syntax-case stx (=> lambda/c)
      ((_ (id . args) => return body ...)
       (identifier? #'id)
       (if (is-signature? #'args)
         (make-definition #'id #'args #'return #'(body ...))
         ;; we only have a return type, so this is a plain def
         #'(def (id . args)
             (with-procedure-signature (#f return #f)
               body ...))))
      ((_ (id . args) body ...)
       (identifier? #'id)
       (if (is-signature? #'args)
         #'(def/c (id . args) => :t body ...)
         #'(def (id . args) body ...)))
      ((_ ((head . rest) . args) body ...)
       #'(def/c (head . rest)
           (lambda/c args body ...)))
      ((_ id (lambda/c hd body ...))
       (identifier? #'id)
       #'(def/c (id . hd) body ...))
      ((_ id expr)
       (identifier? #'id)
       #'(def id expr))))

  (defsyntax-case definline (=>)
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
     #'(definline (proc . signature) => :t body rest ...)))

  (defsyntax-case with-procedure-signature ()
    ((_ (#f return #f) body ...)
     (with-syntax ((return-type (resolve-return-type->type-descriptor stx #'return)))
       #'(begin-annotation (@type.signature return: return-type)
           (return-contract (let () body ...) return))))
    ((_ (signature return unchecked) body ...)
     (with-syntax ((lambda-signature (make-procedure-lambda-signature stx #'signature #'return #'unchecked)))
       #'(begin-annotation (@type.signature . lambda-signature)
           (return-contract (let () body ...) return)))))

  (defsyntax-case with-procedure-contract ()
    ((_ signature body ...)
     (with-syntax ((contract (make-procedure-contract stx #'signature #t)))
       #'(using contract body ...))))

  (defsyntax-case with-procedure-unchecked-contract ()
    ((_ signature body ...)
     (with-syntax ((contract (make-procedure-contract stx #'signature #f)))
       #'(using contract body ...))))

  (defsyntax (lambda/c stx)
    (def (make-lambda signature return body)
      (with-syntax ((in (signature-arguments-in signature))
                    (signature signature)
                    (return return)
                    ((body ...) body))
        (syntax/loc stx
          (lambda in
            (with-procedure-signature (signature return #f)
              (with-procedure-contract signature
                body ...))))))

    (syntax-case stx (=>)
      ((_ args => return body ...)
       (if (is-signature? #'args)
         (make-lambda #'args #'return #'(body ...))
         #'(lambda args
             (with-procedure-signature (#f return #f)
               body ...))))
      ((_ args body ...)
       (if (is-signature? #'args)
         #'(lambda/c args => :t body ...)
         #'(lambda args body ...)))))

  (defrule (def*/c id clause ...)
    (def id (case-lambda/c clause ...)))

  (defsyntax (case-lambda/c stx)
    (def (is-clause-signature? clause)
      (syntax-case clause (=>)
        ((args => return body ...) #t)
        ((args body ...)
         (is-signature? #'args))))

    (def (clause-e clause)
      (syntax-case clause (=>)
        ((args => return body ...)
         (if (is-signature? #'args)
           (begin
             (check-signature! stx #'args #'return keywords: #f optionals: #f)
             (with-syntax ((in (signature-arguments-in #'args)))
               #'(in
                  (with-procedure-signature (args return #f)
                    (with-procedure-contract args
                      body ...)))))
           #'(args
              (with-procedure-signature (#f return #f)
                body ...))))
        ((args body ...)
         (if (is-signature? #'args)
           (clause-e #'(args => :t body ...))
           clause))))

    (syntax-case stx ()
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
           (if (identifier? #'Interface)
             (if (syntax-local-interface-info? #'Interface)
               (if (interface-declaration? #'rest)
                 (raise-syntax-error #f "duplicate interface declaration" stx)
                 [#'Interface (reverse! pre) ... (syntax->list #'rest) ...])
               (raise-syntax-error #f "not defined as an interface" stx #'Interface))
             (raise-syntax-error #f "bad interface specification" stx #'Interface)))
          ((key detail . rest)
           (stx-keyword? #'key)
           (loop #'rest (cons* #'detail #'key pre))))))

    (def (generate-interface-method method-id type-id impl rest)
      (with-syntax (((Interface rest ...) (interface-declaration rest))
                    (Type type-id))
        (let* ((info        (syntax-local-value #'Interface))
               (method-name (stx-e method-id))
               (method-sig  (interface-info-method-signature info method-name)))
          (unless method-sig
            (raise-syntax-error #f "unknown interface method" stx #'Interface method-id))
          (with-syntax ((interface-method-name
                         (generate-interface-method-name info method-id))
                        (method-implementation
                         (generate-interface-method-implementation type-id method-id impl method-sig)))
            #'(defmethod (@method~ interface-method-name Type)
                method-implementation
                rest ...)))))

    (def (generate-interface-method-name info method-id)
      (stx-identifier method-id (interface-info-namespace info) "::" method-id))

    (def (generate-interface-method-implementation type-id method-id impl method-sig)
      (syntax-case impl ()
        ((form (self . args) body ...)
         (and (identifier? #'form)
              (or (free-identifier=? #'form #'lambda/c)
                  (free-identifier=? #'form #'lambda))
              (method-receiver? #'self))
             (with-syntax* (((receiver . head)
                         (generate-interface-lambda-head #'self #'args type-id method-id (car method-sig)))
                        (return-type
                         (syntax-local-introduce (cadr method-sig)))
                        ((body ...)
                         (method-body #'receiver #'(body ...) #t)))
           #' (lambda/c head => return-type body ...)))
        (_ impl)))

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
                   tail)))))

    (def (argument-type arg)
      (match arg
        ((? symbol? id)
         '(:- :t))
        ([id default]
         '(:- :t))
        ([id . contract]
         (extract-type contract))
        (else
         (raise-syntax-error #f "BUG: unexpected argument in signature" stx arg))))

    (def (extract-type contract)
      (match contract
        ([sigil detail . rest]
         (case sigil
           ((: ::-) ['::- (syntax-local-introduce detail)])
           ((:-)    [':-  (syntax-local-introduce detail)])
           ((:?)    [':?  (syntax-local-introduce detail)])
           ((:~ :=) (extract-type rest))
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
        (unless (eq? (resolve-type stx type)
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
           (identifier? #'last)
           (if (symbol? tail)
             (finish pos kws #'last)
             (syntax-error! "unexpected tail argument" #'last)))
          (()
           (if (null? tail)
             (finish pos kws [])
             (syntax-error! "missing tail argument" tail)))
          (_ (syntax-error! "unexpected formal in lambda" rest-args)))))

    (def (generate-class-method method-id type-id impl rest)
      (syntax-case impl ()
        ((form (self . args) body ...)
         (and (identifier? #'form)
              (or (free-identifier=? #'form #'lambda/c)
                  (free-identifier=? #'form #'lambda))
              (method-receiver? #'self))
         (with-syntax* ((receiver (lambda-receiver #'self))
                        (self     (method-receiver #'self type-id))
                        ((body ...)
                         (method-body #'receiver #'(body ...) #f))
                        (procedure
                         (syntax/loc stx
                           (lambda/c (self . args) body ...)))
                        ((rest ...) rest)
                        (method method-id)
                        (Type type-id))
           #'(defmethod (@method~ method Type)
               procedure rest ...)))
        ((form ((self . args) body ...) ...)
         (and (identifier? #'form)
              (or (free-identifier=? #'form #'case-lambda/c)
                  (free-identifier=? #'form #'case-lambda))
              (stx-map method-receiver? #'(self ...)))
         (with-syntax* (((receiver ...) (stx-map lambda-receiver #'(self ...)))
                        (((body ...) ...) (stx-map (cut method-body <> <> #f)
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
                       (procedure impl)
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

  (defsyntax (with-receiver stx)
    (syntax-case stx ()
      ((_ receiver expr)
       (with-syntax ((receiver (core-quote-syntax #'receiver)))
         #'(begin-annotation (@receiver receiver) expr)))
      ((recur receiver expr rest ...)
       #'(recur receiver (let () expr rest ...)))))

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
            (is-signature? #'((var contract ...) ...)))
       #'(let/c id ((var init contract ...) ...) => :t body ...))
      ((_ . body)
       #'(let . body))))

  (defsyntax (defclass/c stx)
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
              '(id: struct: name: constructor: transparent: final: print: equal: metaclass: acyclic:)))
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

    (def (slot-contract-normalize slot-spec)
      (alet (contract (slot-contract slot-spec))
        (contract-normalize contract)))

    (def (contract-normalize contract)
      (syntax-case contract (:~ :? := :-)
        ((pre ... := _)
         (contract-normalize #'(pre ...)))
        ((:~ pred :? type)
         #'(:~ (? (or not pred)) :? type))
        ((:- type) #f)
        (_ contract)))

    (def (slot-contract-type slot-spec)
      (alet (contract (slot-contract slot-spec))
        (contract-type contract)))

    (def (contract-type contract)
      (syntax-case contract (:~)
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

    (def (slot-contract-predicate slot-spec)
      (alet (contract (slot-contract slot-spec))
        (contract-predicate contract)))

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

    (def (infer-slot-type slot type-a type-b)
      (cond
       ((not type-a) type-b)
       ((not type-b) type-a)
       ((free-identifier=? type-a type-b) type-a)
       (else
        (let again ((klass-a (syntax-local-value type-a))
                    (klass-b (syntax-local-value type-b)))
          (cond
           ((eq? klass-a klass-b) type-a)
           ((class-type-info? klass-a)
            (cond
             ((class-type-info? klass-b)
              (cond
               ((eq? (!class-type-id klass-a) (!class-type-id klass-b))
                type-a)
               ((member type-a (!class-precedence-list klass-b) free-identifier=?)
                type-b)
               ((member type-b (!class-precedence-list klass-a) free-identifier=?)
                type-a)
               (else
                (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
             ((type-reference? klass-b)
              (cond
               ((syntax-local-value (type-reference-identifier klass-b) false)
                => (lambda (klass-b) (again klass-a klass-b)))
               ;; the type reference cannot be resolved at this time, maybe it is
               ;; a (mutually) recursive type reference.
               ;; best we can do is ensure that it refers to the same type
               ((free-identifier=? type-a (type-reference-identifier klass-b))
                type-a)
               (else
                (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b))))
             (else
              (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
           ((interface-info? klass-a)
            (cond
             ((interface-info? klass-b)
              (cond
               ((member type-a (interface-info-interface-precedence-list klass-b)
                        free-identifier=?)
                type-b)
               ((member type-b (interface-info-interface-precedence-list klass-a)
                        free-identifier=?)
                type-a)
               (else
                (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
             ((type-reference? klass-b)
              (cond
               ((syntax-local-value (type-reference-identifier klass-b) false)
                => (lambda (klass-b) (again klass-a klass-b)))
               ;; the type reference cannot be resolved at this time, maybe it is
               ;; a (mutually) recursive type reference.
               ;; best we can do is ensure that it refers to the same type
               ((free-identifier=? type-a (type-reference-identifier klass-b))
                type-a)
               (else
                (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b))))
             (else
              (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
           ((type-reference? klass-a)
            (cond
             ((syntax-local-value (type-reference-identifier klass-a) false)
              => (lambda (klass-a) (again klass-a klass-b)))
             ((type-reference? klass-b)
              (cond
               ((syntax-local-value (type-reference-identifier klass-b) false)
                => (lambda (klass-b) (again klass-a klass-b)))
               ;; the best we can do is check that they refer to the same type
               ((free-identifier=? (type-reference-identifier klass-a) (type-reference-identifier klass-b))
                type-a)
               (else
                (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b))))
             ;; the type reference cannot be resolved at this time, maybe it is
             ;; a (mutually) recursive type reference.
             ;; best we can do is ensure that it refers to the same type
             ((free-identifier=? type-b (type-reference-identifier klass-a))
              type-b)
             (else
              (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b))))
           (else
            (raise-syntax-error #f "unexpected slot type" stx slot type-a klass-a)))))))

    ;; super list => (values slots {hash slot -> type})
    (def (get-mixin-slots super)
      (def tab (make-hash-table-eq))
      (let loop ((rest super) (result []))
        (match rest
          ([type-id . rest]
           (let* ((klass (resolve-type stx type-id))
                  (slots (!class-type-slots klass)))
             (let loop-inner ((rest-slots slots) (result result))
               (match rest-slots
                 ([slot . rest-slots]
                  (let (slot-type (hash-ref tab slot absent-value))
                    (cond
                     ((eq? slot-type absent-value)
                      (hash-put! tab slot (!class-slot-type klass slot))
                      (loop-inner rest-slots (cons slot result)))
                     ((not slot-type)
                      ;; it's there, but we don't have a type
                      (hash-put! tab slot (!class-slot-type klass slot))
                      (loop-inner rest-slots result))
                     (else
                      (let (other-slot-type (!class-slot-type klass slot))
                        (let (slot-type (infer-slot-type slot other-slot-type slot-type))
                          (hash-put! tab slot slot-type)
                          (loop-inner rest-slots result)))))))
                 (else
                  (loop (append (!class-type-super klass) rest) result))))))
          (else (values (reverse! result) tab)))))

    (def (get-slot-table slots mixin-slots super contract-e getf mixf)
      (def tab (make-hash-table-eq))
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

    (def (get-slot-contracts slots mixin-slots super slot-type-table)
      (get-slot-table slots mixin-slots super
                      slot-contract-normalize
                      !class-slot-contract
                      (lambda (slot a b)
                        (defrule (incompatible-contracts!)
                          (raise-syntax-error #f "incompatible slot contracts" stx slot a b))
                        (syntax-case a (: :? :- :~)
                          ((: . _)
                           (syntax-case b (:? :~)
                             ((~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(: type)))
                             ((:~ pred . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred : type)))))
                          ((:? . _)
                           (syntax-case b (:~ :?)
                             ((:? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:? type)))
                             ((:~ pred :? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred :? type)))
                             (_ (incompatible-contracts!))))
                          ((:- . _)
                           (syntax-case b (:~)
                             ((~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:- type)))
                             ((:~ pred . rest)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred :- type)))))
                          ((:~ pred-a : . _)
                           (syntax-case b (:~)
                             ((:~ pred-b . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) : type)))
                             (_ (with-syntax ((type (hash-ref slot-type-table slot)))
                                  #'(:~ pred-a : type)))))
                          ((:~ pred-a :? . _)
                           (syntax-case b (:? :~)
                             ((:? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred-a :? type)))
                             ((:~ pred-b :? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) :? type)))
                             ((:~ pred-b . _)
                              (incompatible-contracts!))
                             (_ (incompatible-contracts!))))
                          ((:~ pred-a :- . _)
                           (syntax-case b (:~)
                             ((~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-)))
                             ((:~ pred-b . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) :- type)))))
                          ((:~ pred-a . _)
                           (syntax-case b (: :? :- :~)
                             ((:~ pred-b ~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) : type)))
                             (_ (with-syntax ((type (hash-ref slot-type-table slot)))
                                  #'(:~ pred-a : type)))))))))

    (def (get-slot-defaults slots mixin-slots super)
      (get-slot-table slots mixin-slots super
                      slot-default
                      !class-slot-default
                      (lambda (slot a b) a)))

    (def (update-slot-types! slots slot-type-table)
      (for-each
        (lambda (slot-spec)
          (let (slot (slot-name slot-spec))
            (alet (slot-type (slot-contract-type slot-spec))
              (cond
               ((hash-get slot-type-table slot)
                => (lambda (other-slot-type)
                     (let (slot-type (infer-slot-type slot other-slot-type slot-type))
                       (hash-put! slot-type-table slot slot-type))))
               (else
                (hash-put! slot-type-table slot slot-type))))))
        slots))


    (def (syntax-local-value/context id)
      (syntax-local-value
       id
       (lambda (id) (raise-syntax-error #f "not a class meta type binding" stx id))))

    ;; TODO this has to become a base utility in :gerbil/runtime/c4
    (def (order-slots slots super)
      (let* (((values precedence-list base-struct)
              (c4-linearize [] super
                            get-precedence-list:
                            (lambda (klass-id)
                              (cons klass-id
                                    (!class-precedence-list (syntax-local-value/context klass-id))))
                            struct:
                            (lambda (klass-id)
                              (!class-type-struct? (syntax-local-value/context klass-id)))
                            eq: free-identifier=?
                            get-name: stx-e))
             (base-fields
              (if base-struct
                (let (klass (syntax-local-value base-struct))
                  (cond
                   ((!class-type-ordered-slots klass))
                   (else
                    (let (ordered
                          (order-slots (!class-type-slots klass)
                                       (!class-type-super klass)))
                      (set! (!class-type-ordered-slots klass)
                        ordered)
                      ordered))))
                []))
             (r-fields (reverse base-fields))
             (seen-slots
              (let (tab (make-hash-table-eq))
                (for-each (cut hash-put! tab <> #t) base-fields)
                tab))
             (process-slot
              (lambda (slot)
                (unless (hash-get seen-slots slot)
                  (hash-put! seen-slots slot #t)
                  (set! r-fields (cons slot r-fields))))))
        (for-each
          (lambda (mixin)
            (let (klass (syntax-local-value mixin))
              (unless (!class-type-struct? klass)
                (cond
                 ((!class-type-ordered-slots klass)
                  => (lambda (ordered) (for-each process-slot ordered)))
                 (else
                  (let (ordered
                        (order-slots (!class-type-slots klass)
                                     (!class-type-super klass)))
                    (set! (!class-type-ordered-slots klass)
                      ordered)
                    (for-each process-slot ordered)))))))
          precedence-list)
        (for-each process-slot slots)
        (reverse r-fields)))

    (def (wrap e-stx)
      (stx-wrap-source e-stx (stx-source stx)))

    (def (generate-defclass id super-ref slots body)
      (def (make-id . args)
        (apply stx-identifier id args))
      (check-duplicate-identifiers (map slot-name slots) stx)
      (check-signature-spec! stx slots keywords: #f)
      (check-typedef-body! body)
      (let* (((values mixin-slots slot-type-table)
              (get-mixin-slots super-ref))
             (slot-contract-table (get-slot-contracts slots mixin-slots super-ref slot-type-table))
             (slot-default-table  (get-slot-defaults slots mixin-slots super-ref))
             (ordered-slots (order-slots (map slot-name slots) super-ref)))
        (update-slot-types! slots slot-type-table)

        (with-syntax* (((values slots)
                        (map slot-name slots))
                       ((values mixin-slots)
                        (filter (lambda (slot) (not (memq slot slots)))
                                mixin-slots))
                       ((values name)
                        (symbol->string (stx-e id)))
                       ((values super)
                        (map syntax-local-value super-ref))
                       ((values struct?)
                        (stx-getq struct: body))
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
                          properties))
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
                        (if (or (not (null? type-constructor))
                                (and (zero? (hash-length slot-contract-table))
                                     (zero? (hash-length slot-default-table)))
                                metaclass)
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
                        (with-syntax ((((slot . type) ...)
                                       (list-sort
                                        (lambda (a b)
                                          (string<? (symbol->string (stx-e (car a)))
                                                    (symbol->string (stx-e (car b)))))
                                        (filter (lambda (st) (cdr st))
                                                (hash->list slot-type-table)))))
                          #'[['slot :: (quote-syntax type)] ...]))
                       (meta-type-slot-contracts
                        (with-syntax ((((slot . contract) ...)
                                       (list-sort
                                        (lambda (a b)
                                          (string<? (symbol->string (stx-e (car a)))
                                                    (symbol->string (stx-e (car b)))))
                                        (hash->list slot-contract-table))))
                          #'[['slot :: 'contract] ...]))
                       (meta-type-slot-defaults
                        (with-syntax ((((slot . default) ...)
                                       (list-sort
                                        (lambda (a b)
                                          (string<? (symbol->string (stx-e (car a)))
                                                    (symbol->string (stx-e (car b)))))
                                        (hash->list slot-default-table))))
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
                       (meta-type-constructor #'(quote-syntax make-type))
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
                          ((or (not (null? type-constructor))
                               (and (zero? (hash-length slot-contract-table))
                                    (zero? (hash-length slot-default-table)))
                               metaclass)
                           ;; use the raw constructor from defclass-type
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
                                             (usetf (stx-identifier rawsetf "&" rawsetf)))
                                 (wrap
                                  #'(def/c (setf ($obj : type) slot-spec) => :void
                                      (usetf $obj slot))))))
                           #'(slot ... mixin-slot ...)
                           #'(setf ... mixin-setf ...)
                           #'(rawsetf ... mixin-rawsetf ...)))))
          #'(begin defklass defmeta defmake defsetf ...))))

    (syntax-case stx ()
      ((_ hd (slot ...) . body)
       (generate #'hd #'(slot ...) #'body))))

  (defrule (defstruct/c hd slots . body)
    (defclass/c hd slots struct: #t . body))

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

  (defsyntax (defmutable* stx)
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
             (def (var) __var)
             (def/c (var-set! (new-value ~ . contract))
               (set! __var new-value)))))
      ((_ var value)
       #'(defmutable* var value : :t))))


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
                 ((the-var arg (... ...))
                  (__var arg (... ...))))))))
      ((_ var value)
       #'(defmutable var value : :t)))))

(import TypeReference TypeCast Using ContractRules Interface TypedDefinitions
        (phi: +1 InterfaceInfo TypeEnv ClassMeta))
