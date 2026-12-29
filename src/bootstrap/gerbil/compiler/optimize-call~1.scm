(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g468489_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468490_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468491_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468492_|
    (##structure
     gx#syntax-quote::t
     'make-::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468493_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468494_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468495_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468496_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468497_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468498_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468499_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468500_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468501_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468502_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468503_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468504_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468505_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-unchecked-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468506_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468507_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468510_|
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
  (define |gxc[1]#_g468511_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468510_|)
     #f))
  (define |gxc[1]#_g468513_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468510_|)
     #f))
  (define |gxc[1]#_g468515_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468510_|)
     #f))
  (define |gxc[1]#_g468520_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468510_|)
     #f))
  (define |gxc[1]#_g468522_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468510_|)
     #f))
  (define |gxc[1]#_g468528_|
    (gx#core-deserialize-mark
     '(0 (self . _%self463519%_) (stx . _%stx463424%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468529_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468528_|)
     #f))
  (define |gxc[1]#_g468531_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468528_|)
     #f))
  (define |gxc[1]#_g468534_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468535_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468536_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468537_|
    (##structure
     gx#syntax-quote::t
     'make-::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468538_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468539_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468540_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468541_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468542_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468543_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468544_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468545_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468546_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-unchecked-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468547_|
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
  (define |gxc[1]#_g468548_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468547_|)
     #f))
  (define |gxc[1]#_g468549_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468547_|)
     #f))
  (define |gxc[1]#_g468552_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468547_|)
     #f))
  (define |gxc[1]#_g468556_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468547_|)
     #f))
  (define |gxc[1]#_g468563_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468547_|)
     #f))
  (define |gxc[1]#_g468580_|
    (gx#core-deserialize-mark
     '(0 (self . _%self463091%_) (stx . _%stx462959%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468581_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468580_|)
     #f))
  (define |gxc[1]#_g468583_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468580_|)
     #f))
  (define |gxc[1]#_g468593_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468594_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutable-type-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468595_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468596_|
    (##structure
     gx#syntax-quote::t
     'make-::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468597_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468598_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468599_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468600_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468601_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468602_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468603_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468604_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468605_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468606_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468607_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468608_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468609_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468610_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468611_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468612_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468613_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468616_|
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
  (define |gxc[1]#_g468617_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468616_|)
     #f))
  (define |gxc[1]#_g468619_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468616_|)
     #f))
  (define |gxc[1]#_g468621_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468616_|)
     #f))
  (define |gxc[1]#_g468623_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468616_|)
     #f))
  (define |gxc[1]#_g468628_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468616_|)
     #f))
  (define |gxc[1]#_g468630_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468616_|)
     #f))
  (define |gxc[1]#_g468642_|
    (gx#core-deserialize-mark
     '(0 (self . _%self460668%_) (stx . _%stx460560%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468643_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468642_|)
     #f))
  (define |gxc[1]#_g468645_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468642_|)
     #f))
  (define |gxc[1]#_g468652_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468653_|
    (##structure
     gx#syntax-quote::t
     'call-specializer::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468654_|
    (##structure
     gx#syntax-quote::t
     'make-call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468655_|
    (##structure
     gx#syntax-quote::t
     'call-specializer?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468656_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468657_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468658_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468659_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468660_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468661_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468662_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468663_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468664_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468665_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468666_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468667_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468668_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468669_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468670_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468671_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468672_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468673_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468674_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468675_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468676_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468677_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468678_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468679_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468680_|
    (##structure
     gx#syntax-quote::t
     '!fn-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468681_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468684_|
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
  (define |gxc[1]#_g468685_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468687_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468689_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468691_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468693_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468695_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468700_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468702_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468684_|)
     #f))
  (define |gxc[1]#_g468760_|
    (##structure
     gx#syntax-quote::t
     '::initializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468761_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468762_|
    (##structure
     gx#syntax-quote::t
     '::initializer::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468763_|
    (##structure
     gx#syntax-quote::t
     'make-::initializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468764_|
    (##structure
     gx#syntax-quote::t
     '::initializer?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468765_|
    (##structure
     gx#syntax-quote::t
     '::initializer-aliases
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468766_|
    (##structure
     gx#syntax-quote::t
     '::initializer-state
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468767_|
    (##structure
     gx#syntax-quote::t
     '::initializer-klass
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468768_|
    (##structure
     gx#syntax-quote::t
     '::initializer-setters
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468769_|
    (##structure
     gx#syntax-quote::t
     '::initializer-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468770_|
    (##structure
     gx#syntax-quote::t
     '::initializer-fuel
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468771_|
    (##structure
     gx#syntax-quote::t
     '::initializer-aliases-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468772_|
    (##structure
     gx#syntax-quote::t
     '::initializer-state-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468773_|
    (##structure
     gx#syntax-quote::t
     '::initializer-klass-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468774_|
    (##structure
     gx#syntax-quote::t
     '::initializer-setters-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468775_|
    (##structure
     gx#syntax-quote::t
     '::initializer-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468776_|
    (##structure
     gx#syntax-quote::t
     '::initializer-fuel-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468777_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-aliases
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468778_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-state
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468779_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-klass
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468780_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-setters
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468781_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468782_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-fuel
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468783_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-aliases-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468784_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-state-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468785_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-klass-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468786_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-setters-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468787_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468788_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-fuel-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468828_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468829_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468830_|
    (##structure
     gx#syntax-quote::t
     'make-::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468831_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468832_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468833_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468834_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468835_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468836_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468837_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468838_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468839_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g468840_|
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
  (define |gxc[1]#_g468841_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468840_|)
     #f))
  (define |gxc[1]#_g468842_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468840_|)
     #f))
  (define |gxc[1]#_g468845_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468840_|)
     #f))
  (define |gxc[1]#_g468847_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468840_|)
     #f))
  (define |gxc[1]#_g468854_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468840_|)
     #f))
  (define |gxc[1]#_g468863_|
    (gx#core-deserialize-mark
     '(0 (self . _%self441793%_) (stx . _%stx441686%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g468864_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468863_|)
     #f))
  (define |gxc[1]#_g468866_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g468863_|)
     #f))
  (begin
    (define |gxc[:0:]#::optimize-call|
      (let ((__obj467610
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj467610
         'gxc#::optimize-call::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj467610 '::optimize-call '3 '#f '#f)
        (##unchecked-structure-set! __obj467610 |gxc[1]#_g468489_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj467610
         '(sources declarations specializers)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467610
         '(sources declarations specializers)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467610
         (cons |gxc[1]#_g468490_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj467610 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj467610 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj467610 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj467610 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj467610 |gxc[1]#_g468491_| '4 '#f '#f)
        (##unchecked-structure-set! __obj467610 |gxc[1]#_g468492_| '15 '#f '#f)
        (##unchecked-structure-set! __obj467610 |gxc[1]#_g468493_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj467610
         (cons (cons 'sources |gxc[1]#_g468494_|)
               (cons (cons 'declarations |gxc[1]#_g468495_|)
                     (cons (cons 'specializers |gxc[1]#_g468496_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467610
         (cons (cons 'sources |gxc[1]#_g468497_|)
               (cons (cons 'declarations |gxc[1]#_g468498_|)
                     (cons (cons 'specializers |gxc[1]#_g468499_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467610
         (cons (cons 'sources |gxc[1]#_g468500_|)
               (cons (cons 'declarations |gxc[1]#_g468501_|)
                     (cons (cons 'specializers |gxc[1]#_g468502_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467610
         (cons (cons 'sources |gxc[1]#_g468503_|)
               (cons (cons 'declarations |gxc[1]#_g468504_|)
                     (cons (cons 'specializers |gxc[1]#_g468505_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467610
         (cons (cons 'specializers |gxc[1]#_g468506_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467610
         (cons (cons 'specializers
                     (list |gxc[1]#_g468507_| |gxc[1]#_g468506_|))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj467610 '() '22 '#f '#f)
        __obj467610))
    (define |gxc[:0:]#@make-::optimize-call|
      (let ((__tmp468517
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::optimize-call)))
            (__tmp468516
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::optimize-call)))
            (__tmp468508
             (cons 'sources:
                   (cons (cons (let ((__tmp468509 |gxc[1]#_g468511_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468509
                                  'sources
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'declarations:
                               (cons (cons (let ((__tmp468512
                                                  |gxc[1]#_g468513_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468512
                                              'declarations
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'specializers:
                                           (cons (cons (let ((__tmp468514
                                                              |gxc[1]#_g468515_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp468514
                                                          'specializers
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468517
         __tmp468516
         __tmp468508)))
    (define |gxc[:0:]#@::optimize-call-specializers-set!|
      (let ((__tmp468525
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '::optimize-call-specializers-set!)))
            (__tmp468524
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::optimize-call-unchecked-specializers-set!)))
            (__tmp468518
             (cons (cons (let ((__tmp468519 |gxc[1]#_g468520_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468519 '$obj '#f '#f))
                         (cons (let ((__tmp468521 |gxc[1]#_g468522_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468521 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (cons (let ((__tmp468523 |gxc[1]#_g468515_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468523
                                  'specializers
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468525
         __tmp468524
         __tmp468518)))
    (define |gxc[:0:]#@apply-optimize-call/method|
      (let ((__tmp468533
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-optimize-call/method)))
            (__tmp468532
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-optimize-call/method)))
            (__tmp468526
             (cons (let ((__tmp468527 |gxc[1]#_g468529_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp468527 'stx '#f '#f))
                   (cons 'declarations:
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'declarations))
                               (cons 'specializers:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'specializers))
                                                 (cons (let ((__tmp468530
                                                              |gxc[1]#_g468531_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp468530
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g468506_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468533
         __tmp468532
         __tmp468526)))
    (define |gxc[:0:]#::check-return-type|
      (let ((__obj467614
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj467614
         'gxc#::check-return-type::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         '::check-return-type
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj467614 |gxc[1]#_g468534_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj467614
         '(projections sources)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         '(projections sources)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         (cons |gxc[1]#_g468535_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj467614 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj467614 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj467614 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj467614 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj467614 |gxc[1]#_g468536_| '4 '#f '#f)
        (##unchecked-structure-set! __obj467614 |gxc[1]#_g468537_| '15 '#f '#f)
        (##unchecked-structure-set! __obj467614 |gxc[1]#_g468538_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj467614
         (cons (cons 'projections |gxc[1]#_g468539_|)
               (cons (cons 'sources |gxc[1]#_g468540_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         (cons (cons 'projections |gxc[1]#_g468541_|)
               (cons (cons 'sources |gxc[1]#_g468542_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         (cons (cons 'projections |gxc[1]#_g468543_|)
               (cons (cons 'sources |gxc[1]#_g468544_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         (cons (cons 'projections |gxc[1]#_g468545_|)
               (cons (cons 'sources |gxc[1]#_g468546_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         (cons (cons 'sources (list |gxc[1]#_g468548_| |gxc[1]#_g468506_|))
               (cons (cons 'projections
                           (list |gxc[1]#_g468548_| |gxc[1]#_g468506_|))
                     '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467614
         (cons (cons 'sources
                     (list |gxc[1]#_g468549_|
                           (list |gxc[1]#_g468548_| |gxc[1]#_g468506_|)))
               (cons (cons 'projections
                           (list |gxc[1]#_g468549_|
                                 (list |gxc[1]#_g468548_| |gxc[1]#_g468506_|)))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj467614 '() '22 '#f '#f)
        __obj467614))
    (define |gxc[:0:]#@make-::check-return-type|
      (let ((__tmp468560
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::check-return-type)))
            (__tmp468559
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::check-return-type)))
            (__tmp468550
             (cons 'projections:
                   (cons (cons (let ((__tmp468551 |gxc[1]#_g468552_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468551
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp468553 |gxc[1]#_g468549_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp468553
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp468554
                                                        |gxc[1]#_g468548_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp468554
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         (cons 'sources:
                               (cons (cons (let ((__tmp468555
                                                  |gxc[1]#_g468556_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468555
                                              'sources
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp468557
                                                        |gxc[1]#_g468549_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp468557
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp468558
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g468548_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp468558 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468560
         __tmp468559
         __tmp468550)))
    (define |gxc[:0:]#@::check-return-type-projections-set!|
      (let ((__tmp468569
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::check-return-type-projections-set!)))
            (__tmp468568
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::check-return-type-unchecked-projections-set!)))
            (__tmp468561
             (cons (cons (let ((__tmp468562 |gxc[1]#_g468563_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468562 '$obj '#f '#f))
                         (cons (let ((__tmp468564 |gxc[1]#_g468549_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468564 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (cons (let ((__tmp468565 |gxc[1]#_g468552_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468565
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp468566 |gxc[1]#_g468549_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp468566
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp468567
                                                        |gxc[1]#_g468548_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp468567
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468569
         __tmp468568
         __tmp468561)))
    (define |gxc[:0:]#@::check-return-type-sources-set!|
      (let ((__tmp468577
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '::check-return-type-sources-set!)))
            (__tmp468576
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::check-return-type-unchecked-sources-set!)))
            (__tmp468570
             (cons (cons (let ((__tmp468571 |gxc[1]#_g468563_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468571 '$obj '#f '#f))
                         (cons (let ((__tmp468572 |gxc[1]#_g468549_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468572 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (cons (let ((__tmp468573 |gxc[1]#_g468556_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468573
                                  'sources
                                  '#f
                                  '#f))
                               (cons (let ((__tmp468574 |gxc[1]#_g468549_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp468574
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp468575
                                                        |gxc[1]#_g468548_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp468575
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468577
         __tmp468576
         __tmp468570)))
    (define |gxc[:0:]#@verify-return-types|
      (let ((__tmp468586
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-return-types)))
            (__tmp468585
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-return-types)))
            (__tmp468578
             (cons (let ((__tmp468579 |gxc[1]#_g468581_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp468579 'stx '#f '#f))
                   (cons 'projections:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'projections))
                                     (cons (let ((__tmp468582
                                                  |gxc[1]#_g468583_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468582
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons |gxc[1]#_g468548_|
                                                       (cons |gxc[1]#_g468506_|
                                                             '()))
                                                 '())))
                               (cons 'sources:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'sources))
                                                 (cons (let ((__tmp468584
                                                              |gxc[1]#_g468583_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp468584
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons (cons |gxc[1]#_g468548_|
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons |gxc[1]#_g468506_| '()))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468586
         __tmp468585
         __tmp468578)))
    (define |gxc[:0:]#@procedure-argument-source|
      (let ((__tmp468589
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'procedure-argument-source)))
            (__tmp468588
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__procedure-argument-source)))
            (__tmp468587
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468589
         __tmp468588
         __tmp468587)))
    (define |gxc[:0:]#@optimize-parallel-let%|
      (let ((__tmp468592
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'optimize-parallel-let%)))
            (__tmp468591
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__optimize-parallel-let%)))
            (__tmp468590
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468592
         __tmp468591
         __tmp468590)))
    (define |gxc[:0:]#::collect-mutations-and-guards|
      (let ((__obj467617
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj467617
         'gxc#::collect-mutations-and-guards::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467617
         '::collect-mutations-and-guards
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj467617 |gxc[1]#_g468593_| '5 '#f '#f)
        (##unchecked-structure-set! __obj467617 '(sources guards) '7 '#f '#f)
        (##unchecked-structure-set!
         __obj467617
         '(changed? widen? sources guards)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467617
         (cons |gxc[1]#_g468594_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj467617 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj467617 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj467617 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj467617 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj467617 |gxc[1]#_g468595_| '4 '#f '#f)
        (##unchecked-structure-set! __obj467617 |gxc[1]#_g468596_| '15 '#f '#f)
        (##unchecked-structure-set! __obj467617 |gxc[1]#_g468597_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj467617
         (cons (cons 'sources |gxc[1]#_g468598_|)
               (cons (cons 'guards |gxc[1]#_g468599_|)
                     (cons (cons 'changed? |gxc[1]#_g468600_|)
                           (cons (cons 'widen? |gxc[1]#_g468601_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467617
         (cons (cons 'sources |gxc[1]#_g468602_|)
               (cons (cons 'guards |gxc[1]#_g468603_|)
                     (cons (cons 'changed? |gxc[1]#_g468604_|)
                           (cons (cons 'widen? |gxc[1]#_g468605_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467617
         (cons (cons 'sources |gxc[1]#_g468606_|)
               (cons (cons 'guards |gxc[1]#_g468607_|)
                     (cons (cons 'changed? |gxc[1]#_g468608_|)
                           (cons (cons 'widen? |gxc[1]#_g468609_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467617
         (cons (cons 'sources |gxc[1]#_g468610_|)
               (cons (cons 'guards |gxc[1]#_g468611_|)
                     (cons (cons 'changed? |gxc[1]#_g468612_|)
                           (cons (cons 'widen? |gxc[1]#_g468613_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467617
         (cons (cons 'guards |gxc[1]#_g468506_|)
               (cons (cons 'sources |gxc[1]#_g468506_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467617
         (cons (cons 'guards (list |gxc[1]#_g468507_| |gxc[1]#_g468506_|))
               (cons (cons 'sources
                           (list |gxc[1]#_g468507_| |gxc[1]#_g468506_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj467617 '() '22 '#f '#f)
        __obj467617))
    (define |gxc[:0:]#@make-::collect-mutations-and-guards|
      (let ((__tmp468625
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::collect-mutations-and-guards)))
            (__tmp468624
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__make-::collect-mutations-and-guards)))
            (__tmp468614
             (cons 'changed?:
                   (cons (cons (let ((__tmp468615 |gxc[1]#_g468617_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468615
                                  'changed?
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'widen?:
                               (cons (cons (let ((__tmp468618
                                                  |gxc[1]#_g468619_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468618
                                              'widen?
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'sources:
                                           (cons (cons (let ((__tmp468620
                                                              |gxc[1]#_g468621_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp468620
                                                          'sources
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons 'guards:
                                                       (cons (cons (let ((__tmp468622
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  |gxc[1]#_g468623_|))
                             (declare (not safe))
                             (gx#datum->syntax__% __tmp468622 'guards '#f '#f))
                           (cons (let ()
                                   (declare (not safe))
                                   (gx#datum->syntax__0 '#f ':))
                                 (cons (let ()
                                         (declare (not safe))
                                         (gx#datum->syntax__0 '#f 'HashTable))
                                       '())))
                     '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468625
         __tmp468624
         __tmp468614)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-sources-set!|
      (let ((__tmp468633
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-sources-set!)))
            (__tmp468632
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-sources-set!)))
            (__tmp468626
             (cons (cons (let ((__tmp468627 |gxc[1]#_g468628_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468627 '$obj '#f '#f))
                         (cons (let ((__tmp468629 |gxc[1]#_g468630_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468629 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp468631 |gxc[1]#_g468621_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468631
                                  'sources
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468633
         __tmp468632
         __tmp468626)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-guards-set!|
      (let ((__tmp468639
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-guards-set!)))
            (__tmp468638
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-guards-set!)))
            (__tmp468634
             (cons (cons (let ((__tmp468635 |gxc[1]#_g468628_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468635 '$obj '#f '#f))
                         (cons (let ((__tmp468636 |gxc[1]#_g468630_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468636 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp468637 |gxc[1]#_g468623_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468637
                                  'guards
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468639
         __tmp468638
         __tmp468634)))
    (define |gxc[:0:]#@collect-mutations-and-guards|
      (let ((__tmp468648
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-mutations-and-guards)))
            (__tmp468647
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-mutations-and-guards)))
            (__tmp468640
             (cons (let ((__tmp468641 |gxc[1]#_g468643_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp468641 'stx '#f '#f))
                   (cons 'sources:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'sources))
                                     (cons (let ((__tmp468644
                                                  |gxc[1]#_g468645_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468644
                                              ':
                                              '#f
                                              '#f))
                                           (cons |gxc[1]#_g468506_| '())))
                               (cons 'guards:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'guards))
                                                 (cons (let ((__tmp468646
                                                              |gxc[1]#_g468645_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp468646
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g468506_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468648
         __tmp468647
         __tmp468640)))
    (define |gxc[:0:]#@collect-component-guard%|
      (let ((__tmp468651
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-component-guard%)))
            (__tmp468650
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-component-guard%)))
            (__tmp468649
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468651
         __tmp468650
         __tmp468649)))
    (define |gxc[:0:]#call-specializer|
      (let ((__obj467629
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj467629
         'gxc#call-specializer::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj467629 'call-specializer '3 '#f '#f)
        (##unchecked-structure-set! __obj467629 |gxc[1]#_g468652_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj467629
         '(name raw arm domain bit stricter)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467629
         '(name raw arm domain bit stricter)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj467629 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj467629 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj467629 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj467629 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj467629 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj467629 |gxc[1]#_g468653_| '4 '#f '#f)
        (##unchecked-structure-set! __obj467629 |gxc[1]#_g468654_| '15 '#f '#f)
        (##unchecked-structure-set! __obj467629 |gxc[1]#_g468655_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj467629
         (cons (cons 'name |gxc[1]#_g468656_|)
               (cons (cons 'raw |gxc[1]#_g468657_|)
                     (cons (cons 'arm |gxc[1]#_g468658_|)
                           (cons (cons 'domain |gxc[1]#_g468659_|)
                                 (cons (cons 'bit |gxc[1]#_g468660_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g468661_|)
                                             '()))))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467629
         (cons (cons 'name |gxc[1]#_g468662_|)
               (cons (cons 'raw |gxc[1]#_g468663_|)
                     (cons (cons 'arm |gxc[1]#_g468664_|)
                           (cons (cons 'domain |gxc[1]#_g468665_|)
                                 (cons (cons 'bit |gxc[1]#_g468666_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g468667_|)
                                             '()))))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467629
         (cons (cons 'name |gxc[1]#_g468668_|)
               (cons (cons 'raw |gxc[1]#_g468669_|)
                     (cons (cons 'arm |gxc[1]#_g468670_|)
                           (cons (cons 'domain |gxc[1]#_g468671_|)
                                 (cons (cons 'bit |gxc[1]#_g468672_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g468673_|)
                                             '()))))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467629
         (cons (cons 'name |gxc[1]#_g468674_|)
               (cons (cons 'raw |gxc[1]#_g468675_|)
                     (cons (cons 'arm |gxc[1]#_g468676_|)
                           (cons (cons 'domain |gxc[1]#_g468677_|)
                                 (cons (cons 'bit |gxc[1]#_g468678_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g468679_|)
                                             '()))))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467629
         (cons (cons 'arm |gxc[1]#_g468680_|)
               (cons (cons 'domain |gxc[1]#_g468681_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467629
         (cons (cons 'arm (list |gxc[1]#_g468507_| |gxc[1]#_g468680_|))
               (cons (cons 'domain
                           (list |gxc[1]#_g468507_| |gxc[1]#_g468681_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj467629 '() '22 '#f '#f)
        __obj467629))
    (define |gxc[:0:]#@make-call-specializer|
      (let ((__tmp468697
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-call-specializer)))
            (__tmp468696
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-call-specializer)))
            (__tmp468682
             (cons (let ((__tmp468683 |gxc[1]#_g468685_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp468683 'name '#f '#f))
                   (cons (let ((__tmp468686 |gxc[1]#_g468687_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468686 'raw '#f '#f))
                         (cons (cons (let ((__tmp468688 |gxc[1]#_g468689_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp468688
                                        'arm
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!fn-arm))
                                                 '())))
                               (cons (cons (let ((__tmp468690
                                                  |gxc[1]#_g468691_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468690
                                              'domain
                                              '#f
                                              '#f))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'List))
                                                       '())))
                                     (cons (let ((__tmp468692
                                                  |gxc[1]#_g468693_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468692
                                              'bit
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp468694
                                                        |gxc[1]#_g468695_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp468694
                                                    'stricter
                                                    '#f
                                                    '#f))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468697
         __tmp468696
         __tmp468682)))
    (define |gxc[:0:]#@call-specializer-arm-set!|
      (let ((__tmp468705
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-arm-set!)))
            (__tmp468704
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-arm-set!)))
            (__tmp468698
             (cons (cons (let ((__tmp468699 |gxc[1]#_g468700_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468699 '$obj '#f '#f))
                         (cons (let ((__tmp468701 |gxc[1]#_g468702_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468701 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp468703 |gxc[1]#_g468689_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468703
                                  'arm
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!fn-arm))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468705
         __tmp468704
         __tmp468698)))
    (define |gxc[:0:]#@call-specializer-domain-set!|
      (let ((__tmp468711
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-domain-set!)))
            (__tmp468710
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-domain-set!)))
            (__tmp468706
             (cons (cons (let ((__tmp468707 |gxc[1]#_g468700_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468707 '$obj '#f '#f))
                         (cons (let ((__tmp468708 |gxc[1]#_g468702_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468708 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp468709 |gxc[1]#_g468691_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468709
                                  'domain
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468711
         __tmp468710
         __tmp468706)))
    (define |gxc[:0:]#@visible-call-specializers|
      (let ((__tmp468714
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'visible-call-specializers)))
            (__tmp468713
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__visible-call-specializers)))
            (__tmp468712
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'name))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'rules))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468714
         __tmp468713
         __tmp468712)))
    (define |gxc[:0:]#@select-procedure-specializer|
      (let ((__tmp468717
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'select-procedure-specializer)))
            (__tmp468716
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__select-procedure-specializer)))
            (__tmp468715
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'id))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'args))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468717
         __tmp468716
         __tmp468715)))
    (define |gxc[:0:]#@primitive-initializer?|
      (let ((__tmp468720
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'primitive-initializer?)))
            (__tmp468719
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__primitive-initializer?)))
            (__tmp468718
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'ctx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'id))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468720
         __tmp468719
         __tmp468718)))
    (define |gxc[:0:]#@check-declared-call!|
      (let ((__tmp468723
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-declared-call!)))
            (__tmp468722
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-declared-call!)))
            (__tmp468721
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'arm))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!fn-arm))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468723
         __tmp468722
         __tmp468721)))
    (define |gxc[:0:]#@lambda-cast-arm|
      (let ((__tmp468726
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'lambda-cast-arm)))
            (__tmp468725
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__lambda-cast-arm)))
            (__tmp468724
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'proc))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!lambda))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468726
         __tmp468725
         __tmp468724)))
    (define |gxc[:0:]#@cast-source-arms|
      (let ((__tmp468729
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'cast-source-arms)))
            (__tmp468728
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__cast-source-arms)))
            (__tmp468727
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '!type))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468729
         __tmp468728
         __tmp468727)))
    (define |gxc[:0:]#@callable-cast-arms|
      (let ((__tmp468732
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-arms)))
            (__tmp468731
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-arms)))
            (__tmp468730
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'type))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':?))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!type))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468732
         __tmp468731
         __tmp468730)))
    (define |gxc[:0:]#@accepts-positional-arity?|
      (let ((__tmp468735
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'accepts-positional-arity?)))
            (__tmp468734
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__accepts-positional-arity?)))
            (__tmp468733
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'arm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!fn-arm))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'n))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468735
         __tmp468734
         __tmp468733)))
    (define |gxc[:0:]#@callable-cast-mismatch|
      (let ((__tmp468738
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-mismatch)))
            (__tmp468737
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-mismatch)))
            (__tmp468736
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'expected-arms))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'arms))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'require-proof?))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':-))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':boolean))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468738
         __tmp468737
         __tmp468736)))
    (define |gxc[:0:]#@quantified-cast-mismatch|
      (let ((__tmp468741
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-cast-mismatch)))
            (__tmp468740
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-cast-mismatch)))
            (__tmp468739
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'target))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'source))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!forall))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468741
         __tmp468740
         __tmp468739)))
    (define |gxc[:0:]#@quantified-call-result|
      (let ((__tmp468744
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-call-result)))
            (__tmp468743
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-call-result)))
            (__tmp468742
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'arm))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!fn-arm))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'tail?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'result))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'context))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'operand-type))
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'domain?))
                           (cons '#f '()))
                     '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468744
         __tmp468743
         __tmp468742)))
    (define |gxc[:0:]#@quantified-application-type|
      (let ((__tmp468747
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-application-type)))
            (__tmp468746
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-application-type)))
            (__tmp468745
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'tail?))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'expected))
                                                 (cons '#f '()))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'infer-operand))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'apply-basic-expression-type))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468747
         __tmp468746
         __tmp468745)))
    (define |gxc[:0:]#@instantiate-method-implementation|
      (let ((__tmp468750
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'instantiate-method-implementation)))
            (__tmp468749
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__instantiate-method-implementation)))
            (__tmp468748
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'source))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'call))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!fn-arm))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468750
         __tmp468749
         __tmp468748)))
    (define |gxc[:0:]#@check-callable-cast!|
      (let ((__tmp468753
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-callable-cast!)))
            (__tmp468752
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-callable-cast!)))
            (__tmp468751
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'expected-arms))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'union))
                                           (cons '#f '()))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468753
         __tmp468752
         __tmp468751)))
    (define |gxc[:0:]#@fn-union?|
      (let ((__tmp468756
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fn-union?)))
            (__tmp468755
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fn-union?)))
            (__tmp468754
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'type))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':?))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!type))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468756
         __tmp468755
         __tmp468754)))
    (define |gxc[:0:]#@check-fn-union-call!|
      (let ((__tmp468759
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-fn-union-call!)))
            (__tmp468758
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-fn-union-call!)))
            (__tmp468757
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '!type))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'args))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468759
         __tmp468758
         __tmp468757)))
    (define |gxc[:0:]#::initializer|
      (let ((__obj467652
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj467652
         'gxc#::initializer::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj467652 '::initializer '3 '#f '#f)
        (##unchecked-structure-set! __obj467652 |gxc[1]#_g468760_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj467652
         '(aliases state klass setters sources fuel)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467652
         '(aliases state klass setters sources fuel)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467652
         (cons |gxc[1]#_g468761_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj467652 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj467652 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj467652 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj467652 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj467652 |gxc[1]#_g468762_| '4 '#f '#f)
        (##unchecked-structure-set! __obj467652 |gxc[1]#_g468763_| '15 '#f '#f)
        (##unchecked-structure-set! __obj467652 |gxc[1]#_g468764_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj467652
         (cons (cons 'aliases |gxc[1]#_g468765_|)
               (cons (cons 'state |gxc[1]#_g468766_|)
                     (cons (cons 'klass |gxc[1]#_g468767_|)
                           (cons (cons 'setters |gxc[1]#_g468768_|)
                                 (cons (cons 'sources |gxc[1]#_g468769_|)
                                       (cons (cons 'fuel |gxc[1]#_g468770_|)
                                             '()))))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467652
         (cons (cons 'aliases |gxc[1]#_g468771_|)
               (cons (cons 'state |gxc[1]#_g468772_|)
                     (cons (cons 'klass |gxc[1]#_g468773_|)
                           (cons (cons 'setters |gxc[1]#_g468774_|)
                                 (cons (cons 'sources |gxc[1]#_g468775_|)
                                       (cons (cons 'fuel |gxc[1]#_g468776_|)
                                             '()))))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467652
         (cons (cons 'aliases |gxc[1]#_g468777_|)
               (cons (cons 'state |gxc[1]#_g468778_|)
                     (cons (cons 'klass |gxc[1]#_g468779_|)
                           (cons (cons 'setters |gxc[1]#_g468780_|)
                                 (cons (cons 'sources |gxc[1]#_g468781_|)
                                       (cons (cons 'fuel |gxc[1]#_g468782_|)
                                             '()))))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467652
         (cons (cons 'aliases |gxc[1]#_g468783_|)
               (cons (cons 'state |gxc[1]#_g468784_|)
                     (cons (cons 'klass |gxc[1]#_g468785_|)
                           (cons (cons 'setters |gxc[1]#_g468786_|)
                                 (cons (cons 'sources |gxc[1]#_g468787_|)
                                       (cons (cons 'fuel |gxc[1]#_g468788_|)
                                             '()))))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set! __obj467652 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj467652 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj467652 '() '22 '#f '#f)
        __obj467652))
    (define |gxc[:0:]#@initializer-unknown!|
      (let ((__tmp468791
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-unknown!)))
            (__tmp468790
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-unknown!)))
            (__tmp468789
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468791
         __tmp468790
         __tmp468789)))
    (define |gxc[:0:]#@initializer-write!|
      (let ((__tmp468794
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-write!)))
            (__tmp468793
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-write!)))
            (__tmp468792
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'slot))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468794
         __tmp468793
         __tmp468792)))
    (define |gxc[:0:]#@initializer-ref%|
      (let ((__tmp468797
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-ref%)))
            (__tmp468796
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-ref%)))
            (__tmp468795
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468797
         __tmp468796
         __tmp468795)))
    (define |gxc[:0:]#@initializer-escape%|
      (let ((__tmp468800
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-escape%)))
            (__tmp468799
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-escape%)))
            (__tmp468798
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468800
         __tmp468799
         __tmp468798)))
    (define |gxc[:0:]#@initializer-begin%|
      (let ((__tmp468803
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-begin%)))
            (__tmp468802
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-begin%)))
            (__tmp468801
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468803
         __tmp468802
         __tmp468801)))
    (define |gxc[:0:]#@initializer-annotation%|
      (let ((__tmp468806
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-annotation%)))
            (__tmp468805
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-annotation%)))
            (__tmp468804
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468806
         __tmp468805
         __tmp468804)))
    (define |gxc[:0:]#@initializer-if%|
      (let ((__tmp468809
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-if%)))
            (__tmp468808
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-if%)))
            (__tmp468807
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468809
         __tmp468808
         __tmp468807)))
    (define |gxc[:0:]#@initializer-let%|
      (let ((__tmp468812
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-let%)))
            (__tmp468811
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-let%)))
            (__tmp468810
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468812
         __tmp468811
         __tmp468810)))
    (define |gxc[:0:]#@initializer-helper!|
      (let ((__tmp468815
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-helper!)))
            (__tmp468814
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-helper!)))
            (__tmp468813
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'actuals))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468815
         __tmp468814
         __tmp468813)))
    (define |gxc[:0:]#@initializer-bulk!|
      (let ((__tmp468818
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-bulk!)))
            (__tmp468817
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-bulk!)))
            (__tmp468816
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'proc))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468818
         __tmp468817
         __tmp468816)))
    (define |gxc[:0:]#@initializer-slot-name|
      (let ((__tmp468821
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-slot-name)))
            (__tmp468820
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-slot-name)))
            (__tmp468819
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468821
         __tmp468820
         __tmp468819)))
    (define |gxc[:0:]#@initializer-call%|
      (let ((__tmp468824
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-call%)))
            (__tmp468823
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-call%)))
            (__tmp468822
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468824
         __tmp468823
         __tmp468822)))
    (define |gxc[:0:]#@apply-check-return-type-begin-annotation%|
      (let ((__tmp468827
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                'apply-check-return-type-begin-annotation%)))
            (__tmp468826
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__apply-check-return-type-begin-annotation%)))
            (__tmp468825
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468827
         __tmp468826
         __tmp468825)))
    (define |gxc[:0:]#::contextual-result|
      (let ((__obj467661
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj467661
         'gxc#::contextual-result::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         '::contextual-result
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj467661 |gxc[1]#_g468828_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj467661
         '(expected projections)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         '(expected projections)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         (cons |gxc[1]#_g468761_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj467661 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj467661 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj467661 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj467661 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj467661 |gxc[1]#_g468829_| '4 '#f '#f)
        (##unchecked-structure-set! __obj467661 |gxc[1]#_g468830_| '15 '#f '#f)
        (##unchecked-structure-set! __obj467661 |gxc[1]#_g468831_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj467661
         (cons (cons 'expected |gxc[1]#_g468832_|)
               (cons (cons 'projections |gxc[1]#_g468833_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         (cons (cons 'expected |gxc[1]#_g468834_|)
               (cons (cons 'projections |gxc[1]#_g468835_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         (cons (cons 'expected |gxc[1]#_g468836_|)
               (cons (cons 'projections |gxc[1]#_g468837_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         (cons (cons 'expected |gxc[1]#_g468838_|)
               (cons (cons 'projections |gxc[1]#_g468839_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         (cons (cons 'projections (list |gxc[1]#_g468841_| |gxc[1]#_g468506_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467661
         (cons (cons 'projections
                     (list |gxc[1]#_g468842_|
                           (list |gxc[1]#_g468841_| |gxc[1]#_g468506_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj467661 '() '22 '#f '#f)
        __obj467661))
    (define |gxc[:0:]#@make-::contextual-result|
      (let ((__tmp468851
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::contextual-result)))
            (__tmp468850
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::contextual-result)))
            (__tmp468843
             (cons 'expected:
                   (cons (cons (let ((__tmp468844 |gxc[1]#_g468845_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468844
                                  'expected
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'projections:
                               (cons (cons (let ((__tmp468846
                                                  |gxc[1]#_g468847_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp468846
                                              'projections
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp468848
                                                        |gxc[1]#_g468842_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp468848
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp468849
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g468841_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp468849 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468851
         __tmp468850
         __tmp468843)))
    (define |gxc[:0:]#@::contextual-result-projections-set!|
      (let ((__tmp468860
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::contextual-result-projections-set!)))
            (__tmp468859
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::contextual-result-unchecked-projections-set!)))
            (__tmp468852
             (cons (cons (let ((__tmp468853 |gxc[1]#_g468854_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp468853 '$obj '#f '#f))
                         (cons (let ((__tmp468855 |gxc[1]#_g468842_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp468855 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (cons (let ((__tmp468856 |gxc[1]#_g468847_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp468856
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp468857 |gxc[1]#_g468842_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp468857
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp468858
                                                        |gxc[1]#_g468841_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp468858
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468860
         __tmp468859
         __tmp468852)))
    (define |gxc[:0:]#@apply-contextual-result|
      (let ((__tmp468868
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-contextual-result)))
            (__tmp468867
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-contextual-result)))
            (__tmp468861
             (cons (let ((__tmp468862 |gxc[1]#_g468864_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp468862 'stx '#f '#f))
                   (cons 'expected:
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'expected))
                               (cons 'projections:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'projections))
                                                 (cons (let ((__tmp468865
                                                              |gxc[1]#_g468866_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp468865
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons (cons |gxc[1]#_g468841_|
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons |gxc[1]#_g468506_| '()))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468868
         __tmp468867
         __tmp468861)))
    (define |gxc[:0:]#@contextual-result-if%|
      (let ((__tmp468871
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-if%)))
            (__tmp468870
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-if%)))
            (__tmp468869
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468871
         __tmp468870
         __tmp468869)))
    (define |gxc[:0:]#@contextual-result-call%|
      (let ((__tmp468874
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-call%)))
            (__tmp468873
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-call%)))
            (__tmp468872
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp468874
         __tmp468873
         __tmp468872)))))
