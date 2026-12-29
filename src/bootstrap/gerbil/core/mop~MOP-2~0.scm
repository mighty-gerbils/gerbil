(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/mop~MOP-2#_g30831_
    (##structure
     gx#syntax-quote::t
     'declaration-type-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/mop~MOP-2#runtime-type-info::t
      (make-class-type
       'gerbil/core#runtime-type-info::t
       'runtime-type-info
       (list)
       '(id name type-descriptor type-identifier)
       '((print: name))
       '#f))
    (define gerbil/core/mop~MOP-2#runtime-type-info?
      (make-class-predicate gerbil/core/mop~MOP-2#runtime-type-info::t))
    (define gerbil/core/mop~MOP-2#make-runtime-type-info
      (lambda _%$args25876%_
        (apply make-instance
               gerbil/core/mop~MOP-2#runtime-type-info::t
               _%$args25876%_)))
    (define gerbil/core/mop~MOP-2#!runtime-type-id
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#!runtime-type-name
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!runtime-type-descriptor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!runtime-type-identifier
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#!runtime-type-id-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#runtime-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!runtime-type-name-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!runtime-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!runtime-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#&!runtime-type-id
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!runtime-type-name
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!runtime-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!runtime-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#&!runtime-type-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!runtime-type-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!runtime-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!runtime-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#meta-object::t
      (make-class-type
       'gerbil/core#meta-object::t
       'meta-object
       (list)
       '(methods)
       '()
       '#f))
    (define gerbil/core/mop~MOP-2#meta-object?
      (make-class-predicate gerbil/core/mop~MOP-2#meta-object::t))
    (define gerbil/core/mop~MOP-2#make-meta-object
      (lambda _%$args25873%_
        (apply make-instance
               gerbil/core/mop~MOP-2#meta-object::t
               _%$args25873%_)))
    (define gerbil/core/mop~MOP-2#meta-object-methods
      (make-class-slot-accessor gerbil/core/mop~MOP-2#meta-object::t 'methods))
    (define gerbil/core/mop~MOP-2#meta-object-methods-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#meta-object::t 'methods))
    (define gerbil/core/mop~MOP-2#&meta-object-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#meta-object::t
       'methods))
    (define gerbil/core/mop~MOP-2#&meta-object-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#meta-object::t
       'methods))
    (define gerbil/core/mop~MOP-2#class-type-info::t
      (make-class-type
       'gerbil/core#class-type-info::t
       'class-type-info
       (list gerbil/core/mop~MOP-2#runtime-type-info::t
             gerbil/core/mop~MOP-2#meta-object::t)
       '(super slots
               precedence-list
               ordered-slots
               struct?
               final?
               system?
               metaclass
               constructor-method
               constructor
               predicate
               accessors
               mutators
               unchecked-accessors
               unchecked-mutators
               slot-types
               slot-defaults
               slot-contracts
               slot-offsets)
       '((print: name))
       '#f))
    (define gerbil/core/mop~MOP-2#class-type-info?
      (make-class-predicate gerbil/core/mop~MOP-2#class-type-info::t))
    (define gerbil/core/mop~MOP-2#make-class-type-info
      (lambda _%$args25870%_
        (apply make-instance
               gerbil/core/mop~MOP-2#class-type-info::t
               _%$args25870%_)))
    (define gerbil/core/mop~MOP-2#!class-type-super
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#!class-type-slots
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#!class-type-precedence-list
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#!class-type-ordered-slots
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#!class-type-struct?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#!class-type-final?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#!class-type-system?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#!class-type-metaclass
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-method
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#!class-type-constructor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#!class-type-predicate
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#!class-type-accessors
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#!class-type-mutators
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-accessors
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-mutators
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#!class-type-slot-types
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#!class-type-slot-defaults
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#!class-type-slot-contracts
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#!class-type-slot-offsets
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#!class-type-id
      (make-class-slot-accessor gerbil/core/mop~MOP-2#class-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!class-type-name
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!class-type-descriptor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!class-type-methods
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#!class-type-super-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#!class-type-slots-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#!class-type-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#!class-type-ordered-slots-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#!class-type-struct?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#!class-type-final?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#!class-type-system?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#!class-type-metaclass-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-method-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#!class-type-predicate-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#!class-type-accessors-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#!class-type-mutators-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-accessors-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-mutators-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#!class-type-slot-types-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#!class-type-slot-defaults-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#!class-type-slot-contracts-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#!class-type-slot-offsets-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#!class-type-id-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#class-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!class-type-name-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#class-type-info::t 'name))
    (define gerbil/core/mop~MOP-2#!class-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!class-type-methods-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#&!class-type-super
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#&!class-type-slots
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#&!class-type-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#&!class-type-ordered-slots
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#&!class-type-struct?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#&!class-type-final?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#&!class-type-system?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#&!class-type-metaclass
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-method
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#&!class-type-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#&!class-type-accessors
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-mutators
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-accessors
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-mutators
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-types
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-defaults
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-contracts
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-offsets
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#&!class-type-id
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!class-type-name
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!class-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!class-type-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#&!class-type-super-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#&!class-type-slots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#&!class-type-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#&!class-type-ordered-slots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#&!class-type-struct?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#&!class-type-final?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#&!class-type-system?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#&!class-type-metaclass-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#&!class-type-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#&!class-type-accessors-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-mutators-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-accessors-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-mutators-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-types-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-defaults-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-contracts-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-offsets-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#&!class-type-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!class-type-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!class-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!class-type-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander
      (lambda (_%self25783%_ _%stx25784%_)
        (let* ((_%$%g2578625805%_
                (lambda (_%$%g2578725802%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2578725802%_)))
               (_%$%g2578525867%_
                (lambda (_%$%g2578725808%_)
                  (if (gx#stx-pair? _%$%g2578725808%_)
                      (let ((_%$%e2578925810%_
                             (gx#syntax-e _%$%g2578725808%_)))
                        (let ((_%$%hd2579025813%_ (##car _%$%e2578925810%_))
                              (_%$%tl2579125815%_ (##cdr _%$%e2578925810%_)))
                          (if (gx#stx-pair/null? _%$%tl2579125815%_)
                              (let ((_g30823_
                                     (gx#syntax-split-splice
                                      _%$%tl2579125815%_
                                      '0)))
                                (begin
                                  (let ((_g30824_
                                         (if (##values? _g30823_)
                                             (##values-length _g30823_)
                                             1)))
                                    (if (not (##fx= _g30824_ 2))
                                        (error "Context expects 2 values"
                                               _g30824_)))
                                  (let ((_%$%target2579225818%_
                                         (##values-ref _g30823_ 0))
                                        (_%$%tl2579425820%_
                                         (##values-ref _g30823_ 1)))
                                    (if (gx#stx-null? _%$%tl2579425820%_)
                                        (letrec ((_%$%loop2579525823%_
                                                  (lambda (_%$%hd2579325826%_
                                                           _%$%arg2579925828%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2579325826%_)
                                                        (let ((_%$%e2579625830%_
                                                               (gx#syntax-e
                                                                _%$%hd2579325826%_)))
                                                          (let ((_%$%lp-hd2579725833%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2579625830%_))
                        (_%$%lp-tl2579825835%_ (##cdr _%$%e2579625830%_)))
                    (let ((__tmp30825
                           (cons _%$%lp-hd2579725833%_ _%$%arg2579925828%_)))
                      (declare (not safe))
                      (_%$%loop2579525823%_
                       _%$%lp-tl2579825835%_
                       __tmp30825))))
                (let* ((_%$%arg2580025838%_ (reverse _%$%arg2579925828%_))
                       (_%$e25854%_
                        (let ((__obj30717 _%self25783%_))
                          (if (##structure-direct-instance-of?
                               __obj30717
                               'gerbil/core#class-type-info::t)
                              (##unchecked-structure-ref
                               __obj30717
                               '15
                               '#f
                               '#f)
                              (class-slot-ref
                               gerbil/core/mop~MOP-2#class-type-info::t
                               __obj30717
                               'constructor)))))
                  (if _%$e25854%_
                      (cons _%$e25854%_
                            (foldr (lambda (_%$%g2585825861%_
                                            _%$%g2585925863%_)
                                     (cons _%$%g2585825861%_
                                           _%$%g2585925863%_))
                                   '()
                                   _%$%arg2580025838%_))
                      (gx#raise-syntax-error
                       '#f
                       '"no constructor defined for class"
                       _%stx25784%_
                       _%self25783%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2579525823%_
                                             _%$%target2579225818%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2578625805%_
                                           _%$%g2578725808%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2578625805%_ _%$%g2578725808%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2578625805%_ _%$%g2578725808%_))))))
          (declare (not safe))
          (_%$%g2578525867%_ _%stx25784%_))))
    (define gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize
      (lambda (__klass30411 __method-table30412)
        (if (subclass? __klass30411 gerbil/core/mop~MOP-2#class-type-info::t)
            (let ((__constructor30413
                   (let ((__slot30414
                          (class-slot-offset __klass30411 'constructor)))
                     (if __slot30414
                         __slot30414
                         (error '"Unknown slot" 'constructor)))))
              (lambda (_%self25783%_ _%stx25784%_)
                (let* ((_%$%g2578625805%_
                        (lambda (_%$%g2578725802%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2578725802%_)))
                       (_%$%g2578525867%_
                        (lambda (_%$%g2578725808%_)
                          (if (gx#stx-pair? _%$%g2578725808%_)
                              (let ((_%$%e2578925810%_
                                     (gx#syntax-e _%$%g2578725808%_)))
                                (let ((_%$%hd2579025813%_
                                       (##car _%$%e2578925810%_))
                                      (_%$%tl2579125815%_
                                       (##cdr _%$%e2578925810%_)))
                                  (if (gx#stx-pair/null? _%$%tl2579125815%_)
                                      (let ((_g30826_
                                             (gx#syntax-split-splice
                                              _%$%tl2579125815%_
                                              '0)))
                                        (begin
                                          (let ((_g30827_
                                                 (if (##values? _g30826_)
                                                     (##values-length _g30826_)
                                                     1)))
                                            (if (not (##fx= _g30827_ 2))
                                                (error "Context expects 2 values"
                                                       _g30827_)))
                                          (let ((_%$%target2579225818%_
                                                 (##values-ref _g30826_ 0))
                                                (_%$%tl2579425820%_
                                                 (##values-ref _g30826_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2579425820%_)
                                                (letrec ((_%$%loop2579525823%_
                                                          (lambda (_%$%hd2579325826%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg2579925828%_)
                    (if (gx#stx-pair? _%$%hd2579325826%_)
                        (let ((_%$%e2579625830%_
                               (gx#syntax-e _%$%hd2579325826%_)))
                          (let ((_%$%lp-hd2579725833%_
                                 (##car _%$%e2579625830%_))
                                (_%$%lp-tl2579825835%_
                                 (##cdr _%$%e2579625830%_)))
                            (let ((__tmp30828
                                   (cons _%$%lp-hd2579725833%_
                                         _%$%arg2579925828%_)))
                              (declare (not safe))
                              (_%$%loop2579525823%_
                               _%$%lp-tl2579825835%_
                               __tmp30828))))
                        (let* ((_%$%arg2580025838%_
                                (reverse _%$%arg2579925828%_))
                               (_%$e25854%_
                                (##unchecked-structure-ref
                                 _%self25783%_
                                 __constructor30413
                                 '#f
                                 '#f)))
                          (if _%$e25854%_
                              (cons _%$e25854%_
                                    (foldr (lambda (_%$%g2585825861%_
                                                    _%$%g2585925863%_)
                                             (cons _%$%g2585825861%_
                                                   _%$%g2585925863%_))
                                           '()
                                           _%$%arg2580025838%_))
                              (gx#raise-syntax-error
                               '#f
                               '"no constructor defined for class"
                               _%stx25784%_
                               _%self25783%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2579525823%_
                                                     _%$%target2579225818%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2578625805%_
                                                   _%$%g2578725808%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2578625805%_
                                         _%$%g2578725808%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2578625805%_ _%$%g2578725808%_))))))
                  (declare (not safe))
                  (_%$%g2578525867%_ _%stx25784%_))))
            gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)))
    (bind-specializer!
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize)
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     'apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)
    (define gerbil/core/mop~MOP-2#declaration-type-value__%
      (lambda (_%id25769%_ _%lookup25770%_)
        (call-with-parameters
         (lambda () (_%lookup25770%_ _%id25769%_))
         gx#current-expander-phi
         (fx1- (gx#current-expander-phi)))))
    (define gerbil/core/mop~MOP-2#declaration-type-value__0
      (lambda (_%id25776%_)
        (let ((_%lookup25778%_ gx#syntax-local-value))
          (gerbil/core/mop~MOP-2#declaration-type-value__%
           _%id25776%_
           _%lookup25778%_))))
    (define gerbil/core/mop~MOP-2#declaration-type-value
      (lambda (_g30829_ #!optional (_g30830_ '#!missing-argument))
        (cond ((##eq? _g30830_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#declaration-type-value__0 _g30829_))
              (else
               (gerbil/core/mop~MOP-2#declaration-type-value__%
                _g30829_
                _g30830_)))))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':repr
     (lambda (_%self25766%_)
       (cons '%#call
             (cons (cons '%#ref (cons gerbil/core/mop~MOP-2#_g30831_ '()))
                   (cons (cons '%#quote-syntax
                               (cons (let ((__obj30718 _%self25766%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30718
                                            'gerbil/core#runtime-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30718
                                            '4
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#runtime-type-info::t
                                            __obj30718
                                            'type-identifier)))
                                     '()))
                         '())))))
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     ':type
     (lambda (_%self25764%_)
       (cons 'class
             (cons (let ((__obj30719 _%self25764%_))
                     (if (##structure-direct-instance-of?
                          __obj30719
                          'gerbil/core#class-type-info::t)
                         (##unchecked-structure-ref __obj30719 '2 '#f '#f)
                         (class-slot-ref
                          gerbil/core/mop~MOP-2#class-type-info::t
                          __obj30719
                          'id)))
                   (cons (let ((__obj30720 _%self25764%_))
                           (if (##structure-direct-instance-of?
                                __obj30720
                                'gerbil/core#class-type-info::t)
                               (##unchecked-structure-ref
                                __obj30720
                                '4
                                '#f
                                '#f)
                               (class-slot-ref
                                gerbil/core/mop~MOP-2#class-type-info::t
                                __obj30720
                                'type-descriptor)))
                         (cons (let ((__obj30721 _%self25764%_))
                                 (if (##structure-direct-instance-of?
                                      __obj30721
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj30721
                                      '6
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj30721
                                      'super)))
                               (cons (let ((__obj30722 _%self25764%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30722
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30722
                                            '7
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj30722
                                            'slots)))
                                     (cons (let ((__obj30723 _%self25764%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj30723
                                                  'gerbil/core#class-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj30723
                                                  '14
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/mop~MOP-2#class-type-info::t
                                                  __obj30723
                                                  'constructor-method)))
                                           (cons (let ((__obj30724
                                                        _%self25764%_))
                                                   (if (##structure-direct-instance-of?
                                                        __obj30724
                                                        'gerbil/core#class-type-info::t)
                                                       (##unchecked-structure-ref
                                                        __obj30724
                                                        '10
                                                        '#f
                                                        '#f)
                                                       (class-slot-ref
                                                        gerbil/core/mop~MOP-2#class-type-info::t
                                                        __obj30724
                                                        'struct?)))
                                                 (cons (let ((__obj30725
                                                              _%self25764%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj30725
                                                              'gerbil/core#class-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj30725
                                                              '11
                                                              '#f
                                                              '#f)
                                                             (class-slot-ref
                                                              gerbil/core/mop~MOP-2#class-type-info::t
                                                              __obj30725
                                                              'final?)))
                                                       (cons (let ((__obj30726
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self25764%_))
                       (if (##structure-direct-instance-of?
                            __obj30726
                            'gerbil/core#class-type-info::t)
                           (##unchecked-structure-ref __obj30726 '12 '#f '#f)
                           (class-slot-ref
                            gerbil/core/mop~MOP-2#class-type-info::t
                            __obj30726
                            'system?)))
                     (cons (let ((__obj30727 _%self25764%_))
                             (if (##structure-direct-instance-of?
                                  __obj30727
                                  'gerbil/core#class-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj30727
                                  '13
                                  '#f
                                  '#f)
                                 (class-slot-ref
                                  gerbil/core/mop~MOP-2#class-type-info::t
                                  __obj30727
                                  'metaclass)))
                           '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
      (lambda (_%stx25746%_ _%is?25747%_)
        (if (gx#identifier? _%stx25746%_)
            (let ((_%$%e2574825750%_
                   (gx#syntax-local-value _%stx25746%_ false)))
              (if _%$%e2574825750%_
                  (let ((_%e25752%_ _%$%e2574825750%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           _%e25752%_))
                        (_%is?25747%_ _%e25752%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
      (lambda (_%stx25757%_)
        (let ((_%is?25759%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
           _%stx25757%_
           _%is?25759%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?
      (lambda (_g30832_ #!optional (_g30833_ '#!missing-argument))
        (cond ((##eq? _g30833_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                _g30832_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
                _g30832_
                _g30833_)))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
      (lambda (_%stx25727%_ _%is?25728%_)
        (if (gx#identifier? _%stx25727%_)
            (let ((_%$%e2572925731%_
                   (gx#syntax-local-value _%stx25727%_ false)))
              (if _%$%e2572925731%_
                  (let ((_%e25733%_ _%$%e2572925731%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#class-type-info::t
                           _%e25733%_))
                        (_%is?25728%_ _%e25733%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
      (lambda (_%stx25738%_)
        (let ((_%is?25740%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
           _%stx25738%_
           _%is?25740%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?
      (lambda (_g30834_ #!optional (_g30835_ '#!missing-argument))
        (cond ((##eq? _g30835_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
                _g30834_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
                _g30834_
                _g30835_)))))))
