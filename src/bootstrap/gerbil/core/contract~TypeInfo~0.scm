(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~TypeInfo#_g160900_
    (##structure
     gx#syntax-quote::t
     'restore-quantified-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160905_
    (##structure
     gx#syntax-quote::t
     'values-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160906_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160909_
    (##structure
     gx#syntax-quote::t
     'make-type-application-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160910_
    (##structure
     gx#syntax-quote::t
     'declaration-type-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160911_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160918_
    (##structure
     gx#syntax-quote::t
     'union-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160919_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160927_
    (##structure
     gx#syntax-quote::t
     'datum->syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160928_
    (##structure
     gx#syntax-quote::t
     'local-signature-syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160929_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160930_
    (##structure
     gx#syntax-quote::t
     'cons
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160942_
    (##structure
     gx#syntax-quote::t
     'register-interface-extension!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160950_
    (##structure
     gx#syntax-quote::t
     'restore-signature
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160955_
    (##structure
     gx#syntax-quote::t
     'make-slot-operation
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160956_
    (##structure
     gx#syntax-quote::t
     'interface-instance::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160960_
    (##structure
     gx#syntax-quote::t
     'cast
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/contract~TypeInfo#interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-info::t
       'interface-info
       (list gerbil/core/mop~MOP-2#runtime-type-info::t)
       '(namespace
         interface-mixin
         interface-methods
         interface-precedence-list
         interface-descriptor
         instance-constructor
         instance-try-constructor
         instance-predicate
         instance-satisfies-predicate
         implementation-methods
         unchecked-implementation-methods
         implementation-macros
         unchecked-implementation-macros
         prototype-call-macros
         extension-methods)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-info
      (lambda _%$args62506%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-info::t
               _%$args62506%_)))
    (define gerbil/core/contract~TypeInfo#interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-extension-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-extension-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-extension-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-extension-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#template-interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#template-interface-info::t
       'template-interface-info
       (list gerbil/core/contract~TypeInfo#interface-info::t)
       '(method-signatures)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#template-interface-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#template-interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-template-interface-info
      (lambda _%$args62503%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-interface-info::t
               _%$args62503%_)))
    (define gerbil/core/contract~TypeInfo#template-interface-info-method-signatures
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#template-interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-extension-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#template-interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#template-interface-info-method-signatures-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#template-interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-extension-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#template-interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-method-signatures
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-extension-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-method-signatures-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-extension-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instantiated-interface-info
       (list gerbil/core/contract~TypeInfo#interface-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-instantiated-interface-info
      (lambda _%$args62500%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
               _%$args62500%_)))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-extension-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-extension-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-extension-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-extension-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#procedure-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-type-info::t
       'procedure-type-info
       (list)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-type-info
      (lambda _%$args62497%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-type-info::t
               _%$args62497%_)))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'procedure-formal-info
       (list)
       '(name kind keyword contract)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-formal-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-formal-info
      (lambda _%$args62494%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-formal-info::t
               _%$args62494%_)))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-kind
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-keyword
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-contract
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-kind-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-keyword-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-contract-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-kind
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-keyword
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-contract
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-kind-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-keyword-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-contract-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'predicate-formal-info
       (list gerbil/core/contract~TypeInfo#procedure-formal-info::t)
       '(helper)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#predicate-formal-info::t))
    (define gerbil/core/contract~TypeInfo#make-predicate-formal-info
      (lambda _%$args62491%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-formal-info::t
               _%$args62491%_)))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-helper
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-kind
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-keyword
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-contract
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-helper-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-kind-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-keyword-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-contract-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-helper
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-kind
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-keyword
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-contract
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-helper-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-kind-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-keyword-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-contract-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#procedure-formal-helper
      (lambda (_%formal62489%_)
        (if (##structure-instance-of?
             _%formal62489%_
             'gerbil/core/contract~TypeInfo#predicate-formal-info::t)
            (##unchecked-structure-ref _%formal62489%_ '5 '#f '#f)
            '#f)))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'procedure-arm-info
       (list)
       '(formals result)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-arm-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-arm-info
      (lambda _%$args62486%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               _%$args62486%_)))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-formals
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-result
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-formals-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-result-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-formals
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-result
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-formals-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-result-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#lambda-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#lambda-type-info::t
       'lambda-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(arms)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#lambda-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#lambda-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-lambda-type-info
      (lambda _%$args62483%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#lambda-type-info::t
               _%$args62483%_)))
    (define gerbil/core/contract~TypeInfo#lambda-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#lambda-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&lambda-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&lambda-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#fn-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#fn-type-info::t
       'fn-type-info
       (list gerbil/core/contract~TypeInfo#lambda-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#fn-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#fn-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-fn-type-info
      (lambda _%$args62480%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#fn-type-info::t
               _%$args62480%_)))
    (define gerbil/core/contract~TypeInfo#fn-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#fn-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&fn-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&fn-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#type-parameter-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-parameter-info::t
       'type-parameter-info
       (list)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#type-parameter-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-parameter-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-parameter-info
      (lambda _%$args62477%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-parameter-info::t
               _%$args62477%_)))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'variadic-parameter-info
       (list gerbil/core/contract~TypeInfo#type-parameter-info::t)
       '(dots)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t))
    (define gerbil/core/contract~TypeInfo#make-variadic-parameter-info
      (lambda _%$args62474%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#variadic-parameter-info::t
               _%$args62474%_)))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info-dots
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info-dots-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#&variadic-parameter-info-dots
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#&variadic-parameter-info-dots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#quantified-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#quantified-type-info::t
       'quantified-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(bindings signature)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#quantified-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#quantified-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-quantified-type-info
      (lambda _%$args62471%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#quantified-type-info::t
               _%$args62471%_)))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-bindings
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-signature
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-bindings-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-signature-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-bindings
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-signature
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-bindings-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-signature-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#scoped-signature::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#scoped-signature::t
       'scoped-signature
       (list)
       '(bindings signature)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#scoped-signature?
      (make-class-predicate gerbil/core/contract~TypeInfo#scoped-signature::t))
    (define gerbil/core/contract~TypeInfo#make-scoped-signature
      (lambda _%$args62468%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#scoped-signature::t
               _%$args62468%_)))
    (define gerbil/core/contract~TypeInfo#scoped-signature-bindings
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#scoped-signature-signature
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#scoped-signature-bindings-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#scoped-signature-signature-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-bindings
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-signature
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-bindings-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-signature-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#current-type-bindings
      (make-parameter '()))
    (define gerbil/core/contract~TypeInfo#type-parameter-bindings
      (lambda (_%names62454%_)
        (let* ((_%dots62456%_
                (if (pair? _%names62454%_)
                    (if (gx#ellipsis? (##last _%names62454%_))
                        (##last _%names62454%_)
                        '#f)
                    '#f))
               (_%ids62458%_
                (if _%dots62456%_
                    (drop-right _%names62454%_ '1)
                    _%names62454%_)))
          (if (or (and _%dots62456%_ (null? _%ids62458%_))
                  (ormap gx#ellipsis? _%ids62458%_))
              (gx#raise-syntax-error
               '#f
               '"Expected one trailing variadic type parameter"
               _%names62454%_)
              '#!void)
          (let ((_%pack62464%_ (if _%dots62456%_ (last _%ids62458%_) '#f)))
            (map (lambda (_%id62466%_)
                   (cons _%id62466%_
                         (if (eq? _%id62466%_ _%pack62464%_)
                             (let ((__obj160638
                                    (##structure
                                     gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                     '#f)))
                               (##unchecked-structure-set!
                                __obj160638
                                _%dots62456%_
                                '1
                                '#f
                                '#f)
                               __obj160638)
                             (let ((__obj160637
                                    (##structure
                                     gerbil/core/contract~TypeInfo#type-parameter-info::t)))
                               __obj160637))))
                 _%ids62458%_)))))
    (define gerbil/core/contract~TypeInfo#variadic-binding
      (lambda (_%bindings62450%_)
        (find (lambda (_%p62452%_)
                (let ((__tmp160896 (cdr _%p62452%_)))
                  (declare (not safe))
                  (class-instance?
                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                   __tmp160896)))
              _%bindings62450%_)))
    (define gerbil/core/contract~TypeInfo#parameter-syntax
      (lambda (_%bindings62440%_)
        (let* ((_%names62442%_ (map car _%bindings62440%_))
               (_%$e62444%_
                (gerbil/core/contract~TypeInfo#variadic-binding
                 _%bindings62440%_)))
          (if _%$e62444%_
              (append _%names62442%_
                      (cons (let ((__obj160639 (cdr _%$e62444%_)))
                              (if (##structure-direct-instance-of?
                                   __obj160639
                                   'gerbil/core/contract~TypeInfo#variadic-parameter-info::t)
                                  (##unchecked-structure-ref
                                   __obj160639
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                   __obj160639
                                   'dots)))
                            '()))
              _%names62442%_))))
    (define gerbil/core/contract~TypeInfo#repeated-formal?
      (lambda (_%f62438%_)
        (eq? (##structure-ref
              _%f62438%_
              '2
              gerbil/core/contract~TypeInfo#procedure-formal-info::t
              '#f)
             'repeat)))
    (define gerbil/core/contract~TypeInfo#repeated-arm?
      (lambda (_%arm62436%_)
        (ormap gerbil/core/contract~TypeInfo#repeated-formal?
               (##structure-ref
                _%arm62436%_
                '1
                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                '#f))))
    (define gerbil/core/contract~TypeInfo#check-variadic-arm!
      (lambda (_%stx62319%_ _%arm62320%_ _%pack62321%_)
        (letrec ((_%contains?62323%_
                  (lambda (_%e62431%_)
                    (if (gx#stx-pair? _%e62431%_)
                        (let ((_%$e62433%_
                               (let ((__tmp160897 (gx#stx-car _%e62431%_)))
                                 (declare (not safe))
                                 (_%contains?62323%_ __tmp160897))))
                          (if _%$e62433%_
                              _%$e62433%_
                              (let ((__tmp160898 (gx#stx-cdr _%e62431%_)))
                                (declare (not safe))
                                (_%contains?62323%_ __tmp160898))))
                        (if (gx#identifier? _%e62431%_)
                            (gx#bound-identifier=?
                             (gx#core-quote-syntax _%e62431%_)
                             _%pack62321%_)
                            '#f))))
                 (_%check62324%_
                  (lambda (_%e62333%_)
                    (let* ((_%__stx148087148088%_ _%e62333%_)
                           (_%$%g6233762357%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx148087148088%_))))
                      (let ((_%__kont148089148090%_
                             (lambda (_%$%g6233962413%_
                                      _%$%g6234062414%_
                                      _%$%g6234162415%_)
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?62323%_ _%$%g6234162415%_))
                                   '#!void
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Repeated type must contain the variadic parameter"
                                    _%stx62319%_
                                    _%$%g6234162415%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check62324%_ _%$%g6233962413%_))))
                            (_%__kont148091148092%_
                             (lambda (_%$%g6234862377%_ _%$%g6234962378%_)
                               (let ()
                                 (declare (not safe))
                                 (_%check62324%_ _%$%g6234962378%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check62324%_ _%$%g6234862377%_))))
                            (_%__kont148093148094%_
                             (lambda ()
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?62323%_ _%e62333%_))
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Variadic type parameter requires an ellipsis"
                                    _%stx62319%_
                                    _%e62333%_)
                                   '#!void))))
                        (let ((_%__match148106148107%_
                               (lambda (_%$%e6234262397%_
                                        _%$%hd6234362400%_
                                        _%$%tl6234462402%_
                                        _%$%e6234562405%_
                                        _%$%hd6234662408%_
                                        _%$%tl6234762410%_)
                                 (let ((_%$%g6233962413%_ _%$%tl6234762410%_)
                                       (_%$%g6234062414%_ _%$%hd6234662408%_)
                                       (_%$%g6234162415%_ _%$%hd6234362400%_))
                                   (if (gx#ellipsis? _%$%g6234062414%_)
                                       (_%__kont148089148090%_
                                        _%$%g6233962413%_
                                        _%$%g6234062414%_
                                        _%$%g6234162415%_)
                                       (_%__kont148091148092%_
                                        _%$%tl6234462402%_
                                        _%$%hd6234362400%_))))))
                          (if (gx#stx-pair? _%__stx148087148088%_)
                              (let ((_%$%e6234262397%_
                                     (gx#syntax-e _%__stx148087148088%_)))
                                (let ((_%$%tl6234462402%_
                                       (##cdr _%$%e6234262397%_))
                                      (_%$%hd6234362400%_
                                       (##car _%$%e6234262397%_)))
                                  (if (gx#stx-pair? _%$%tl6234462402%_)
                                      (let ((_%$%e6234562405%_
                                             (gx#syntax-e _%$%tl6234462402%_)))
                                        (let ((_%$%tl6234762410%_
                                               (##cdr _%$%e6234562405%_))
                                              (_%$%hd6234662408%_
                                               (##car _%$%e6234562405%_)))
                                          (_%__match148106148107%_
                                           _%$%e6234262397%_
                                           _%$%hd6234362400%_
                                           _%$%tl6234462402%_
                                           _%$%e6234562405%_
                                           _%$%hd6234662408%_
                                           _%$%tl6234762410%_)))
                                      (_%__kont148091148092%_
                                       _%$%tl6234462402%_
                                       _%$%hd6234362400%_))))
                              (_%__kont148093148094%_))))))))
          (for-each
           (lambda (_%formal62326%_)
             (let* ((_%contract62328%_
                     (##structure-ref
                      _%formal62326%_
                      '4
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f))
                    (_%$e62330%_
                     (##structure-ref
                      _%formal62326%_
                      '2
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f)))
               (if (eq? 'repeat _%$e62330%_)
                   (if (let ()
                         (declare (not safe))
                         (_%contains?62323%_ _%contract62328%_))
                       '#!void
                       (gx#raise-syntax-error
                        '#f
                        '"Repeated type must contain the variadic parameter"
                        _%stx62319%_
                        _%contract62328%_))
                   (if (eq? 'required _%$e62330%_)
                       (begin
                         (if (##structure-ref
                              _%formal62326%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (gx#raise-syntax-error
                              '#f
                              '"Unexpected keyword in a variadic signature"
                              _%stx62319%_)
                             '#!void)
                         (let ()
                           (declare (not safe))
                           (_%check62324%_ _%contract62328%_)))
                       (gx#raise-syntax-error
                        '#f
                        '"Expected positional arguments in a variadic signature"
                        _%stx62319%_)))))
           (##structure-ref
            _%arm62320%_
            '1
            gerbil/core/contract~TypeInfo#procedure-arm-info::t
            '#f))
          (let ((__tmp160899
                 (##structure-ref
                  _%arm62320%_
                  '2
                  gerbil/core/contract~TypeInfo#procedure-arm-info::t
                  '#f)))
            (declare (not safe))
            (_%check62324%_ __tmp160899)))))
    (define gerbil/core/contract~TypeInfo#restore-quantified-type
      (lambda (_%names62316%_ _%signature62317%_)
        (let ((__obj160640
               (##structure
                gerbil/core/contract~TypeInfo#quantified-type-info::t
                '#f
                '#f)))
          (##unchecked-structure-set!
           __obj160640
           (gerbil/core/contract~TypeInfo#type-parameter-bindings
            (gx#syntax->list _%names62316%_))
           '1
           '#f
           '#f)
          (##unchecked-structure-set!
           __obj160640
           _%signature62317%_
           '2
           '#f
           '#f)
          __obj160640)))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type
      (lambda (_%self62312%_)
        (let ((_%bindings62314%_
               (let ((__obj160641 _%self62312%_))
                 (if (##structure-direct-instance-of?
                      __obj160641
                      'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                     (##unchecked-structure-ref __obj160641 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#quantified-type-info::t
                      __obj160641
                      'bindings)))))
          (cons 'forall
                (cons (map cdr _%bindings62314%_)
                      (cons (##structure
                             gerbil/core/contract~TypeInfo#scoped-signature::t
                             _%bindings62314%_
                             (let ((__obj160642 _%self62312%_))
                               (if (##structure-direct-instance-of?
                                    __obj160642
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj160642
                                    '2
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#quantified-type-info::t
                                    __obj160642
                                    'signature))))
                            '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type::specialize
      (lambda (__klass147810 __method-table147811)
        (if (subclass?
             __klass147810
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature147812
                   (let ((__slot147814
                          (class-slot-offset __klass147810 'signature)))
                     (if __slot147814
                         __slot147814
                         (error '"Unknown slot" 'signature))))
                  (__bindings147813
                   (let ((__slot147815
                          (class-slot-offset __klass147810 'bindings)))
                     (if __slot147815
                         __slot147815
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self62312%_)
                (let ((_%bindings62314%_
                       (##unchecked-structure-ref
                        _%self62312%_
                        __bindings147813
                        '#f
                        '#f)))
                  (cons 'forall
                        (cons (map cdr _%bindings62314%_)
                              (cons (##structure
                                     gerbil/core/contract~TypeInfo#scoped-signature::t
                                     _%bindings62314%_
                                     (##unchecked-structure-ref
                                      _%self62312%_
                                      __signature147812
                                      '#f
                                      '#f))
                                    '()))))))
            gerbil/core/contract~TypeInfo#quantified-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#quantified-type-info:::type
     gerbil/core/contract~TypeInfo#quantified-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#quantified-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#quantified-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
      (lambda (_%self62186%_ _%project62187%_)
        (call-with-parameters
         (lambda ()
           (call-method
            (##structure-ref
             _%self62186%_
             '2
             gerbil/core/contract~TypeInfo#scoped-signature::t
             '#f)
            ':cast-signature
            _%project62187%_))
         gerbil/core/contract~TypeInfo#current-type-bindings
         (append (##structure-ref
                  _%self62186%_
                  '1
                  gerbil/core/contract~TypeInfo#scoped-signature::t
                  '#f)
                 (let ()
                   (declare (not safe))
                   (gerbil/core/contract~TypeInfo#current-type-bindings))))))
    (define gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature::specialize
      (lambda (__klass147816 __method-table147817)
        (if (subclass?
             __klass147816
             gerbil/core/contract~TypeInfo#scoped-signature::t)
            (let ((__signature147818
                   (let ((__slot147820
                          (class-slot-offset __klass147816 'signature)))
                     (if __slot147820
                         __slot147820
                         (error '"Unknown slot" 'signature))))
                  (__bindings147819
                   (let ((__slot147821
                          (class-slot-offset __klass147816 'bindings)))
                     (if __slot147821
                         __slot147821
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self62186%_ _%project62187%_)
                (call-with-parameters
                 (lambda ()
                   (call-method
                    (##unchecked-structure-ref
                     _%self62186%_
                     __signature147818
                     '#f
                     '#f)
                    ':cast-signature
                    _%project62187%_))
                 gerbil/core/contract~TypeInfo#current-type-bindings
                 (append (##unchecked-structure-ref
                          _%self62186%_
                          __bindings147819
                          '#f
                          '#f)
                         (let ()
                           (declare (not safe))
                           (gerbil/core/contract~TypeInfo#current-type-bindings))))))
            gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#scoped-signature::t
     ':cast-signature
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
     '#f)
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
      (lambda (_%self62051%_ _%compact?62052%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160900_ '()))
                    (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                           (gerbil/core/contract~TypeInfo#parameter-syntax
                            (let ((__obj160643 _%self62051%_))
                              (if (##structure-direct-instance-of?
                                   __obj160643
                                   'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj160643
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#quantified-type-info::t
                                   __obj160643
                                   'bindings))))
                           '#f)
                          (cons (call-method
                                 (let ((__obj160644 _%self62051%_))
                                   (if (##structure-direct-instance-of?
                                        __obj160644
                                        'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                       (##unchecked-structure-ref
                                        __obj160644
                                        '2
                                        '#f
                                        '#f)
                                       (class-slot-ref
                                        gerbil/core/contract~TypeInfo#quantified-type-info::t
                                        __obj160644
                                        'signature)))
                                 ':repr
                                 _%compact?62052%_)
                                '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
      (lambda (_%self62057%_)
        (let ((_%compact?62059%_ '#t))
          (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
           _%self62057%_
           _%compact?62059%_))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr
      (lambda (_g160901_ #!optional (_g160902_ '#!missing-argument))
        (cond ((##eq? _g160902_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
                _g160901_))
              (else
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
                _g160901_
                _g160902_)))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr::specialize
      (lambda (__klass147822 __method-table147823)
        (if (subclass?
             __klass147822
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature147824
                   (let ((__slot147826
                          (class-slot-offset __klass147822 'signature)))
                     (if __slot147826
                         __slot147826
                         (error '"Unknown slot" 'signature))))
                  (__bindings147825
                   (let ((__slot147827
                          (class-slot-offset __klass147822 'bindings)))
                     (if __slot147827
                         __slot147827
                         (error '"Unknown slot" 'bindings)))))
              (let ((_%$%opt-lambda6204962054%_
                     (lambda (_%self62051%_ _%compact?62052%_)
                       (cons '%#call
                             (cons (cons '%#ref
                                         (cons gerbil/core/contract~TypeInfo#_g160900_
                                               '()))
                                   (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                          (gerbil/core/contract~TypeInfo#parameter-syntax
                                           (##unchecked-structure-ref
                                            _%self62051%_
                                            __bindings147825
                                            '#f
                                            '#f))
                                          '#f)
                                         (cons (call-method
                                                (##unchecked-structure-ref
                                                 _%self62051%_
                                                 __signature147824
                                                 '#f
                                                 '#f)
                                                ':repr
                                                _%compact?62052%_)
                                               '())))))))
                (lambda (_g160903_ #!optional (_g160904_ '#!missing-argument))
                  (cond ((##eq? _g160904_ '#!missing-argument)
                         ((lambda (_%self62057%_)
                            (let ((_%compact?62059%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda6204962054%_
                               _%self62057%_
                               _%compact?62059%_)))
                          _g160903_))
                        (else
                         ((lambda (_%self62061%_ _%compact?62062%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda6204962054%_
                               _%self62061%_
                               _%compact?62062%_)))
                          _g160903_
                          _g160904_))))))
            gerbil/core/contract~TypeInfo#quantified-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#quantified-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-method-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'interface-method-type-info
       (list gerbil/core/contract~TypeInfo#lambda-type-info::t)
       '(meta method checked? extension?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-method-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-method-type-info
      (lambda _%$args61925%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-method-type-info::t
               _%$args61925%_)))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-method
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-extension?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-method-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-extension?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-method
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-extension?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-extension?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#type-macro::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-macro::t
       'type-macro
       (list)
       '(transformer)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#type-macro?
      (make-class-predicate gerbil/core/contract~TypeInfo#type-macro::t))
    (define gerbil/core/contract~TypeInfo#make-type-macro
      (lambda _%$args61922%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-macro::t
               _%$args61922%_)))
    (define gerbil/core/contract~TypeInfo#type-macro-transformer
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#type-macro-transformer-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#&type-macro-transformer
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#&type-macro-transformer-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
      (lambda (_%self61919%_ _%stx61920%_)
        ((let ((__obj160647 _%self61919%_))
           (if (##structure-direct-instance-of?
                __obj160647
                'gerbil/core/contract~TypeInfo#type-macro::t)
               (##unchecked-structure-ref __obj160647 '1 '#f '#f)
               (class-slot-ref
                gerbil/core/contract~TypeInfo#type-macro::t
                __obj160647
                'transformer)))
         _%stx61920%_)))
    (define gerbil/core/contract~TypeInfo#type-macro::apply-type-expander::specialize
      (lambda (__klass147828 __method-table147829)
        (if (subclass?
             __klass147828
             gerbil/core/contract~TypeInfo#type-macro::t)
            (let ((__transformer147830
                   (let ((__slot147831
                          (class-slot-offset __klass147828 'transformer)))
                     (if __slot147831
                         __slot147831
                         (error '"Unknown slot" 'transformer)))))
              (lambda (_%self61919%_ _%stx61920%_)
                ((##unchecked-structure-ref
                  _%self61919%_
                  __transformer147830
                  '#f
                  '#f)
                 _%stx61920%_)))
            gerbil/core/contract~TypeInfo#type-macro::apply-type-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-macro::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#expand-type-value
      (lambda (_%self61794%_ _%stx61795%_)
        (if (gx#stx-pair? _%stx61795%_)
            (gx#raise-syntax-error
             '#f
             '"This type takes no arguments; use its name"
             _%stx61795%_)
            '#!void)
        _%self61794%_))
    (define gerbil/core/contract~TypeInfo#runtime-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#runtime-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#procedure-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-parameter-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info:::type
      (lambda (_%_61426%_) '(rigid)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     ':type
     gerbil/core/contract~TypeInfo#type-parameter-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info:::runtime-type
      (lambda (_%_61302%_) (gx#datum->syntax '#f ':t)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#type-parameter-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#union-type-info::t
       'union-type-info
       (list)
       '(members)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#union-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#union-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-union-type-info
      (lambda _%$args61177%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%$args61177%_)))
    (define gerbil/core/contract~TypeInfo#union-type-info-members
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#union-type-info-members-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#&union-type-info-members
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#&union-type-info-members-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#union-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#union-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#values-type-info::t
       'values-type-info
       (list)
       '(components)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#values-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#values-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-values-type-info
      (lambda _%$args61052%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#values-type-info::t
               _%$args61052%_)))
    (define gerbil/core/contract~TypeInfo#values-type-info-components
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#values-type-info-components-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#&values-type-info-components
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#&values-type-info-components-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#values-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#values-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#values-of
      (lambda (_%components60928%_)
        (if (and (pair? _%components60928%_)
                 (null? (##cdr _%components60928%_)))
            (##car _%components60928%_)
            (let ((__obj160650
                   (##structure
                    gerbil/core/contract~TypeInfo#values-type-info::t
                    '#f)))
              (##unchecked-structure-set!
               __obj160650
               _%components60928%_
               '1
               '#f
               '#f)
              __obj160650))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type
      (lambda (_%self60926%_)
        (cons 'values
              (let ((__obj160651 _%self60926%_))
                (if (##structure-direct-instance-of?
                     __obj160651
                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                    (##unchecked-structure-ref __obj160651 '1 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#values-type-info::t
                     __obj160651
                     'components))))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type::specialize
      (lambda (__klass147832 __method-table147833)
        (if (subclass?
             __klass147832
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components147834
                   (let ((__slot147835
                          (class-slot-offset __klass147832 'components)))
                     (if __slot147835
                         __slot147835
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60926%_)
                (cons 'values
                      (##unchecked-structure-ref
                       _%self60926%_
                       __components147834
                       '#f
                       '#f))))
            gerbil/core/contract~TypeInfo#values-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::type
     gerbil/core/contract~TypeInfo#values-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#values-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::repr
      (lambda (_%self60800%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160905_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160906_
                                                  '()))
                                      (map (lambda (_%type60802%_)
                                             (call-method
                                              _%type60802%_
                                              ':repr))
                                           (let ((__obj160652 _%self60800%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj160652
                                                  'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj160652
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#values-type-info::t
                                                  __obj160652
                                                  'components))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::repr::specialize
      (lambda (__klass147836 __method-table147837)
        (if (subclass?
             __klass147836
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components147838
                   (let ((__slot147839
                          (class-slot-offset __klass147836 'components)))
                     (if __slot147839
                         __slot147839
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60800%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g160905_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g160906_
                                                          '()))
                                              (map (lambda (_%type60802%_)
                                                     (call-method
                                                      _%type60802%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self60800%_
                                                    __components147838
                                                    '#f
                                                    '#f))))
                                  '())))))
            gerbil/core/contract~TypeInfo#values-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::repr
     gerbil/core/contract~TypeInfo#values-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#values-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
      (lambda (_%self60676%_) (call-method _%self60676%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize
      (lambda (__klass147840 __method-table147841)
        (let ((__:repr147842
               (make-promise
                (lambda ()
                  (let ((__method147843
                         (symbolic-table-ref __method-table147841 ':repr '#f)))
                    (if __method147843
                        __method147843
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self60676%_) ((force __:repr147842) _%self60676%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::runtime-type
      (lambda (_%_60552%_) (gx#datum->syntax '#f ':values)))
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#values-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-operation::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-operation::t
       'type-operation
       (list)
       '(operator arity receiver value component)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-operation?
      (make-class-predicate gerbil/core/contract~TypeInfo#type-operation::t))
    (define gerbil/core/contract~TypeInfo#make-type-operation
      (lambda _%$args60427%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-operation::t
               _%$args60427%_)))
    (define gerbil/core/contract~TypeInfo#type-operation-operator
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#type-operation-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-operation-receiver
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#type-operation-value
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#type-operation-component
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#type-operation-operator-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#type-operation-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-operation-receiver-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#type-operation-value-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#type-operation-component-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#&type-operation-operator
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#&type-operation-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-operation-receiver
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&type-operation-value
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#&type-operation-component
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#&type-operation-operator-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#&type-operation-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-operation-receiver-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&type-operation-value-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#&type-operation-component-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#type-constructor-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-constructor-info::t
       'type-constructor-info
       (list)
       '(name arity runtime predicate reduction operations)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-constructor-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-constructor-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-constructor-info
      (lambda _%$args60424%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-constructor-info::t
               _%$args60424%_)))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#template-info::t
       'template-info
       (list gerbil/core/contract~TypeInfo#type-constructor-info::t)
       '(builder backing parameters)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#template-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#template-info::t))
    (define gerbil/core/contract~TypeInfo#make-template-info
      (lambda _%$args60421%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-info::t
               _%$args60421%_)))
    (define gerbil/core/contract~TypeInfo#template-info-builder
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#template-info-backing
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#template-info-parameters
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#template-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#template-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#template-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#template-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#template-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-info-builder-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#template-info-backing-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#template-info-parameters-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#template-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#template-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#template-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#template-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#template-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&template-info-builder
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#&template-info-backing
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#&template-info-parameters
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#&template-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&template-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&template-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&template-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&template-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&template-info-builder-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#&template-info-backing-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#&template-info-parameters-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#&template-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&template-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&template-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&template-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&template-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-check-selector
      (lambda (_%family60418%_ _%index60419%_)
        (make-symbol
         _%family60418%_
         '"::check-argument-"
         (number->string _%index60419%_))))
    (define gerbil/core/contract~TypeInfo#slot-set-selector
      (lambda (_%slot60416%_) (make-symbol 'slot-set! '"::" _%slot60416%_)))
    (define gerbil/core/contract~TypeInfo#construction-result::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#construction-result::t
       'construction-result
       (list)
       '(type constructor assertion)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#construction-result?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#construction-result::t))
    (define gerbil/core/contract~TypeInfo#make-construction-result
      (lambda _%$args60413%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#construction-result::t
               _%$args60413%_)))
    (define gerbil/core/contract~TypeInfo#construction-result-type
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#construction-result-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#construction-result-assertion
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#construction-result-type-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#construction-result-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#construction-result-assertion-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#&construction-result-type
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#&construction-result-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&construction-result-assertion
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#&construction-result-type-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#&construction-result-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&construction-result-assertion-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
      (lambda (_%self60410%_ _%stx60411%_)
        (gerbil/core/contract~TypeInfo#expand-type-value
         _%self60410%_
         _%stx60411%_)
        (##structure-ref
         _%self60410%_
         '1
         gerbil/core/contract~TypeInfo#construction-result::t
         '#f)))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-type-expander::specialize
      (lambda (__klass147844 __method-table147845)
        (if (subclass?
             __klass147844
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__type147846
                   (let ((__slot147847
                          (class-slot-offset __klass147844 'type)))
                     (if __slot147847
                         __slot147847
                         (error '"Unknown slot" 'type)))))
              (lambda (_%self60410%_ _%stx60411%_)
                (gerbil/core/contract~TypeInfo#expand-type-value
                 _%self60410%_
                 _%stx60411%_)
                (##unchecked-structure-ref
                 _%self60410%_
                 __type147846
                 '#f
                 '#f)))
            gerbil/core/contract~TypeInfo#construction-result::apply-type-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#construction-result::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
      (lambda (_%self60179%_ _%stx60180%_)
        (let* ((_%$%g6018260192%_
                (lambda (_%$%g6018360189%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g6018360189%_)))
               (_%$%g6018160285%_
                (lambda (_%$%g6018360195%_)
                  (if (gx#stx-pair? _%$%g6018360195%_)
                      (let ((_%$%e6018560197%_
                             (gx#syntax-e _%$%g6018360195%_)))
                        (let ((_%$%hd6018660200%_ (##car _%$%e6018560197%_))
                              (_%$%tl6018760202%_ (##cdr _%$%e6018560197%_)))
                          (let* ((_%$%g6021660234%_
                                  (lambda (_%$%g6021760231%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g6021760231%_)))
                                 (_%$%g6021560282%_
                                  (lambda (_%$%g6021760237%_)
                                    (if (gx#stx-pair? _%$%g6021760237%_)
                                        (let ((_%$%e6022160239%_
                                               (gx#syntax-e
                                                _%$%g6021760237%_)))
                                          (let ((_%$%hd6022260242%_
                                                 (##car _%$%e6022160239%_))
                                                (_%$%tl6022360244%_
                                                 (##cdr _%$%e6022160239%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl6022360244%_)
                                                (let ((_%$%e6022460247%_
                                                       (gx#syntax-e
                                                        _%$%tl6022360244%_)))
                                                  (let ((_%$%hd6022560250%_
                                                         (##car _%$%e6022460247%_))
                                                        (_%$%tl6022660252%_
                                                         (##cdr _%$%e6022460247%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl6022660252%_)
                                                        (let ((_%$%e6022760255%_
                                                               (gx#syntax-e
                                                                _%$%tl6022660252%_)))
                                                          (let ((_%$%hd6022860258%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e6022760255%_))
                        (_%$%tl6022960260%_ (##cdr _%$%e6022760255%_)))
                    (if (gx#stx-null? _%$%tl6022960260%_)
                        (cons _%$%hd6022560250%_
                              (cons (cons _%$%hd6022260242%_
                                          _%$%tl6018760202%_)
                                    (cons _%$%hd6022860258%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g6021660234%_ _%$%g6021760237%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g6021660234%_ _%$%g6021760237%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g6021660234%_
                                                   _%$%g6021760237%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g6021660234%_
                                           _%$%g6021760237%_)))))
                                 (__tmp160907
                                  (list (##structure-ref
                                         _%self60179%_
                                         '2
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self60179%_
                                         '3
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self60179%_
                                         '1
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f))))
                            (declare (not safe))
                            (_%$%g6021560282%_ __tmp160907))))
                      (let ()
                        (declare (not safe))
                        (_%$%g6018260192%_ _%$%g6018360195%_))))))
          (declare (not safe))
          (_%$%g6018160285%_ _%stx60180%_))))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander::specialize
      (lambda (__klass147848 __method-table147849)
        (if (subclass?
             __klass147848
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__constructor147850
                   (let ((__slot147853
                          (class-slot-offset __klass147848 'constructor)))
                     (if __slot147853
                         __slot147853
                         (error '"Unknown slot" 'constructor))))
                  (__type147851
                   (let ((__slot147854
                          (class-slot-offset __klass147848 'type)))
                     (if __slot147854
                         __slot147854
                         (error '"Unknown slot" 'type))))
                  (__assertion147852
                   (let ((__slot147855
                          (class-slot-offset __klass147848 'assertion)))
                     (if __slot147855
                         __slot147855
                         (error '"Unknown slot" 'assertion)))))
              (lambda (_%self60179%_ _%stx60180%_)
                (let* ((_%$%g6018260192%_
                        (lambda (_%$%g6018360189%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g6018360189%_)))
                       (_%$%g6018160285%_
                        (lambda (_%$%g6018360195%_)
                          (if (gx#stx-pair? _%$%g6018360195%_)
                              (let ((_%$%e6018560197%_
                                     (gx#syntax-e _%$%g6018360195%_)))
                                (let ((_%$%hd6018660200%_
                                       (##car _%$%e6018560197%_))
                                      (_%$%tl6018760202%_
                                       (##cdr _%$%e6018560197%_)))
                                  (let* ((_%$%g6021660234%_
                                          (lambda (_%$%g6021760231%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g6021760231%_)))
                                         (_%$%g6021560282%_
                                          (lambda (_%$%g6021760237%_)
                                            (if (gx#stx-pair?
                                                 _%$%g6021760237%_)
                                                (let ((_%$%e6022160239%_
                                                       (gx#syntax-e
                                                        _%$%g6021760237%_)))
                                                  (let ((_%$%hd6022260242%_
                                                         (##car _%$%e6022160239%_))
                                                        (_%$%tl6022360244%_
                                                         (##cdr _%$%e6022160239%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl6022360244%_)
                                                        (let ((_%$%e6022460247%_
                                                               (gx#syntax-e
                                                                _%$%tl6022360244%_)))
                                                          (let ((_%$%hd6022560250%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e6022460247%_))
                        (_%$%tl6022660252%_ (##cdr _%$%e6022460247%_)))
                    (if (gx#stx-pair? _%$%tl6022660252%_)
                        (let ((_%$%e6022760255%_
                               (gx#syntax-e _%$%tl6022660252%_)))
                          (let ((_%$%hd6022860258%_ (##car _%$%e6022760255%_))
                                (_%$%tl6022960260%_ (##cdr _%$%e6022760255%_)))
                            (if (gx#stx-null? _%$%tl6022960260%_)
                                (cons _%$%hd6022560250%_
                                      (cons (cons _%$%hd6022260242%_
                                                  _%$%tl6018760202%_)
                                            (cons _%$%hd6022860258%_ '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g6021660234%_ _%$%g6021760237%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g6021660234%_ _%$%g6021760237%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g6021660234%_ _%$%g6021760237%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g6021660234%_
                                                   _%$%g6021760237%_)))))
                                         (__tmp160908
                                          (list (##unchecked-structure-ref
                                                 _%self60179%_
                                                 __constructor147850
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self60179%_
                                                 __assertion147852
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self60179%_
                                                 __type147851
                                                 '#f
                                                 '#f))))
                                    (declare (not safe))
                                    (_%$%g6021560282%_ __tmp160908))))
                              (let ()
                                (declare (not safe))
                                (_%$%g6018260192%_ _%$%g6018360195%_))))))
                  (declare (not safe))
                  (_%$%g6018160285%_ _%stx60180%_))))
            gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#construction-result::t
     'apply-macro-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'default-type-constructor-info
       (list gerbil/core/contract~TypeInfo#type-constructor-info::t)
       '(defaults)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t))
    (define gerbil/core/contract~TypeInfo#make-default-type-constructor-info
      (lambda _%$args60054%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#default-type-constructor-info::t
               _%$args60054%_)))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-defaults
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-defaults-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-defaults
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-defaults-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#type-application-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-application-info::t
       'type-application-info
       (list)
       '(id constructor runtime arguments)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-application-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-application-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-application-info
      (lambda _%$args60051%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-application-info::t
               _%$args60051%_)))
    (define gerbil/core/contract~TypeInfo#type-application-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#type-application-info-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#type-application-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-application-info-arguments
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#type-application-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#type-application-info-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#type-application-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-application-info-arguments-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#&type-application-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&type-application-info-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&type-application-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-application-info-arguments
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#&type-application-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&type-application-info-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&type-application-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-application-info-arguments-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#applied-template?
      (lambda (_%type60049%_)
        (if (##structure-instance-of?
             _%type60049%_
             'gerbil/core/contract~TypeInfo#type-application-info::t)
            (##structure-instance-of?
             (##unchecked-structure-ref _%type60049%_ '2 '#f '#f)
             'gerbil/core/contract~TypeInfo#template-info::t)
            '#f)))
    (define gerbil/core/contract~TypeInfo#apply-type-constructor
      (lambda (_%id60044%_ _%constructor60045%_ _%runtime60046%_ _%args60047%_)
        (if (and (##structure-ref
                  _%constructor60045%_
                  '5
                  gerbil/core/contract~TypeInfo#type-constructor-info::t
                  '#f)
                 (##structure-instance-of?
                  (car _%args60047%_)
                  'gerbil/core/contract~TypeInfo#type-application-info::t)
                 (eq? _%id60044%_
                      (##structure-ref
                       (car _%args60047%_)
                       '1
                       gerbil/core/contract~TypeInfo#type-application-info::t
                       '#f)))
            (car _%args60047%_)
            (##structure
             gerbil/core/contract~TypeInfo#type-application-info::t
             _%id60044%_
             _%constructor60045%_
             _%runtime60046%_
             _%args60047%_))))
    (define gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type
      (lambda (_%self59917%_)
        (let ((_%id59919%_
               (##structure-ref
                _%self59917%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f))
              (_%law59920%_
               (##structure-ref
                (##structure-ref
                 _%self59917%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '5
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons 'application
                (cons (if _%law59920%_
                          (cons 'flatten
                                (cons _%law59920%_ (cons _%id59919%_ '())))
                          _%id59919%_)
                      (cons (##structure-ref
                             _%self59917%_
                             '3
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)
                            (##structure-ref
                             _%self59917%_
                             '4
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type::specialize
      (lambda (__klass147856 __method-table147857)
        (if (subclass?
             __klass147856
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor147858
                   (let ((__slot147862
                          (class-slot-offset __klass147856 'constructor)))
                     (if __slot147862
                         __slot147862
                         (error '"Unknown slot" 'constructor))))
                  (__runtime147859
                   (let ((__slot147863
                          (class-slot-offset __klass147856 'runtime)))
                     (if __slot147863
                         __slot147863
                         (error '"Unknown slot" 'runtime))))
                  (__arguments147860
                   (let ((__slot147864
                          (class-slot-offset __klass147856 'arguments)))
                     (if __slot147864
                         __slot147864
                         (error '"Unknown slot" 'arguments))))
                  (__id147861
                   (let ((__slot147865 (class-slot-offset __klass147856 'id)))
                     (if __slot147865
                         __slot147865
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59917%_)
                (let ((_%id59919%_
                       (##unchecked-structure-ref
                        _%self59917%_
                        __id147861
                        '#f
                        '#f))
                      (_%law59920%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59917%_
                         __constructor147858
                         '#f
                         '#f)
                        '5
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons 'application
                        (cons (if _%law59920%_
                                  (cons 'flatten
                                        (cons _%law59920%_
                                              (cons _%id59919%_ '())))
                                  _%id59919%_)
                              (cons (##unchecked-structure-ref
                                     _%self59917%_
                                     __runtime147859
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self59917%_
                                     __arguments147860
                                     '#f
                                     '#f)))))))
            gerbil/core/contract~TypeInfo#type-application-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type
     gerbil/core/contract~TypeInfo#type-application-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type
     gerbil/core/contract~TypeInfo#type-application-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
      (lambda (_%self59787%_)
        (let ((_%family59789%_
               (##structure-ref
                _%self59787%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f)))
          (map (lambda (_%op59791%_)
                 (let ((_%value59793%_
                        (##structure-ref
                         _%op59791%_
                         '4
                         gerbil/core/contract~TypeInfo#type-operation::t
                         '#f)))
                   (cons (##structure-ref
                          _%op59791%_
                          '1
                          gerbil/core/contract~TypeInfo#type-operation::t
                          '#f)
                         (cons (if _%value59793%_ 'call-argument 'call-result)
                               (cons (##structure-ref
                                      _%op59791%_
                                      '2
                                      gerbil/core/contract~TypeInfo#type-operation::t
                                      '#f)
                                     (cons 'component
                                           (cons _%family59789%_
                                                 (cons (##structure-ref
                                                        _%op59791%_
                                                        '3
                                                        gerbil/core/contract~TypeInfo#type-operation::t
                                                        '#f)
                                                       (cons (##structure-ref
                                                              _%op59791%_
                                                              '5
                                                              gerbil/core/contract~TypeInfo#type-operation::t
                                                              '#f)
                                                             (if _%value59793%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%value59793%_ '())
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (##structure-ref
                (##structure-ref
                 _%self59787%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '6
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules::specialize
      (lambda (__klass147866 __method-table147867)
        (if (subclass?
             __klass147866
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor147868
                   (let ((__slot147870
                          (class-slot-offset __klass147866 'constructor)))
                     (if __slot147870
                         __slot147870
                         (error '"Unknown slot" 'constructor))))
                  (__id147869
                   (let ((__slot147871 (class-slot-offset __klass147866 'id)))
                     (if __slot147871
                         __slot147871
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59787%_)
                (let ((_%family59789%_
                       (##unchecked-structure-ref
                        _%self59787%_
                        __id147869
                        '#f
                        '#f)))
                  (map (lambda (_%op59791%_)
                         (let ((_%value59793%_
                                (##structure-ref
                                 _%op59791%_
                                 '4
                                 gerbil/core/contract~TypeInfo#type-operation::t
                                 '#f)))
                           (cons (##structure-ref
                                  _%op59791%_
                                  '1
                                  gerbil/core/contract~TypeInfo#type-operation::t
                                  '#f)
                                 (cons (if _%value59793%_
                                           'call-argument
                                           'call-result)
                                       (cons (##structure-ref
                                              _%op59791%_
                                              '2
                                              gerbil/core/contract~TypeInfo#type-operation::t
                                              '#f)
                                             (cons 'component
                                                   (cons _%family59789%_
                                                         (cons (##structure-ref
                                                                _%op59791%_
                                                                '3
                                                                gerbil/core/contract~TypeInfo#type-operation::t
                                                                '#f)
                                                               (cons (##structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%op59791%_
                              '5
                              gerbil/core/contract~TypeInfo#type-operation::t
                              '#f)
                             (if _%value59793%_
                                 (cons _%value59793%_ '())
                                 '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59787%_
                         __constructor147868
                         '#f
                         '#f)
                        '6
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))))
            gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type-operation-rules
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
      (lambda (_%self59663%_)
        (call-method
         (##structure-ref
          _%self59663%_
          '3
          gerbil/core/contract~TypeInfo#type-application-info::t
          '#f)
         ':runtime-type)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::runtime-type::specialize
      (lambda (__klass147872 __method-table147873)
        (if (subclass?
             __klass147872
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__runtime147874
                   (let ((__slot147875
                          (class-slot-offset __klass147872 'runtime)))
                     (if __slot147875
                         __slot147875
                         (error '"Unknown slot" 'runtime)))))
              (lambda (_%self59663%_)
                (call-method
                 (##unchecked-structure-ref
                  _%self59663%_
                  __runtime147874
                  '#f
                  '#f)
                 ':runtime-type)))
            gerbil/core/contract~TypeInfo#type-application-info:::runtime-type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::repr
      (lambda (_%self59535%_)
        (let ((_%name59537%_
               (##structure-ref
                (##structure-ref
                 _%self59535%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '1
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g160909_ '()))
                      (cons (cons '%#quote
                                  (cons (##structure-ref
                                         _%self59535%_
                                         '1
                                         gerbil/core/contract~TypeInfo#type-application-info::t
                                         '#f)
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g160910_
                                                          '()))
                                              (cons (cons '%#quote-syntax
                                                          (cons _%name59537%_
                                                                '()))
                                                    '())))
                                  (cons (call-method
                                         (##structure-ref
                                          _%self59535%_
                                          '3
                                          gerbil/core/contract~TypeInfo#type-application-info::t
                                          '#f)
                                         ':repr)
                                        (cons (cons '%#call
                                                    (cons (cons '%#ref
                                                                (cons gerbil/core/contract~TypeInfo#_g160911_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (map (lambda (_%type59539%_)
                         (call-method _%type59539%_ ':repr))
                       (##structure-ref
                        _%self59535%_
                        '4
                        gerbil/core/contract~TypeInfo#type-application-info::t
                        '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::repr::specialize
      (lambda (__klass147876 __method-table147877)
        (if (subclass?
             __klass147876
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor147878
                   (let ((__slot147882
                          (class-slot-offset __klass147876 'constructor)))
                     (if __slot147882
                         __slot147882
                         (error '"Unknown slot" 'constructor))))
                  (__runtime147879
                   (let ((__slot147883
                          (class-slot-offset __klass147876 'runtime)))
                     (if __slot147883
                         __slot147883
                         (error '"Unknown slot" 'runtime))))
                  (__arguments147880
                   (let ((__slot147884
                          (class-slot-offset __klass147876 'arguments)))
                     (if __slot147884
                         __slot147884
                         (error '"Unknown slot" 'arguments))))
                  (__id147881
                   (let ((__slot147885 (class-slot-offset __klass147876 'id)))
                     (if __slot147885
                         __slot147885
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59535%_)
                (let ((_%name59537%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59535%_
                         __constructor147878
                         '#f
                         '#f)
                        '1
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons '%#call
                        (cons (cons '%#ref
                                    (cons gerbil/core/contract~TypeInfo#_g160909_
                                          '()))
                              (cons (cons '%#quote
                                          (cons (##unchecked-structure-ref
                                                 _%self59535%_
                                                 __id147881
                                                 '#f
                                                 '#f)
                                                '()))
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons gerbil/core/contract~TypeInfo#_g160910_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons '%#quote-syntax (cons _%name59537%_ '())) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (call-method
                                                 (##unchecked-structure-ref
                                                  _%self59535%_
                                                  __runtime147879
                                                  '#f
                                                  '#f)
                                                 ':repr)
                                                (cons (cons '%#call
                                                            (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons gerbil/core/contract~TypeInfo#_g160911_
                                      '()))
                          (map (lambda (_%type59539%_)
                                 (call-method _%type59539%_ ':repr))
                               (##unchecked-structure-ref
                                _%self59535%_
                                __arguments147880
                                '#f
                                '#f))))
              '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
            gerbil/core/contract~TypeInfo#type-application-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::repr
     gerbil/core/contract~TypeInfo#type-application-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':repr
     gerbil/core/contract~TypeInfo#type-application-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
      (lambda (_%self59411%_) (call-method _%self59411%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize
      (lambda (__klass147886 __method-table147887)
        (let ((__:repr147888
               (make-promise
                (lambda ()
                  (let ((__method147889
                         (symbolic-table-ref __method-table147887 ':repr '#f)))
                    (if __method147889
                        __method147889
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self59411%_) ((force __:repr147888) _%self59411%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
      (lambda (_%self59286%_ _%other59287%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self59286%_
         _%other59287%_)))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::same-type?
      (lambda (_%self59161%_ _%other59162%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self59161%_
         _%other59162%_)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#type-application-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#same-type?
      (lambda (_%left59005%_ _%right59006%_)
        (letrec ((_%same-syntax?59008%_
                  (lambda (_%a59033%_ _%b59034%_)
                    (if (gx#identifier? _%a59033%_)
                        (if (gx#identifier? _%b59034%_)
                            (gx#free-identifier=? _%a59033%_ _%b59034%_)
                            '#f)
                        (if (gx#stx-pair? _%a59033%_)
                            (if (gx#stx-pair? _%b59034%_)
                                (if (let ((__tmp160913 (gx#stx-car _%a59033%_))
                                          (__tmp160912
                                           (gx#stx-car _%b59034%_)))
                                      (declare (not safe))
                                      (_%same-syntax?59008%_
                                       __tmp160913
                                       __tmp160912))
                                    (let ((__tmp160915 (gx#stx-cdr _%a59033%_))
                                          (__tmp160914
                                           (gx#stx-cdr _%b59034%_)))
                                      (declare (not safe))
                                      (_%same-syntax?59008%_
                                       __tmp160915
                                       __tmp160914))
                                    '#f)
                                '#f)
                            (equal? (gx#stx-e _%a59033%_)
                                    (gx#stx-e _%b59034%_)))))))
          (let ((_%$e59010%_ (eq? _%left59005%_ _%right59006%_)))
            (if _%$e59010%_
                _%$e59010%_
                (let ((_%$e59013%_
                       (if (##structure-instance-of?
                            _%left59005%_
                            'gerbil/core/contract~TypeInfo#type-application-info::t)
                           (if (##structure-instance-of?
                                _%right59006%_
                                'gerbil/core/contract~TypeInfo#type-application-info::t)
                               (if (eq? (##unchecked-structure-ref
                                         _%left59005%_
                                         '1
                                         '#f
                                         '#f)
                                        (##unchecked-structure-ref
                                         _%right59006%_
                                         '1
                                         '#f
                                         '#f))
                                   (andmap gerbil/core/contract~TypeInfo#same-type?
                                           (##unchecked-structure-ref
                                            _%left59005%_
                                            '4
                                            '#f
                                            '#f)
                                           (##unchecked-structure-ref
                                            _%right59006%_
                                            '4
                                            '#f
                                            '#f))
                                   '#f)
                               '#f)
                           '#f)))
                  (if _%$e59013%_
                      _%$e59013%_
                      (let ((_%$e59016%_
                             (if (let ()
                                   (declare (not safe))
                                   (class-instance?
                                    gerbil/core/mop~MOP-2#runtime-type-info::t
                                    _%left59005%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (class-instance?
                                        gerbil/core/mop~MOP-2#runtime-type-info::t
                                        _%right59006%_))
                                     (eq? (let ((__obj160659 _%left59005%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj160659
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj160659
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj160659
                                                 'id)))
                                          (let ((__obj160660 _%right59006%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj160660
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj160660
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj160660
                                                 'id))))
                                     '#f)
                                 '#f)))
                        (if _%$e59016%_
                            _%$e59016%_
                            (let ((_%$e59019%_
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%left59005%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (class-instance?
                                              gerbil/core/contract~TypeInfo#fn-type-info::t
                                              _%right59006%_))
                                           (let ((__tmp160917
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%left59005%_
                                                   '#f))
                                                 (__tmp160916
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%right59006%_
                                                   '#f)))
                                             (declare (not safe))
                                             (_%same-syntax?59008%_
                                              __tmp160917
                                              __tmp160916))
                                           '#f)
                                       '#f)))
                              (if _%$e59019%_
                                  _%$e59019%_
                                  (let ((_%$e59025%_
                                         (if (let ()
                                               (declare (not safe))
                                               (class-instance?
                                                gerbil/core/contract~TypeInfo#values-type-info::t
                                                _%left59005%_))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (class-instance?
                                                    gerbil/core/contract~TypeInfo#values-type-info::t
                                                    _%right59006%_))
                                                 (let ((_%a59022%_
                                                        (let ((__obj160661
                                                               _%left59005%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj160661
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj160661
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj160661
                                                               'components))))
                                                       (_%b59023%_
                                                        (let ((__obj160662
                                                               _%right59006%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj160662
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj160662
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj160662
                                                               'components)))))
                                                   (if (##fx= (length _%a59022%_)
                                                              (length _%b59023%_))
                                                       (andmap gerbil/core/contract~TypeInfo#same-type?
                                                               _%a59022%_
                                                               _%b59023%_)
                                                       '#f))
                                                 '#f)
                                             '#f)))
                                    (if _%$e59025%_
                                        _%$e59025%_
                                        (if (let ()
                                              (declare (not safe))
                                              (class-instance?
                                               gerbil/core/contract~TypeInfo#union-type-info::t
                                               _%left59005%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                                   _%right59006%_))
                                                (let ((_%a59028%_
                                                       (let ((__obj160663
                                                              _%left59005%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj160663
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj160663
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj160663
                                                              'members))))
                                                      (_%b59029%_
                                                       (let ((__obj160664
                                                              _%right59006%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj160664
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj160664
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj160664
                                                              'members)))))
                                                  (if (##fx= (length _%a59028%_)
                                                             (length _%b59029%_))
                                                      (andmap (lambda (_%t59031%_)
                                                                (member _%t59031%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%b59029%_
                                gerbil/core/contract~TypeInfo#same-type?))
                      _%a59028%_)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f)
                                            '#f))))))))))))))
    (define gerbil/core/contract~TypeInfo#union-of
      (lambda (_%types58990%_)
        (##call-with-current-continuation
         (lambda (_%return58992%_)
           (letrec ((_%add58994%_
                     (lambda (_%type58998%_ _%members58999%_)
                       (if (let ()
                             (declare (not safe))
                             (class-instance?
                              gerbil/core/contract~TypeInfo#union-type-info::t
                              _%type58998%_))
                           (foldl _%add58994%_
                                  _%members58999%_
                                  (let ((__obj160666 _%type58998%_))
                                    (if (##structure-direct-instance-of?
                                         __obj160666
                                         'gerbil/core/contract~TypeInfo#union-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj160666
                                         '1
                                         '#f
                                         '#f)
                                        (unchecked-slot-ref
                                         __obj160666
                                         'members))))
                           (if (and (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#class-type-info::t
                                       _%type58998%_))
                                    (eq? (let ((__obj160665 _%type58998%_))
                                           (if (##structure-direct-instance-of?
                                                __obj160665
                                                'gerbil/core#class-type-info::t)
                                               (##unchecked-structure-ref
                                                __obj160665
                                                '2
                                                '#f
                                                '#f)
                                               (unchecked-slot-ref
                                                __obj160665
                                                'id)))
                                         't))
                               (_%return58992%_ _%type58998%_)
                               (if (member _%type58998%_
                                           _%members58999%_
                                           gerbil/core/contract~TypeInfo#same-type?)
                                   _%members58999%_
                                   (cons _%type58998%_ _%members58999%_)))))))
             (let ((_%members58996%_ (foldl _%add58994%_ '() _%types58990%_)))
               (if (and (pair? _%members58996%_)
                        (null? (##cdr _%members58996%_)))
                   (##car _%members58996%_)
                   (let ((__obj160667
                          (##structure
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           '#f)))
                     (##unchecked-structure-set!
                      __obj160667
                      (reverse! _%members58996%_)
                      '1
                      '#f
                      '#f)
                     __obj160667))))))))
    (define gerbil/core/contract~TypeInfo#nullable-base-type
      (lambda (_%type58979%_)
        (if (let ()
              (declare (not safe))
              (class-instance?
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%type58979%_))
            (let* ((_%members58981%_
                    (let ((__obj160668 _%type58979%_))
                      (if (##structure-direct-instance-of?
                           __obj160668
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj160668 '1 '#f '#f)
                          (unchecked-slot-ref __obj160668 'members))))
                   (_%$%false-type5898258986%_
                    (find (lambda (_%member58984%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/mop~MOP-2#class-type-info::t
                                   _%member58984%_))
                                (eq? (let ((__obj160669 _%member58984%_))
                                       (if (##structure-direct-instance-of?
                                            __obj160669
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj160669
                                            '2
                                            '#f
                                            '#f)
                                           (unchecked-slot-ref
                                            __obj160669
                                            'id)))
                                     'false)
                                '#f))
                          _%members58981%_)))
              (if _%$%false-type5898258986%_
                  (let ((_%false-type58988%_ _%$%false-type5898258986%_))
                    (gerbil/core/contract~TypeInfo#union-of
                     (remq _%false-type58988%_ _%members58981%_)))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type
      (lambda (_%self58971%_)
        (let ((_%$e58973%_
               (gerbil/core/contract~TypeInfo#nullable-base-type
                _%self58971%_)))
          (if _%$e58973%_
              (cons 'nullable (cons _%$e58973%_ '()))
              (cons 'union
                    (let ((__obj160670 _%self58971%_))
                      (if (##structure-direct-instance-of?
                           __obj160670
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj160670 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           __obj160670
                           'members))))))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type::specialize
      (lambda (__klass147890 __method-table147891)
        (if (subclass?
             __klass147890
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members147892
                   (let ((__slot147893
                          (class-slot-offset __klass147890 'members)))
                     (if __slot147893
                         __slot147893
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58971%_)
                (let ((_%$e58973%_
                       (gerbil/core/contract~TypeInfo#nullable-base-type
                        _%self58971%_)))
                  (if _%$e58973%_
                      (cons 'nullable (cons _%$e58973%_ '()))
                      (cons 'union
                            (##unchecked-structure-ref
                             _%self58971%_
                             __members147892
                             '#f
                             '#f))))))
            gerbil/core/contract~TypeInfo#union-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::type
     gerbil/core/contract~TypeInfo#union-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#union-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info:::repr
      (lambda (_%self58845%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160918_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160919_
                                                  '()))
                                      (map (lambda (_%type58847%_)
                                             (call-method
                                              _%type58847%_
                                              ':repr))
                                           (let ((__obj160671 _%self58845%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj160671
                                                  'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj160671
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#union-type-info::t
                                                  __obj160671
                                                  'members))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::repr::specialize
      (lambda (__klass147894 __method-table147895)
        (if (subclass?
             __klass147894
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members147896
                   (let ((__slot147897
                          (class-slot-offset __klass147894 'members)))
                     (if __slot147897
                         __slot147897
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58845%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g160918_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g160919_
                                                          '()))
                                              (map (lambda (_%type58847%_)
                                                     (call-method
                                                      _%type58847%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self58845%_
                                                    __members147896
                                                    '#f
                                                    '#f))))
                                  '())))))
            gerbil/core/contract~TypeInfo#union-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::repr
     gerbil/core/contract~TypeInfo#union-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#union-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
      (lambda (_%self58721%_) (call-method _%self58721%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize
      (lambda (__klass147898 __method-table147899)
        (let ((__:repr147900
               (make-promise
                (lambda ()
                  (let ((__method147901
                         (symbolic-table-ref __method-table147899 ':repr '#f)))
                    (if __method147901
                        __method147901
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self58721%_) ((force __:repr147900) _%self58721%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
      (lambda (_%self58597%_)
        (let ((__obj160672 _%self58597%_))
          (if (##structure-direct-instance-of?
               __obj160672
               'gerbil/core#runtime-type-info::t)
              (##unchecked-structure-ref __obj160672 '4 '#f '#f)
              (class-slot-ref
               gerbil/core/mop~MOP-2#runtime-type-info::t
               __obj160672
               'type-identifier)))))
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type::specialize
      (lambda (__klass147902 __method-table147903)
        (if (subclass?
             __klass147902
             gerbil/core/mop~MOP-2#runtime-type-info::t)
            (let ((__type-identifier147904
                   (let ((__slot147905
                          (class-slot-offset __klass147902 'type-identifier)))
                     (if __slot147905
                         __slot147905
                         (error '"Unknown slot" 'type-identifier)))))
              (lambda (_%self58597%_)
                (##unchecked-structure-ref
                 _%self58597%_
                 __type-identifier147904
                 '#f
                 '#f)))
            gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type::specialize)
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::runtime-type
      (lambda (_%self58473%_) (gx#datum->syntax '#f ':procedure)))
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#procedure-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#local-signature-syntax?
      (lambda (_%e58340%_)
        (letrec* ((_%anchor58342%_
                   (gx#core-quote-syntax
                    'signature
                    '#f
                    (gx#current-expander-context)
                    '())))
          (let _%recur58344%_ ((_%e58346%_ _%e58340%_))
            (if (gx#identifier? _%e58346%_)
                (gx#bound-identifier=?
                 (gx#core-quote-syntax _%e58346%_)
                 (gx#datum->syntax _%anchor58342%_ (gx#stx-e _%e58346%_)))
                (if (gx#stx-pair? _%e58346%_)
                    (gx#stx-andmap _%recur58344%_ _%e58346%_)
                    '#t))))))
    (define gerbil/core/contract~TypeInfo#local-signature-syntax
      (lambda (_%datum58338%_)
        (gx#datum->syntax
         (gx#core-quote-syntax
          'signature
          '#f
          (gx#current-expander-context)
          '())
         _%datum58338%_)))
    (define gerbil/core/contract~TypeInfo#capture-signature-syntax
      (lambda (_%e58333%_)
        (if (gx#identifier? _%e58333%_)
            (gx#core-quote-syntax _%e58333%_)
            (if (gx#stx-pair? _%e58333%_)
                (gx#stx-map
                 gerbil/core/contract~TypeInfo#capture-signature-syntax
                 _%e58333%_)
                _%e58333%_))))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'source-fn-type-info
       (list gerbil/core/contract~TypeInfo#fn-type-info::t)
       '(publish)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#source-fn-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-source-fn-type-info
      (lambda _%$args58330%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#source-fn-type-info::t
               _%$args58330%_)))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-publish
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-publish-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-publish
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-publish-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#publish-binding-type
      (lambda (_%type58305%_ _%lift58306%_)
        (if _%lift58306%_
            (if (##structure-instance-of?
                 _%type58305%_
                 'gerbil/core/contract~TypeInfo#type-application-info::t)
                (##structure
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 (##unchecked-structure-ref _%type58305%_ '1 '#f '#f)
                 (##unchecked-structure-ref _%type58305%_ '2 '#f '#f)
                 (##unchecked-structure-ref _%type58305%_ '3 '#f '#f)
                 (map (lambda (_%$%g5830958311%_)
                        (gerbil/core/contract~TypeInfo#publish-binding-type
                         _%$%g5830958311%_
                         _%lift58306%_))
                      (##unchecked-structure-ref _%type58305%_ '4 '#f '#f)))
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#quantified-type-info::t
                       _%type58305%_))
                    (let ((_%bindings58315%_
                           (let ((__obj160677 _%type58305%_))
                             (if (##structure-direct-instance-of?
                                  __obj160677
                                  'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj160677
                                  '1
                                  '#f
                                  '#f)
                                 (unchecked-slot-ref __obj160677 'bindings)))))
                      (call-with-parameters
                       (lambda ()
                         (let ((__obj160679
                                (##structure
                                 gerbil/core/contract~TypeInfo#quantified-type-info::t
                                 '#f
                                 '#f)))
                           (##unchecked-structure-set!
                            __obj160679
                            _%bindings58315%_
                            '1
                            '#f
                            '#f)
                           (##unchecked-structure-set!
                            __obj160679
                            (gerbil/core/contract~TypeInfo#publish-binding-type
                             (let ((__obj160678 _%type58305%_))
                               (if (##structure-direct-instance-of?
                                    __obj160678
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj160678
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref
                                    __obj160678
                                    'signature)))
                             _%lift58306%_)
                            '2
                            '#f
                            '#f)
                           __obj160679))
                       gerbil/core/contract~TypeInfo#current-type-bindings
                       (append _%bindings58315%_
                               (let ()
                                 (declare (not safe))
                                 (gerbil/core/contract~TypeInfo#current-type-bindings)))))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#values-type-info::t
                           _%type58305%_))
                        (gerbil/core/contract~TypeInfo#values-of
                         (map (lambda (_%$%g5831858320%_)
                                (gerbil/core/contract~TypeInfo#publish-binding-type
                                 _%$%g5831858320%_
                                 _%lift58306%_))
                              (let ((__obj160676 _%type58305%_))
                                (if (##structure-direct-instance-of?
                                     __obj160676
                                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj160676
                                     '1
                                     '#f
                                     '#f)
                                    (unchecked-slot-ref
                                     __obj160676
                                     'components)))))
                        (if (let ()
                              (declare (not safe))
                              (class-instance?
                               gerbil/core/contract~TypeInfo#source-fn-type-info::t
                               _%type58305%_))
                            ((let ((__obj160675 _%type58305%_))
                               (if (##structure-direct-instance-of?
                                    __obj160675
                                    'gerbil/core/contract~TypeInfo#source-fn-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj160675
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref __obj160675 'publish)))
                             _%lift58306%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                   _%type58305%_))
                                (gerbil/core/contract~TypeInfo#union-of
                                 (map (lambda (_%$%g5832458326%_)
                                        (gerbil/core/contract~TypeInfo#publish-binding-type
                                         _%$%g5832458326%_
                                         _%lift58306%_))
                                      (let ((__obj160674 _%type58305%_))
                                        (if (##structure-direct-instance-of?
                                             __obj160674
                                             'gerbil/core/contract~TypeInfo#union-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj160674
                                             '1
                                             '#f
                                             '#f)
                                            (unchecked-slot-ref
                                             __obj160674
                                             'members)))))
                                _%type58305%_)))))
            _%type58305%_)))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__%
      (lambda (_%formals58252%_
               _%result58253%_
               _%predicate-sigil58254%_
               _%lift58255%_
               _%capture?58256%_)
        (letrec ((_%capture58258%_
                  (lambda (_%e58287%_)
                    (if _%capture?58256%_
                        (gerbil/core/contract~TypeInfo#capture-signature-syntax
                         _%e58287%_)
                        _%e58287%_))))
          (let _%loop58260%_ ((_%rest58262%_ _%formals58252%_)
                              (_%prefix58263%_ '())
                              (_%out58264%_ '()))
            (if (null? _%rest58262%_)
                (##structure
                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                 (reverse! _%out58264%_)
                 _%result58253%_)
                (let* ((_%formal58266%_ (car _%rest58262%_))
                       (_%name58268%_
                        (##structure-ref
                         _%formal58266%_
                         '1
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%contract58270%_
                        (##structure-ref
                         _%formal58266%_
                         '4
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%helper58272%_
                        (if _%lift58255%_
                            (if (gx#stx-pair? _%contract58270%_)
                                (if (gx#free-identifier=?
                                     (gx#stx-car _%contract58270%_)
                                     _%predicate-sigil58254%_)
                                    (_%lift58255%_
                                     _%name58268%_
                                     (reverse _%prefix58263%_)
                                     (gx#stx-list-ref _%contract58270%_ '1))
                                    '#f)
                                '#f)
                            '#f))
                       (_%decl58277%_
                        (if _%helper58272%_
                            (##structure
                             gerbil/core/contract~TypeInfo#predicate-formal-info::t
                             (let ()
                               (declare (not safe))
                               (_%capture58258%_ _%name58268%_))
                             (##structure-ref
                              _%formal58266%_
                              '2
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (##structure-ref
                              _%formal58266%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (let ()
                               (declare (not safe))
                               (_%capture58258%_ _%contract58270%_))
                             _%helper58272%_)
                            (if _%capture?58256%_
                                (##structure
                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                 (if _%name58268%_
                                     (let ()
                                       (declare (not safe))
                                       (_%capture58258%_ _%name58268%_))
                                     '#f)
                                 (##structure-ref
                                  _%formal58266%_
                                  '2
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (##structure-ref
                                  _%formal58266%_
                                  '3
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (let ()
                                   (declare (not safe))
                                   (_%capture58258%_ _%contract58270%_)))
                                _%formal58266%_)))
                       (_%prior58285%_
                        (if _%lift58255%_
                            (let ((_%id58283%_
                                   (let ((_%$e58280%_ _%name58268%_))
                                     (if _%$e58280%_
                                         _%$e58280%_
                                         (gx#genident 'arg)))))
                              (cons (if (gx#stx-null? _%contract58270%_)
                                        _%id58283%_
                                        (cons _%id58283%_ _%contract58270%_))
                                    _%prefix58263%_))
                            '#f)))
                  (let ((__tmp160921 (cdr _%rest58262%_))
                        (__tmp160920 (cons _%decl58277%_ _%out58264%_)))
                    (declare (not safe))
                    (_%loop58260%_
                     __tmp160921
                     _%prior58285%_
                     __tmp160920))))))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__0
      (lambda (_%formals58292%_
               _%result58293%_
               _%predicate-sigil58294%_
               _%lift58295%_)
        (let ((_%capture?58297%_ '#f))
          (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
           _%formals58292%_
           _%result58293%_
           _%predicate-sigil58294%_
           _%lift58295%_
           _%capture?58297%_))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm
      (lambda (_g160922_
               _g160923_
               _g160924_
               _g160925_
               #!optional
               (_g160926_ '#!missing-argument))
        (cond ((##eq? _g160926_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__0
                _g160922_
                _g160923_
                _g160924_
                _g160925_))
              (else
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
                _g160922_
                _g160923_
                _g160924_
                _g160925_
                _g160926_)))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__%
      (lambda (_%stx58223%_ _%compact?58224%_)
        (let _%recur58226%_ ((_%e58228%_ _%stx58223%_))
          (if (gx#identifier? _%e58228%_)
              (let* ((_%id58231%_ (gx#core-quote-syntax _%e58228%_))
                     (_%ref58233%_
                      (cons '%#quote-syntax (cons _%id58231%_ '()))))
                (if (and (interned-symbol? (gx#stx-e _%id58231%_))
                         (pair? (gx#core-identifier-key _%id58231%_))
                         (not (gx#syntax-binding?
                               (gx#resolve-identifier _%id58231%_))))
                    (cons '%#call
                          (cons (cons '%#ref
                                      (cons gerbil/core/contract~TypeInfo#_g160927_
                                            '()))
                                (cons _%ref58233%_
                                      (cons (cons '%#quote
                                                  (cons (gx#stx-e _%id58231%_)
                                                        '()))
                                            '()))))
                    _%ref58233%_))
              (if (gx#stx-pair? _%e58228%_)
                  (if (and _%compact?58224%_
                           (gerbil/core/contract~TypeInfo#local-signature-syntax?
                            _%e58228%_))
                      (cons '%#call
                            (cons (cons '%#ref
                                        (cons gerbil/core/contract~TypeInfo#_g160928_
                                              '()))
                                  (cons (cons '%#quote
                                              (cons (gx#syntax->datum
                                                     _%e58228%_)
                                                    '()))
                                        '())))
                      (if (gx#stx-list? _%e58228%_)
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160929_
                                                  '()))
                                      (gx#stx-map _%recur58226%_ _%e58228%_)))
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160930_
                                                  '()))
                                      (cons (let ((__tmp160931
                                                   (gx#stx-car _%e58228%_)))
                                              (declare (not safe))
                                              (_%recur58226%_ __tmp160931))
                                            (cons (let ((__tmp160932
                                                         (gx#stx-cdr
                                                          _%e58228%_)))
                                                    (declare (not safe))
                                                    (_%recur58226%_
                                                     __tmp160932))
                                                  '()))))))
                  (cons '%#quote (cons (gx#syntax->datum _%e58228%_) '())))))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__0
      (lambda (_%stx58244%_)
        (let ((_%compact?58246%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
           _%stx58244%_
           _%compact?58246%_))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr
      (lambda (_g160933_ #!optional (_g160934_ '#!missing-argument))
        (cond ((##eq? _g160934_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__0
                _g160933_))
              (else
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                _g160933_
                _g160934_)))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__%
      (lambda (_%sig58194%_ _%helpers?58195%_)
        (letrec ((_%formal-e58197%_
                  (lambda (_%formal58202%_)
                    (let* ((_%fields58204%_
                            (cons (##structure-ref
                                   _%formal58202%_
                                   '1
                                   gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                   '#f)
                                  (cons (##structure-ref
                                         _%formal58202%_
                                         '2
                                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                         '#f)
                                        (cons (##structure-ref
                                               _%formal58202%_
                                               '3
                                               gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                               '#f)
                                              (cons (##structure-ref
                                                     _%formal58202%_
                                                     '4
                                                     gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                     '#f)
                                                    '())))))
                           (_%$e58206%_
                            (if _%helpers?58195%_
                                (gerbil/core/contract~TypeInfo#procedure-formal-helper
                                 _%formal58202%_)
                                '#f)))
                      (if _%$e58206%_
                          (append _%fields58204%_ (cons _%$e58206%_ '()))
                          _%fields58204%_))))
                 (_%arm-e58198%_
                  (lambda (_%arm58200%_)
                    (cons (map _%formal-e58197%_
                               (##structure-ref
                                _%arm58200%_
                                '1
                                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                '#f))
                          (cons (##structure-ref
                                 _%arm58200%_
                                 '2
                                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                 '#f)
                                '())))))
          (map _%arm-e58198%_
               (let ((__obj160680 _%sig58194%_))
                 (if (##structure-direct-instance-of?
                      __obj160680
                      'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                     (##unchecked-structure-ref __obj160680 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#lambda-type-info::t
                      __obj160680
                      'arms)))))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__0
      (lambda (_%sig58215%_)
        (let ((_%helpers?58217%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
           _%sig58215%_
           _%helpers?58217%_))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax
      (lambda (_g160935_ #!optional (_g160936_ '#!missing-argument))
        (cond ((##eq? _g160936_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                _g160935_))
              (else
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                _g160935_
                _g160936_)))))
    (define gerbil/core/contract~TypeInfo#restore-procedure-arms
      (lambda (_%arms57956%_)
        (letrec ((_%restore-formal57958%_
                  (lambda (_%formal58016%_)
                    (let* ((_%__stx148115148116%_ _%formal58016%_)
                           (_%$%g5801958061%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx148115148116%_))))
                      (let ((_%__kont148117148118%_
                             (lambda (_%$%g5802158165%_
                                      _%$%g5802258166%_
                                      _%$%g5802358167%_
                                      _%$%g5802458168%_
                                      _%$%g5802558169%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#predicate-formal-info::t
                                _%$%g5802558169%_
                                (gx#stx-e _%$%g5802458168%_)
                                (gx#stx-e _%$%g5802358167%_)
                                _%$%g5802258166%_
                                _%$%g5802158165%_)))
                            (_%__kont148119148120%_
                             (lambda (_%$%g5804158098%_
                                      _%$%g5804258099%_
                                      _%$%g5804358100%_
                                      _%$%g5804458101%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                (if (gx#identifier? _%$%g5804458101%_)
                                    _%$%g5804458101%_
                                    '#f)
                                (gx#stx-e _%$%g5804358100%_)
                                (gx#stx-e _%$%g5804258099%_)
                                _%$%g5804158098%_))))
                        (let ((_%__match148176148177%_
                               (lambda (_%$%e5804558066%_
                                        _%$%hd5804658069%_
                                        _%$%tl5804758071%_
                                        _%$%e5804858074%_
                                        _%$%hd5804958077%_
                                        _%$%tl5805058079%_
                                        _%$%e5805158082%_
                                        _%$%hd5805258085%_
                                        _%$%tl5805358087%_
                                        _%$%e5805458090%_
                                        _%$%hd5805558093%_
                                        _%$%tl5805658095%_)
                                 (if (gx#stx-null? _%$%tl5805658095%_)
                                     (_%__kont148119148120%_
                                      _%$%hd5805558093%_
                                      _%$%hd5805258085%_
                                      _%$%hd5804958077%_
                                      _%$%hd5804658069%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g5801958061%_))))))
                          (if (gx#stx-pair? _%__stx148115148116%_)
                              (let ((_%$%e5802658125%_
                                     (gx#syntax-e _%__stx148115148116%_)))
                                (let ((_%$%tl5802858130%_
                                       (##cdr _%$%e5802658125%_))
                                      (_%$%hd5802758128%_
                                       (##car _%$%e5802658125%_)))
                                  (if (gx#stx-pair? _%$%tl5802858130%_)
                                      (let ((_%$%e5802958133%_
                                             (gx#syntax-e _%$%tl5802858130%_)))
                                        (let ((_%$%tl5803158138%_
                                               (##cdr _%$%e5802958133%_))
                                              (_%$%hd5803058136%_
                                               (##car _%$%e5802958133%_)))
                                          (if (gx#stx-pair? _%$%tl5803158138%_)
                                              (let ((_%$%e5803258141%_
                                                     (gx#syntax-e
                                                      _%$%tl5803158138%_)))
                                                (let ((_%$%tl5803458146%_
                                                       (##cdr _%$%e5803258141%_))
                                                      (_%$%hd5803358144%_
                                                       (##car _%$%e5803258141%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl5803458146%_)
                                                      (let ((_%$%e5803558149%_
                                                             (gx#syntax-e
                                                              _%$%tl5803458146%_)))
                                                        (let ((_%$%tl5803758154%_
                                                               (##cdr _%$%e5803558149%_))
                                                              (_%$%hd5803658152%_
                                                               (##car _%$%e5803558149%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl5803758154%_)
                                                              (let ((_%$%e5803858157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl5803758154%_)))
                        (let ((_%$%tl5804058162%_ (##cdr _%$%e5803858157%_))
                              (_%$%hd5803958160%_ (##car _%$%e5803858157%_)))
                          (if (gx#stx-null? _%$%tl5804058162%_)
                              (_%__kont148117148118%_
                               _%$%hd5803958160%_
                               _%$%hd5803658152%_
                               _%$%hd5803358144%_
                               _%$%hd5803058136%_
                               _%$%hd5802758128%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g5801958061%_)))))
                      (_%__match148176148177%_
                       _%$%e5802658125%_
                       _%$%hd5802758128%_
                       _%$%tl5802858130%_
                       _%$%e5802958133%_
                       _%$%hd5803058136%_
                       _%$%tl5803158138%_
                       _%$%e5803258141%_
                       _%$%hd5803358144%_
                       _%$%tl5803458146%_
                       _%$%e5803558149%_
                       _%$%hd5803658152%_
                       _%$%tl5803758154%_))))
              (let () (declare (not safe)) (_%$%g5801958061%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g5801958061%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5801958061%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5801958061%_)))))))))
          (gx#stx-map
           (lambda (_%arm57960%_)
             (let* ((_%$%g5796257976%_
                     (lambda (_%$%g5796357973%_)
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g5796357973%_)))
                    (_%$%g5796158013%_
                     (lambda (_%$%g5796357979%_)
                       (if (gx#stx-pair? _%$%g5796357979%_)
                           (let ((_%$%e5796657981%_
                                  (gx#syntax-e _%$%g5796357979%_)))
                             (let ((_%$%hd5796757984%_
                                    (##car _%$%e5796657981%_))
                                   (_%$%tl5796857986%_
                                    (##cdr _%$%e5796657981%_)))
                               (if (gx#stx-pair? _%$%tl5796857986%_)
                                   (let ((_%$%e5796957989%_
                                          (gx#syntax-e _%$%tl5796857986%_)))
                                     (let ((_%$%hd5797057992%_
                                            (##car _%$%e5796957989%_))
                                           (_%$%tl5797157994%_
                                            (##cdr _%$%e5796957989%_)))
                                       (if (gx#stx-null? _%$%tl5797157994%_)
                                           (##structure
                                            gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                            (gx#stx-map
                                             _%restore-formal57958%_
                                             _%$%hd5796757984%_)
                                            (if (gx#stx-e _%$%hd5797057992%_)
                                                _%$%hd5797057992%_
                                                '#f))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5796257976%_
                                              _%$%g5796357979%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5796257976%_ _%$%g5796357979%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g5796257976%_ _%$%g5796357979%_))))))
               (declare (not safe))
               (_%$%g5796158013%_ _%arm57960%_)))
           _%arms57956%_))))
    (define gerbil/core/contract~TypeInfo#interface-extension::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-extension::t
       'interface-extension
       (list)
       '(interface method procedure receiver)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-extension?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-extension::t))
    (define gerbil/core/contract~TypeInfo#make-interface-extension
      (lambda _%$args57953%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-extension::t
               _%$args57953%_)))
    (define gerbil/core/contract~TypeInfo#interface-extension-interface
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#interface-extension-method
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-extension-procedure
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#interface-extension-receiver
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#interface-extension-interface-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#interface-extension-method-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-extension-procedure-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#interface-extension-receiver-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&interface-extension-interface
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#&interface-extension-method
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-extension-procedure
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#&interface-extension-receiver
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&interface-extension-interface-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#&interface-extension-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-extension-procedure-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#&interface-extension-receiver-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#register-interface-extension!__%
      (lambda (_%interface57908%_
               _%method57909%_
               _%procedure57910%_
               _%receiver57911%_)
        (letrec ((_%same-provider?57913%_
                  (lambda (_%a57933%_ _%b57934%_)
                    (let ((_%$e57936%_ (eq? _%a57933%_ _%b57934%_)))
                      (if _%$e57936%_
                          _%$e57936%_
                          (if (gx#module-context? _%a57933%_)
                              (if (gx#module-context? _%b57934%_)
                                  (if (gx#expander-context-id _%a57933%_)
                                      (eq? (gx#expander-context-id _%a57933%_)
                                           (gx#expander-context-id _%b57934%_))
                                      '#f)
                                  '#f)
                              '#f))))))
          (let* ((_%info57915%_
                  (let ()
                    (##fast-call
                     gerbil/core/mop~MOP-2#declaration-type-value__0
                     _%interface57908%_)))
                 (_%table57922%_
                  (let ((_%$e57917%_
                         (let ((__obj160682 _%info57915%_))
                           (if (##structure-direct-instance-of?
                                __obj160682
                                'gerbil/core/contract~TypeInfo#interface-info::t)
                               (##unchecked-structure-ref
                                __obj160682
                                '19
                                '#f
                                '#f)
                               (class-slot-ref
                                gerbil/core/contract~TypeInfo#interface-info::t
                                __obj160682
                                'extension-methods)))))
                    (if _%$e57917%_
                        _%$e57917%_
                        (let ((_%table57920%_ (make-hash-table-eq)))
                          (let ((__obj160683 _%info57915%_))
                            (if (##structure-direct-instance-of?
                                 __obj160683
                                 'gerbil/core/contract~TypeInfo#interface-info::t)
                                (##unchecked-structure-set!
                                 __obj160683
                                 _%table57920%_
                                 '19
                                 '#f
                                 '#f)
                                (class-slot-set!
                                 gerbil/core/contract~TypeInfo#interface-info::t
                                 __obj160683
                                 'extension-methods
                                 _%table57920%_)))
                          _%table57920%_))))
                 (_%provider57924%_ (gx#core-context-top))
                 (_%entries57926%_
                  (hash-ref _%table57922%_ _%method57909%_ '()))
                 (_%extension57928%_
                  (##structure
                   gerbil/core/contract~TypeInfo#interface-extension::t
                   _%interface57908%_
                   _%method57909%_
                   _%procedure57910%_
                   _%receiver57911%_)))
            (hash-put!
             _%table57922%_
             _%method57909%_
             (cons (cons _%provider57924%_ _%extension57928%_)
                   (filter (lambda (_%entry57931%_)
                             (not (let ((__tmp160937 (car _%entry57931%_)))
                                    (declare (not safe))
                                    (_%same-provider?57913%_
                                     _%provider57924%_
                                     __tmp160937))))
                           _%entries57926%_)))
            _%extension57928%_))))
    (define gerbil/core/contract~TypeInfo#register-interface-extension!__0
      (lambda (_%interface57942%_ _%method57943%_ _%procedure57944%_)
        (let ((_%receiver57946%_ '0))
          (gerbil/core/contract~TypeInfo#register-interface-extension!__%
           _%interface57942%_
           _%method57943%_
           _%procedure57944%_
           _%receiver57946%_))))
    (define gerbil/core/contract~TypeInfo#register-interface-extension!
      (lambda (_g160938_
               _g160939_
               _g160940_
               #!optional
               (_g160941_ '#!missing-argument))
        (cond ((##eq? _g160941_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#register-interface-extension!__0
                _g160938_
                _g160939_
                _g160940_))
              (else
               (gerbil/core/contract~TypeInfo#register-interface-extension!__%
                _g160938_
                _g160939_
                _g160940_
                _g160941_)))))
    (define gerbil/core/contract~TypeInfo#interface-extension:::repr
      (lambda (_%self57905%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160942_ '()))
                    (cons (cons '%#quote-syntax
                                (cons (##structure-ref
                                       _%self57905%_
                                       '1
                                       gerbil/core/contract~TypeInfo#interface-extension::t
                                       '#f)
                                      '()))
                          (cons (cons '%#quote
                                      (cons (##structure-ref
                                             _%self57905%_
                                             '2
                                             gerbil/core/contract~TypeInfo#interface-extension::t
                                             '#f)
                                            '()))
                                (cons (cons '%#quote-syntax
                                            (cons (##structure-ref
                                                   _%self57905%_
                                                   '3
                                                   gerbil/core/contract~TypeInfo#interface-extension::t
                                                   '#f)
                                                  '()))
                                      (cons (cons '%#quote
                                                  (cons (##structure-ref
                                                         _%self57905%_
                                                         '4
                                                         gerbil/core/contract~TypeInfo#interface-extension::t
                                                         '#f)
                                                        '()))
                                            '()))))))))
    (define gerbil/core/contract~TypeInfo#interface-extension:::repr::specialize
      (lambda (__klass147906 __method-table147907)
        (if (subclass?
             __klass147906
             gerbil/core/contract~TypeInfo#interface-extension::t)
            (let ((__procedure147908
                   (let ((__slot147912
                          (class-slot-offset __klass147906 'procedure)))
                     (if __slot147912
                         __slot147912
                         (error '"Unknown slot" 'procedure))))
                  (__receiver147909
                   (let ((__slot147913
                          (class-slot-offset __klass147906 'receiver)))
                     (if __slot147913
                         __slot147913
                         (error '"Unknown slot" 'receiver))))
                  (__method147910
                   (let ((__slot147914
                          (class-slot-offset __klass147906 'method)))
                     (if __slot147914
                         __slot147914
                         (error '"Unknown slot" 'method))))
                  (__interface147911
                   (let ((__slot147915
                          (class-slot-offset __klass147906 'interface)))
                     (if __slot147915
                         __slot147915
                         (error '"Unknown slot" 'interface)))))
              (lambda (_%self57905%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g160942_
                                        '()))
                            (cons (cons '%#quote-syntax
                                        (cons (##unchecked-structure-ref
                                               _%self57905%_
                                               __interface147911
                                               '#f
                                               '#f)
                                              '()))
                                  (cons (cons '%#quote
                                              (cons (##unchecked-structure-ref
                                                     _%self57905%_
                                                     __method147910
                                                     '#f
                                                     '#f)
                                                    '()))
                                        (cons (cons '%#quote-syntax
                                                    (cons (##unchecked-structure-ref
                                                           _%self57905%_
                                                           __procedure147908
                                                           '#f
                                                           '#f)
                                                          '()))
                                              (cons (cons '%#quote
                                                          (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%self57905%_
                         __receiver147909
                         '#f
                         '#f)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
            gerbil/core/contract~TypeInfo#interface-extension:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-extension:::repr
     gerbil/core/contract~TypeInfo#interface-extension:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-extension::t
     ':repr
     gerbil/core/contract~TypeInfo#interface-extension:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#restore-signature__%
      (lambda (_%arms57717%_
               _%local?57718%_
               _%kind57719%_
               _%meta57720%_
               _%method57721%_
               _%checked?57722%_
               _%extension?57723%_)
        (let* ((_%arms57725%_
                (gerbil/core/contract~TypeInfo#restore-procedure-arms
                 (if _%local?57718%_
                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                      _%arms57717%_)
                     _%arms57717%_)))
               (_%$e57727%_ _%kind57719%_))
          (if (eq? 'Fn _%$e57727%_)
              (let ((__obj160686
                     (##structure
                      gerbil/core/contract~TypeInfo#fn-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj160686
                 _%arms57725%_
                 '1
                 '#f
                 '#f)
                __obj160686)
              (if (eq? 'interface-method _%$e57727%_)
                  (let ((__obj160685
                         (##structure
                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##unchecked-structure-set!
                     __obj160685
                     _%arms57725%_
                     '1
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160685
                     _%meta57720%_
                     '2
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160685
                     _%method57721%_
                     '3
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160685
                     _%checked?57722%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160685
                     _%extension?57723%_
                     '5
                     '#f
                     '#f)
                    __obj160685)
                  (let ((__obj160684
                         (##structure
                          gerbil/core/contract~TypeInfo#lambda-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj160684
                     _%arms57725%_
                     '1
                     '#f
                     '#f)
                    __obj160684))))))
    (define gerbil/core/contract~TypeInfo#restore-signature__0
      (lambda (_%arms57733%_ _%local?57734%_ _%kind57735%_)
        (let* ((_%meta57737%_ '#f)
               (_%method57739%_ '#f)
               (_%checked?57741%_ '#f)
               (_%extension?57743%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57733%_
           _%local?57734%_
           _%kind57735%_
           _%meta57737%_
           _%method57739%_
           _%checked?57741%_
           _%extension?57743%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__1
      (lambda (_%arms57745%_ _%local?57746%_ _%kind57747%_ _%meta57748%_)
        (let* ((_%method57750%_ '#f)
               (_%checked?57752%_ '#f)
               (_%extension?57754%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57745%_
           _%local?57746%_
           _%kind57747%_
           _%meta57748%_
           _%method57750%_
           _%checked?57752%_
           _%extension?57754%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__2
      (lambda (_%arms57756%_
               _%local?57757%_
               _%kind57758%_
               _%meta57759%_
               _%method57760%_)
        (let* ((_%checked?57762%_ '#f) (_%extension?57764%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57756%_
           _%local?57757%_
           _%kind57758%_
           _%meta57759%_
           _%method57760%_
           _%checked?57762%_
           _%extension?57764%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__3
      (lambda (_%arms57766%_
               _%local?57767%_
               _%kind57768%_
               _%meta57769%_
               _%method57770%_
               _%checked?57771%_)
        (let ((_%extension?57773%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57766%_
           _%local?57767%_
           _%kind57768%_
           _%meta57769%_
           _%method57770%_
           _%checked?57771%_
           _%extension?57773%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature
      (lambda (_g160943_
               _g160944_
               _g160945_
               #!optional
               (_g160946_ '#!missing-argument)
               (_g160947_ '#!missing-argument)
               (_g160948_ '#!missing-argument)
               (_g160949_ '#!missing-argument))
        (cond ((##eq? _g160946_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__0
                _g160943_
                _g160944_
                _g160945_))
              ((##eq? _g160947_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__1
                _g160943_
                _g160944_
                _g160945_
                _g160946_))
              ((##eq? _g160948_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__2
                _g160943_
                _g160944_
                _g160945_
                _g160946_
                _g160947_))
              ((##eq? _g160949_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__3
                _g160943_
                _g160944_
                _g160945_
                _g160946_
                _g160947_
                _g160948_))
              (else
               (gerbil/core/contract~TypeInfo#restore-signature__%
                _g160943_
                _g160944_
                _g160945_
                _g160946_
                _g160947_
                _g160948_
                _g160949_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
      (lambda (_%sig57693%_ _%compact?57694%_)
        (let* ((_%arms57696%_
                (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                 _%sig57693%_))
               (_%local?57698%_
                (if _%compact?57694%_
                    (gerbil/core/contract~TypeInfo#local-signature-syntax?
                     _%arms57696%_)
                    '#f))
               (_%kind57703%_
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#interface-method-type-info::t
                       _%sig57693%_))
                    'interface-method
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#fn-type-info::t
                           _%sig57693%_))
                        'Fn
                        'lambda))))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g160950_ '()))
                      (cons (if _%local?57698%_
                                (cons '%#quote
                                      (cons (gx#syntax->datum _%arms57696%_)
                                            '()))
                                (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                 _%arms57696%_
                                 _%compact?57694%_))
                            (cons (cons '%#quote (cons _%local?57698%_ '()))
                                  (cons (cons '%#quote
                                              (cons _%kind57703%_ '()))
                                        (if (eq? _%kind57703%_
                                                 'interface-method)
                                            (cons (call-method
                                                   (let ((__obj160687
                                                          _%sig57693%_))
                                                     (if (##structure-direct-instance-of?
                                                          __obj160687
                                                          'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                                         (##unchecked-structure-ref
                                                          __obj160687
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (class-slot-ref
                                                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                                          __obj160687
                                                          'meta)))
                                                   ':repr)
                                                  (cons (cons '%#quote
                                                              (cons (let ((__obj160688
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%sig57693%_))
                              (if (##structure-direct-instance-of?
                                   __obj160688
                                   'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj160688
                                   '3
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                   __obj160688
                                   'method)))
                            '()))
                (cons (cons '%#quote
                            (cons (let ((__obj160689 _%sig57693%_))
                                    (if (##structure-direct-instance-of?
                                         __obj160689
                                         'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj160689
                                         '4
                                         '#f
                                         '#f)
                                        (class-slot-ref
                                         gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                         __obj160689
                                         'checked?)))
                                  '()))
                      (cons (cons '%#quote
                                  (cons (let ((__obj160690 _%sig57693%_))
                                          (if (##structure-direct-instance-of?
                                               __obj160690
                                               'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                              (##unchecked-structure-ref
                                               __obj160690
                                               '5
                                               '#f
                                               '#f)
                                              (class-slot-ref
                                               gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                               __obj160690
                                               'extension?)))
                                        '()))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
      (lambda (_%sig57709%_)
        (let ((_%compact?57711%_ '#t))
          (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
           _%sig57709%_
           _%compact?57711%_))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr
      (lambda (_g160951_ #!optional (_g160952_ '#!missing-argument))
        (cond ((##eq? _g160952_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
                _g160951_))
              (else
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
                _g160951_
                _g160952_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr::specialize
      (lambda (__klass147916 __method-table147917)
        (if (subclass?
             __klass147916
             gerbil/core/contract~TypeInfo#interface-method-type-info::t)
            (let ((__extension?147918
                   (let ((__slot147922
                          (class-slot-offset __klass147916 'extension?)))
                     (if __slot147922
                         __slot147922
                         (error '"Unknown slot" 'extension?))))
                  (__checked?147919
                   (let ((__slot147923
                          (class-slot-offset __klass147916 'checked?)))
                     (if __slot147923
                         __slot147923
                         (error '"Unknown slot" 'checked?))))
                  (__method147920
                   (let ((__slot147924
                          (class-slot-offset __klass147916 'method)))
                     (if __slot147924
                         __slot147924
                         (error '"Unknown slot" 'method))))
                  (__meta147921
                   (let ((__slot147925
                          (class-slot-offset __klass147916 'meta)))
                     (if __slot147925
                         __slot147925
                         (error '"Unknown slot" 'meta)))))
              (let ((_%$%opt-lambda5769157706%_
                     (lambda (_%sig57693%_ _%compact?57694%_)
                       (let* ((_%arms57696%_
                               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                                _%sig57693%_))
                              (_%local?57698%_
                               (if _%compact?57694%_
                                   (gerbil/core/contract~TypeInfo#local-signature-syntax?
                                    _%arms57696%_)
                                   '#f))
                              (_%kind57703%_
                               (if (let ()
                                     (declare (not safe))
                                     (class-instance?
                                      gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                      _%sig57693%_))
                                   'interface-method
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%sig57693%_))
                                       'Fn
                                       'lambda))))
                         (cons '%#call
                               (cons (cons '%#ref
                                           (cons gerbil/core/contract~TypeInfo#_g160950_
                                                 '()))
                                     (cons (if _%local?57698%_
                                               (cons '%#quote
                                                     (cons (gx#syntax->datum
                                                            _%arms57696%_)
                                                           '()))
                                               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                _%arms57696%_
                                                _%compact?57694%_))
                                           (cons (cons '%#quote
                                                       (cons _%local?57698%_
                                                             '()))
                                                 (cons (cons '%#quote
                                                             (cons _%kind57703%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (if (eq? _%kind57703%_ 'interface-method)
                   (cons (call-method
                          (##unchecked-structure-ref
                           _%sig57693%_
                           __meta147921
                           '#f
                           '#f)
                          ':repr)
                         (cons (cons '%#quote
                                     (cons (##unchecked-structure-ref
                                            _%sig57693%_
                                            __method147920
                                            '#f
                                            '#f)
                                           '()))
                               (cons (cons '%#quote
                                           (cons (##unchecked-structure-ref
                                                  _%sig57693%_
                                                  __checked?147919
                                                  '#f
                                                  '#f)
                                                 '()))
                                     (cons (cons '%#quote
                                                 (cons (##unchecked-structure-ref
                                                        _%sig57693%_
                                                        __extension?147918
                                                        '#f
                                                        '#f)
                                                       '()))
                                           '()))))
                   '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (lambda (_g160953_ #!optional (_g160954_ '#!missing-argument))
                  (cond ((##eq? _g160954_ '#!missing-argument)
                         ((lambda (_%sig57709%_)
                            (let ((_%compact?57711%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda5769157706%_
                               _%sig57709%_
                               _%compact?57711%_)))
                          _g160953_))
                        (else
                         ((lambda (_%sig57713%_ _%compact?57714%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda5769157706%_
                               _%sig57713%_
                               _%compact?57714%_)))
                          _g160953_
                          _g160954_))))))
            gerbil/core/contract~TypeInfo#lambda-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#lambda-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
      (lambda (_%self57568%_) (call-method _%self57568%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer::specialize
      (lambda (__klass147926 __method-table147927)
        (let ((__:repr147928
               (make-promise
                (lambda ()
                  (let ((__method147929
                         (symbolic-table-ref __method-table147927 ':repr '#f)))
                    (if __method147929
                        __method147929
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self57568%_) ((force __:repr147928) _%self57568%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'mop-procedure-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(meta)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-mop-procedure-type-info
      (lambda _%$args57443%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
               _%$args57443%_)))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mop-procedure-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mop-procedure-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#predicate-type-info::t
       'predicate-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-predicate-type-info
      (lambda _%$args57440%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-type-info::t
               _%$args57440%_)))
    (define gerbil/core/contract~TypeInfo#predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'instance-predicate-type-info
       (list gerbil/core/contract~TypeInfo#predicate-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-instance-predicate-type-info
      (lambda _%$args57437%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
               _%$args57437%_)))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&instance-predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&instance-predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'interface-satisfiability-predicate-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-satisfiability-predicate-type-info
      (lambda _%$args57434%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
               _%$args57434%_)))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-satisfiability-predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-satisfiability-predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#accessor-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#accessor-type-info::t
       'accessor-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '(slot checked?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#accessor-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#accessor-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-accessor-type-info
      (lambda _%$args57431%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#accessor-type-info::t
               _%$args57431%_)))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-slot
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-slot-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-slot
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-slot-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mutator-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#mutator-type-info::t
       'mutator-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '(slot checked? contract?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#mutator-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#mutator-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-mutator-type-info
      (lambda _%$args57428%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mutator-type-info::t
               _%$args57428%_)))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-slot
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-contract?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-slot-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-contract?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-slot
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-contract?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-slot-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-contract?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info:::type
      (lambda (_%self57426%_)
        (cons 'predicate
              (cons (let ((__obj160697 _%self57426%_))
                      (if (##structure-direct-instance-of?
                           __obj160697
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160697 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160697
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#predicate-type-info:::type::specialize
      (lambda (__klass147930 __method-table147931)
        (if (subclass?
             __klass147930
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta147932
                   (let ((__slot147933
                          (class-slot-offset __klass147930 'meta)))
                     (if __slot147933
                         __slot147933
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57426%_)
                (cons 'predicate
                      (cons (##unchecked-structure-ref
                             _%self57426%_
                             __meta147932
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#predicate-type-info:::type
     gerbil/core/contract~TypeInfo#predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
      (lambda (_%self57302%_)
        (cons 'instance-predicate
              (cons (let ((__obj160698 _%self57302%_))
                      (if (##structure-direct-instance-of?
                           __obj160698
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160698 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160698
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type::specialize
      (lambda (__klass147934 __method-table147935)
        (if (subclass?
             __klass147934
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta147936
                   (let ((__slot147937
                          (class-slot-offset __klass147934 'meta)))
                     (if __slot147937
                         __slot147937
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57302%_)
                (cons 'instance-predicate
                      (cons (##unchecked-structure-ref
                             _%self57302%_
                             __meta147936
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
      (lambda (_%self57178%_)
        (cons 'interface-satisfiability-predicate
              (cons (let ((__obj160699 _%self57178%_))
                      (if (##structure-direct-instance-of?
                           __obj160699
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160699 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160699
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type::specialize
      (lambda (__klass147938 __method-table147939)
        (if (subclass?
             __klass147938
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta147940
                   (let ((__slot147941
                          (class-slot-offset __klass147938 'meta)))
                     (if __slot147941
                         __slot147941
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57178%_)
                (cons 'interface-satisfiability-predicate
                      (cons (##unchecked-structure-ref
                             _%self57178%_
                             __meta147940
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#accessor-type-info:::type
      (lambda (_%self57054%_)
        (cons 'accessor
              (cons (let ((__obj160700 _%self57054%_))
                      (if (##structure-direct-instance-of?
                           __obj160700
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160700 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160700
                           'meta)))
                    (cons (let ((__obj160701 _%self57054%_))
                            (if (##structure-direct-instance-of?
                                 __obj160701
                                 'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                (##unchecked-structure-ref
                                 __obj160701
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#accessor-type-info::t
                                 __obj160701
                                 'slot)))
                          (cons (let ((__obj160702 _%self57054%_))
                                  (if (##structure-direct-instance-of?
                                       __obj160702
                                       'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj160702
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#accessor-type-info::t
                                       __obj160702
                                       'checked?)))
                                '()))))))
    (define gerbil/core/contract~TypeInfo#accessor-type-info:::type::specialize
      (lambda (__klass147942 __method-table147943)
        (if (subclass?
             __klass147942
             gerbil/core/contract~TypeInfo#accessor-type-info::t)
            (if (subclass?
                 __klass147942
                 gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                (let ((__checked?147944
                       (let ((__slot147947
                              (class-slot-offset __klass147942 'checked?)))
                         (if __slot147947
                             __slot147947
                             (error '"Unknown slot" 'checked?))))
                      (__slot147945
                       (let ((__slot147948
                              (class-slot-offset __klass147942 'slot)))
                         (if __slot147948
                             __slot147948
                             (error '"Unknown slot" 'slot))))
                      (__meta147946
                       (let ((__slot147949
                              (class-slot-offset __klass147942 'meta)))
                         (if __slot147949
                             __slot147949
                             (error '"Unknown slot" 'meta)))))
                  (lambda (_%self57054%_)
                    (cons 'accessor
                          (cons (##unchecked-structure-ref
                                 _%self57054%_
                                 __meta147946
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self57054%_
                                       __slot147945
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self57054%_
                                             __checked?147944
                                             '#f
                                             '#f)
                                            '()))))))
                gerbil/core/contract~TypeInfo#accessor-type-info:::type)
            gerbil/core/contract~TypeInfo#accessor-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#accessor-type-info:::type
     gerbil/core/contract~TypeInfo#accessor-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#accessor-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#accessor-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#mutator-type-info:::type
      (lambda (_%self56930%_)
        (cons 'mutator
              (cons (let ((__obj160703 _%self56930%_))
                      (if (##structure-direct-instance-of?
                           __obj160703
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160703 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160703
                           'meta)))
                    (cons (let ((__obj160704 _%self56930%_))
                            (if (##structure-direct-instance-of?
                                 __obj160704
                                 'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                (##unchecked-structure-ref
                                 __obj160704
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#mutator-type-info::t
                                 __obj160704
                                 'slot)))
                          (cons (let ((__obj160705 _%self56930%_))
                                  (if (##structure-direct-instance-of?
                                       __obj160705
                                       'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj160705
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#mutator-type-info::t
                                       __obj160705
                                       'checked?)))
                                (cons (let ((__obj160706 _%self56930%_))
                                        (if (##structure-direct-instance-of?
                                             __obj160706
                                             'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj160706
                                             '4
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#mutator-type-info::t
                                             __obj160706
                                             'contract?)))
                                      '())))))))
    (define gerbil/core/contract~TypeInfo#mutator-type-info:::type::specialize
      (lambda (__klass147950 __method-table147951)
        (if (subclass?
             __klass147950
             gerbil/core/contract~TypeInfo#mutator-type-info::t)
            (if (subclass?
                 __klass147950
                 gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                (let ((__contract?147952
                       (let ((__slot147956
                              (class-slot-offset __klass147950 'contract?)))
                         (if __slot147956
                             __slot147956
                             (error '"Unknown slot" 'contract?))))
                      (__checked?147953
                       (let ((__slot147957
                              (class-slot-offset __klass147950 'checked?)))
                         (if __slot147957
                             __slot147957
                             (error '"Unknown slot" 'checked?))))
                      (__slot147954
                       (let ((__slot147958
                              (class-slot-offset __klass147950 'slot)))
                         (if __slot147958
                             __slot147958
                             (error '"Unknown slot" 'slot))))
                      (__meta147955
                       (let ((__slot147959
                              (class-slot-offset __klass147950 'meta)))
                         (if __slot147959
                             __slot147959
                             (error '"Unknown slot" 'meta)))))
                  (lambda (_%self56930%_)
                    (cons 'mutator
                          (cons (##unchecked-structure-ref
                                 _%self56930%_
                                 __meta147955
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self56930%_
                                       __slot147954
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self56930%_
                                             __checked?147953
                                             '#f
                                             '#f)
                                            (cons (##unchecked-structure-ref
                                                   _%self56930%_
                                                   __contract?147952
                                                   '#f
                                                   '#f)
                                                  '())))))))
                gerbil/core/contract~TypeInfo#mutator-type-info:::type)
            gerbil/core/contract~TypeInfo#mutator-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#mutator-type-info:::type
     gerbil/core/contract~TypeInfo#mutator-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#mutator-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#mutator-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#make-slot-operation
      (lambda (_%kind56799%_
               _%meta56800%_
               _%slot56801%_
               _%checked?56802%_
               _%contract?56803%_)
        (let ((_%$e56805%_ _%kind56799%_))
          (if (eq? 'predicate _%$e56805%_)
              (let ((__obj160711
                     (##structure
                      gerbil/core/contract~TypeInfo#predicate-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj160711
                 _%meta56800%_
                 '1
                 '#f
                 '#f)
                __obj160711)
              (if (eq? 'instance-predicate _%$e56805%_)
                  (let ((__obj160710
                         (##structure
                          gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj160710
                     _%meta56800%_
                     '1
                     '#f
                     '#f)
                    __obj160710)
                  (if (eq? 'interface-satisfiability-predicate _%$e56805%_)
                      (let ((__obj160709
                             (##structure
                              gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
                              '#f)))
                        (##unchecked-structure-set!
                         __obj160709
                         _%meta56800%_
                         '1
                         '#f
                         '#f)
                        __obj160709)
                      (if (eq? 'accessor _%$e56805%_)
                          (let ((__obj160708
                                 (##structure
                                  gerbil/core/contract~TypeInfo#accessor-type-info::t
                                  '#f
                                  '#f
                                  '#f)))
                            (##unchecked-structure-set!
                             __obj160708
                             _%meta56800%_
                             '1
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj160708
                             _%slot56801%_
                             '2
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj160708
                             _%checked?56802%_
                             '3
                             '#f
                             '#f)
                            __obj160708)
                          (if (eq? 'mutator _%$e56805%_)
                              (let ((__obj160707
                                     (##structure
                                      gerbil/core/contract~TypeInfo#mutator-type-info::t
                                      '#f
                                      '#f
                                      '#f
                                      '#f)))
                                (##unchecked-structure-set!
                                 __obj160707
                                 _%meta56800%_
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj160707
                                 _%slot56801%_
                                 '2
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj160707
                                 _%checked?56802%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj160707
                                 _%contract?56803%_
                                 '4
                                 '#f
                                 '#f)
                                __obj160707)
                              '#!void))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
      (lambda (_%self56788%_)
        (let* ((_%decl56790%_ (call-method _%self56788%_ ':type))
               (_%kind56792%_ (car _%decl56790%_))
               (_%meta56794%_ (cadr _%decl56790%_))
               (_%args56796%_ (cddr _%decl56790%_)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g160955_ '()))
                      (cons (cons '%#quote (cons _%kind56792%_ '()))
                            (cons (call-method _%meta56794%_ ':repr)
                                  (cons (cons '%#quote
                                              (cons (if (pair? _%args56796%_)
                                                        (##car _%args56796%_)
                                                        '#f)
                                                    '()))
                                        (cons (cons '%#quote
                                                    (cons (if (pair? _%args56796%_)
                                                              (cadr _%args56796%_)
                                                              '#f)
                                                          '()))
                                              (cons (cons '%#quote
                                                          (cons (if (eq? _%kind56792%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'mutator)
                            (caddr _%args56796%_)
                            '#f)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr::specialize
      (lambda (__klass147960 __method-table147961)
        (let ((__:type147962
               (make-promise
                (lambda ()
                  (let ((__method147963
                         (symbolic-table-ref __method-table147961 ':type '#f)))
                    (if __method147963
                        __method147963
                        (error '"Missing method" ':type)))))))
          (lambda (_%self56788%_)
            (let* ((_%decl56790%_ ((force __:type147962) _%self56788%_))
                   (_%kind56792%_ (car _%decl56790%_))
                   (_%meta56794%_ (cadr _%decl56790%_))
                   (_%args56796%_ (cddr _%decl56790%_)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons gerbil/core/contract~TypeInfo#_g160955_
                                      '()))
                          (cons (cons '%#quote (cons _%kind56792%_ '()))
                                (cons (call-method _%meta56794%_ ':repr)
                                      (cons (cons '%#quote
                                                  (cons (if (pair? _%args56796%_)
                                                            (##car _%args56796%_)
                                                            '#f)
                                                        '()))
                                            (cons (cons '%#quote
                                                        (cons (if (pair? _%args56796%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cadr _%args56796%_)
                          '#f)
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons '%#quote
                                                              (cons (if (eq? _%kind56792%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     'mutator)
                                (caddr _%args56796%_)
                                '#f)
                            '()))
                '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    (bind-specializer!
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-info:::type
      (lambda (_%self56660%_)
        (let ((_%id56662%_
               (let ((__obj160712 _%self56660%_))
                 (if (##structure-direct-instance-of?
                      __obj160712
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj160712 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj160712
                      'id))))
              (_%wrapper56663%_
               (let ((__obj160713 _%self56660%_))
                 (if (##structure-direct-instance-of?
                      __obj160713
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj160713 '3 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj160713
                      'type-descriptor))))
              (_%methods56664%_
               (map car
                    (let ((__obj160714 _%self56660%_))
                      (if (##structure-direct-instance-of?
                           __obj160714
                           'gerbil/core/contract~TypeInfo#interface-info::t)
                          (##unchecked-structure-ref __obj160714 '7 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#interface-info::t
                           __obj160714
                           'interface-methods))))))
          (if (let ()
                (declare (not safe))
                (class-instance?
                 gerbil/core/contract~TypeInfo#template-interface-info::t
                 _%self56660%_))
              (cons 'class
                    (cons _%id56662%_
                          (cons _%wrapper56663%_
                                (cons (cons gerbil/core/contract~TypeInfo#_g160956_
                                            '())
                                      (cons _%methods56664%_
                                            (cons '#f
                                                  (cons '#t
                                                        (cons '#f
                                                              (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              (cons 'interface
                    (cons _%id56662%_
                          (cons _%wrapper56663%_
                                (cons (let ((__obj160715 _%self56660%_))
                                        (if (##structure-direct-instance-of?
                                             __obj160715
                                             'gerbil/core/contract~TypeInfo#interface-info::t)
                                            (##unchecked-structure-ref
                                             __obj160715
                                             '9
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#interface-info::t
                                             __obj160715
                                             'interface-descriptor)))
                                      (cons (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                   _%self56660%_))
                                                (let ((__obj160717
                                                       (gx#syntax-local-value
                                                        (car (let ((__obj160716
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self56660%_))
                       (if (##structure-direct-instance-of?
                            __obj160716
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj160716 '6 '#f '#f)
                           (unchecked-slot-ref
                            __obj160716
                            'interface-mixin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##structure-direct-instance-of?
                                                       __obj160717
                                                       'gerbil/core#runtime-type-info::t)
                                                      (##unchecked-structure-ref
                                                       __obj160717
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (class-slot-ref
                                                       gerbil/core/mop~MOP-2#runtime-type-info::t
                                                       __obj160717
                                                       'type-descriptor)))
                                                gerbil/core/contract~TypeInfo#_g160956_)
                                            (cons _%methods56664%_
                                                  '()))))))))))
    (define gerbil/core/contract~TypeInfo#interface-info:::type::specialize
      (lambda (__klass147964 __method-table147965)
        (if (subclass?
             __klass147964
             gerbil/core/mop~MOP-2#runtime-type-info::t)
            (if (subclass?
                 __klass147964
                 gerbil/core/contract~TypeInfo#interface-info::t)
                (let ((__interface-methods147966
                       (let ((__slot147971
                              (class-slot-offset
                               __klass147964
                               'interface-methods)))
                         (if __slot147971
                             __slot147971
                             (error '"Unknown slot" 'interface-methods))))
                      (__interface-descriptor147967
                       (let ((__slot147972
                              (class-slot-offset
                               __klass147964
                               'interface-descriptor)))
                         (if __slot147972
                             __slot147972
                             (error '"Unknown slot" 'interface-descriptor))))
                      (__interface-mixin147968
                       (let ((__slot147973
                              (class-slot-offset
                               __klass147964
                               'interface-mixin)))
                         (if __slot147973
                             __slot147973
                             (error '"Unknown slot" 'interface-mixin))))
                      (__type-descriptor147969
                       (let ((__slot147974
                              (class-slot-offset
                               __klass147964
                               'type-descriptor)))
                         (if __slot147974
                             __slot147974
                             (error '"Unknown slot" 'type-descriptor))))
                      (__id147970
                       (let ((__slot147975
                              (class-slot-offset __klass147964 'id)))
                         (if __slot147975
                             __slot147975
                             (error '"Unknown slot" 'id)))))
                  (lambda (_%self56660%_)
                    (let ((_%id56662%_
                           (##unchecked-structure-ref
                            _%self56660%_
                            __id147970
                            '#f
                            '#f))
                          (_%wrapper56663%_
                           (##unchecked-structure-ref
                            _%self56660%_
                            __type-descriptor147969
                            '#f
                            '#f))
                          (_%methods56664%_
                           (map car
                                (##unchecked-structure-ref
                                 _%self56660%_
                                 __interface-methods147966
                                 '#f
                                 '#f))))
                      (if (let ()
                            (declare (not safe))
                            (class-instance?
                             gerbil/core/contract~TypeInfo#template-interface-info::t
                             _%self56660%_))
                          (cons 'class
                                (cons _%id56662%_
                                      (cons _%wrapper56663%_
                                            (cons (cons gerbil/core/contract~TypeInfo#_g160956_
                                                        '())
                                                  (cons _%methods56664%_
                                                        (cons '#f
                                                              (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f (cons '#f (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (cons 'interface
                                (cons _%id56662%_
                                      (cons _%wrapper56663%_
                                            (cons (##unchecked-structure-ref
                                                   _%self56660%_
                                                   __interface-descriptor147967
                                                   '#f
                                                   '#f)
                                                  (cons (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (class-instance?
                                                               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                               _%self56660%_))
                                                            (let ((__obj160718
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-local-value
                            (car (##unchecked-structure-ref
                                  _%self56660%_
                                  __interface-mixin147968
                                  '#f
                                  '#f)))))
                      (if (##structure-direct-instance-of?
                           __obj160718
                           'gerbil/core#runtime-type-info::t)
                          (##unchecked-structure-ref __obj160718 '3 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           __obj160718
                           'type-descriptor)))
                    gerbil/core/contract~TypeInfo#_g160956_)
                (cons _%methods56664%_ '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                gerbil/core/contract~TypeInfo#interface-info:::type)
            gerbil/core/contract~TypeInfo#interface-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-info:::type
     gerbil/core/contract~TypeInfo#interface-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-info::t
     ':type
     gerbil/core/contract~TypeInfo#interface-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-info::apply-macro-expander
      (let* ((_%$%g5637256379%_
              (lambda (_%$%g5637356376%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g5637356376%_)))
             (_%$%g5637156535%_
              (lambda (_%$%g5637356382%_)
                (lambda (_%self56393%_ _%stx56394%_)
                  (let* ((_%__stx148181148182%_ _%stx56394%_)
                         (_%$%g5639756410%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx148181148182%_))))
                    (let ((_%__kont148183148184%_
                           (lambda (_%$%g5639956468%_)
                             (let* ((_%$%g5647956493%_
                                     (lambda (_%$%g5648056490%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5648056490%_)))
                                    (_%$%g5647856529%_
                                     (lambda (_%$%g5648056496%_)
                                       (if (gx#stx-pair? _%$%g5648056496%_)
                                           (let ((_%$%e5648356498%_
                                                  (gx#syntax-e
                                                   _%$%g5648056496%_)))
                                             (let ((_%$%hd5648456501%_
                                                    (##car _%$%e5648356498%_))
                                                   (_%$%tl5648556503%_
                                                    (##cdr _%$%e5648356498%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl5648556503%_)
                                                   (let ((_%$%e5648656506%_
                                                          (gx#syntax-e
                                                           _%$%tl5648556503%_)))
                                                     (let ((_%$%hd5648756509%_
                                                            (##car _%$%e5648656506%_))
                                                           (_%$%tl5648856511%_
                                                            (##cdr _%$%e5648656506%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl5648856511%_)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'begin-annotation)
                         (cons (cons (gx#datum->syntax '#f '@type)
                                     (cons _%$%hd5648756509%_ '()))
                               (cons (cons _%$%g5637356382%_
                                           (cons _%$%hd5648456501%_
                                                 (cons _%$%g5639956468%_ '())))
                                     '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g5647956493%_ _%$%g5648056496%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5647956493%_
                                                      _%$%g5648056496%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5647956493%_
                                              _%$%g5648056496%_)))))
                                    (__tmp160957
                                     (list (let ((__obj160719 _%self56393%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj160719
                                                  'gerbil/core/contract~TypeInfo#interface-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj160719
                                                  '9
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#interface-info::t
                                                  __obj160719
                                                  'interface-descriptor)))
                                           _%self56393%_)))
                               (declare (not safe))
                               (_%$%g5647856529%_ __tmp160957))))
                          (_%__kont148185148186%_
                           (lambda ()
                             (let* ((_%$%g5641756424%_
                                     (lambda (_%$%g5641856421%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5641856421%_)))
                                    (_%$%g5641656444%_
                                     (lambda (_%$%g5641856427%_)
                                       _%$%g5641856427%_))
                                    (__tmp160958
                                     (let ((__obj160720 _%self56393%_))
                                       (if (##structure-direct-instance-of?
                                            __obj160720
                                            'gerbil/core/contract~TypeInfo#interface-info::t)
                                           (##unchecked-structure-ref
                                            __obj160720
                                            '9
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/contract~TypeInfo#interface-info::t
                                            __obj160720
                                            'interface-descriptor)))))
                               (declare (not safe))
                               (_%$%g5641656444%_ __tmp160958)))))
                      (let ((_%$%g5639656447%_
                             (lambda ()
                               (if (gx#identifier? _%stx56394%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont148185148186%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5639756410%_))))))
                        (if (gx#stx-pair? _%__stx148181148182%_)
                            (let ((_%$%e5640056452%_
                                   (gx#syntax-e _%__stx148181148182%_)))
                              (let ((_%$%tl5640256457%_
                                     (##cdr _%$%e5640056452%_))
                                    (_%$%hd5640156455%_
                                     (##car _%$%e5640056452%_)))
                                (if (gx#stx-pair? _%$%tl5640256457%_)
                                    (let ((_%$%e5640356460%_
                                           (gx#syntax-e _%$%tl5640256457%_)))
                                      (let ((_%$%tl5640556465%_
                                             (##cdr _%$%e5640356460%_))
                                            (_%$%hd5640456463%_
                                             (##car _%$%e5640356460%_)))
                                        (if (gx#stx-null? _%$%tl5640556465%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont148183148184%_
                                               _%$%hd5640456463%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g5639656447%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g5639656447%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g5639656447%_)))))))))
             (__tmp160959 gerbil/core/contract~TypeInfo#_g160960_))
        (declare (not safe))
        (_%$%g5637156535%_ __tmp160959)))
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-info::t
     'apply-macro-expander
     gerbil/core/contract~TypeInfo#interface-info::apply-macro-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
      (lambda (_%id56248%_)
        (cons _%id56248%_
              (let ((__obj160721 (gx#syntax-local-value _%id56248%_)))
                (if (##structure-direct-instance-of?
                     __obj160721
                     'gerbil/core/contract~TypeInfo#interface-info::t)
                    (##unchecked-structure-ref __obj160721 '8 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#interface-info::t
                     __obj160721
                     'interface-precedence-list))))))
    (define gerbil/core/contract~TypeInfo#interface-mixin->precedence-list
      (lambda (_%lst56243%_)
        (let ((_g160961_
               (c4-linearize
                '()
                _%lst56243%_
                'get-precedence-list:
                gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
                'struct:
                false
                'eq:
                gx#free-identifier=?
                'get-name:
                gx#stx-e)))
          (begin
            (let ((_g160962_
                   (if (##values? _g160961_) (##values-length _g160961_) 1)))
              (if (not (##fx= _g160962_ 2))
                  (error "Context expects 2 values" _g160962_)))
            (let ((_%linearized56245%_ (##values-ref _g160961_ 0))
                  (_%_56246%_ (##values-ref _g160961_ 1)))
              _%linearized56245%_)))))
    (define gerbil/core/contract~TypeInfo#make-interface-method-specs
      (lambda (_%specs56184%_)
        (letrec ((_%formal56186%_
                  (lambda (_%arg56238%_)
                    (if (gx#stx-pair? _%arg56238%_)
                        (gx#syntax->list _%arg56238%_)
                        (if (gx#stx-keyword? _%arg56238%_)
                            (gx#stx-e _%arg56238%_)
                            _%arg56238%_)))))
          (gx#stx-map
           (lambda (_%spec56188%_)
             (let* ((_%$%g5618956200%_ (gx#syntax->list _%spec56188%_))
                    (_%$%E5619156204%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%g5618956200%_
                              '([name args result . binders]))
                       (void)))
                    (_%$%K5619256212%_
                     (lambda (_%binders56207%_
                              _%result56208%_
                              _%args56209%_
                              _%name56210%_)
                       (cons (gx#stx-e _%name56210%_)
                             (cons (gx#stx-map _%formal56186%_ _%args56209%_)
                                   (cons _%result56208%_ _%binders56207%_))))))
               (if (pair? _%$%g5618956200%_)
                   (let ((_%$%hd5619356215%_ (##car _%$%g5618956200%_))
                         (_%$%tl5619456217%_ (##cdr _%$%g5618956200%_)))
                     (let ((_%name56220%_ _%$%hd5619356215%_))
                       (if (pair? _%$%tl5619456217%_)
                           (let ((_%$%hd5619556222%_
                                  (##car _%$%tl5619456217%_))
                                 (_%$%tl5619656224%_
                                  (##cdr _%$%tl5619456217%_)))
                             (let ((_%args56227%_ _%$%hd5619556222%_))
                               (if (pair? _%$%tl5619656224%_)
                                   (let ((_%$%hd5619756229%_
                                          (##car _%$%tl5619656224%_))
                                         (_%$%tl5619856231%_
                                          (##cdr _%$%tl5619656224%_)))
                                     (let* ((_%result56234%_
                                             _%$%hd5619756229%_)
                                            (_%binders56236%_
                                             _%$%tl5619856231%_))
                                       (declare (not safe))
                                       (_%$%K5619256212%_
                                        _%binders56236%_
                                        _%result56234%_
                                        _%args56227%_
                                        _%name56220%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E5619156204%_)))))
                           (let () (declare (not safe)) (_%$%E5619156204%_)))))
                   (let () (declare (not safe)) (_%$%E5619156204%_)))))
           _%specs56184%_))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-signature
      (lambda (_%info56174%_ _%method56175%_)
        (let ((_%$%sig5617656180%_
               (find (lambda (_%sig56178%_)
                       (eq? _%method56175%_ (car _%sig56178%_)))
                     (let ((__obj160722 _%info56174%_))
                       (if (##structure-direct-instance-of?
                            __obj160722
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj160722 '7 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj160722
                            'interface-methods))))))
          (if _%$%sig5617656180%_
              (let ((_%sig56182%_ _%$%sig5617656180%_)) (cdr _%sig56182%_))
              '#f))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-offset
      (lambda (_%info56131%_ _%method56132%_)
        (let ((_%methods56134%_
               (let ((__obj160723 _%info56131%_))
                 (if (##structure-direct-instance-of?
                      __obj160723
                      'gerbil/core/contract~TypeInfo#interface-info::t)
                     (##unchecked-structure-ref __obj160723 '7 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#interface-info::t
                      __obj160723
                      'interface-methods)))))
          (let _%loop56136%_ ((_%rest56138%_ _%methods56134%_)
                              (_%index56139%_ '2))
            (let* ((_%$%rest5614056148%_ _%rest56138%_)
                   (_%$%else5614256156%_ (lambda () '#f))
                   (_%$%K5614456162%_
                    (lambda (_%rest56159%_ _%method-sig56160%_)
                      (if (eq? _%method56132%_ (car _%method-sig56160%_))
                          _%index56139%_
                          (let ((__tmp160963
                                 (let ((_g148058_ _%index56139%_)
                                       (_g148059_ '1))
                                   (let ((_g148060_
                                          (##fx+? _g148058_ _g148059_)))
                                     (if _g148060_
                                         _g148060_
                                         (fx+ _g148058_ _g148059_))))))
                            (declare (not safe))
                            (_%loop56136%_ _%rest56159%_ __tmp160963))))))
              (if (pair? _%$%rest5614056148%_)
                  (let ((_%$%hd5614556165%_ (##car _%$%rest5614056148%_))
                        (_%$%tl5614656167%_ (##cdr _%$%rest5614056148%_)))
                    (let* ((_%method-sig56170%_ _%$%hd5614556165%_)
                           (_%rest56172%_ _%$%tl5614656167%_))
                      (declare (not safe))
                      (_%$%K5614456162%_ _%rest56172%_ _%method-sig56170%_)))
                  (let () (declare (not safe)) (_%$%else5614256156%_))))))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
      (lambda (_%stx56113%_ _%is?56114%_)
        (if (gx#identifier? _%stx56113%_)
            (let ((_%$%e5611556117%_
                   (gx#syntax-local-value _%stx56113%_ false)))
              (if _%$%e5611556117%_
                  (let ((_%e56119%_ _%$%e5611556117%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#interface-info::t
                           _%e56119%_))
                        (_%is?56114%_ _%e56119%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
      (lambda (_%stx56124%_)
        (let ((_%is?56126%_ true))
          (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
           _%stx56124%_
           _%is?56126%_))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?
      (lambda (_g160964_ #!optional (_g160965_ '#!missing-argument))
        (cond ((##eq? _g160965_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                _g160964_))
              (else
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
                _g160964_
                _g160965_)))))))
