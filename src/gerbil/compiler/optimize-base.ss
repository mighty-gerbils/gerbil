;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        "../runtime/c3"
        "base"
        "compile")
(export #t (import: "../core/expander"))

(def current-compile-optimizer-info
  (make-parameter #f))
(def current-compile-class-methods-overlay
  (make-parameter #f))
(def current-compile-optimizer-delta
  (make-parameter #f))
(def current-compile-mutators
  (make-parameter #f))
(def current-compile-local-type
  (make-parameter #f))
(def current-compile-path-type
  (make-parameter []))
(def current-compile-type-changed?
  (make-parameter #f))

(defstruct optimizer-info (type classes ssxi methods)
  constructor: :init!)

(defmethod {:init! optimizer-info}
  (lambda (self)
    (struct-instance-init! self (make-hash-table-eq) (make-hash-table-eq) (make-hash-table-eq) (make-hash-table-eq))))

;;; optimizer-info: types
(defstruct !type (id)
  equal: #t print: #t)

(defstruct (!abort !type) ()
  constructor: :init!
  equal: #t)

(defstruct (!alias !type) ()
  equal: #t)

;; A value type, not a class or a callable descriptor.
(defstruct (!nullable-type !type) (base)
  equal: #t)

(def (nullable-type type)
  (cond
   ((not type) #f)
   ((!nullable-type? type) type)
   ((memq (!type-id type) '(t false)) type)
   (else (make-!nullable-type 'nullable type))))

(defclass !signature (return effect arguments unchecked origin)
  final: #t equal: #t print: #t)

(defstruct (!procedure !type) ((signature :? !signature))
  equal: #t print: #t)

;;; MOP
(defstruct (!class-meta !type) (class)
  constructor: :init!)

(defstruct (!class !type)
  (super ;; ListOf Symbol; super type runtime identifiers
   precedence-list ;; ListOf Symbol; linearized super precendence list
   slots ;; ListOf Symbol; direct class slots
   fields ;; ListOf Symbol; slot field layout for direct/struct instances
   constructor  ;; OrFalse Symbol; constructor method
   struct? ;; Boolean; is it a struct?
   final?  ;; Boolean; is it a final class?
   system? ;; Boolean; is it a system class?
   metaclass ;; OrFalse Symbol; the metaclass of the class
   methods) ;; Map Symbol -> Symbol; known method implementations
  constructor: :init!
  equal: #t
  print: (super precedence-list))

(defstruct (!predicate !procedure) ()
  constructor: :init!
  equal: #t)
(defstruct (!constructor !procedure)()
  constructor: :init!
  equal: #t)
(defstruct (!accessor !procedure) (slot checked?)
  constructor: :init!
  equal: #t)
(defstruct (!mutator !procedure) (slot checked?)
  constructor: :init!
  equal: #t)

;; interfaces
(defstruct (!interface !type)
  (methods) ;; ListOf Symbol; list of interface methods
  equal: #t)

;; procedures
(defstruct (!lambda !procedure) (arity dispatch inline inline-typedecl)
  constructor: :init!
  equal: #t)
(defstruct (!case-lambda !procedure) (clauses)
  constructor: :init!
  equal: #t)
(defstruct (!kw-lambda !procedure) (table dispatch)
  equal: #t constructor: :init!)
(defstruct (!kw-lambda-primary !procedure) (keys main)
  equal: #t constructor: :init!)

;; primitive markers (necessary to avoid unsound call optimizations)
(defclass !primitive ()
  equal: #t)

(defstruct (!primitive-predicate !primitive !procedure) ()
  constructor: :init!
  equal: #t)

(defstruct (!primitive-lambda !primitive !lambda) ()
  constructor: :init!
  equal: #t)
(defstruct (!primitive-case-lambda !primitive !case-lambda) ()
  constructor: :init!
  equal: #t)

;;; methods
(defmethod {:init! !abort}
  (lambda (self)
    (set! self.id 'abort)))

(defmethod {:init! !class-meta}
  (lambda (self klass)
    (set! self.id 'class)
    (set! self.class klass)))

(defmethod {:init! !class}
  (case-lambda
    ((self id super slots ctor-method struct? final? system? metaclass)
     ;; 1. check finality
     (let lp ((rest super))
       (match rest
         ([super-id . rest]
          (when (!class-final? (optimizer-resolve-class `(!class ,id) super-id))
            (raise-compile-error "cannot extend final class"
                                 `(!class ,id) super-id))
          (lp rest))
         (else (void))))

     (let* ((ctor-method
             (or ctor-method
                 ;; 2. check/infer from super constructor method name
                 (let lp ((rest super) (method #f))
                   (match rest
                     ([super-id . rest]
                      (let (klass (optimizer-resolve-class `(!class ,id) super-id))
                        (cond
                         ((!class-constructor klass)
                          => (lambda (ctor-method)
                               (if method
                                 (if (eq? ctor-method method)
                                   (lp rest ctor-method)
                                   (raise-compile-error "conflicting implicit constructor methods"
                                                        `(!class ,id) method ctor-method))
                                 (lp rest ctor-method))))
                         (else
                          (lp rest method)))))
                     (else method)))))
            ((values precedence-list base-struct)
             ;; 3. compute super precedence list
             (c4-linearize [] super
                           get-precedence-list:
                           (lambda (klass-id)
                             (cons klass-id
                                   (!class-precedence-list
                                    (optimizer-resolve-class `(!class ,id) klass-id))))
                           struct:
                           (lambda (klass-id)
                             (!class-struct?
                              (optimizer-resolve-class `(!class ,id) klass-id)))
                           eq: eq?
                           get-name: identity))
            (precedence-list
             (cond
              ((memq id '(t object class)) precedence-list)
              ((memq 'object::t precedence-list)
               precedence-list)
              (system?
               (if (memq 't::t precedence-list)
                 precedence-list
                 (append precedence-list '(t::t))))
              (else
               (let loop ((tail precedence-list) (head []))
                 (match tail
                   ([hd . rest]
                    (if (eq? hd 't::t)
                      (foldl cons (cons 'object::t tail) head)
                      (loop rest (cons hd head))))
                   (else
                    (foldl cons '(object::t t::t) head)))))))
            (fields
             ;; 4. compute slot->field mapping for direct instances/structs
             (compute-class-fields `(!class ,id) precedence-list slots)))
       (set! self.id id)
       (set! self.super super)
       (set! self.precedence-list precedence-list)
       (set! self.slots slots)
       (set! self.fields fields)
       (set! self.constructor ctor-method)
       (set! self.struct? struct?)
       (set! self.final? final?)
       (set! self.metaclass metaclass)))

    ;; ssxi loader
    ((self id super precedence-list slots fields constructor struct? final? system? metaclass methods)
     (set! self.id id)
     (set! self.super super)
     (set! self.precedence-list precedence-list)
     (set! self.slots slots)
     (set! self.fields fields)
     (set! self.constructor constructor)
     (set! self.struct? struct?)
     (set! self.final? final?)
     (set! self.metaclass metaclass)
     (when methods
       (set! self.methods (list->hash-table-eq methods))))))

(def (compute-class-fields where precedence-list direct-slots)
  (c4-compute-class-slots precedence-list direct-slots
    (lambda (mixin)
      (!class-fields (optimizer-resolve-class where mixin)))
    (lambda (slot-list slot-table)
      (cdr slot-list))))

(def (!class-slot->field-offset klass slot)
  (let lp ((rest (!class-fields klass)) (offset 1))
    (match rest
      ([s . rest]
       (if (eq? s slot)
         offset
         (lp rest (fx1+ offset))))
      (else
       (raise-compile-error "unknown class slot" (!type-id klass) (!class-fields klass) slot)))))

(def (!class-slot-find-struct klass slot)
  (if (!class-struct-slot? klass slot)
    klass
    (let lp ((rest (!class-precedence-list klass)))
      (match rest
        ([super . rest]
         (let (super-class
               (optimizer-resolve-class
                `(!class-slot-find-struct ,(!type-id klass) ,slot)
                super))
           (if (!class-struct-slot? super-class slot)
             super-class
             (lp rest))))
        (else #f)))))

(def (!class-struct-slot? klass slot)
  (and (!class-struct? klass) (memq slot (!class-fields klass))))

(defmethod {:init! !predicate}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: 'boolean::t
                  effect: '(pure predicate)
                  arguments: '(t::t)))))

(defmethod {:init! !constructor}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: id
                  effect: '(alloc)))))

(defmethod {:init! !accessor}
  (lambda (self id slot checked?)
    (set! self.id id)
    (set! self.slot slot)
    (set! self.checked? checked?)
    (set! self.signature
      (!signature return: 't::t
                  effect: '(pure)
                  arguments: [id]))))

(defmethod {:init! !mutator}
  (lambda (self id slot checked?)
    (set! self.id id)
    (set! self.slot slot)
    (set! self.checked? checked?)
    (set! self.signature
      (!signature return: 'void::t
                  effect: '(mut)
                  arguments: [id 't::t]))))

(defmethod {:init! !lambda}
  (lambda (self arity dispatch signature: (signature #f))
    (set! self.id 'procedure)
    (set! self.arity arity)
    (set! self.dispatch dispatch)
    (set! self.signature signature)))

(defmethod {:init! !case-lambda}
  (lambda (self clauses signature: (signature #f))
    (set! self.id 'procedure)
    (set! self.signature signature)
    (set! self.clauses clauses)))

(defmethod {:init! !kw-lambda}
  (lambda (self tab dispatch)
    (set! self.id 'procedure)
    (set! self.table tab)
    (set! self.dispatch dispatch)))

(defmethod {:init! !kw-lambda-primary}
  (lambda (self keys main)
    (set! self.id 'procedure)
    (set! self.keys keys)
    (set! self.main main)))

(defmethod {:init! !primitive-lambda}
  !lambda:::init!)

(defmethod {:init! !primitive-case-lambda}
  !case-lambda:::init!)

(defmethod {:init! !primitive-predicate}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: 'boolean::t
                  effect: '(pure)
                  arguments: '(t::t)))))

(def (!class-method-table klass)
  (let (ov (current-compile-class-methods-overlay))
    (if ov
      (or (hash-get ov klass)
          (let* ((base (!class-methods klass))
                 (tab (if base (hash-copy base) (make-hash-table-eq))))
            (hash-put! ov klass tab)
            tab))
      (cond
       ((!class-methods klass))
       (else
        (let (tab (make-hash-table-eq))
          (set! (!class-methods klass) tab)
          tab))))))

(def (!class-lookup-method klass method)
  (let (ov (current-compile-class-methods-overlay))
    (cond
     ((and ov (hash-get ov klass))
      => (lambda (tab) (hash-get tab method)))
     ((!class-methods klass)
      => (lambda (tab) (hash-get tab method)))
     (else #f))))

(def (!type-subtype? type-a type-b)
  (and type-a type-b
       (or (eq? type-a type-b)
            (eq? (!type-id type-b) 't)
            (and (!nullable-type? type-a)
                 (not (!nullable-type? type-b))
                 (!type-subtype? (!nullable-type-base type-a) type-b)
                 (!type-subtype? (optimizer-resolve-class 'subtype 'false::t) type-b))
            (and (!nullable-type? type-b)
                 (or (eq? (!type-id type-a) 'false)
                     (!type-subtype?
                      (if (!nullable-type? type-a)
                        (!nullable-type-base type-a)
                        type-a)
                      (!nullable-type-base type-b))))
           (and (!procedure? type-a)
                (eq? (!type-id type-b) 'procedure))
           (and (!class? type-a)
                (!class? type-b)
                (!class-subclass? type-a type-b))
           ;; ugly, need to unify interfaces and classes
           (and (!interface? type-a)
                (eq? (!type-id type-b) 'interface-descriptor::t))
           )))

(def (!class-subclass? klass-a klass-b)
  (or (eq? (!type-id klass-a) (!type-id klass-b))
      (let ((klass-id-b (!type-id klass-b))
            (precedence-list (!class-precedence-list klass-a)))
        (let loop ((rest precedence-list))
          (match rest
            ([klass-name . rest]
             (or (eq? (!type-id (optimizer-resolve-class `(subclass? ,klass-a ,klass-b) klass-name))
                      klass-id-b)
                 (loop rest)))
            (else #f))))))

;; These are concrete primitive representations, not extensible class families.
;; In particular, number, integer, boolean, immediate and sequence are NOT leaves:
;; the system hierarchy itself has multiple inheritance.
(def (!class-primitive-leaf? klass)
  (memq (!type-id klass)
        '(char true false eof void null fixnum bignum ratnum cpxnum
          stflonum haflonum symbol keyword pair vector string
          u8vector s8vector u16vector s16vector u32vector s32vector
          u64vector s64vector f32vector f64vector)))

(def (!class-struct-base klass)
  (if (!class-struct? klass)
    klass
    (let loop ((rest (!class-precedence-list klass)))
      (match rest
        ([name . rest]
         (let (super (optimizer-resolve-class 'struct-base name))
           (if (!class-struct? super) super (loop rest))))
        (else #f)))))

;; Lack of a subtype relationship is not a disjointness proof. An unknown
;; intersection must retain its runtime check, even if no common subclass has
;; been declared in this compilation unit yet.
(def (!type-disjoint? type-a type-b)
  (cond
   ((or (not type-a) (not type-b)
        (!abort? type-a) (!abort? type-b)
        (!nullable-type? type-a) (!nullable-type? type-b)) #f)
   ((or (!type-subtype? type-a type-b) (!type-subtype? type-b type-a)) #f)
   ((!procedure? type-a)
    (!type-disjoint? (optimizer-resolve-class 'disjoint 'procedure::t) type-b))
   ((!procedure? type-b)
    (!type-disjoint? type-a (optimizer-resolve-class 'disjoint 'procedure::t)))
   ((and (!class? type-a) (!class? type-b))
    (cond
     ((or (!class-final? type-a) (!class-final? type-b)
          (!class-primitive-leaf? type-a) (!class-primitive-leaf? type-b)) #t)
     (else
      (let ((base-a (!class-struct-base type-a))
            (base-b (!class-struct-base type-b)))
        ;; C4 requires a single compatible struct tail, including through mixins.
        (and base-a base-b
             (not (!class-subclass? base-a base-b))
             (not (!class-subclass? base-b base-a)))))))
   (else #f)))

(def (!interface-instance? type)
  (and (!class? type)
       (memq 'interface-instance::t (!class-precedence-list type))))

(def (!procedure-origin proc)
  (using (proc : !procedure)
    (and proc.signature
         proc.signature.origin)))

;; utilities
(def (optimizer-record-delta! entry)
  (alet (delta (current-compile-optimizer-delta))
    (set-box! delta (cons entry (unbox delta)))))

(def (optimizer-declare-type! sym type (local? #f))
  (unless (!type? type)
    (error "bad declaration: expected !type" sym type))
  (verbose "declare-type " sym " " type)
  (let ((table (if local?
                 (current-compile-local-type)
                 (optimizer-info-type (current-compile-optimizer-info))))
        (changed? (current-compile-type-changed?)))
    (when (and changed? (not (unbox changed?)))
      (let (prev (hash-get table sym))
        (when (or (not prev)
                  (not (equal? (optimizer-type-key prev)
                               (optimizer-type-key type))))
          (set-box! changed? #t))))
    (hash-put! table sym type)
    (unless local?
      (optimizer-record-delta! ['type sym type]))))

(def (optimizer-declare-class! sym type)
  (unless (!class? type)
    (error "bad declaration: expected !class" sym type))
  (let (table (optimizer-info-classes (current-compile-optimizer-info)))
    (verbose "declare-class " sym " " (struct->list type))
    (hash-put! table sym type)
    (hash-put! table type sym)
    (optimizer-record-delta! ['class sym type])))

(def (optimizer-declare-builtin-class! sym type)
  (unless (!class? type)
    (error "bad declaration: expected !class" sym type))
  (let (table (optimizer-info-classes (current-compile-optimizer-info)))
    (unless (hash-get table sym)
      (verbose "declare-builtin-class " sym " " (struct->list type))
      (hash-put! table sym type)
      (hash-put! table type sym)
      (optimizer-record-delta! ['builtin-class sym type]))))

(def (optimizer-clear-type! sym)
  (verbose "clear-type " sym)
  (hash-remove! (current-compile-local-type) sym)
  (hash-remove! (optimizer-info-type (current-compile-optimizer-info)) sym)
  (optimizer-record-delta! ['clear-type sym]))

(def (optimizer-declare-method! type-t method sym (rebind? #f))
  (hash-put! (optimizer-info-methods (current-compile-optimizer-info)) sym #t)
  (let (klass (optimizer-lookup-class type-t))
    (if klass
      (let (vtab (!class-method-table klass))
        (cond
         ((hash-get vtab method) =>
          (lambda (existing)
            (cond
             (rebind?
              (verbose "declare-method: rebind existing method" type-t " " method)
              (hash-put! vtab method sym)
              (optimizer-record-delta! ['method type-t method sym rebind?]))
             ((eq? existing sym)
              (optimizer-record-delta! ['method-flag sym]))
             (else
              (raise-compile-error
               "declare-method: duplicate method declaration"
               `(bind-method! ,type-t ,method ,sym) method)))))
         (else
          (verbose "declare-method " type-t " " method " => " sym)
          (hash-put! vtab method sym)
          (optimizer-record-delta! ['method type-t method sym rebind?]))))
      (begin
        (optimizer-record-delta! ['method-flag sym])
        (verbose "declare-method: unknown class"  type-t)))))

(def (optimizer-lookup-type sym)
  (or (agetq sym (current-compile-path-type))
      (alet (ht (current-compile-local-type))
        (hash-get ht sym))
      (hash-get (optimizer-info-type (current-compile-optimizer-info))
                sym)))

(def (optimizer-resolve-type sym)
  (alet (type (optimizer-lookup-type sym))
    (if (!alias? type)
      (optimizer-resolve-type (!type-id type))
      type)))

(def (optimizer-lookup-class sym)
  (let (table (optimizer-info-classes (current-compile-optimizer-info)))
    (hash-get table sym)))

(def (optimizer-resolve-class where sym) => !class
  (cond
   ((optimizer-lookup-class sym)
   => (cut : <> !class))
   (else
    (abort! (raise-compile-error "unknown class" where sym)))))

(def (optimizer-lookup-class-name klass)
  (hash-get (optimizer-info-classes (current-compile-optimizer-info)) klass))

;; Type expressions are deliberately separate from class descriptor names.
(def (optimizer-resolve-type-expression where expr)
  (match expr
    (['nullable base]
     (nullable-type (optimizer-resolve-type-expression where base)))
    (#f #f)
    (else (optimizer-resolve-class where expr))))

(def (optimizer-type-expression type)
  (cond
   ((!nullable-type? type)
    (alet (base (optimizer-type-expression (!nullable-type-base type)))
      ['nullable base]))
   ((!procedure? type) 'procedure::t)
   (else (optimizer-lookup-class-name type))))

(def (type-expression->datum stx)
  (ast-case stx ()
    ((head base)
     (eq? (stx-e #'head) 'nullable)
     ['nullable (type-expression->datum #'base)])
    (_ (identifier-symbol stx))))

;; A compound rest type is one type expression, not two positional entries.
(def (map-type-expressions proc types)
  (ast-case types ()
    ((head base)
     (eq? (stx-e #'head) 'nullable)
     (proc types))
    ((head . tail)
     (cons (proc #'head) (map-type-expressions proc #'tail)))
    (() [])
    (_ (proc types))))

(def (optimizer-lookup-method type-t method)
  (!class-lookup-method (optimizer-resolve-class 'lookup-method type-t) method))

(def (optimizer-top-level-method? sym)
  (hash-get (optimizer-info-methods (current-compile-optimizer-info)) sym))

(def (optimizer-type-key t)
  (cond
   ((symbol? t)
    (optimizer-type-key (optimizer-lookup-type t)))
   ((!lambda? t)
    (using (t :- !lambda)
      (if t.dispatch
        (optimizer-type-key t.dispatch)
        (cons 'procedure (and t.signature t.signature.return)))))
   ((!kw-lambda? t)
    (using (t :- !kw-lambda)
      (optimizer-type-key t.dispatch)))
   ((!kw-lambda-primary? t)
    (using (t :- !kw-lambda-primary)
      (optimizer-type-key t.main)))
   ((!procedure? t)
    (cons 'procedure
          (using (t :- !procedure)
            (and t.signature t.signature.return))))
   ((!nullable-type? t)
    (optimizer-type-expression t))
   ((!type? t)
    (!type-id t))
   (else #f)))

(def (optimizer-current-types)
  (let* ((ht1 (optimizer-info-type (current-compile-optimizer-info)))
         (ht2 (current-compile-local-type))
         (result (if ht1 (hash->list ht1) []))
         (result (if ht2 (foldl cons result (hash->list ht2)) result)))
    (for-each (lambda (p)
                (set-cdr! p (optimizer-type-key (cdr p))))
              result)
    (list-sort (lambda (a b)
                 (string<? (symbol->string (car a))
                           (symbol->string (car b))))
               result)))
