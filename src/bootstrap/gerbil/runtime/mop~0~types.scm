(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g202997_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key194941%_)
       (default . _%default195015%_)
       (tab . _%tab194939%_)
       (seed . _%seed194974%_)
       (value . _%value195109%_)
       (size-hint . _%size-hint195265%_)
       (table . _%table194972%_))
     (gx#import-module ':gerbil/runtime/table)))
  (define |[1]#_g202998_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (##list |[1]#_g202997_|)
     #f))
  (define |[1]#_g202999_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g203000_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (##list |[1]#_g202997_|)
     #f))
  (begin
    (define gerbil/runtime/mop~0~types#class-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :class))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type=?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((x required #f (: :class)) (y required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#type-opaque?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f (:~ ##type? :- :t) @contract-type-opaque?-type-1))
          :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-opaque?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#type-extensible?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required
                 #f
                 (:~ ##type? :- :t)
                 @contract-type-extensible?-type-1))
          :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-final?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-abstract?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-struct?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-sealed?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-metaclass?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-system?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-acyclic?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-class-type-descriptor
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type-id required #f ())
           (type-name required #f ())
           (type-super required #f ())
           (precedence-list required #f ())
           (slot-vector required #f ())
           (properties required #f ())
           (constructor required #f ())
           (slot-table required #f ())
           (methods required #f ()))
          :class))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#type-field-list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f ())) (List :symbol)))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-field-list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) (List :symbol)))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-slot-list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) (List :symbol)))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-field-count
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-seal!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :void))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-properties-put!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))
           (key required #f (: :keyword))
           (val required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-type-printable-slots
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) (AList :symbol :fixnum)))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#substruct?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((maybe-sub-struct required #f (: :class))
           (maybe-super-struct required #f (: :class)))
          :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#base-struct
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((all-supers rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-class-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f (: :symbol))
           (name required #f (: :symbol))
           (direct-supers required #f (: (List :class)))
           (direct-slots required #f (: (List :symbol)))
           (properties required #f (: (AList :t :t)))
           (constructor
            required
            #f
            (:~ (? (or not symbol?)) :- :symbol)
            @contract-make-class-type-constructor-1))
          :class))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-precedence-list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) (List :class)))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-class-predicate
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :procedure))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-class-slot-accessor
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (slot required #f (: :symbol)))
          :procedure))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-class-slot-mutator
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (slot required #f (: :symbol)))
          :procedure))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-class-slot-unchecked-accessor
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (slot required #f (: :symbol)))
          :procedure))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-class-slot-unchecked-mutator
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (slot required #f (: :symbol)))
          :procedure))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#not-an-instance
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((object required #f ())
           (class required #f ())
           (slot optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-slot-offset
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (slot required #f (: :symbolic)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-slot-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))
           (obj required #f ())
           (slot required #f (: :symbolic)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-slot-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))
           (obj required #f ())
           (slot required #f (: :symbolic))
           (val required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#slot-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ())
           (slot required #f (: :symbol))
           (E optional #f (: :procedure)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#slot-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ())
           (slot required #f (: :symbol))
           (val required #f ())
           (E optional #f (: :procedure)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#subclass?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((maybe-sub-class required #f (: :class))
           (maybe-super-class required #f (: :class)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#object?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((o required #f ())) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#direct-instance?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (obj required #f ())) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#struct-instance?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (obj required #f ())) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-instance?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (obj required #f ())) :boolean))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#__make-object
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f ()) (k required #f ())) :object))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#object-class
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f (: :object))) :class))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#object-fill!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f (: :object)) (fill required #f ())) :object))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#new-instance
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :object))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-instance
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class)) (args rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#struct-instance-init!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f (: :object)) (args rest #f ())) :void))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-instance-init!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f (: :object)) (args rest #f ())) :void))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#constructor-init!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))
           (kons-id required #f (: :symbol))
           (obj required #f (: :object))
           (args rest #f ()))
          :void))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#struct-copy
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((struct required #f (: :object))) :object))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#struct->list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f (: :object))) List))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class->list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f (: :object))) (Pair :class (PList :keyword :t))))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#call-method
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ()) (id required #f (: :symbol)) (args rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#method-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ()) (id required #f (: :symbol))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#bound-method-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ()) (id required #f (: :symbol))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#checked-bound-method-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ()) (id required #f (: :symbol))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#find-method
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))
           (obj required #f ())
           (id required #f (: :symbol)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#__class-initializer
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f ()) (obj required #f ())) (Maybe :procedure)))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#mixin-find-method
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((mixins required #f ())
           (obj required #f ())
           (id required #f (: :symbol)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#direct-method-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))
           (obj required #f ())
           (id required #f (: :symbol)))
          (Maybe :procedure)))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#mixin-method-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))
           (obj required #f ())
           (id required #f (: :symbol)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#bind-method!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f ())
           (id required #f (: :symbol))
           (proc required #f (: :procedure))
           (rebind? optional #f ()))
          :void))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#make-method-specializer-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g202998_| 'size-hint)
                               |[1]#_g202999_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g203000_| 'seed)
                               |[1]#_g202999_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/mop~0~types#make-method-specializer-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g202998_| 'size-hint)
                               |[1]#_g202999_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g203000_| 'seed)
                               |[1]#_g202999_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/mop~0~types#specialize-class
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#seal-class!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((klass required #f (: :class))) :void))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#next-method
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((subklass required #f (: :class))
           (obj required #f ())
           (id required #f (: :symbol)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#call-next-method
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((subklass required #f (: :class))
           (obj required #f ())
           (id required #f (: :symbol))
           (args rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#__shadow-class
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f ()) (properties optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#type-of
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ())) :symbol))
       '#t
       'lambda))
    (define gerbil/runtime/mop~0~types#class-of
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ())) :class))
       '#t
       'lambda))))
