(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g311213_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311214_|
    (gx#core-deserialize-mark
     '(0
       (entry . _%entry310861%_)
       (blocks . _%blocks310802%_)
       ($obj . _%$obj310800%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311215_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311214_|)
     #f))
  (define |gxc[1]#_g311216_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311217_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311214_|)
     #f))
  (define |gxc[1]#_g311218_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311219_|
    (gx#core-deserialize-mark
     '(0
       (source . _%source310751%_)
       (exit . _%exit310749%_)
       (expression . _%expression310747%_)
       (id . _%id310690%_)
       ($obj . _%$obj310688%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311220_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311219_|)
     #f))
  (define |gxc[1]#_g311221_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311219_|)
     #f))
  (define |gxc[1]#_g311222_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311219_|)
     #f))
  (define |gxc[1]#_g311223_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311219_|)
     #f))
  (define |gxc[1]#_g311224_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311225_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311226_|
    (gx#core-deserialize-mark
     '(0 (target . _%target310584%_) ($obj . _%$obj310582%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311227_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311226_|)
     #f))
  (define |gxc[1]#_g311228_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311229_|
    (gx#core-deserialize-mark
     '(0
       (test . _%test310507%_)
       (alternate . _%alternate310394%_)
       (consequent . _%consequent310451%_)
       (join . _%join310332%_)
       ($obj . _%$obj310330%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311230_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311229_|)
     #f))
  (define |gxc[1]#_g311231_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311229_|)
     #f))
  (define |gxc[1]#_g311232_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311229_|)
     #f))
  (define |gxc[1]#_g311233_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311229_|)
     #f))
  (define |gxc[1]#_g311234_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311229_|)
     #f))
  (define |gxc[1]#_g311235_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311229_|)
     #f))
  (define |gxc[1]#_g311236_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311237_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311238_|
    (gx#core-deserialize-mark
     '(0 (resume . _%resume310219%_) ($obj . _%$obj310217%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311239_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311238_|)
     #f))
  (define |gxc[1]#_g311240_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311238_|)
     #f))
  (define |gxc[1]#_g311241_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311238_|)
     #f))
  (define |gxc[1]#_g311242_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311243_|
    (gx#core-deserialize-mark
     '(0 (id . _%id308153%_) ($obj . _%$obj308151%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311244_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311243_|)
     #f))
  (define |gxc[1]#_g311245_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311246_|
    (gx#core-deserialize-mark
     '(0 (block . _%block308039%_) (id . _%id307982%_) ($obj . _%$obj307980%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311247_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311246_|)
     #f))
  (define |gxc[1]#_g311248_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311246_|)
     #f))
  (define |gxc[1]#_g311249_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311250_|
    (gx#core-deserialize-mark
     '(0
       (branch . _%branch307855%_)
       (inputs . _%inputs307796%_)
       (id . _%id307739%_)
       ($obj . _%$obj307737%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311251_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311250_|)
     #f))
  (define |gxc[1]#_g311252_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311250_|)
     #f))
  (define |gxc[1]#_g311253_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311250_|)
     #f))
  (define |gxc[1]#_g311254_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311255_|
    (gx#core-deserialize-mark
     '(0
       (arm . _%arm307625%_)
       (value . _%value307568%_)
       ($obj . _%$obj307566%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311256_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311255_|)
     #f))
  (define |gxc[1]#_g311257_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311255_|)
     #f))
  (define |gxc[1]#_g311258_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311259_|
    (gx#core-deserialize-mark
     '(0
       (value . _%value307454%_)
       (target . _%target307397%_)
       ($obj . _%$obj307395%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311260_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311259_|)
     #f))
  (define |gxc[1]#_g311261_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311259_|)
     #f))
  (define |gxc[1]#_g311262_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311263_|
    (gx#core-deserialize-mark
     '(0
       (graph . _%graph307252%_)
       (discards . _%discards307134%_)
       (result . _%result307072%_)
       (definitions . _%definitions307193%_)
       ($obj . _%$obj307070%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311264_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311263_|)
     #f))
  (define |gxc[1]#_g311265_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311263_|)
     #f))
  (define |gxc[1]#_g311266_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311263_|)
     #f))
  (define |gxc[1]#_g311267_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311263_|)
     #f))
  (define |gxc[1]#_g311268_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311263_|)
     #f))
  (define |gxc[1]#_g311269_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311263_|)
     #f))
  (define |gxc[1]#_g311270_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311271_|
    (gx#core-deserialize-mark
     '(0
       (entries . _%entries303802%_)
       (exits . _%exits303748%_)
       (normal . _%normal303684%_)
       ($obj . _%$obj303682%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311272_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311271_|)
     #f))
  (define |gxc[1]#_g311273_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311271_|)
     #f))
  (define |gxc[1]#_g311274_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311271_|)
     #f))
  (define |gxc[1]#_g311275_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311271_|)
     #f))
  (define |gxc[1]#_g311276_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311271_|)
     #f))
  (define |gxc[1]#_g311277_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311278_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311279_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-flow~0~types#flow-graph?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311215_| 'entry)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311217_| 'blocks)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g311213_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'entry
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311213_|)
       'blocks
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-block?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311220_| 'id)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g311221_|
                                'expression)
                               |gxc[1]#_g311216_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g311222_| 'exit)
                               |gxc[1]#_g311216_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g311223_| 'source)
                               |gxc[1]#_g311216_|
                               '#f
                               '()))
                   |gxc[1]#_g311218_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311218_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-return?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311224_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311225_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311225_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311225_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311225_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311225_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-next
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311227_| 'target)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g311225_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311225_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-branch
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311230_| 'test)
                               |gxc[1]#_g311216_|
                               '#f
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g311231_|
                                'consequent)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311232_| 'alternate)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311233_| 'join)
                               |gxc[1]#_g311216_|
                               '#f
                               (list |gxc[1]#_g311234_|
                                     (list |gxc[1]#_g311235_|
                                           |gxc[1]#_g311236_|))))
                   |gxc[1]#_g311228_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'consequent
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'alternate
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311228_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311237_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311237_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311237_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311237_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311237_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-abort
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311239_| 'resume)
                               |gxc[1]#_g311216_|
                               '#f
                               (list |gxc[1]#_g311240_|
                                     (list |gxc[1]#_g311241_|
                                           |gxc[1]#_g311236_|))))
                   |gxc[1]#_g311237_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311237_|)
       'resume
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#lower-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) flow-graph))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-normal-successors
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((block required #f (: flow-block))) List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#verify-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311242_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311242_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311242_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311242_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311242_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311244_| 'id)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g311242_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311242_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-bundle
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311247_| 'id)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311248_| 'block)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g311245_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'block
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311245_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-join
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311251_| 'id)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311252_| 'branch)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311253_| 'inputs)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g311249_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'branch
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'inputs
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311249_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-input
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311256_| 'arm)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311257_| 'value)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g311254_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311254_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-discard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311260_| 'value)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g311261_| 'target)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g311258_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311258_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311264_| 'graph)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: flow-graph)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g311265_|
                                'definitions)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g311266_| 'discards)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g311267_| 'result)
                               |gxc[1]#_g311216_|
                               '#f
                               (list |gxc[1]#_g311268_|
                                     (list |gxc[1]#_g311269_|
                                           |gxc[1]#_g311236_|))))
                   |gxc[1]#_g311262_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'graph
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'definitions
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'discards
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311262_|)
       'result
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#fold-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))
           (produce required #f (: :procedure))
           (merge required #f (: :procedure))
           (discard required #f (: :procedure)))
          (Maybe :fixnum)))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-inputs
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((K-arm required #f (: :fixnum))
           (K required #f (:? :fixnum))
           (E-arm required #f (: :fixnum))
           (E required #f (:? :fixnum)))
          List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-pairs
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((inputs required #f (: List))) List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) flow-values))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#lower-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) flow-values))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#verify-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((view required #f (: flow-values))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-values->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((view required #f (: flow-values))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-analysis
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g311272_| 'entries)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g311273_| 'exits)
                               |gxc[1]#_g311216_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g311274_| 'normal)
                               |gxc[1]#_g311216_|
                               '#f
                               (list |gxc[1]#_g311275_|
                                     (list |gxc[1]#_g311276_|
                                           |gxc[1]#_g311277_|))))
                   |gxc[1]#_g311270_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'exits
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311270_|)
       'normal
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#analyze-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))
           (incoming required #f (:? List))
           (transfer required #f (: :procedure))
           (split required #f (: :procedure))
           (join required #f (: :procedure))
           (visit optional #f ()))
          flow-analysis))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#::flow-roundtrip?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311278_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#::flow-values-roundtrip?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g311279_|)
       '#f
       '#f
       '#f))))
