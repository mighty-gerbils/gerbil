(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g440009_|
    (##structure
     gx#syntax-quote::t
     '::optimize-annotated
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g440010_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-repr
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g440011_|
    (##structure
     gx#syntax-quote::t
     '::push-match-vars
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g440012_|
    (gx#core-deserialize-mark
     '(0 (self . _%self436662%_) (stx . _%stx436655%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g440013_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g440012_|)
     #f))
  (define |gxc[1]#_g440014_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-ann~0~types#::optimize-annotated?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440009_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#::generate-runtime-repr?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440010_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#::push-match-vars?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#::push-match-vars-vars
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'vars
       '#t
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#::push-match-vars-K
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'K
       '#t
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#::push-match-vars-vars-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'vars
       '#t
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#::push-match-vars-K-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'K
       '#t
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#&::push-match-vars-vars
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'vars
       '#f
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#&::push-match-vars-K
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'K
       '#f
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#&::push-match-vars-vars-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'vars
       '#f
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#&::push-match-vars-K-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g440011_|)
       'K
       '#f
       '#f))
    (define gerbil/compiler/optimize-ann~0~types#apply-push-match-vars
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g440013_| 'stx)
                               |gxc[1]#_g440014_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(vars required vars: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(K required K: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-ann~0~types#push-match-vars-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::push-match-vars)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-ann~0~types#push-match-vars-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::push-match-vars)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-ann~0~types#push-match-vars-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::push-match-vars)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-ann~0~types#push-match-vars-stop
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::push-match-vars)) (stx required #f ())) #f))
       '#t
       'lambda))))
