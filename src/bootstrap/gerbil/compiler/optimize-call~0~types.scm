(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g468438_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468439_|
    (gx#core-deserialize-mark
     '(0
       (specializers . _%specializers463540%_)
       ($obj . _%$obj463538%_)
       ($%declarations463651 . _%$%declarations463651463659%_)
       (sources . _%sources463607%_)
       ($%specializers463595 . _%$%specializers463595463604%_)
       ($%sources463650 . _%$%sources463650463657%_)
       ($%specializers463652 . _%$%specializers463652463661%_)
       ($%sources463593 . _%$%sources463593463600%_)
       ($%declarations463594 . _%$%declarations463594463602%_)
       (declarations . _%declarations463610%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g468440_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468439_|)
     #f))
  (define |gxc[1]#_g468441_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468442_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468439_|)
     #f))
  (define |gxc[1]#_g468443_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468439_|)
     #f))
  (define |gxc[1]#_g468444_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468445_|
    (gx#core-deserialize-mark
     '(0 (self . _%self463519%_) (stx . _%stx463424%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468446_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468445_|)
     #f))
  (define |gxc[1]#_g468447_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468448_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468445_|)
     #f))
  (define |gxc[1]#_g468449_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468450_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468451_|
    (gx#core-deserialize-mark
     '(0
       ($%sources463304 . _%$%sources463304463311%_)
       (projections . _%projections463174%_)
       ($obj . _%$obj463110%_)
       ($%projections463235 . _%$%projections463235463241%_)
       ($%projections463303 . _%$%projections463303463309%_)
       ($%sources463236 . _%$%sources463236463243%_)
       (sources . _%sources463112%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g468452_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468451_|)
     #f))
  (define |gxc[1]#_g468453_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468451_|)
     #f))
  (define |gxc[1]#_g468454_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468451_|)
     #f))
  (define |gxc[1]#_g468455_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468451_|)
     #f))
  (define |gxc[1]#_g468456_|
    (gx#core-deserialize-mark
     '(0 (self . _%self463091%_) (stx . _%stx462959%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468457_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468456_|)
     #f))
  (define |gxc[1]#_g468458_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468459_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468456_|)
     #f))
  (define |gxc[1]#_g468460_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468461_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468462_|
    (gx#core-deserialize-mark
     '(0
       ($%widen?460797 . _%$%widen?460797460806%_)
       ($obj . _%$obj460687%_)
       (sources . _%sources460743%_)
       ($%sources460864 . _%$%sources460864460874%_)
       (changed? . _%changed?460813%_)
       ($%changed?460796 . _%$%changed?460796460804%_)
       ($%guards460865 . _%$%guards460865460876%_)
       (widen? . _%widen?460816%_)
       ($%widen?460863 . _%$%widen?460863460872%_)
       (guards . _%guards460689%_)
       ($%changed?460862 . _%$%changed?460862460870%_)
       ($%sources460798 . _%$%sources460798460808%_)
       ($%guards460799 . _%$%guards460799460810%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g468463_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468462_|)
     #f))
  (define |gxc[1]#_g468464_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468462_|)
     #f))
  (define |gxc[1]#_g468465_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468462_|)
     #f))
  (define |gxc[1]#_g468466_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468462_|)
     #f))
  (define |gxc[1]#_g468467_|
    (gx#core-deserialize-mark
     '(0 (self . _%self460668%_) (stx . _%stx460560%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468468_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468467_|)
     #f))
  (define |gxc[1]#_g468469_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468467_|)
     #f))
  (define |gxc[1]#_g468470_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468471_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468472_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj458873%_)
       (name . _%name458990%_)
       (arm . _%arm458934%_)
       (stricter . _%stricter458998%_)
       (raw . _%raw458992%_)
       (domain . _%domain458875%_)
       (bit . _%bit458996%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g468473_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468472_|)
     #f))
  (define |gxc[1]#_g468474_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468472_|)
     #f))
  (define |gxc[1]#_g468475_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468472_|)
     #f))
  (define |gxc[1]#_g468476_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468472_|)
     #f))
  (define |gxc[1]#_g468477_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468472_|)
     #f))
  (define |gxc[1]#_g468478_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468472_|)
     #f))
  (define |gxc[1]#_g468479_|
    (##structure
     gx#syntax-quote::t
     '::initializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468480_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468481_|
    (gx#core-deserialize-mark
     '(0
       ($%expected441875 . _%$%expected441875441881%_)
       (expected . _%expected441886%_)
       (projections . _%projections441814%_)
       ($obj . _%$obj441812%_)
       ($%projections441934 . _%$%projections441934441941%_)
       ($%expected441933 . _%$%expected441933441939%_)
       ($%projections441876 . _%$%projections441876441883%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g468482_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468481_|)
     #f))
  (define |gxc[1]#_g468483_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468481_|)
     #f))
  (define |gxc[1]#_g468484_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468481_|)
     #f))
  (define |gxc[1]#_g468485_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468481_|)
     #f))
  (define |gxc[1]#_g468486_|
    (gx#core-deserialize-mark
     '(0 (self . _%self441793%_) (stx . _%stx441686%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468487_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468486_|)
     #f))
  (define |gxc[1]#_g468488_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468486_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-call~0~types#apply-optimize-call
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (declarations optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::optimize-call
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468440_| 'sources)
                               |gxc[1]#_g468441_|
                               'sources:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g468442_|
                                'declarations)
                               |gxc[1]#_g468441_|
                               'declarations:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g468443_|
                                'specializers)
                               |gxc[1]#_g468444_|
                               'specializers:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g468438_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468438_|)
       'specializers
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-optimize-call/method
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468446_| 'stx)
                               |gxc[1]#_g468444_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(declarations required declarations: ()))
                         (list |gxc[1]#_g468447_|
                               |gxc[1]#_g468444_|
                               'specializers:
                               (list |gxc[1]#_g468448_| |gxc[1]#_g468449_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#apply-check-return-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (projections optional #f ())
           (sources optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::check-return-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g468452_|
                                'projections)
                               |gxc[1]#_g468444_|
                               'projections:
                               (list |gxc[1]#_g468453_|
                                     (list |gxc[1]#_g468454_|
                                           |gxc[1]#_g468449_|)))
                         (list (gx#datum->syntax |gxc[1]#_g468455_| 'sources)
                               |gxc[1]#_g468444_|
                               'sources:
                               (list |gxc[1]#_g468453_|
                                     (list |gxc[1]#_g468454_|
                                           |gxc[1]#_g468449_|))))
                   |gxc[1]#_g468450_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468450_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#verify-return-types
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468457_| 'stx)
                               |gxc[1]#_g468444_|
                               '#f
                               '())
                         (list |gxc[1]#_g468458_|
                               |gxc[1]#_g468444_|
                               'projections:
                               (list |gxc[1]#_g468459_|
                                     (list |gxc[1]#_g468454_|
                                           |gxc[1]#_g468449_|)))
                         (list |gxc[1]#_g468460_|
                               |gxc[1]#_g468444_|
                               'sources:
                               (list |gxc[1]#_g468459_|
                                     (list |gxc[1]#_g468454_|
                                           |gxc[1]#_g468449_|))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#procedure-argument-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#optimize-parallel-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#declared-value-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((expr required #f ())
           (sources required sources: ())
           (seen required seen: ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468463_| 'changed?)
                               |gxc[1]#_g468441_|
                               'changed?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g468464_| 'widen?)
                               |gxc[1]#_g468441_|
                               'widen?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g468465_| 'sources)
                               |gxc[1]#_g468444_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g468466_| 'guards)
                               |gxc[1]#_g468444_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g468461_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468461_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468468_| 'stx)
                               |gxc[1]#_g468444_|
                               '#f
                               '())
                         (list |gxc[1]#_g468460_|
                               |gxc[1]#_g468444_|
                               'sources:
                               (list |gxc[1]#_g468469_| |gxc[1]#_g468449_|))
                         (list |gxc[1]#_g468470_|
                               |gxc[1]#_g468444_|
                               'guards:
                               (list |gxc[1]#_g468469_| |gxc[1]#_g468449_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#collect-component-guard%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-mutations-and-guards))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#call-specializer?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-call-specializer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468473_| 'name)
                               |gxc[1]#_g468444_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g468474_| 'raw)
                               |gxc[1]#_g468444_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g468475_| 'arm)
                               |gxc[1]#_g468444_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: !fn-arm)))
                         (list (gx#datum->syntax |gxc[1]#_g468476_| 'domain)
                               |gxc[1]#_g468444_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g468477_| 'bit)
                               |gxc[1]#_g468444_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g468478_| 'stricter)
                               |gxc[1]#_g468444_|
                               '#f
                               '()))
                   |gxc[1]#_g468471_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468471_|)
       'domain
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#visible-call-specializers
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call))
           (stx required #f ())
           (name required #f ())
           (rules required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#select-procedure-specializer
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call))
           (stx required #f ())
           (id required #f ())
           (args required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#primitive-initializer?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f (:- ::optimize-call)) (id required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#check-declared-call!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (arm required #f (:- !fn-arm))
           (args required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#lambda-cast-arm
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((proc required #f (:- !lambda))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#cast-source-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (type required #f (:? !type))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#callable-cast-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f (:? !type))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#accepts-positional-arity?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((arm required #f (:- !fn-arm)) (n required #f (:- :fixnum))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#callable-cast-mismatch
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expected-arms required #f (:- List))
           (arms required #f (:- List))
           (require-proof? required #f (:- :boolean)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#quantified-cast-mismatch
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (target required #f (:- !forall))
           (source required #f (:- !forall)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#quantified-call-result
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (arm required #f (:- !fn-arm))
           (args required #f ())
           (tail? required #f ())
           (result required #f ())
           (context required #f ())
           (operand-type required #f ())
           (domain? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#quantified-application-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (type required #f (:- !forall))
           (args required #f ())
           (tail? required #f ())
           (expected optional #f ())
           (infer-operand optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#instantiate-method-implementation
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (source required #f (:- !forall))
           (call required #f (:- !fn-arm)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#check-callable-cast!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expr required #f ())
           (expected-arms required #f (:- List))
           (union optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#fn-union?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f (:? !type))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#check-fn-union-call!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (type required #f (:- !type))
           (args required #f (:- List)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::initializer?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-aliases
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'aliases
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-fuel
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'fuel
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-aliases-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'aliases
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::initializer-fuel-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'fuel
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-aliases
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'aliases
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-fuel
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'fuel
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-aliases-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'aliases
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::initializer-fuel-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468479_|)
       'fuel
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#initializer-unknown!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-write!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (slot required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-escape%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-begin%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-helper!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer))
           (expr required #f ())
           (actuals required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-bulk!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer))
           (proc required #f ())
           (args required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-slot-name
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#initializer-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::initializer)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#apply-check-return-type-begin-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::check-return-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468482_| 'expected)
                               |gxc[1]#_g468441_|
                               'expected:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g468483_|
                                'projections)
                               |gxc[1]#_g468444_|
                               'projections:
                               (list |gxc[1]#_g468484_|
                                     (list |gxc[1]#_g468485_|
                                           |gxc[1]#_g468449_|))))
                   |gxc[1]#_g468480_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g468480_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g468487_| 'stx)
                               |gxc[1]#_g468444_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(expected required expected: ()))
                         (list |gxc[1]#_g468458_|
                               |gxc[1]#_g468444_|
                               'projections:
                               (list |gxc[1]#_g468488_|
                                     (list |gxc[1]#_g468485_|
                                           |gxc[1]#_g468449_|))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#contextual-result-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::contextual-result)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#contextual-result-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::contextual-result)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#check-return-type!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expr required #f ())
           (type required #f ())
           (projections optional #f ()))
          #f))
       '#t
       'lambda))))
