(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g477183_|
    (##structure
     gx#syntax-quote::t
     '::generate-ssxi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g477184_|
    (##structure
     gx#syntax-quote::t
     '::method-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g477185_|
    (gx#core-deserialize-mark
     '(0
       ($%emit473033 . _%$%emit473033473038%_)
       ($%emit473079 . _%$%emit473079473084%_)
       (emit . _%emit472977%_)
       ($obj . _%$obj472975%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g477186_|
    (##structure
     gx#syntax-quote::t
     'emit
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g477185_|)
     #f))
  (define |gxc[1]#_g477187_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g477188_|
    (gx#core-deserialize-mark
     '(0 (self . _%self472956%_) (stx . _%stx472871%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g477189_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g477188_|)
     #f))
  (define |gxc[1]#_g477190_|
    (##structure
     gx#syntax-quote::t
     'emit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g477191_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g477188_|)
     #f))
  (define |gxc[1]#_g477192_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize~0~types#optimize!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())
           (rewrite? optional #f ())
           (method-modules optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#load-adjacent-ssxi!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((provider required #f (:- :string)) (id required #f (:- :symbol)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#read-ssxi!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (:- :string)) (id required #f (:- :symbol))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#write-ssxi
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f (:- :symbol))
           (records required #f ())
           (port required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#check-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (generate-specializers? required #f ())
           (sources optional #f ())
           (emit-method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#optimize-checked-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (sources optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#::generate-ssxi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g477183_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g477184_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations-emit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g477184_|)
       'emit
       '#t
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations-unchecked-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g477184_|)
       'emit
       '#t
       '#f))
    (define gerbil/compiler/optimize~0~types#&::method-declarations-emit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g477184_|)
       'emit
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#&::method-declarations-unchecked-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g477184_|)
       'emit
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#make-::method-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g477186_| 'emit)
                               |gxc[1]#_g477187_|
                               'emit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g477184_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize~0~types#::method-declarations-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g477184_|)
       'emit
       '#t
       '#t))
    (define gerbil/compiler/optimize~0~types#collect-method-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g477189_| 'stx)
                               |gxc[1]#_g477187_|
                               '#f
                               '())
                         (list |gxc[1]#_g477190_|
                               |gxc[1]#_g477187_|
                               'emit:
                               (list |gxc[1]#_g477191_| |gxc[1]#_g477192_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize~0~types#collect-method-declaration%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::method-declarations)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
