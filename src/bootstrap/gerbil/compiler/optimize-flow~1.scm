(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g311280_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311281_|
    (##structure
     gx#syntax-quote::t
     'flow-graph::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311282_|
    (##structure
     gx#syntax-quote::t
     'make-flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311283_|
    (##structure
     gx#syntax-quote::t
     'flow-graph?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311284_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311285_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311286_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311287_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311288_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311289_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311290_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311291_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311292_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311293_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311294_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311297_|
    (gx#core-deserialize-mark
     '(0
       (entry . _%entry310861%_)
       (blocks . _%blocks310802%_)
       ($obj . _%$obj310800%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311298_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311297_|)
     #f))
  (define |gxc[1]#_g311300_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311297_|)
     #f))
  (define |gxc[1]#_g311305_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311297_|)
     #f))
  (define |gxc[1]#_g311307_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311297_|)
     #f))
  (define |gxc[1]#_g311317_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311318_|
    (##structure
     gx#syntax-quote::t
     'flow-block::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311319_|
    (##structure
     gx#syntax-quote::t
     'make-flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311320_|
    (##structure
     gx#syntax-quote::t
     'flow-block?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311321_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311322_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311323_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311324_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311325_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311326_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311327_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311328_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311329_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311330_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311331_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311332_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311333_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311334_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311335_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311336_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311339_|
    (gx#core-deserialize-mark
     '(0
       (source . _%source310751%_)
       (exit . _%exit310749%_)
       (expression . _%expression310747%_)
       (id . _%id310690%_)
       ($obj . _%$obj310688%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311340_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311339_|)
     #f))
  (define |gxc[1]#_g311342_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311339_|)
     #f))
  (define |gxc[1]#_g311344_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311339_|)
     #f))
  (define |gxc[1]#_g311346_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311339_|)
     #f))
  (define |gxc[1]#_g311351_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311339_|)
     #f))
  (define |gxc[1]#_g311353_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311339_|)
     #f))
  (define |gxc[1]#_g311357_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311358_|
    (##structure
     gx#syntax-quote::t
     'flow-return::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311359_|
    (##structure
     gx#syntax-quote::t
     'make-flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311360_|
    (##structure
     gx#syntax-quote::t
     'flow-return?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311361_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311362_|
    (##structure
     gx#syntax-quote::t
     'flow-next::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311363_|
    (##structure
     gx#syntax-quote::t
     'make-flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311364_|
    (##structure
     gx#syntax-quote::t
     'flow-next?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311365_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311366_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311367_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311368_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311371_|
    (gx#core-deserialize-mark
     '(0 (target . _%target310584%_) ($obj . _%$obj310582%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311372_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311371_|)
     #f))
  (define |gxc[1]#_g311377_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311371_|)
     #f))
  (define |gxc[1]#_g311379_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311371_|)
     #f))
  (define |gxc[1]#_g311383_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311384_|
    (##structure
     gx#syntax-quote::t
     'flow-branch::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311385_|
    (##structure
     gx#syntax-quote::t
     'make-flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311386_|
    (##structure
     gx#syntax-quote::t
     'flow-branch?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311387_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311388_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311389_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311390_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311391_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311392_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311393_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311394_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311395_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311396_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311397_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311398_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311399_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311400_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311401_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311402_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311403_|
    (gx#core-deserialize-mark
     '(0
       (test . _%test310507%_)
       (alternate . _%alternate310394%_)
       (consequent . _%consequent310451%_)
       (join . _%join310332%_)
       ($obj . _%$obj310330%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311404_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311403_|)
     #f))
  (define |gxc[1]#_g311405_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311403_|)
     #f))
  (define |gxc[1]#_g311408_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311403_|)
     #f))
  (define |gxc[1]#_g311410_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311403_|)
     #f))
  (define |gxc[1]#_g311412_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311403_|)
     #f))
  (define |gxc[1]#_g311414_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311403_|)
     #f))
  (define |gxc[1]#_g311421_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311403_|)
     #f))
  (define |gxc[1]#_g311440_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311441_|
    (##structure
     gx#syntax-quote::t
     'flow-abort::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311442_|
    (##structure
     gx#syntax-quote::t
     'make-flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311443_|
    (##structure
     gx#syntax-quote::t
     'flow-abort?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311444_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311445_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311446_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311447_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-unchecked-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311448_|
    (gx#core-deserialize-mark
     '(0 (resume . _%resume310219%_) ($obj . _%$obj310217%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311449_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311448_|)
     #f))
  (define |gxc[1]#_g311450_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311448_|)
     #f))
  (define |gxc[1]#_g311453_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311448_|)
     #f))
  (define |gxc[1]#_g311460_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311448_|)
     #f))
  (define |gxc[1]#_g311476_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311477_|
    (##structure
     gx#syntax-quote::t
     'flow-value::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311478_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311479_|
    (##structure
     gx#syntax-quote::t
     'flow-value?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311480_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311481_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311482_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311483_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311486_|
    (gx#core-deserialize-mark
     '(0 (id . _%id308153%_) ($obj . _%$obj308151%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311487_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311486_|)
     #f))
  (define |gxc[1]#_g311492_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311486_|)
     #f))
  (define |gxc[1]#_g311494_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311486_|)
     #f))
  (define |gxc[1]#_g311498_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311499_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311500_|
    (##structure
     gx#syntax-quote::t
     'make-flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311501_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311502_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311503_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311504_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311505_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311506_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311507_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311508_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311509_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311512_|
    (gx#core-deserialize-mark
     '(0 (block . _%block308039%_) (id . _%id307982%_) ($obj . _%$obj307980%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311513_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311512_|)
     #f))
  (define |gxc[1]#_g311515_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311512_|)
     #f))
  (define |gxc[1]#_g311520_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311512_|)
     #f))
  (define |gxc[1]#_g311522_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311512_|)
     #f))
  (define |gxc[1]#_g311532_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311533_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311534_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311535_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311536_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311537_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311538_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311539_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311540_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311541_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311542_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311543_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311544_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311545_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311546_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311547_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311550_|
    (gx#core-deserialize-mark
     '(0
       (branch . _%branch307855%_)
       (inputs . _%inputs307796%_)
       (id . _%id307739%_)
       ($obj . _%$obj307737%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311551_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311550_|)
     #f))
  (define |gxc[1]#_g311553_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311550_|)
     #f))
  (define |gxc[1]#_g311555_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311550_|)
     #f))
  (define |gxc[1]#_g311560_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311550_|)
     #f))
  (define |gxc[1]#_g311562_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311550_|)
     #f))
  (define |gxc[1]#_g311578_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311579_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311580_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311581_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311582_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311583_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311584_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311585_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311586_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311587_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311588_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311589_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311592_|
    (gx#core-deserialize-mark
     '(0
       (arm . _%arm307625%_)
       (value . _%value307568%_)
       ($obj . _%$obj307566%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311593_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311592_|)
     #f))
  (define |gxc[1]#_g311595_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311592_|)
     #f))
  (define |gxc[1]#_g311600_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311592_|)
     #f))
  (define |gxc[1]#_g311602_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311592_|)
     #f))
  (define |gxc[1]#_g311612_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311613_|
    (##structure
     gx#syntax-quote::t
     'flow-discard::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311614_|
    (##structure
     gx#syntax-quote::t
     'make-flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311615_|
    (##structure
     gx#syntax-quote::t
     'flow-discard?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311616_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311617_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311618_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311619_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311620_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311621_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311622_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311623_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311626_|
    (gx#core-deserialize-mark
     '(0
       (value . _%value307454%_)
       (target . _%target307397%_)
       ($obj . _%$obj307395%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311627_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311626_|)
     #f))
  (define |gxc[1]#_g311629_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311626_|)
     #f))
  (define |gxc[1]#_g311634_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311626_|)
     #f))
  (define |gxc[1]#_g311636_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311626_|)
     #f))
  (define |gxc[1]#_g311646_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311647_|
    (##structure
     gx#syntax-quote::t
     'flow-values::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311648_|
    (##structure
     gx#syntax-quote::t
     'make-flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311649_|
    (##structure
     gx#syntax-quote::t
     'flow-values?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311650_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311651_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311652_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311653_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311654_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311655_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311656_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311657_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311658_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311659_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311660_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311661_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311662_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311663_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311664_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311665_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311666_|
    (gx#core-deserialize-mark
     '(0
       (graph . _%graph307252%_)
       (discards . _%discards307134%_)
       (result . _%result307072%_)
       (definitions . _%definitions307193%_)
       ($obj . _%$obj307070%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311667_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311666_|)
     #f))
  (define |gxc[1]#_g311668_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311666_|)
     #f))
  (define |gxc[1]#_g311671_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311666_|)
     #f))
  (define |gxc[1]#_g311673_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311666_|)
     #f))
  (define |gxc[1]#_g311675_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311666_|)
     #f))
  (define |gxc[1]#_g311677_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311666_|)
     #f))
  (define |gxc[1]#_g311684_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311666_|)
     #f))
  (define |gxc[1]#_g311727_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311728_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311729_|
    (##structure
     gx#syntax-quote::t
     'make-flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311730_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311731_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311732_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311733_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311734_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311735_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311736_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311737_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311738_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311739_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311740_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311741_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311742_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311743_|
    (gx#core-deserialize-mark
     '(0
       (entries . _%entries303802%_)
       (exits . _%exits303748%_)
       (normal . _%normal303684%_)
       ($obj . _%$obj303682%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g311744_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311743_|)
     #f))
  (define |gxc[1]#_g311745_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311746_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311743_|)
     #f))
  (define |gxc[1]#_g311749_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311743_|)
     #f))
  (define |gxc[1]#_g311751_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311743_|)
     #f))
  (define |gxc[1]#_g311753_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311743_|)
     #f))
  (define |gxc[1]#_g311760_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g311743_|)
     #f))
  (define |gxc[1]#_g311782_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311783_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311784_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311785_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311786_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311787_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311788_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311789_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g311790_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#flow-graph|
      (let ((__obj311127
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
        (##unchecked-structure-set! __obj311127 'gxc#flow-graph::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311127 'flow-graph '3 '#f '#f)
        (##unchecked-structure-set! __obj311127 |gxc[1]#_g311280_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311127 '(entry blocks) '7 '#f '#f)
        (##unchecked-structure-set! __obj311127 '(entry blocks) '9 '#f '#f)
        (##unchecked-structure-set! __obj311127 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311127 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311127 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311127 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311127 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311127 |gxc[1]#_g311281_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311127 |gxc[1]#_g311282_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311127 |gxc[1]#_g311283_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311127
         (cons (cons 'entry |gxc[1]#_g311284_|)
               (cons (cons 'blocks |gxc[1]#_g311285_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311127
         (cons (cons 'entry |gxc[1]#_g311286_|)
               (cons (cons 'blocks |gxc[1]#_g311287_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311127
         (cons (cons 'entry |gxc[1]#_g311288_|)
               (cons (cons 'blocks |gxc[1]#_g311289_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311127
         (cons (cons 'entry |gxc[1]#_g311290_|)
               (cons (cons 'blocks |gxc[1]#_g311291_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311127
         (cons (cons 'blocks |gxc[1]#_g311292_|)
               (cons (cons 'entry |gxc[1]#_g311293_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311127
         (cons (cons 'blocks (list |gxc[1]#_g311294_| |gxc[1]#_g311292_|))
               (cons (cons 'entry (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311127 '() '22 '#f '#f)
        __obj311127))
    (define |gxc[:0:]#@make-flow-graph|
      (let ((__tmp311302
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-graph)))
            (__tmp311301
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-graph)))
            (__tmp311295
             (cons (cons (let ((__tmp311296 |gxc[1]#_g311298_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311296 'entry '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp311299 |gxc[1]#_g311300_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311299
                                  'blocks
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
         __tmp311302
         __tmp311301
         __tmp311295)))
    (define |gxc[:0:]#@flow-graph-entry-set!|
      (let ((__tmp311310
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-entry-set!)))
            (__tmp311309
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-entry-set!)))
            (__tmp311303
             (cons (cons (let ((__tmp311304 |gxc[1]#_g311305_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311304 '$obj '#f '#f))
                         (cons (let ((__tmp311306 |gxc[1]#_g311307_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311306 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp311308 |gxc[1]#_g311298_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311308
                                  'entry
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311310
         __tmp311309
         __tmp311303)))
    (define |gxc[:0:]#@flow-graph-blocks-set!|
      (let ((__tmp311316
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-blocks-set!)))
            (__tmp311315
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-blocks-set!)))
            (__tmp311311
             (cons (cons (let ((__tmp311312 |gxc[1]#_g311305_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311312 '$obj '#f '#f))
                         (cons (let ((__tmp311313 |gxc[1]#_g311307_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311313 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp311314 |gxc[1]#_g311300_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311314
                                  'blocks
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
         __tmp311316
         __tmp311315
         __tmp311311)))
    (define |gxc[:0:]#flow-block|
      (let ((__obj311128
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
        (##unchecked-structure-set! __obj311128 'gxc#flow-block::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311128 'flow-block '3 '#f '#f)
        (##unchecked-structure-set! __obj311128 |gxc[1]#_g311317_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj311128
         '(id expression exit source)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311128
         '(id expression exit source)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj311128 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311128 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311128 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311128 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311128 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311128 |gxc[1]#_g311318_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311128 |gxc[1]#_g311319_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311128 |gxc[1]#_g311320_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311128
         (cons (cons 'id |gxc[1]#_g311321_|)
               (cons (cons 'expression |gxc[1]#_g311322_|)
                     (cons (cons 'exit |gxc[1]#_g311323_|)
                           (cons (cons 'source |gxc[1]#_g311324_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311128
         (cons (cons 'id |gxc[1]#_g311325_|)
               (cons (cons 'expression |gxc[1]#_g311326_|)
                     (cons (cons 'exit |gxc[1]#_g311327_|)
                           (cons (cons 'source |gxc[1]#_g311328_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311128
         (cons (cons 'id |gxc[1]#_g311329_|)
               (cons (cons 'expression |gxc[1]#_g311330_|)
                     (cons (cons 'exit |gxc[1]#_g311331_|)
                           (cons (cons 'source |gxc[1]#_g311332_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311128
         (cons (cons 'id |gxc[1]#_g311333_|)
               (cons (cons 'expression |gxc[1]#_g311334_|)
                     (cons (cons 'exit |gxc[1]#_g311335_|)
                           (cons (cons 'source |gxc[1]#_g311336_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311128
         (cons (cons 'id |gxc[1]#_g311293_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311128
         (cons (cons 'id (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311128 '() '22 '#f '#f)
        __obj311128))
    (define |gxc[:0:]#@make-flow-block|
      (let ((__tmp311348
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-block)))
            (__tmp311347
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-block)))
            (__tmp311337
             (cons (cons (let ((__tmp311338 |gxc[1]#_g311340_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311338 'id '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (let ((__tmp311341 |gxc[1]#_g311342_|))
                           (declare (not safe))
                           (gx#datum->syntax__%
                            __tmp311341
                            'expression
                            '#f
                            '#f))
                         (cons (let ((__tmp311343 |gxc[1]#_g311344_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311343
                                  'exit
                                  '#f
                                  '#f))
                               (cons (let ((__tmp311345 |gxc[1]#_g311346_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311345
                                        'source
                                        '#f
                                        '#f))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311348
         __tmp311347
         __tmp311337)))
    (define |gxc[:0:]#@flow-block-id-set!|
      (let ((__tmp311356
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-id-set!)))
            (__tmp311355
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-block-unchecked-id-set!)))
            (__tmp311349
             (cons (cons (let ((__tmp311350 |gxc[1]#_g311351_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311350 '$obj '#f '#f))
                         (cons (let ((__tmp311352 |gxc[1]#_g311353_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311352 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-block))
                                     '())))
                   (cons (cons (let ((__tmp311354 |gxc[1]#_g311340_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311354 'id '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311356
         __tmp311355
         __tmp311349)))
    (define |gxc[:0:]#flow-return|
      (let ((__obj311129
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
        (##unchecked-structure-set! __obj311129 'gxc#flow-return::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311129 'flow-return '3 '#f '#f)
        (##unchecked-structure-set! __obj311129 |gxc[1]#_g311357_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '9 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311129 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311129 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311129 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311129 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311129 |gxc[1]#_g311358_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311129 |gxc[1]#_g311359_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311129 |gxc[1]#_g311360_| '16 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj311129 '() '22 '#f '#f)
        __obj311129))
    (define |gxc[:0:]#flow-next|
      (let ((__obj311130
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
        (##unchecked-structure-set! __obj311130 'gxc#flow-next::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311130 'flow-next '3 '#f '#f)
        (##unchecked-structure-set! __obj311130 |gxc[1]#_g311361_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311130 '(target) '7 '#f '#f)
        (##unchecked-structure-set! __obj311130 '(target) '9 '#f '#f)
        (##unchecked-structure-set! __obj311130 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311130 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311130 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311130 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311130 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311130 |gxc[1]#_g311362_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311130 |gxc[1]#_g311363_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311130 |gxc[1]#_g311364_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311130
         (cons (cons 'target |gxc[1]#_g311365_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311130
         (cons (cons 'target |gxc[1]#_g311366_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311130
         (cons (cons 'target |gxc[1]#_g311367_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311130
         (cons (cons 'target |gxc[1]#_g311368_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311130
         (cons (cons 'target |gxc[1]#_g311293_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311130
         (cons (cons 'target (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311130 '() '22 '#f '#f)
        __obj311130))
    (define |gxc[:0:]#@make-flow-next|
      (let ((__tmp311374
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-next)))
            (__tmp311373
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-next)))
            (__tmp311369
             (cons (cons (let ((__tmp311370 |gxc[1]#_g311372_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311370 'target '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311374
         __tmp311373
         __tmp311369)))
    (define |gxc[:0:]#@flow-next-target-set!|
      (let ((__tmp311382
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-next-target-set!)))
            (__tmp311381
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-next-unchecked-target-set!)))
            (__tmp311375
             (cons (cons (let ((__tmp311376 |gxc[1]#_g311377_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311376 '$obj '#f '#f))
                         (cons (let ((__tmp311378 |gxc[1]#_g311379_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311378 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-next))
                                     '())))
                   (cons (cons (let ((__tmp311380 |gxc[1]#_g311372_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311380
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311382
         __tmp311381
         __tmp311375)))
    (define |gxc[:0:]#flow-branch|
      (let ((__obj311131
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
        (##unchecked-structure-set! __obj311131 'gxc#flow-branch::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311131 'flow-branch '3 '#f '#f)
        (##unchecked-structure-set! __obj311131 |gxc[1]#_g311383_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj311131
         '(test consequent alternate join)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311131
         '(test consequent alternate join)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj311131 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311131 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311131 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311131 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311131 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311131 |gxc[1]#_g311384_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311131 |gxc[1]#_g311385_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311131 |gxc[1]#_g311386_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311131
         (cons (cons 'test |gxc[1]#_g311387_|)
               (cons (cons 'consequent |gxc[1]#_g311388_|)
                     (cons (cons 'alternate |gxc[1]#_g311389_|)
                           (cons (cons 'join |gxc[1]#_g311390_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311131
         (cons (cons 'test |gxc[1]#_g311391_|)
               (cons (cons 'consequent |gxc[1]#_g311392_|)
                     (cons (cons 'alternate |gxc[1]#_g311393_|)
                           (cons (cons 'join |gxc[1]#_g311394_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311131
         (cons (cons 'test |gxc[1]#_g311395_|)
               (cons (cons 'consequent |gxc[1]#_g311396_|)
                     (cons (cons 'alternate |gxc[1]#_g311397_|)
                           (cons (cons 'join |gxc[1]#_g311398_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311131
         (cons (cons 'test |gxc[1]#_g311399_|)
               (cons (cons 'consequent |gxc[1]#_g311400_|)
                     (cons (cons 'alternate |gxc[1]#_g311401_|)
                           (cons (cons 'join |gxc[1]#_g311402_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311131
         (cons (cons 'alternate |gxc[1]#_g311293_|)
               (cons (cons 'consequent |gxc[1]#_g311293_|)
                     (cons (cons 'join
                                 (list |gxc[1]#_g311404_| |gxc[1]#_g311293_|))
                           '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311131
         (cons (cons 'alternate (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
               (cons (cons 'consequent
                           (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
                     (cons (cons 'join
                                 (list |gxc[1]#_g311405_|
                                       (list |gxc[1]#_g311404_|
                                             |gxc[1]#_g311293_|)))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311131 '() '22 '#f '#f)
        __obj311131))
    (define |gxc[:0:]#@make-flow-branch|
      (let ((__tmp311418
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-branch)))
            (__tmp311417
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-branch)))
            (__tmp311406
             (cons (let ((__tmp311407 |gxc[1]#_g311408_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp311407 'test '#f '#f))
                   (cons (cons (let ((__tmp311409 |gxc[1]#_g311410_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311409
                                  'consequent
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ((__tmp311411 |gxc[1]#_g311412_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311411
                                        'alternate
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '())))
                               (cons (cons (let ((__tmp311413
                                                  |gxc[1]#_g311414_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp311413
                                              'join
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp311415
                                                        |gxc[1]#_g311405_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp311415
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp311416
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g311404_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp311416 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311418
         __tmp311417
         __tmp311406)))
    (define |gxc[:0:]#@flow-branch-consequent-set!|
      (let ((__tmp311425
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-consequent-set!)))
            (__tmp311424
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-consequent-set!)))
            (__tmp311419
             (cons (cons (let ((__tmp311420 |gxc[1]#_g311421_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311420 '$obj '#f '#f))
                         (cons (let ((__tmp311422 |gxc[1]#_g311405_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311422 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp311423 |gxc[1]#_g311410_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311423
                                  'consequent
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311425
         __tmp311424
         __tmp311419)))
    (define |gxc[:0:]#@flow-branch-alternate-set!|
      (let ((__tmp311431
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-alternate-set!)))
            (__tmp311430
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-alternate-set!)))
            (__tmp311426
             (cons (cons (let ((__tmp311427 |gxc[1]#_g311421_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311427 '$obj '#f '#f))
                         (cons (let ((__tmp311428 |gxc[1]#_g311405_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311428 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp311429 |gxc[1]#_g311412_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311429
                                  'alternate
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311431
         __tmp311430
         __tmp311426)))
    (define |gxc[:0:]#@flow-branch-join-set!|
      (let ((__tmp311439
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-join-set!)))
            (__tmp311438
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-branch-unchecked-join-set!)))
            (__tmp311432
             (cons (cons (let ((__tmp311433 |gxc[1]#_g311421_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311433 '$obj '#f '#f))
                         (cons (let ((__tmp311434 |gxc[1]#_g311405_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311434 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp311435 |gxc[1]#_g311414_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311435
                                  'join
                                  '#f
                                  '#f))
                               (cons (let ((__tmp311436 |gxc[1]#_g311405_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311436
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp311437
                                                        |gxc[1]#_g311404_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp311437
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311439
         __tmp311438
         __tmp311432)))
    (define |gxc[:0:]#flow-abort|
      (let ((__obj311132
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
        (##unchecked-structure-set! __obj311132 'gxc#flow-abort::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311132 'flow-abort '3 '#f '#f)
        (##unchecked-structure-set! __obj311132 |gxc[1]#_g311440_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311132 '(resume) '7 '#f '#f)
        (##unchecked-structure-set! __obj311132 '(resume) '9 '#f '#f)
        (##unchecked-structure-set! __obj311132 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311132 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311132 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311132 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311132 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311132 |gxc[1]#_g311441_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311132 |gxc[1]#_g311442_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311132 |gxc[1]#_g311443_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311132
         (cons (cons 'resume |gxc[1]#_g311444_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311132
         (cons (cons 'resume |gxc[1]#_g311445_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311132
         (cons (cons 'resume |gxc[1]#_g311446_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311132
         (cons (cons 'resume |gxc[1]#_g311447_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311132
         (cons (cons 'resume (list |gxc[1]#_g311449_| |gxc[1]#_g311293_|)) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311132
         (cons (cons 'resume
                     (list |gxc[1]#_g311450_|
                           (list |gxc[1]#_g311449_| |gxc[1]#_g311293_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311132 '() '22 '#f '#f)
        __obj311132))
    (define |gxc[:0:]#@make-flow-abort|
      (let ((__tmp311457
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-abort)))
            (__tmp311456
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-abort)))
            (__tmp311451
             (cons (cons (let ((__tmp311452 |gxc[1]#_g311453_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311452 'resume '#f '#f))
                         (cons (let ((__tmp311454 |gxc[1]#_g311450_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311454 ': '#f '#f))
                               (cons (cons (let ((__tmp311455
                                                  |gxc[1]#_g311449_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp311455
                                              'Maybe
                                              '#f
                                              '#f))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '()))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311457
         __tmp311456
         __tmp311451)))
    (define |gxc[:0:]#@flow-abort-resume-set!|
      (let ((__tmp311466
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-abort-resume-set!)))
            (__tmp311465
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-abort-unchecked-resume-set!)))
            (__tmp311458
             (cons (cons (let ((__tmp311459 |gxc[1]#_g311460_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311459 '$obj '#f '#f))
                         (cons (let ((__tmp311461 |gxc[1]#_g311450_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311461 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-abort))
                                     '())))
                   (cons (cons (let ((__tmp311462 |gxc[1]#_g311453_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311462
                                  'resume
                                  '#f
                                  '#f))
                               (cons (let ((__tmp311463 |gxc[1]#_g311450_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311463
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp311464
                                                        |gxc[1]#_g311449_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp311464
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311466
         __tmp311465
         __tmp311458)))
    (define |gxc[:0:]#@flow-block-normal-successors|
      (let ((__tmp311469
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-normal-successors)))
            (__tmp311468
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-block-normal-successors)))
            (__tmp311467
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'block))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-block))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311469
         __tmp311468
         __tmp311467)))
    (define |gxc[:0:]#@flow-graph->syntax|
      (let ((__tmp311472
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph->syntax)))
            (__tmp311471
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph->syntax)))
            (__tmp311470
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311472
         __tmp311471
         __tmp311470)))
    (define |gxc[:0:]#@verify-flow-graph|
      (let ((__tmp311475
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-graph)))
            (__tmp311474
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-graph)))
            (__tmp311473
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311475
         __tmp311474
         __tmp311473)))
    (define |gxc[:0:]#flow-value|
      (let ((__obj311133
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
        (##unchecked-structure-set! __obj311133 'gxc#flow-value::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311133 'flow-value '3 '#f '#f)
        (##unchecked-structure-set! __obj311133 |gxc[1]#_g311476_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311133 '(id) '7 '#f '#f)
        (##unchecked-structure-set! __obj311133 '(id) '9 '#f '#f)
        (##unchecked-structure-set! __obj311133 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311133 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311133 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj311133 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311133 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311133 |gxc[1]#_g311477_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311133 |gxc[1]#_g311478_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311133 |gxc[1]#_g311479_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311133
         (cons (cons 'id |gxc[1]#_g311480_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311133
         (cons (cons 'id |gxc[1]#_g311481_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311133
         (cons (cons 'id |gxc[1]#_g311482_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311133
         (cons (cons 'id |gxc[1]#_g311483_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311133
         (cons (cons 'id |gxc[1]#_g311293_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311133
         (cons (cons 'id (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311133 '() '22 '#f '#f)
        __obj311133))
    (define |gxc[:0:]#@make-flow-value|
      (let ((__tmp311489
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value)))
            (__tmp311488
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value)))
            (__tmp311484
             (cons (cons (let ((__tmp311485 |gxc[1]#_g311487_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311485 'id '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311489
         __tmp311488
         __tmp311484)))
    (define |gxc[:0:]#@flow-value-id-set!|
      (let ((__tmp311497
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-id-set!)))
            (__tmp311496
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-unchecked-id-set!)))
            (__tmp311490
             (cons (cons (let ((__tmp311491 |gxc[1]#_g311492_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311491 '$obj '#f '#f))
                         (cons (let ((__tmp311493 |gxc[1]#_g311494_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311493 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-value))
                                     '())))
                   (cons (cons (let ((__tmp311495 |gxc[1]#_g311487_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311495 'id '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311497
         __tmp311496
         __tmp311490)))
    (define |gxc[:0:]#flow-bundle|
      (let ((__obj311134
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
        (##unchecked-structure-set! __obj311134 'gxc#flow-bundle::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311134 'flow-bundle '3 '#f '#f)
        (##unchecked-structure-set! __obj311134 |gxc[1]#_g311498_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311134 '(block) '7 '#f '#f)
        (##unchecked-structure-set! __obj311134 '(id block) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj311134
         (cons |gxc[1]#_g311476_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj311134 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311134 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311134 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311134 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311134 |gxc[1]#_g311499_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311134 |gxc[1]#_g311500_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311134 |gxc[1]#_g311501_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311134
         (cons (cons 'block |gxc[1]#_g311502_|)
               (cons (cons 'id |gxc[1]#_g311503_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311134
         (cons (cons 'block |gxc[1]#_g311504_|)
               (cons (cons 'id |gxc[1]#_g311505_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311134
         (cons (cons 'block |gxc[1]#_g311506_|)
               (cons (cons 'id |gxc[1]#_g311507_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311134
         (cons (cons 'block |gxc[1]#_g311508_|)
               (cons (cons 'id |gxc[1]#_g311509_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311134
         (cons (cons 'block |gxc[1]#_g311293_|)
               (cons (cons 'id |gxc[1]#_g311293_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311134
         (cons (cons 'block (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
               (cons (cons 'id (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311134 '() '22 '#f '#f)
        __obj311134))
    (define |gxc[:0:]#@make-flow-bundle|
      (let ((__tmp311517
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-bundle)))
            (__tmp311516
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-bundle)))
            (__tmp311510
             (cons (cons (let ((__tmp311511 |gxc[1]#_g311513_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311511 'id '#f '#f))
                         (cons |gxc[1]#_g311294_|
                               (cons |gxc[1]#_g311293_| '())))
                   (cons (cons (let ((__tmp311514 |gxc[1]#_g311515_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311514
                                  'block
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311517
         __tmp311516
         __tmp311510)))
    (define |gxc[:0:]#@flow-bundle-block-set!|
      (let ((__tmp311525
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-block-set!)))
            (__tmp311524
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-block-set!)))
            (__tmp311518
             (cons (cons (let ((__tmp311519 |gxc[1]#_g311520_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311519 '$obj '#f '#f))
                         (cons (let ((__tmp311521 |gxc[1]#_g311522_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311521 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp311523 |gxc[1]#_g311515_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311523
                                  'block
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311525
         __tmp311524
         __tmp311518)))
    (define |gxc[:0:]#@flow-bundle-id-set!|
      (let ((__tmp311531
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-id-set!)))
            (__tmp311530
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-id-set!)))
            (__tmp311526
             (cons (cons (let ((__tmp311527 |gxc[1]#_g311520_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311527 '$obj '#f '#f))
                         (cons (let ((__tmp311528 |gxc[1]#_g311522_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311528 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp311529 |gxc[1]#_g311513_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311529 'id '#f '#f))
                               (cons |gxc[1]#_g311294_|
                                     (cons |gxc[1]#_g311293_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311531
         __tmp311530
         __tmp311526)))
    (define |gxc[:0:]#flow-value-join|
      (let ((__obj311135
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
         __obj311135
         'gxc#flow-value-join::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj311135 'flow-value-join '3 '#f '#f)
        (##unchecked-structure-set! __obj311135 |gxc[1]#_g311532_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311135 '(branch inputs) '7 '#f '#f)
        (##unchecked-structure-set! __obj311135 '(id branch inputs) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj311135
         (cons |gxc[1]#_g311476_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj311135 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311135 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311135 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311135 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311135 |gxc[1]#_g311533_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311135 |gxc[1]#_g311534_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311135 |gxc[1]#_g311535_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311135
         (cons (cons 'branch |gxc[1]#_g311536_|)
               (cons (cons 'inputs |gxc[1]#_g311537_|)
                     (cons (cons 'id |gxc[1]#_g311538_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311135
         (cons (cons 'branch |gxc[1]#_g311539_|)
               (cons (cons 'inputs |gxc[1]#_g311540_|)
                     (cons (cons 'id |gxc[1]#_g311541_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311135
         (cons (cons 'branch |gxc[1]#_g311542_|)
               (cons (cons 'inputs |gxc[1]#_g311543_|)
                     (cons (cons 'id |gxc[1]#_g311544_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311135
         (cons (cons 'branch |gxc[1]#_g311545_|)
               (cons (cons 'inputs |gxc[1]#_g311546_|)
                     (cons (cons 'id |gxc[1]#_g311547_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311135
         (cons (cons 'branch |gxc[1]#_g311293_|)
               (cons (cons 'inputs |gxc[1]#_g311292_|)
                     (cons (cons 'id |gxc[1]#_g311293_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311135
         (cons (cons 'branch (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
               (cons (cons 'inputs
                           (list |gxc[1]#_g311294_| |gxc[1]#_g311292_|))
                     (cons (cons 'id
                                 (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311135 '() '22 '#f '#f)
        __obj311135))
    (define |gxc[:0:]#@make-flow-value-join|
      (let ((__tmp311557
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-join)))
            (__tmp311556
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-join)))
            (__tmp311548
             (cons (cons (let ((__tmp311549 |gxc[1]#_g311551_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311549 'id '#f '#f))
                         (cons |gxc[1]#_g311294_|
                               (cons |gxc[1]#_g311293_| '())))
                   (cons (cons (let ((__tmp311552 |gxc[1]#_g311553_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311552
                                  'branch
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ((__tmp311554 |gxc[1]#_g311555_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311554
                                        'inputs
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311557
         __tmp311556
         __tmp311548)))
    (define |gxc[:0:]#@flow-value-join-branch-set!|
      (let ((__tmp311565
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-branch-set!)))
            (__tmp311564
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-branch-set!)))
            (__tmp311558
             (cons (cons (let ((__tmp311559 |gxc[1]#_g311560_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311559 '$obj '#f '#f))
                         (cons (let ((__tmp311561 |gxc[1]#_g311562_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311561 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp311563 |gxc[1]#_g311553_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311563
                                  'branch
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311565
         __tmp311564
         __tmp311558)))
    (define |gxc[:0:]#@flow-value-join-inputs-set!|
      (let ((__tmp311571
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-inputs-set!)))
            (__tmp311570
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-inputs-set!)))
            (__tmp311566
             (cons (cons (let ((__tmp311567 |gxc[1]#_g311560_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311567 '$obj '#f '#f))
                         (cons (let ((__tmp311568 |gxc[1]#_g311562_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311568 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp311569 |gxc[1]#_g311555_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311569
                                  'inputs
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
         __tmp311571
         __tmp311570
         __tmp311566)))
    (define |gxc[:0:]#@flow-value-join-id-set!|
      (let ((__tmp311577
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-id-set!)))
            (__tmp311576
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-join-unchecked-id-set!)))
            (__tmp311572
             (cons (cons (let ((__tmp311573 |gxc[1]#_g311560_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311573 '$obj '#f '#f))
                         (cons (let ((__tmp311574 |gxc[1]#_g311562_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311574 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp311575 |gxc[1]#_g311551_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311575 'id '#f '#f))
                               (cons |gxc[1]#_g311294_|
                                     (cons |gxc[1]#_g311293_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311577
         __tmp311576
         __tmp311572)))
    (define |gxc[:0:]#flow-value-input|
      (let ((__obj311136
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
         __obj311136
         'gxc#flow-value-input::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj311136 'flow-value-input '3 '#f '#f)
        (##unchecked-structure-set! __obj311136 |gxc[1]#_g311578_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311136 '(arm value) '7 '#f '#f)
        (##unchecked-structure-set! __obj311136 '(arm value) '9 '#f '#f)
        (##unchecked-structure-set! __obj311136 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311136 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311136 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311136 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311136 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311136 |gxc[1]#_g311579_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311136 |gxc[1]#_g311580_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311136 |gxc[1]#_g311581_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311136
         (cons (cons 'arm |gxc[1]#_g311582_|)
               (cons (cons 'value |gxc[1]#_g311583_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311136
         (cons (cons 'arm |gxc[1]#_g311584_|)
               (cons (cons 'value |gxc[1]#_g311585_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311136
         (cons (cons 'arm |gxc[1]#_g311586_|)
               (cons (cons 'value |gxc[1]#_g311587_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311136
         (cons (cons 'arm |gxc[1]#_g311588_|)
               (cons (cons 'value |gxc[1]#_g311589_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311136
         (cons (cons 'arm |gxc[1]#_g311293_|)
               (cons (cons 'value |gxc[1]#_g311293_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311136
         (cons (cons 'arm (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
               (cons (cons 'value (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311136 '() '22 '#f '#f)
        __obj311136))
    (define |gxc[:0:]#@make-flow-value-input|
      (let ((__tmp311597
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-input)))
            (__tmp311596
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-input)))
            (__tmp311590
             (cons (cons (let ((__tmp311591 |gxc[1]#_g311593_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311591 'arm '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp311594 |gxc[1]#_g311595_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311594
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311597
         __tmp311596
         __tmp311590)))
    (define |gxc[:0:]#@flow-value-input-arm-set!|
      (let ((__tmp311605
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-arm-set!)))
            (__tmp311604
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-arm-set!)))
            (__tmp311598
             (cons (cons (let ((__tmp311599 |gxc[1]#_g311600_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311599 '$obj '#f '#f))
                         (cons (let ((__tmp311601 |gxc[1]#_g311602_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311601 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp311603 |gxc[1]#_g311593_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311603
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
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311605
         __tmp311604
         __tmp311598)))
    (define |gxc[:0:]#@flow-value-input-value-set!|
      (let ((__tmp311611
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-value-set!)))
            (__tmp311610
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-value-set!)))
            (__tmp311606
             (cons (cons (let ((__tmp311607 |gxc[1]#_g311600_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311607 '$obj '#f '#f))
                         (cons (let ((__tmp311608 |gxc[1]#_g311602_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311608 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp311609 |gxc[1]#_g311595_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311609
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311611
         __tmp311610
         __tmp311606)))
    (define |gxc[:0:]#flow-discard|
      (let ((__obj311137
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
         __obj311137
         'gxc#flow-discard::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj311137 'flow-discard '3 '#f '#f)
        (##unchecked-structure-set! __obj311137 |gxc[1]#_g311612_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311137 '(value target) '7 '#f '#f)
        (##unchecked-structure-set! __obj311137 '(value target) '9 '#f '#f)
        (##unchecked-structure-set! __obj311137 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311137 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311137 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311137 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311137 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311137 |gxc[1]#_g311613_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311137 |gxc[1]#_g311614_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311137 |gxc[1]#_g311615_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311137
         (cons (cons 'value |gxc[1]#_g311616_|)
               (cons (cons 'target |gxc[1]#_g311617_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311137
         (cons (cons 'value |gxc[1]#_g311618_|)
               (cons (cons 'target |gxc[1]#_g311619_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311137
         (cons (cons 'value |gxc[1]#_g311620_|)
               (cons (cons 'target |gxc[1]#_g311621_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311137
         (cons (cons 'value |gxc[1]#_g311622_|)
               (cons (cons 'target |gxc[1]#_g311623_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311137
         (cons (cons 'value |gxc[1]#_g311293_|)
               (cons (cons 'target |gxc[1]#_g311293_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311137
         (cons (cons 'value (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
               (cons (cons 'target
                           (list |gxc[1]#_g311294_| |gxc[1]#_g311293_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311137 '() '22 '#f '#f)
        __obj311137))
    (define |gxc[:0:]#@make-flow-discard|
      (let ((__tmp311631
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-discard)))
            (__tmp311630
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-discard)))
            (__tmp311624
             (cons (cons (let ((__tmp311625 |gxc[1]#_g311627_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311625 'value '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp311628 |gxc[1]#_g311629_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311628
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311631
         __tmp311630
         __tmp311624)))
    (define |gxc[:0:]#@flow-discard-value-set!|
      (let ((__tmp311639
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-value-set!)))
            (__tmp311638
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-value-set!)))
            (__tmp311632
             (cons (cons (let ((__tmp311633 |gxc[1]#_g311634_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311633 '$obj '#f '#f))
                         (cons (let ((__tmp311635 |gxc[1]#_g311636_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311635 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp311637 |gxc[1]#_g311627_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311637
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311639
         __tmp311638
         __tmp311632)))
    (define |gxc[:0:]#@flow-discard-target-set!|
      (let ((__tmp311645
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-target-set!)))
            (__tmp311644
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-target-set!)))
            (__tmp311640
             (cons (cons (let ((__tmp311641 |gxc[1]#_g311634_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311641 '$obj '#f '#f))
                         (cons (let ((__tmp311642 |gxc[1]#_g311636_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311642 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp311643 |gxc[1]#_g311629_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311643
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311645
         __tmp311644
         __tmp311640)))
    (define |gxc[:0:]#flow-values|
      (let ((__obj311138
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
        (##unchecked-structure-set! __obj311138 'gxc#flow-values::t '2 '#f '#f)
        (##unchecked-structure-set! __obj311138 'flow-values '3 '#f '#f)
        (##unchecked-structure-set! __obj311138 |gxc[1]#_g311646_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj311138
         '(graph definitions discards result)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311138
         '(graph definitions discards result)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj311138 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311138 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311138 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311138 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311138 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311138 |gxc[1]#_g311647_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311138 |gxc[1]#_g311648_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311138 |gxc[1]#_g311649_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311138
         (cons (cons 'graph |gxc[1]#_g311650_|)
               (cons (cons 'definitions |gxc[1]#_g311651_|)
                     (cons (cons 'discards |gxc[1]#_g311652_|)
                           (cons (cons 'result |gxc[1]#_g311653_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311138
         (cons (cons 'graph |gxc[1]#_g311654_|)
               (cons (cons 'definitions |gxc[1]#_g311655_|)
                     (cons (cons 'discards |gxc[1]#_g311656_|)
                           (cons (cons 'result |gxc[1]#_g311657_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311138
         (cons (cons 'graph |gxc[1]#_g311658_|)
               (cons (cons 'definitions |gxc[1]#_g311659_|)
                     (cons (cons 'discards |gxc[1]#_g311660_|)
                           (cons (cons 'result |gxc[1]#_g311661_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311138
         (cons (cons 'graph |gxc[1]#_g311662_|)
               (cons (cons 'definitions |gxc[1]#_g311663_|)
                     (cons (cons 'discards |gxc[1]#_g311664_|)
                           (cons (cons 'result |gxc[1]#_g311665_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311138
         (cons (cons 'graph |gxc[1]#_g311280_|)
               (cons (cons 'discards |gxc[1]#_g311292_|)
                     (cons (cons 'result
                                 (list |gxc[1]#_g311667_| |gxc[1]#_g311293_|))
                           (cons (cons 'definitions |gxc[1]#_g311292_|) '()))))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311138
         (cons (cons 'graph (list |gxc[1]#_g311294_| |gxc[1]#_g311280_|))
               (cons (cons 'discards
                           (list |gxc[1]#_g311294_| |gxc[1]#_g311292_|))
                     (cons (cons 'result
                                 (list |gxc[1]#_g311668_|
                                       (list |gxc[1]#_g311667_|
                                             |gxc[1]#_g311293_|)))
                           (cons (cons 'definitions
                                       (list |gxc[1]#_g311294_|
                                             |gxc[1]#_g311292_|))
                                 '()))))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311138 '() '22 '#f '#f)
        __obj311138))
    (define |gxc[:0:]#@make-flow-values|
      (let ((__tmp311681
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-values)))
            (__tmp311680
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-values)))
            (__tmp311669
             (cons (cons (let ((__tmp311670 |gxc[1]#_g311671_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311670 'graph '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp311672 |gxc[1]#_g311673_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311672
                                  'definitions
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ((__tmp311674 |gxc[1]#_g311675_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311674
                                        'discards
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ((__tmp311676
                                                  |gxc[1]#_g311677_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp311676
                                              'result
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp311678
                                                        |gxc[1]#_g311668_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp311678
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp311679
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g311667_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp311679 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311681
         __tmp311680
         __tmp311669)))
    (define |gxc[:0:]#@flow-values-graph-set!|
      (let ((__tmp311688
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-graph-set!)))
            (__tmp311687
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-graph-set!)))
            (__tmp311682
             (cons (cons (let ((__tmp311683 |gxc[1]#_g311684_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311683 '$obj '#f '#f))
                         (cons (let ((__tmp311685 |gxc[1]#_g311668_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311685 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp311686 |gxc[1]#_g311671_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311686
                                  'graph
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'flow-graph))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311688
         __tmp311687
         __tmp311682)))
    (define |gxc[:0:]#@flow-values-definitions-set!|
      (let ((__tmp311694
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-definitions-set!)))
            (__tmp311693
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-definitions-set!)))
            (__tmp311689
             (cons (cons (let ((__tmp311690 |gxc[1]#_g311684_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311690 '$obj '#f '#f))
                         (cons (let ((__tmp311691 |gxc[1]#_g311668_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311691 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp311692 |gxc[1]#_g311673_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311692
                                  'definitions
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
         __tmp311694
         __tmp311693
         __tmp311689)))
    (define |gxc[:0:]#@flow-values-discards-set!|
      (let ((__tmp311700
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-discards-set!)))
            (__tmp311699
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-discards-set!)))
            (__tmp311695
             (cons (cons (let ((__tmp311696 |gxc[1]#_g311684_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311696 '$obj '#f '#f))
                         (cons (let ((__tmp311697 |gxc[1]#_g311668_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311697 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp311698 |gxc[1]#_g311675_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311698
                                  'discards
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
         __tmp311700
         __tmp311699
         __tmp311695)))
    (define |gxc[:0:]#@flow-values-result-set!|
      (let ((__tmp311708
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-result-set!)))
            (__tmp311707
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-result-set!)))
            (__tmp311701
             (cons (cons (let ((__tmp311702 |gxc[1]#_g311684_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311702 '$obj '#f '#f))
                         (cons (let ((__tmp311703 |gxc[1]#_g311668_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311703 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp311704 |gxc[1]#_g311677_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311704
                                  'result
                                  '#f
                                  '#f))
                               (cons (let ((__tmp311705 |gxc[1]#_g311668_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311705
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp311706
                                                        |gxc[1]#_g311667_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp311706
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311708
         __tmp311707
         __tmp311701)))
    (define |gxc[:0:]#@fold-flow-values|
      (let ((__tmp311711
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fold-flow-values)))
            (__tmp311710
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fold-flow-values)))
            (__tmp311709
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'produce))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':procedure))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'merge))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':procedure))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'discard))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':procedure))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311711
         __tmp311710
         __tmp311709)))
    (define |gxc[:0:]#@flow-value-inputs|
      (let ((__tmp311714
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-inputs)))
            (__tmp311713
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-inputs)))
            (__tmp311712
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'K-arm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'K))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'E-arm))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'E))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':?))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311714
         __tmp311713
         __tmp311712)))
    (define |gxc[:0:]#@flow-value-input-pairs|
      (let ((__tmp311717
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-pairs)))
            (__tmp311716
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-input-pairs)))
            (__tmp311715
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'inputs))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311717
         __tmp311716
         __tmp311715)))
    (define |gxc[:0:]#@flow-graph-values|
      (let ((__tmp311720
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-values)))
            (__tmp311719
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph-values)))
            (__tmp311718
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311720
         __tmp311719
         __tmp311718)))
    (define |gxc[:0:]#@verify-flow-values|
      (let ((__tmp311723
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-values)))
            (__tmp311722
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-values)))
            (__tmp311721
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'view))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311723
         __tmp311722
         __tmp311721)))
    (define |gxc[:0:]#@flow-values->syntax|
      (let ((__tmp311726
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values->syntax)))
            (__tmp311725
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-values->syntax)))
            (__tmp311724
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'view))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311726
         __tmp311725
         __tmp311724)))
    (define |gxc[:0:]#flow-analysis|
      (let ((__obj311140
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
         __obj311140
         'gxc#flow-analysis::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj311140 'flow-analysis '3 '#f '#f)
        (##unchecked-structure-set! __obj311140 |gxc[1]#_g311727_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj311140
         '(entries exits normal)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311140
         '(entries exits normal)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj311140 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj311140 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj311140 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311140 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311140 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311140 |gxc[1]#_g311728_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311140 |gxc[1]#_g311729_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311140 |gxc[1]#_g311730_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj311140
         (cons (cons 'entries |gxc[1]#_g311731_|)
               (cons (cons 'exits |gxc[1]#_g311732_|)
                     (cons (cons 'normal |gxc[1]#_g311733_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311140
         (cons (cons 'entries |gxc[1]#_g311734_|)
               (cons (cons 'exits |gxc[1]#_g311735_|)
                     (cons (cons 'normal |gxc[1]#_g311736_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311140
         (cons (cons 'entries |gxc[1]#_g311737_|)
               (cons (cons 'exits |gxc[1]#_g311738_|)
                     (cons (cons 'normal |gxc[1]#_g311739_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311140
         (cons (cons 'entries |gxc[1]#_g311740_|)
               (cons (cons 'exits |gxc[1]#_g311741_|)
                     (cons (cons 'normal |gxc[1]#_g311742_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311140
         (cons (cons 'normal (list |gxc[1]#_g311744_| |gxc[1]#_g311292_|))
               (cons (cons 'entries |gxc[1]#_g311745_|)
                     (cons (cons 'exits |gxc[1]#_g311745_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311140
         (cons (cons 'normal
                     (list |gxc[1]#_g311746_|
                           (list |gxc[1]#_g311744_| |gxc[1]#_g311292_|)))
               (cons (cons 'entries
                           (list |gxc[1]#_g311294_| |gxc[1]#_g311745_|))
                     (cons (cons 'exits
                                 (list |gxc[1]#_g311294_| |gxc[1]#_g311745_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj311140 '() '22 '#f '#f)
        __obj311140))
    (define |gxc[:0:]#@make-flow-analysis|
      (let ((__tmp311757
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-analysis)))
            (__tmp311756
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-analysis)))
            (__tmp311747
             (cons (cons (let ((__tmp311748 |gxc[1]#_g311749_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311748 'entries '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'HashTable))
                                     '())))
                   (cons (cons (let ((__tmp311750 |gxc[1]#_g311751_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311750
                                  'exits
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
                         (cons (cons (let ((__tmp311752 |gxc[1]#_g311753_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311752
                                        'normal
                                        '#f
                                        '#f))
                                     (cons (let ((__tmp311754
                                                  |gxc[1]#_g311746_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp311754
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons (let ((__tmp311755
                                                              |gxc[1]#_g311744_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp311755
                                                          'Maybe
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'List))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311757
         __tmp311756
         __tmp311747)))
    (define |gxc[:0:]#@flow-analysis-entries-set!|
      (let ((__tmp311764
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-entries-set!)))
            (__tmp311763
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-entries-set!)))
            (__tmp311758
             (cons (cons (let ((__tmp311759 |gxc[1]#_g311760_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311759 '$obj '#f '#f))
                         (cons (let ((__tmp311761 |gxc[1]#_g311746_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311761 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp311762 |gxc[1]#_g311749_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311762
                                  'entries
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
         __tmp311764
         __tmp311763
         __tmp311758)))
    (define |gxc[:0:]#@flow-analysis-exits-set!|
      (let ((__tmp311770
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-exits-set!)))
            (__tmp311769
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-analysis-unchecked-exits-set!)))
            (__tmp311765
             (cons (cons (let ((__tmp311766 |gxc[1]#_g311760_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311766 '$obj '#f '#f))
                         (cons (let ((__tmp311767 |gxc[1]#_g311746_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311767 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp311768 |gxc[1]#_g311751_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311768
                                  'exits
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
         __tmp311770
         __tmp311769
         __tmp311765)))
    (define |gxc[:0:]#@flow-analysis-normal-set!|
      (let ((__tmp311778
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-normal-set!)))
            (__tmp311777
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-normal-set!)))
            (__tmp311771
             (cons (cons (let ((__tmp311772 |gxc[1]#_g311760_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp311772 '$obj '#f '#f))
                         (cons (let ((__tmp311773 |gxc[1]#_g311746_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp311773 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp311774 |gxc[1]#_g311753_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp311774
                                  'normal
                                  '#f
                                  '#f))
                               (cons (let ((__tmp311775 |gxc[1]#_g311746_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp311775
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp311776
                                                        |gxc[1]#_g311744_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp311776
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'List))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311778
         __tmp311777
         __tmp311771)))
    (define |gxc[:0:]#@analyze-flow-graph|
      (let ((__tmp311781
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'analyze-flow-graph)))
            (__tmp311780
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__analyze-flow-graph)))
            (__tmp311779
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'incoming))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'transfer))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':procedure))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'split))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':procedure))
                                                       '())))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'join))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':procedure))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'visit))
                                                       (cons '#f '()))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp311781
         __tmp311780
         __tmp311779)))
    (define |gxc[:0:]#::flow-roundtrip|
      (let ((__obj311145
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
         __obj311145
         'gxc#::flow-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj311145 '::flow-roundtrip '3 '#f '#f)
        (##unchecked-structure-set! __obj311145 |gxc[1]#_g311782_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj311145
         (cons |gxc[1]#_g311783_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj311145 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj311145 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311145 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311145 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311145 |gxc[1]#_g311784_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311145 |gxc[1]#_g311785_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311145 |gxc[1]#_g311786_| '16 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj311145 '() '22 '#f '#f)
        __obj311145))
    (define |gxc[:0:]#::flow-values-roundtrip|
      (let ((__obj311147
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
         __obj311147
         'gxc#::flow-values-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj311147
         '::flow-values-roundtrip
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj311147 |gxc[1]#_g311787_| '5 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj311147
         (cons |gxc[1]#_g311783_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj311147 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj311147 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj311147 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj311147 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj311147 |gxc[1]#_g311788_| '4 '#f '#f)
        (##unchecked-structure-set! __obj311147 |gxc[1]#_g311789_| '15 '#f '#f)
        (##unchecked-structure-set! __obj311147 |gxc[1]#_g311790_| '16 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj311147 '() '22 '#f '#f)
        __obj311147))))
