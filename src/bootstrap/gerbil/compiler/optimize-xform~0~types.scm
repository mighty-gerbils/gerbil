(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g302458_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302459_|
    (gx#core-deserialize-mark
     '(0 (self . _%self302255%_) (stx . _%stx302248%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g302460_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g302459_|)
     #f))
  (define |gxc[1]#_g302461_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302462_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302463_|
    (gx#core-deserialize-mark
     '(0 (self . _%self302216%_) (stx . _%stx302211%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g302464_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g302463_|)
     #f))
  (define |gxc[1]#_g302465_|
    (##structure
     gx#syntax-quote::t
     '::inline-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302466_|
    (gx#core-deserialize-mark
     '(0 (self . _%self302181%_) (stx . _%stx302176%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g302467_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g302466_|)
     #f))
  (define |gxc[1]#_g302468_|
    (##structure
     gx#syntax-quote::t
     '::find-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302469_|
    (##structure
     gx#syntax-quote::t
     '::find-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302470_|
    (##structure
     gx#syntax-quote::t
     '::find-var-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302471_|
    (gx#core-deserialize-mark
     '(0 (self . _%self302138%_) (stx . _%stx302133%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g302472_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g302471_|)
     #f))
  (define |gxc[1]#_g302473_|
    (##structure
     gx#syntax-quote::t
     '::collect-runtime-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302474_|
    (gx#core-deserialize-mark
     '(0
       (table . _%table301988%_)
       ($%table302084 . _%$%table302084302089%_)
       ($%table302041 . _%$%table302041302046%_)
       ($obj . _%$obj301986%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g302475_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g302474_|)
     #f))
  (define |gxc[1]#_g302476_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g302477_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g302478_|
    (gx#core-deserialize-mark
     '(0 (self . _%self301967%_) (stx . _%stx301888%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g302479_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g302478_|)
     #f))
  (define |gxc[1]#_g302480_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g302481_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g302478_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302458_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g302460_| 'stx)
                               |gxc[1]#_g302461_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(id required id: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(new-id required new-id: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302462_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302462_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302462_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302462_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302462_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst*
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g302464_| 'stx)
                               |gxc[1]#_g302461_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(subst required subst: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302465_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302465_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302465_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302465_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302465_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-inline-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g302467_| 'stx)
                               |gxc[1]#_g302461_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(subst required subst: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::find-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302468_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-code?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302469_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302470_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302470_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302470_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302470_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302470_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-find-var-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g302472_| 'stx)
                               |gxc[1]#_g302461_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(ids required ids: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302473_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302473_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302473_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302473_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302473_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#make-::collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g302475_| 'table)
                               |gxc[1]#_g302461_|
                               'table:
                               (list |gxc[1]#_g302476_| |gxc[1]#_g302477_|)))
                   |gxc[1]#_g302473_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g302473_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/optimize-xform~0~types#apply-collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g302479_| 'stx)
                               |gxc[1]#_g302461_|
                               '#f
                               '())
                         (list |gxc[1]#_g302480_|
                               |gxc[1]#_g302461_|
                               'table:
                               (list |gxc[1]#_g302481_| |gxc[1]#_g302477_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst*-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst*)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst*-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst*)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#inline-subst-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::inline-subst)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#inline-subst-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::inline-subst)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#collect-runtime-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-runtime-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#collect-runtime-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-runtime-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#find-var-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::find-var-refs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#find-var-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::find-var-refs)) (stx required #f ())) #f))
       '#t
       'lambda))))
