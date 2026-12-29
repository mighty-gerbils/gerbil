(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g269429_|
    (##structure
     gx#syntax-quote::t
     '::declared-value-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g269430_|
    (gx#core-deserialize-mark
     '(0
       ($%seen269030 . _%$%seen269030269039%_)
       ($%lookup269095 . _%$%lookup269095269105%_)
       ($obj . _%$obj268974%_)
       (results . _%results269054%_)
       (sources . _%sources268976%_)
       ($%sources269093 . _%$%sources269093269101%_)
       ($%sources269029 . _%$%sources269029269037%_)
       (lookup . _%lookup269051%_)
       (seen . _%seen269048%_)
       ($%seen269094 . _%$%seen269094269103%_)
       ($%results269032 . _%$%results269032269043%_)
       ($%results269096 . _%$%results269096269107%_)
       ($%lookup269031 . _%$%lookup269031269041%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g269431_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269430_|)
     #f))
  (define |gxc[1]#_g269432_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g269433_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269430_|)
     #f))
  (define |gxc[1]#_g269434_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g269435_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269430_|)
     #f))
  (define |gxc[1]#_g269436_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269430_|)
     #f))
  (define |gxc[1]#_g269437_|
    (gx#core-deserialize-mark
     '(0 (self . _%self268955%_) (stx . _%stx268840%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g269438_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269437_|)
     #f))
  (define |gxc[1]#_g269439_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g269440_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269437_|)
     #f))
  (define |gxc[1]#_g269441_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g269442_|
    (##structure
     gx#syntax-quote::t
     '::component-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g269443_|
    (gx#core-deserialize-mark
     '(0
       (guards . _%guards267786%_)
       ($%guards267882 . _%$%guards267882267887%_)
       ($%guards267839 . _%$%guards267839267844%_)
       ($obj . _%$obj267784%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g269444_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269443_|)
     #f))
  (define |gxc[1]#_g269445_|
    (gx#core-deserialize-mark
     '(0 (self . _%self267765%_) (stx . _%stx267686%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g269446_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269445_|)
     #f))
  (define |gxc[1]#_g269447_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g269448_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g269445_|)
     #f))
  (begin
    (define gerbil/compiler/contract~0~types#::declared-value-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::declared-value-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g269431_| 'sources)
                               |gxc[1]#_g269432_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g269433_| 'seen)
                               |gxc[1]#_g269434_|
                               'seen:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g269435_| 'lookup)
                               |gxc[1]#_g269434_|
                               'lookup:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g269436_| 'results)
                               |gxc[1]#_g269434_|
                               'results:
                               '()))
                   |gxc[1]#_g269429_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269429_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#query-declared-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g269438_| 'stx)
                               |gxc[1]#_g269432_|
                               '#f
                               '())
                         (list |gxc[1]#_g269439_|
                               |gxc[1]#_g269432_|
                               'sources:
                               (list |gxc[1]#_g269440_| |gxc[1]#_g269441_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(seen required seen: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(lookup required lookup: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(results required results: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#declared-value-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#declared-value-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#query-declared-call-result
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#::component-guards?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269442_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269442_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269442_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269442_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269442_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g269444_| 'guards)
                               |gxc[1]#_g269432_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g269442_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::component-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g269442_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#apply-component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g269446_| 'stx)
                               |gxc[1]#_g269432_|
                               '#f
                               '())
                         (list |gxc[1]#_g269447_|
                               |gxc[1]#_g269432_|
                               'guards:
                               (list |gxc[1]#_g269448_| |gxc[1]#_g269441_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#guard-component-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::component-guards)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
