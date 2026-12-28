;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: mop macros
;;;
prelude: :<root>
package: gerbil/core

(import "runtime" "sugar"
        (phi: +1 "runtime" "expander" "sugar"))
(export  #t
         (import: MOP-1 MOP-4
                  MOP-system-classes)
         (phi: +1 (import: MOP-1 MOP-2 MOP-3 MOP-4
                           MOP-system-classes)))

;;; Bootstrap order
;;;
;;; MOP-1 emits the low-level definitions that create a class. MOP-2 uses them
;;; to define the objects that describe types during expansion. MOP-3 gives
;;; those objects their own syntax bindings. Only then can MOP-4 implement
;;; defclass in terms of the information it publishes. MOP-5 supplies
;;; descriptions for types that the runtime already owns.
;;;
;;; For typed slots and interface implementations, start in TypedMOP in
;;; contract.ss. Both layers ultimately need the same runtime operations and the
;;; same mapping from a source name to a descriptor.
(module MOP-1
  (export #t (phi: +1 module-type-id module-type-name make-class-type-id))

  (begin-syntax

    ;; Include the definition phase in a generated type ID only above or below
    ;; phase zero. A module can define the same class name at two phases, and an
    ;; importer must distinguish their descriptors.
    (def (module-type-id type-t)
      (let* ((ctx (current-expander-context))
             (ns (module-context-ns ctx))
             (phi (current-expander-phi))
             (name (module-type-name (stx-e type-t) ctx)))
        (cond
         ((not (fxzero? phi))
          (stx-identifier type-t (or ns "") "[" (number->string phi) "]#" name "::t"))
         (ns (stx-identifier type-t ns "#" name "::t"))
         (else (stx-identifier type-t name "::t")))))

    ;; The names of genident and syntax-local-temp have a number that is another one
    ;; in every compilation. Importers may expand the source again, so number the
    ;; types that have such names within their module. Modules can share a namespace,
    ;; so the name has the module id too.
    (def generated-type-names
      (make-hash-table-eq weak-keys: #t))

    (def (module-type-name name ctx)
      (if (generated-type-name? name)
        (let (numbers (or (hash-get generated-type-names ctx)
                          (let (numbers (make-hash-table-eq))
                            (hash-put! generated-type-names ctx numbers)
                            numbers)))
          (make-symbol "$%" (expander-context-id ctx) ":"
                       (or (hash-get numbers name)
                           (let (number (fx1+ (hash-length numbers)))
                             (hash-put! numbers name number)
                             number))))
        name))

    ;; An older expander, which runs these macros to build this one, doesn't have the
    ;; procedure. Then the name stays as it is.
    (def (generated-type-name? name)
      (let (generated-name? (##global-var-ref (##make-global-var 'gx#generated-name?)))
        (and (procedure? generated-name?)
             (generated-name? name))))

    ;; Module declarations need reproducible IDs across compilation units. A
    ;; local declaration gets a fresh name instead.
    (def (make-class-type-id type-t)
      (if (module-context? (current-expander-context))
        (module-type-id type-t)
        (make-symbol "__" (gensym (stx-e type-t)) "::t")))

    ;; Emit the descriptor and the operations named by the caller. @mop
    ;; annotations identify generated procedures for the compiler even while the
    ;; richer procedure type objects are being bootstrapped. The boolean on an
    ;; accessor or mutator identifies the receiver check.
    (def (generate-typedef stx struct?)
      (def (wrap e-stx)
        (stx-wrap-source e-stx (stx-source stx)))

      (def (slot-name slot-spec)
        (syntax-case slot-spec ()
          ((slot getf setf) #'slot)))

      (def (class-opt? key)
        (memq (stx-e key) '(struct: slots: id: name: properties: constructor: final: mixin: metaclass:)))

      ;; Low-level definitions can compute the descriptor properties at runtime.
      (def (abstract-class? props)
        (and props
             (syntax-case props (quote)
               ((quote alist)
                (let (properties (syntax->datum #'alist))
                  (and (or (agetq abstract: properties) (agetq system: properties)) #t)))
               (_ 'unknown))))

      (syntax-case stx ()
        ((_ type-t super make instance? . rest)
         (and (identifier? #'type-t)
              (identifier-list? #'super)
              (or (identifier? #'make)
                  (stx-false? #'make))
              (identifier? #'instance?)
              (stx-plist? #'rest class-opt?))

         (with-syntax* (((values struct?)
                         (cond
                          (struct?)
                          ((stx-getq struct: #'rest) => stx-e)
                          (else #f)))
                        ((values slots)
                         (or (stx-getq slots: #'rest)
                             []))
                        ((values mixin-slots)
                         (or (stx-getq mixin: #'rest)
                             []))
                        ((values accessible-slots)
                         (append (syntax->list slots) (syntax->list mixin-slots)))
                        ((values metaclass)
                         (stx-getq metaclass: #'rest))
                        ((slot ...)
                         (stx-map slot-name slots))
                        (abstract? (abstract-class? (stx-getq properties: #'rest)))
                        (abstract-decl
                         (if (stx-e #'abstract?)
                           #'(%#bind-runtime-properties! (type-t) (abstract: 'abstract?))
                           #'(begin)))
                        (type-id
                         (or (stx-getq id: #'rest)
                             (make-class-type-id #'type-t)))
                        (type-name
                         (or (stx-getq name: #'rest)
                             #'type-t))
                        (type-constructor
                         (stx-getq constructor: #'rest))
                        (mop-type-t (core-quote-syntax #'type-t))
                        (mop-super (stx-map core-quote-syntax #'super))
                        (mop-struct? struct?)
                        (mop-final? (stx-getq final: #'rest))
                        (mop-metaclass
                         (if (stx-e metaclass)
                           (core-quote-syntax metaclass)
                           #f))
                        (type-properties
                         (or (stx-getq properties: #'rest)
                             #'[]))
                        (type-properties
                         (if (stx-e #'mop-final?)
                           #'[[final: . #t] :: type-properties]
                           #'type-properties))
                        (type-properties
                         (if struct?
                           #'[[struct: . #t] :: type-properties]
                           #'type-properties))
                        (type-properties
                         (if (stx-e metaclass)
                           (with-syntax ((metaclass metaclass))
                             #'[[metaclass: :: metaclass] :: type-properties])
                           #'type-properties))
                        (type-super
                         (cons #'list #'super))
                        (make-type-rtd
                         #'(make-class-type 'type-id 'type-name
                                            type-super '(slot ...)
                                            type-properties 'type-constructor))
                        (def-type
                          (wrap
                           #'(def type-t
                               (begin-annotation (@mop.class type-id
                                                             mop-super
                                                             (slot ...)
                                                             type-constructor
                                                             mop-struct?
                                                             mop-final?
                                                             mop-metaclass)
                                 make-type-rtd))))
                        (def-make
                          (cond
                           ((stx-false? #'make) #'(begin))
                           ((stx-e #'abstract?)
                            #'(def (make . args) (apply make-instance type-t args)))
                           (else (wrap
                             #'(def make
                                 (begin-annotation (@mop.constructor mop-type-t)
                                   (lambda $args
                                     (apply make-instance type-t $args))))))))
                        (def-predicate
                          (wrap
                           #'(def instance?
                               (begin-annotation (@mop.predicate mop-type-t)
                                 (make-class-predicate type-t)))))

                        (((def-getf def-setf) ...)
                         (stx-map
                          (lambda (ref)
                            (syntax-case ref ()
                              ((slot getf setf)
                               [(wrap
                                 #'(def getf
                                     (begin-annotation (@mop.accessor mop-type-t
                                                                      slot #t)
                                       (make-class-slot-accessor type-t 'slot))))
                                (wrap
                                 #'(def setf
                                     (begin-annotation (@mop.mutator mop-type-t
                                                                     slot #t)
                                       (make-class-slot-mutator type-t 'slot))))])))
                          accessible-slots))
                        (((def-ugetf def-usetf) ...)
                         (stx-map
                          (lambda (ref)
                            (syntax-case ref ()
                              ((slot getf setf)
                               (with-syntax ((ugetf (stx-identifier #'getf "&" #'getf))
                                             (usetf (stx-identifier #'setf "&" #'setf)))
                                 [(wrap
                                   #'(def ugetf
                                       (begin-annotation (@mop.accessor mop-type-t
                                                                        slot #f)
                                         (make-class-slot-unchecked-accessor type-t 'slot))))
                                  (wrap
                                   #'(def usetf
                                       (begin-annotation (@mop.mutator mop-type-t
                                                                       slot #f)
                                         (make-class-slot-unchecked-mutator type-t 'slot))))]))))
                          accessible-slots)))
           (wrap
            #'(begin def-type
                     abstract-decl
                     def-predicate
                     def-make
                     def-getf ...
                     def-setf ...
                     def-ugetf ...
                     def-usetf ...)))))))

  ;; Struct definitions request the layout restrictions of a struct from the
  ;; common descriptor generator.
  (defsyntax (defstruct-type stx)
    (generate-typedef stx #t))

  ;; Use the general class layout, which also admits mixin slots.
  (defsyntax (defclass-type stx)
    (generate-typedef stx #f)))

;;; Expansion-time descriptors
;;;
;;; A runtime-type-info connects a syntax name to the binding of a runtime
;;; descriptor. A class-type-info adds the hierarchy and the operations a macro
;;; can select. Keep the references as identifiers so a renamed import still
;;; points to the declaring module's bindings.
(module MOP-2
  (import "expander" MOP-1)
  (export #t)
  (defclass-type runtime-type-info::t ()
    make-runtime-type-info
    runtime-type-info?
    id: gerbil/core#runtime-type-info::t
    name: runtime-type-info
    properties: '((print: name))
    slots:
    ((id ;; Symbol
      ;; the types's type id
      !runtime-type-id !runtime-type-id-set!)
     (name ;; Symbol
      ;; the types's name
      !runtime-type-name !runtime-type-name-set!)
     (type-descriptor ;; Identifier
      ;; the runtime identifier of the class's type descriptor
      !runtime-type-descriptor !runtime-type-descriptor-set!)
     (type-identifier ;; Syntax binding that names this type at its definition site.
      !runtime-type-identifier !runtime-type-identifier-set!)))

  (defclass-type meta-object::t ()
    make-meta-object
    meta-object?
    id: gerbil/core#meta-object::t
    name: meta-object
    slots:
    ((methods meta-object-methods meta-object-methods-set!)))

  ;; class meta type; expansion time class reflection.
  (defclass-type class-type-info::t (runtime-type-info::t meta-object::t)
    make-class-type-info
    class-type-info?
    id: gerbil/core#class-type-info::t
    name: class-type-info
    properties: '((print: name))
    mixin:
    ((id ;; Symbol
      ;; the class's type id
      !class-type-id !class-type-id-set!)
     (name ;; Symbol
      ;; the class's name
      !class-type-name !class-type-name-set!)
     (type-descriptor ;; Identifier
      ;; the runtime identifier of the class's type descriptor
      !class-type-descriptor !class-type-descriptor-set!)
     (methods
      !class-type-methods !class-type-methods-set!))
    slots:
    ((super ;; ListOf Identifier
      ;; the class's super list; identifiers point to class-type-infos
      !class-type-super !class-type-super-set!)
     (slots ;; ListOf Symbol
      ;; the class's direct slot list
      !class-type-slots !class-type-slots-set!)
     (precedence-list ;; Maybe ListOf Identifier
      ;; the class precedence list, lazily computed
      !class-type-precedence-list !class-type-precedence-list-set!)
     (ordered-slots ;; Maybe ListOf Symbol
      ;; the class slot layout
      !class-type-ordered-slots !class-type-ordered-slots-set!)
     (struct? ;; Boolean
      ;; #t if the class is a struct type
      !class-type-struct? !class-type-struct?-set!)
     (final? ;; Boolean
      ;; #t if the class is final
      !class-type-final? !class-type-final?-set!)
     (system? ;; Boolean
      ;; #t if the class is a system class
      !class-type-system? !class-type-system?-set!)
     (metaclass ;; OrFalse identifier
      ;; the metaclass identifier, if any
      !class-type-metaclass !class-type-metaclass-set!)
     (constructor-method ;; OrFalse Symbol
      ;; the class's constructor method name, if any
      !class-type-constructor-method !class-type-constructor-method-set!)

     (constructor ;; OrFalse Identifier
      ;; the class's constructor procudure identifier, if any
      !class-type-constructor !class-type-constructor-set!)
     (predicate ;; Identifier
      ;; the class's defined predicate
      !class-type-predicate !class-type-predicate-set!)
     (accessors ;; AListOf Symbol -> Identifier
      ;; the class's defined slot accessors
      !class-type-accessors !class-type-accessors-set!)
     (mutators ;; AListOf Symbol -> Identifier
      ;; the class's defined slot mutators
      !class-type-mutators !class-type-mutators-set!)
     (unchecked-accessors ;; AListOf Symbol -> Identifier
      ;; the class's defined unchecked slot accessors
      !class-type-unchecked-accessors !class-type-unchecked-accessors-set!)
     (unchecked-mutators ;; AListOf Symbol -> Identifier
      ;; the class's defined unchecked slot mutators
      !class-type-unchecked-mutators !class-type-unchecked-mutators-set!)
     (slot-types ;; Maybe AListOf Symbol -> type
      !class-type-slot-types !class-type-slot-types-set!)
     (slot-defaults ;; Maybe AListOf Symbol -> syntax
      !class-type-slot-defaults !class-type-slot-defaults-set!)
     (slot-contracts ;; Maybe AListOf Symbol -> syntax
      !class-type-slot-contracts !class-type-slot-contracts-set!)
     (slot-offsets   ;; Maybe AList Symbol fixnum
      !class-type-slot-offsets !class-type-slot-offsets-set!)))

  ;; In expression position (Point x y) expands to the constructor recorded on
  ;; Point. Reject the application if the declaration provided no constructor.
  (def (class-type-info::apply-macro-expander self stx)
    (syntax-case stx ()
      ((_ arg ...)
       (cond
        ((!class-type-constructor self)
         => (lambda (make)
              (cons make #'(arg ...))))
        (else
         (raise-syntax-error #f "no constructor defined for class" stx self))))))

  (bind-method! class-type-info::t 'apply-macro-expander
                class-type-info::apply-macro-expander)

  ;; A type: property executes one phase above the binding it describes.
  ;; Quoted names in that property refer to the binding's own phase.
  (def (declaration-type-value id (lookup syntax-local-value))
    (call-with-parameters (lambda () (lookup id))
      current-expander-phi (fx1- (current-expander-phi))))

  ;; Reconstruct a nominal type by looking up its original syntax binding. This
  ;; preserves the identity of the provider's meta object.
  (bind-method! runtime-type-info::t ':repr
    (lambda (self)
      ['%#call ['%#ref (quote-syntax declaration-type-value)]
               ['%#quote-syntax (!runtime-type-identifier self)]]))

  ;; Give the compiler the inputs needed to compute its own class layout. The
  ;; direct slot list and the ordered supers are significant here.
  (bind-method! class-type-info::t ':type
    (lambda (self)
      ['class (!class-type-id self) (!class-type-descriptor self)
              (!class-type-super self) (!class-type-slots self)
              (!class-type-constructor-method self) (!class-type-struct? self)
              (!class-type-final? self) (!class-type-system? self)
              (!class-type-metaclass self)]))

  (def (syntax-local-runtime-type-info? stx (is? true))
    (and (identifier? stx)
         (alet (e (syntax-local-value stx false))
           (and (runtime-type-info? e)
                (is? e)))))

  (def (syntax-local-class-type-info? stx (is? true))
    (and (identifier? stx)
         (alet (e (syntax-local-value stx false))
           (and (class-type-info? e)
                (is? e))))))

;;; Describe the descriptor classes themselves
;;;
;;; MOP-2 has supplied the constructors. Use them explicitly here to close the
;;; bootstrap cycle. The fields and operation names below must agree with the
;;; corresponding low-level definitions above.
(module MOP-3
  (import MOP-2 (phi: +1 MOP-2))
  (export #t)

  ;; meta-circular
  (defsyntax runtime-type-info
    (make-class-type-info
     id: 'gerbil/core#runtime-type-info::t
     name: 'runtime-type-info
     type-identifier: (quote-syntax runtime-type-info)
     super: []
     slots: '(id name type-descriptor type-identifier)
     type-descriptor: (quote-syntax runtime-type-info::t)
     constructor: (quote-syntax make-runtime-type-info)
     predicate: (quote-syntax runtime-type-info?)
          accessors:
     [['id :: (quote-syntax !runtime-type-id)]
      ['name :: (quote-syntax !runtime-type-name)]
      ['type-descriptor :: (quote-syntax !runtime-type-descriptor)]
      ['type-identifier :: (quote-syntax !runtime-type-identifier)]]
     mutators:
     [['id :: (quote-syntax !runtime-type-id-set!)]
      ['name :: (quote-syntax !runtime-type-name-set!)]
      ['type-descriptor :: (quote-syntax !runtime-type-descriptor-set!)]
      ['type-identifier :: (quote-syntax !runtime-type-identifier-set!)]]
     unchecked-accessors:
     [['id :: (quote-syntax &!runtime-type-id)]
      ['name :: (quote-syntax &!runtime-type-name)]
      ['type-descriptor :: (quote-syntax &!runtime-type-descriptor)]
      ['type-identifier :: (quote-syntax &!runtime-type-identifier)]]
     unchecked-mutators:
     [['id :: (quote-syntax &!runtime-type-id-set!)]
      ['name :: (quote-syntax &!runtime-type-name-set!)]
      ['type-descriptor :: (quote-syntax &!runtime-type-descriptor-set!)]
      ['type-identifier :: (quote-syntax &!runtime-type-identifier-set!)]]))

  (defsyntax meta-object
    (make-class-type-info
     id: 'gerbil/core#meta-object::t
     name: 'meta-object
     type-identifier: (quote-syntax meta-object)
     super: []
     slots: '(methods)
     type-descriptor: (quote-syntax meta-object::t)
     constructor: (quote-syntax make-meta-object)
     predicate: (quote-syntax meta-object?)
     accessors:
     [['methods :: (quote-syntax meta-object-methods)]]
     mutators:
     [['methods :: (quote-syntax meta-object-methods-set!)]]
     unchecked-accessors:
     [['methods :: (quote-syntax &meta-object-methods)]]
     unchecked-mutators:
     [['methods :: (quote-syntax &meta-object-methods-set!)]]))

  (defsyntax class-type-info
    (make-class-type-info
     id: 'gerbil/core#class-type-info::t
     name: 'class-type-info
     type-identifier: (quote-syntax class-type-info)
     super: [(quote-syntax runtime-type-info) (quote-syntax meta-object)]
     slots: '(super slots
                    precedence-list
                    ordered-slots
                    struct? final? system?
                    metaclass
                    constructor-method
                    constructor predicate
                    accessors mutators
                    unchecked-accessors unchecked-mutators
                    slot-types slot-defaults slot-contracts
                    slot-offsets)
     type-descriptor: (quote-syntax class-type-info::t)
     constructor: (quote-syntax make-class-type-info)
     predicate: (quote-syntax class-type-info?)
     accessors:
     [['id :: (quote-syntax !class-type-id)]
      ['name :: (quote-syntax !class-type-name)]
      ['super :: (quote-syntax !class-type-super)]
      ['slots :: (quote-syntax !class-type-slots)]
      ['precedence-list :: (quote-syntax !class-type-precedence-list)]
      ['ordered-slots :: (quote-syntax !class-type-ordered-slots)]
      ['struct? :: (quote-syntax !class-type-struct?)]
      ['final? :: (quote-syntax !class-type-final?)]
      ['system? :: (quote-syntax !class-type-system?)]
      ['metaclass :: (quote-syntax !class-type-metaclass)]
      ['constructor-method :: (quote-syntax !class-type-constructor-method)]
      ['type-descriptor :: (quote-syntax !class-type-descriptor)]
      ['type-identifier :: (quote-syntax !runtime-type-identifier)]
      ['constructor :: (quote-syntax !class-type-constructor)]
      ['predicate :: (quote-syntax !class-type-predicate)]
      ['accessors :: (quote-syntax !class-type-accessors)]
      ['mutators :: (quote-syntax !class-type-mutators)]
      ['unchecked-accessors :: (quote-syntax !class-type-unchecked-accessors)]
      ['unchecked-mutators :: (quote-syntax !class-type-unchecked-mutators)]
      ['slot-types :: (quote-syntax !class-type-slot-types)]
      ['slot-defaults :: (quote-syntax !class-type-slot-defaults)]
      ['slot-contracts :: (quote-syntax !class-type-slot-contracts)]
      ['slot-offset :: (quote-syntax !class-type-slot-offset)]
      ['methods :: (quote-syntax !class-type-methods)]]
     mutators:
     [['id :: (quote-syntax !class-type-id-set!)]
      ['name :: (quote-syntax !class-type-name-set!)]
      ['super :: (quote-syntax !class-type-super-set!)]
      ['slots :: (quote-syntax !class-type-slots-set!)]
      ['precedence-list :: (quote-syntax !class-type-precedence-list-set!)]
      ['ordered-slots :: (quote-syntax !class-type-ordered-slots-set!)]
      ['struct? :: (quote-syntax !class-type-struct?-set!)]
      ['final? :: (quote-syntax !class-type-final?-set!)]
      ['system? :: (quote-syntax !class-type-system?-set!)]
      ['metaclass :: (quote-syntax !class-type-metaclass-set!)]
      ['constructor-method :: (quote-syntax !class-type-constructor-method-set!)]
      ['type-descriptor :: (quote-syntax !class-type-descriptor-set!)]
      ['type-identifier :: (quote-syntax !runtime-type-identifier-set!)]
      ['constructor :: (quote-syntax !class-type-constructor-set!)]
      ['predicate :: (quote-syntax !class-type-predicate-set!)]
      ['accessors :: (quote-syntax !class-type-accessors-set!)]
      ['mutators :: (quote-syntax !class-type-mutators-set!)]
      ['unchecked-accessors :: (quote-syntax !class-type-unchecked-accessors-set!)]
      ['unchecked-mutators :: (quote-syntax !class-type-unchecked-mutators-set!)]
      ['slot-types :: (quote-syntax !class-type-slot-types-set!)]
      ['slot-defaults :: (quote-syntax !class-type-slot-defaults-set!)]
      ['slot-contracts :: (quote-syntax !class-type-slot-contracts-set!)]
      ['slot-offset :: (quote-syntax !class-type-slot-offset-set!)]
      ['methods :: (quote-syntax !class-type-methods-set!)]]
     unchecked-accessors:
     [['id :: (quote-syntax &!class-type-id)]
      ['name :: (quote-syntax &!class-type-name)]
      ['super :: (quote-syntax &!class-type-super)]
      ['slots :: (quote-syntax &!class-type-slots)]
      ['precedence-list :: (quote-syntax &!class-type-precedence-list)]
      ['ordered-slots :: (quote-syntax &!class-type-ordered-slots)]
      ['struct? :: (quote-syntax &!class-type-struct?)]
      ['final? :: (quote-syntax &!class-type-final?)]
      ['system? :: (quote-syntax &!class-type-system?)]
      ['metaclass :: (quote-syntax !class-type-metaclass)]
      ['constructor-method :: (quote-syntax &!class-type-constructor-method)]
      ['type-descriptor :: (quote-syntax &!class-type-descriptor)]
      ['type-identifier :: (quote-syntax &!runtime-type-identifier)]
      ['constructor :: (quote-syntax &!class-type-constructor)]
      ['predicate :: (quote-syntax &!class-type-predicate)]
      ['accessors :: (quote-syntax &!class-type-accessors)]
      ['mutators :: (quote-syntax &!class-type-mutators)]
      ['unchecked-accessors :: (quote-syntax &!class-type-unchecked-accessors)]
      ['unchecked-mutators :: (quote-syntax &!class-type-unchecked-mutators)]
      ['slot-types :: (quote-syntax &!class-type-slot-types)]
      ['slot-defaults :: (quote-syntax &!class-type-slot-defaults)]
      ['slot-contracts :: (quote-syntax &!class-type-slot-contracts)]
      ['slot-offset :: (quote-syntax &!class-type-slot-offset)]
      ['methods :: (quote-syntax &!class-type-methods)]]
     unchecked-mutators:
     [['id :: (quote-syntax &!class-type-id-set!)]
      ['name :: (quote-syntax &!class-type-name-set!)]
      ['super :: (quote-syntax &!class-type-super-set!)]
      ['slots :: (quote-syntax &!class-type-slots-set!)]
      ['precedence-list :: (quote-syntax &!class-type-precedence-list-set!)]
      ['ordered-slots :: (quote-syntax &!class-type-ordered-slots-set!)]
      ['struct? :: (quote-syntax &!class-type-struct?-set!)]
      ['final? :: (quote-syntax &!class-type-final?-set!)]
      ['system? :: (quote-syntax &!class-type-system?-set!)]
      ['metaclass :: (quote-syntax &!class-type-metaclass-set!)]
      ['constructor-method :: (quote-syntax &!class-type-constructor-method-set!)]
      ['type-descriptor :: (quote-syntax &!class-type-descriptor-set!)]
      ['type-identifier :: (quote-syntax &!runtime-type-identifier-set!)]
      ['constructor :: (quote-syntax &!class-type-constructor-set!)]
      ['predicate :: (quote-syntax &!class-type-predicate-set!)]
      ['accessors :: (quote-syntax &!class-type-accessors-set!)]
      ['mutators :: (quote-syntax &!class-type-mutators-set!)]
      ['unchecked-accessors :: (quote-syntax &!class-type-unchecked-accessors-set!)]
      ['unchecked-mutators :: (quote-syntax &!class-type-unchecked-mutators-set!)]
      ['slot-types :: (quote-syntax &!class-type-slot-types-set!)]
      ['slot-defaults :: (quote-syntax &!class-type-slot-defaults-set!)]
      ['slot-contracts :: (quote-syntax &!class-type-slot-contracts-set!)]
      ['slot-offset :: (quote-syntax &!class-type-slot-offset-set!)]
      ['methods :: (quote-syntax &!class-type-methods-set!)]])))

;;; Ordinary class and method declarations
;;;
;;; A declaration such as (defstruct Point (x y)) introduces a runtime
;;; descriptor Point::t and a syntax binding Point. The latter records how to
;;; name the constructor, predicate and slot operations in an expansion.
(module MOP-4
  (import MOP-1 (phi: +1 MOP-1 MOP-2 MOP-3))
  (export #t)

  ;; and here we define the general MOP macros
  (begin-syntax
    (def (typedef-body? stx)
      (def (body-opt? key)
        (memq (stx-e key)
              '(id: struct: name: constructor: transparent: final: print: equal: metaclass: acyclic:)))
      (stx-plist? stx body-opt?))

    ;; Derive runtime names and syntax metadata together. A generating macro
    ;; must use the same lexical context for a definition and for the identifier
    ;; it records in the meta object.
    (def (generate-defclass stx id super-ref slots body)
      (def (wrap e-stx)
        (stx-wrap-source e-stx (stx-source stx)))

      (def (make-id . args)
        (apply stx-identifier id args))

      ;; Collect the inherited operations we need to expose under this class's
      ;; name. A slot reached through two parents needs one set of names.
      ;; Physical offsets are computed from the class layout.
      (def (get-mixin-slots super slots)
        (def tab (make-hash-table-eq))
        (def (dedup mixins)
          (let lp ((rest mixins) (r []))
            (if (pair? rest)
              (let (slot (car rest))
                (if (hash-get tab slot)
                  (lp (cdr rest) r)
                  (begin
                    (hash-put! tab slot #t)
                    (lp (cdr rest) (cons slot r)))))
              (reverse r))))

        (stx-for-each (lambda (slot) (hash-put! tab (stx-e slot) #t)) slots)
        (cond
         ((not super) [])
         ((identifier? super)
          (dedup (get-mixin-slots-r super)))
         (else
          (dedup (concatenate (map get-mixin-slots-r super))))))

      (def (get-mixin-slots-r type-id)
        (let (info (syntax-local-value type-id))
          (append
           (!class-type-slots info)
           (concatenate (map get-mixin-slots-r (!class-type-super info))))))

      (check-duplicate-identifiers slots stx)

      (with-syntax* (((values name)
                      (stx-e id))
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
                     ((getf ...)
                      (stx-map (cut make-id name "-" <>) slots))
                     ((setf ...)
                      (stx-map (cut make-id name "-" <> "-set!") slots))
                     ((values mixin-slots)
                      (get-mixin-slots super-ref slots))
                     ((mixin-slot ...)
                      mixin-slots)
                     ((mixin-getf ...)
                      (stx-map (cut make-id name "-" <>) mixin-slots))
                     ((mixin-setf ...)
                      (stx-map (cut make-id name "-" <> "-set!") mixin-slots))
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
                       (else [slots: #'((slot getf setf) ...)])))
                     ((values type-mixin-slots)
                      (cond
                       ((stx-null? mixin-slots) [])
                       (else [mixin: #'((mixin-slot mixin-getf mixin-setf) ...)])))
                     ((values type-name)
                      [name: (or (stx-getq name: body) id)])
                     ((values type-id)
                      [id: (or (stx-getq id: body) (make-class-type-id #'type))])
                     ((values type-constructor)
                      (or (alet (e (stx-getq constructor: body))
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
                     ((values type-metaclass)
                      (if metaclass
                        [metaclass: metaclass]
                        []))
                     ((values final?)
                      (stx-e (stx-getq final: body)))
                     ((values type-struct)
                      [struct: struct?])
                     ((values type-final)
                      [final: final?])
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
                     (typedef
                      (wrap
                       #'(defclass-type type::t type-super
                           make-type type?
                           type-body ...)))
                     (meta-type-id
                      (with-syntax (((id: id) type-id))
                        #'(quote id)))
                     (meta-type-name
                      (with-syntax ((type-name (cadr type-name)))
                        #'(quote type-name)))
                     (meta-type-super
                      (with-syntax (((super-id ...) super-ref))
                        #'[(quote-syntax super-id) ...]))
                     (meta-type-slots #'(quote (slot ...)))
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
                     (meta-type-mutators
                      #'[['slot :: (quote-syntax setf)] ...
                         ['mixin-slot :: (quote-syntax mixin-setf)]...])
                     (meta-type-unchecked-accessors
                      #'[['slot :: (quote-syntax ugetf)] ...
                         ['mixin-slot :: (quote-syntax mixin-ugetf)]...])
                     (meta-type-unchecked-mutators
                      #'[['slot :: (quote-syntax usetf)] ...
                         ['mixin-slot :: (quote-syntax mixin-usetf)]...])
                     (metadef
                      (wrap
                       #'(defsyntax type
                           (make-class-type-info
                            id: meta-type-id
                            name: meta-type-name
                            type-identifier: (quote-syntax type)
                            slots: meta-type-slots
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
                            unchecked-mutators: meta-type-unchecked-mutators)))))
        (wrap
         #'(begin typedef metadef)))))

  (defrules defstruct ()
    ((_ hd slots . rest) (defclass hd slots struct: #t . rest)))

  (defalias define-struct defstruct)

  ;; Resolve superclass declarations while their syntax bindings are visible.
  ;; Pass only the direct supers and declared slots to the common generator.
  (defsyntax (defclass stx)
    (def (generate hd slots body)
      (syntax-case hd ()
        ((id . super)
         (and (stx-list? #'super)
              (stx-andmap syntax-local-class-type-info? #'super))
         (generate-defclass stx #'id (syntax->list #'super) slots body))
        (_ (if (identifier? hd)
             (generate-defclass stx hd [] slots body)
             (raise-syntax-error #f "bad syntax; head should be class name or list of class names" stx hd)))))

    (syntax-case stx ()
      ((_ hd slots . rest)
       (and (identifier-list? #'slots)
            (typedef-body? #'rest))
       (generate #'hd #'slots #'rest))))

  (defalias define-class defclass)

  ;; Give the implementation a binding before registering it. The local
  ;; @next-method starts the search after the declaring class even when the
  ;; actual receiver is an instance of a subclass.
  (defsyntax (defmethod stx)
    (def (wrap e-stx)
      (stx-wrap-source e-stx (stx-source stx)))

    (def (method-opt? x)
      (memq (stx-e x) '(rebind:)))

    (syntax-case stx (@method)
      ((_ (@method id type) impl . rest)
       (cond
        ((and (identifier? #'id)
              (syntax-local-runtime-type-info? #'type)
              (stx-plist? #'rest method-opt?))
         (with-syntax* (((values klass)
                         (syntax-local-value #'type))
                        ((values rebind?)
                         (stx-e (stx-getq rebind: #'rest)))
                        (type::t
                         (!runtime-type-descriptor klass))
                        (name
                         (stx-identifier #'type #'type "::" #'id))
                        (@next-method
                         (stx-identifier #'type '@next-method))
                        (defimpl
                          (wrap
                           #'(def name
                               (let-syntax
                                   ((@next-method
                                     (syntax-rules ()
                                       ((_ obj arg (... ...))
                                        (call-next-method type::t obj 'id arg (... ...))))))
                                 impl))))
                        (rebind? rebind?)
                        (bind
                         (wrap #'(bind-method! type::t 'id name rebind?))))
           (wrap #'(begin defimpl bind))))
        ((not (identifier? #'id))
         (raise-syntax-error #f "bad syntax; expected method identifier" stx #'id))
        ((not (syntax-local-runtime-type-info? #'type))
         (raise-syntax-error #f "bad syntax; invalid class type" stx #'type))
        (else
         (raise-syntax-error #f "bad syntax; illegal method options" stx))))))

  ;; This is the low-level brace application used while building the prelude.
  ;; Both {obj.visit x} and {visit obj x} select the symbol visit dynamically.
  ;; The typed prelude supplies its own @method binding.
  (defsyntax (@method stx)
    (def (dotted-identifier? id)
      (and (identifier? id)
           (let (id-str (symbol->string (stx-e id)))
             (and (string-index id-str #\.)
                  (let (split (string-split id-str #\.))
                    (fx= (length split) 2))))))

    (def (split-dotted id)
      (let* ((id-str (symbol->string (stx-e id)))
             (split (string-split id-str #\.)))
        [(stx-identifier id (car split))
         (stx-identifier id (cadr split))]))

    (syntax-case stx ()
      ((_ id arg ... last)
       (and (dotted-identifier? #'id)
            (stx-ormap ellipsis? #'(arg ...)))
       (with-syntax (((object method) (split-dotted #'id)))
         #'(apply call-method object 'method [arg ...])))
      ((_ id arg ...)
       (dotted-identifier? #'id)
       (with-syntax (((object method) (split-dotted #'id)))
         #'(call-method object 'method arg ...)))
      ((_ id obj arg ...)
       (and (identifier? #'id)
            (stx-ormap ellipsis? #'(arg ...)))
       #'(apply call-method obj 'id [arg ...]))
      ((_ id obj arg ...)
       (identifier? #'id)
       #'(call-method obj 'id arg ...))))

  ;; Follow a path of symbolic slot reads from the receiver outward.
  (defrules @ ()
    ((_ obj id)
     (identifier? #'id)
     (slot-ref obj 'id))
    ((recur obj id rest ...)
     (recur (recur obj id) rest ...)))

  ;; Read the prefix of a path once and assign only its final slot.
  (defrules @-set! ()
    ((_ obj id val)
     (identifier? #'id)
     (slot-set! obj 'id val))
    ((recur obj id path ... last val)
     (recur (@ obj id path ...) last val))))

;;; System class descriptions
;;;
;;; A runtime type can have a native representation with fields already laid out
;;; by Gambit. Describe that representation to the expander without allocating a
;;; new class.
(module MOP-5
  (import (phi: +1 MOP-2))
  (export #t)

  (begin-syntax
    (def (generate-simple-system-class stx klass)
      (emit-system-class stx klass [] []))

    (def (generate-system-class-with-fields stx klass fields)
      (let* ((fields
              ;; type fields can shadow each other, they are not slots
              ;; so we transform the field name to be relative to the
              ;; current class
              (let loop ((rest fields) (normalized []))
                (if (pair? rest)
                  (let ((field (car rest))
                        (rest  (cdr rest)))
                    (if (memq field rest)
                      (cond
                       ((agetq field normalized)
                        => (lambda (previous)
                             (let (normalized-field (make-symbol "super-" previous))
                               (loop rest
                                     (cons (cons field normalized-field)
                                           normalized)))))
                       (else
                        (let (normalized-field (make-symbol "super-" field))
                          (loop rest
                                (cons (cons field normalized-field)
                                      normalized)))))
                      (loop rest
                            (cons (cons field field)
                                  normalized))))
                  (foldl (lambda (n r) (cons (cdr n) r))
                         [] normalized))))
             (field-offsets
              (iota (length fields) 1)))
        (emit-system-class stx klass fields field-offsets)))

    ;; Publish the existing descriptor, predicate and any known field offsets.
    ;; These fields do not introduce ordinary Gerbil slot operations.
    (def (emit-system-class stx klass fields field-offsets )
      (with-syntax ((type-id            (class-type-id klass))
                    (type-name          (class-type-name klass))
                    ((field ...)        fields)
                    ((field-offset ...) field-offsets)
                    ((_ id type (super ...) predicate)
                     stx))
        (syntax/loc stx
          (defsyntax id
            (make-class-type-info
             id:                  'type-id
             name:                'type-name
             type-identifier:     (quote-syntax id)
             super:               [(quote-syntax super) ...]
             slots:               []
             system?:             #t
             type-descriptor:     (quote-syntax type)
             predicate:           (quote-syntax predicate)
             accessors:           []
             mutators:            []
             unchecked-accessors: []
             unchecked-mutators:  []
             slot-offsets:        [['field :: field-offset] ...]))))))

  ;; Inspect the actual runtime descriptor during expansion. Only a class with a
  ;; system type supplies a native field list.
  (defsyntax (defsystem-class-info stx)
    (syntax-case stx ()
      ((_ id type (super ...) predicate)
       (and (identifier? #'id)
            (identifier? #'type)
            (andmap identifier? #'(super ...))
            (identifier? #'predicate))
       (let* ((klass (eval-syntax #'type))
              (props (class-type-properties klass)))
         (cond
          ((agetq system-type: props)
           => (lambda (type)
                (let (fields (type-field-list type))
                  (generate-system-class-with-fields stx klass fields))))
          (else
           (generate-simple-system-class stx klass))))))))

;;; Declare the syntax names used by nominal contracts. Keep the ancestry here
;;; synchronized with the runtime hierarchy so expansion and runtime membership
;;; agree.
(module MOP-system-classes
  (import MOP-5 (phi: +1 MOP-2))
  (export #t)

  ;; the root
  (defsystem-class-info :t t::t () true)

  ;; The system type for class descriptors is also the base for metaclasses.
  (defsyntax :class
    (make-class-type-info
     id: 'class
     name: 'class
     type-identifier: (quote-syntax :class)
     super: [(quote-syntax :t)]
     slots: '(id name flags super fields
                 precedence-list slot-vector slot-table properties constructor methods
                 specializer interface initializer)
     struct?: #t
     system?: #t
     type-descriptor: (quote-syntax class::t)
     constructor: (quote-syntax make-class-type)
     predicate: (quote-syntax class-type?)
     accessors:
     [['id :: (quote-syntax class-type-id)]
      ['name :: (quote-syntax class-type-name)]
      ['flags :: (quote-syntax class-type-flags)]
      ['super :: (quote-syntax class-type-super)]
      ['fields :: (quote-syntax class-type-fields)]
      ['precedence-list :: (quote-syntax class-type-precedence-list)]
      ['slot-vector :: (quote-syntax class-type-slot-vector)]
      ['slot-table :: (quote-syntax class-type-slot-table)]
      ['properties :: (quote-syntax class-type-properties)]
      ['constructor :: (quote-syntax class-type-constructor)]
      ['methods :: (quote-syntax class-type-methods)]
      ['specializer :: (quote-syntax class-type-specializer)]
      ['interface :: (quote-syntax class-type-interface)]
      ['initializer :: (quote-syntax class-type-initializer)]]
     mutators: []                       ; read only
     unchecked-accessors:
     [['id :: (quote-syntax &class-type-id)]
      ['name :: (quote-syntax &class-type-name)]
      ['flags :: (quote-syntax &class-type-flags)]
      ['super :: (quote-syntax &class-type-super)]
      ['fields :: (quote-syntax &class-type-fields)]
      ['precedence-list :: (quote-syntax &class-type-precedence-list)]
      ['slot-vector :: (quote-syntax &class-type-slot-vector)]
      ['slot-table :: (quote-syntax &class-type-slot-table)]
      ['properties :: (quote-syntax &class-type-properties)]
      ['constructor :: (quote-syntax &class-type-constructor)]
      ['methods :: (quote-syntax &class-type-methods)]
      ['specializer :: (quote-syntax &class-type-specializer)]
      ['interface :: (quote-syntax &class-type-interface)]
      ['initializer :: (quote-syntax &class-type-initializer)]]
     unchecked-mutators: []             ; read only
     ))

  ;; objects
  (defsystem-class-info :object object::t (:t) object?)

  ;; NOTE: this must match gerbil/runtime/mop-system-classes
  (defsystem-class-info :builtin builtin::t (:t) builtin-object?)
  (defsystem-class-info :subtyped subtyped::t (:builtin) builtin-subtyped?)
  (defsystem-class-info :structure structure::t (:subtyped) builtin-structure?)
  (defsystem-class-info :immediate immediate::t (:builtin) immediate?)

  (defsystem-class-info :special special::t (:immediate) special-object?)
  (defsystem-class-info :atom atom::t (:special) atom?)
  (defsystem-class-info :char char::t (:immediate) char?)
  (defsystem-class-info :boolean boolean::t (:immediate) boolean?)
  (defsystem-class-info :true true::t (:boolean :atom) true?)
  (defsystem-class-info :false false::t (:boolean :atom) not)
  (defsystem-class-info :eof eof::t (:atom) eof-object?)
  (defsystem-class-info :void void::t (:atom) void?)
  (defsystem-class-info :unbound unbound::t (:atom) unbound-object?)
  (defsystem-class-info :unbound2 unbound2::t (:atom) unbound2-object?)
  (defsystem-class-info :unused unused::t (:atom) unused-object?)
  (defsystem-class-info :deleted deleted::t (:atom) deleted-object?)
  (defsystem-class-info :absent absent::t (:atom) absent-object?)
  (defsystem-class-info :dssl-token dssl-token::t (:atom) dssl-token?)
  (defsystem-class-info :dssl-optional optional::t (:dssl-token) dssl-optional?)
  (defsystem-class-info :dssl-rest rest::t (:dssl-token) dssl-rest?)
  (defsystem-class-info :dssl-key key::t (:dssl-token) dssl-key?)

  (defsystem-class-info :number number::t (:builtin) number?)
  (defsystem-class-info :real real::t (:number) real?)
  (defsystem-class-info :integer integer::t (:real) exact-integer?)
  (defsystem-class-info :fixnum fixnum::t (:integer :immediate) fixnum?)
  (defsystem-class-info :bignum bignum::t (:integer :subtyped) ##bignum?)
  (defsystem-class-info :ratnum ratnum::t (:real :subgtyped) ##ratnum?)
  (defsystem-class-info :flonum flonum::t (:real) flonum?)
  (defsystem-class-info :stflonum stflonum::t (:flonum :immediate) stflonum?)
  (defsystem-class-info :haflonum haflonum::t (:flonum :subtyped) haflonum?)
  (defsystem-class-info :cpxnum cpxnum::t (:number :subtyped) ##cpxnum?)

  (defsystem-class-info :symbolic symbolic::t (:subtyped) symbolic?)
  (defsystem-class-info :symbol symbol::t (:symbolic) symbol?)
  (defsystem-class-info :keyword keyword::t (:symbolic) keyword?)

  (defsystem-class-info :pair pair::t (:subtyped) pair?)
  (defsystem-class-info :null null::t (:atom) null?)

  (defsystem-class-info :sequence sequence::t (:subtyped) sequence?)
  (defsystem-class-info :vector vector::t (:sequence) vector?)
  (defsystem-class-info :string string::t (:sequence) string?)
  (defsystem-class-info :hvector hvector::t (:sequence) hvector?)
  (defsystem-class-info :u8vector u8vector::t (:hvector) u8vector?)
  (defsystem-class-info :s8vector s8vector::t (:hvector) s8vector?)
  (defsystem-class-info :u16vector u16vector::t (:hvector) u16vector?)
  (defsystem-class-info :s16vector s16vector::t (:hvector) s16vector?)
  (defsystem-class-info :u32vector u32vector::t (:hvector) u32vector?)
  (defsystem-class-info :s32vector s32vector::t (:hvector) s32vector?)
  (defsystem-class-info :u64vector u64vector::t (:hvector) u64vector?)
  (defsystem-class-info :s64vector s64vector::t (:hvector) s64vector?)
  (defsystem-class-info :f32vector f32vector::t (:hvector) f32vector?)
  (defsystem-class-info :f64vector f64vector::t (:hvector) f64vector?)
  (defsystem-class-info :values values::t (:sequence) ##values?)
  (defsystem-class-info :box box::t (:values) box?)

  (defsystem-class-info :frame frame::t (:subtyped) ##frame?)
  (defsystem-class-info :continuation continuation::t (:subtyped) continuation?)
  (defsystem-class-info :promise promise::t (:subtyped) promise?)
  (defsystem-class-info :weak weak::t (:subtyped) weak?)
  (defsystem-class-info :foreign foreign::t (:subtyped) foreign?)

  (defsystem-class-info :procedure procedure::t (:subtyped) procedure?)
  (defsystem-class-info :return return::t (:subtyped) ##return?)

  (defsystem-class-info :time time::t (:structure) time?)
  (defsystem-class-info :thread thread::t (:structure) thread?)
  (defsystem-class-info :thread-group thread-group::t (:subtyped) thread-group?)
  (defsystem-class-info :mutex mutex::t (:subtyped) mutex?)
  (defsystem-class-info :condvar condvar::t (:subtyped) condition-variable?)
  (defsystem-class-info :port port::t (:subtyped) port?)
  (defsystem-class-info :object-port object-port::t (:port) object-port?)
  (defsystem-class-info :character-port character-port::t (:object-port) character-port?)
  (defsystem-class-info :byte-port byte-port::t (:character-port) byte-port?)
  (defsystem-class-info :device-port device-port::t (:byte-port) device-port?)
  (defsystem-class-info :vector-port vector-port::t (:object-port) vector-port?)
  (defsystem-class-info :string-port string-port::t (:character-port) string-port?)
  (defsystem-class-info :u8vector-port u8vector-port::t (:byte-port) u8vector-port?)
  (defsystem-class-info :raw-device-port raw-device-port::t (:port) raw-device-port?)
  (defsystem-class-info :tcp-server-port tcp-server-port::t (:object-port) tcp-server-port?)
  (defsystem-class-info :udp-port udp-port::t (:object-port) udp-port?)
  (defsystem-class-info :directory-port directory-port::t (:object-port) directory-port?)
  (defsystem-class-info :event-queue-port event-queue-port::t (:object-port) event-queue-port?)
  (defsystem-class-info :table table::t (:subtyped) table?)
  (defsystem-class-info :readenv readenv::t (:subtyped) readenv?)
  (defsystem-class-info :writeenv writeenv::t (:subtyped) writeenv?)
  (defsystem-class-info :readtable readtable::t (:subtyped) readtable?)
  (defsystem-class-info :processor processor::t (:subtyped) processor?)
  (defsystem-class-info :vm vm::t (:subtyped) vm?)
  (defsystem-class-info :file-info file-info::t (:subtyped) file-info?)
  (defsystem-class-info :socket-info socket-info::t (:subtyped) socket-info?)
  (defsystem-class-info :address-info address-info::t (:subtyped) address-info?))

(import MOP-1 MOP-4
        MOP-system-classes
        (phi: +1 MOP-1 MOP-2 MOP-3 MOP-4
              MOP-system-classes))
