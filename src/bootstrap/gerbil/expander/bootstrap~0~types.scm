(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g258381_|
    (##structure
     gx#syntax-quote::t
     '__syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g258382_|
    (##structure
     gx#syntax-quote::t
     '__core-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g258383_|
    (##structure
     gx#syntax-quote::t
     '__core-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g258384_|
    (##structure
     gx#syntax-quote::t
     '__core-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/bootstrap~0~types#__raise-syntax-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((where required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/bootstrap~0~types#__syntax?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__syntax-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__syntax-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__syntax-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__syntax-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__syntax-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__syntax-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__syntax-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__syntax-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258381_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258382_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-expression-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-expression-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-expression-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-expression-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-expression-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-expression-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-expression-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-expression-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258383_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#&__core-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g258384_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/bootstrap~0~types#__core-bound-id?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (is? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/bootstrap~0~types#__core-bind-syntax!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (e required #f ()) (make optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/bootstrap~0~types#__SRC
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((e required #f ()) (src-stx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/bootstrap~0~types#__check-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ()) (k required #f (: :fixnum))) #f))
       '#t
       'lambda))
    (define gerbil/expander/bootstrap~0~types#__values-rest
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((obj required #f ()) (k required #f (: :fixnum))) #f))
       '#t
       'lambda))
    (define gerbil/expander/bootstrap~0~types#__compile-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (detail optional #f ())) #f))
       '#t
       'lambda))))
