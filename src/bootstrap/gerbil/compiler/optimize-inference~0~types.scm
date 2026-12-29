(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g416496_|
    (##structure
     gx#syntax-quote::t
     '::lower-proofs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416497_|
    (gx#core-deserialize-mark
     '(0
       ($%rewrite?412979 . _%$%rewrite?412979413002%_)
       ($%predicates413178 . _%$%predicates413178413205%_)
       ($%effects412980 . _%$%effects412980413004%_)
       ($%rewrite?413174 . _%$%rewrite?413174413197%_)
       (entries . _%entries412852%_)
       ($%projections413172 . _%$%projections413172413193%_)
       ($%traversals413184 . _%$%traversals413184413217%_)
       ($%tuple-changed?413183 . _%$%tuple-changed?413183413215%_)
       (tuple-changed? . _%tuple-changed?413053%_)
       ($%refinement412976 . _%$%refinement412976412996%_)
       (refinement . _%refinement412795%_)
       ($%operations412984 . _%$%operations412984413012%_)
       (indexed . _%indexed412516%_)
       ($%split413176 . _%$%split413176413201%_)
       ($%operations413179 . _%$%operations413179413207%_)
       (effects . _%effects413036%_)
       (split . _%split412573%_)
       (rules . _%rules412687%_)
       ($%indexed412982 . _%$%indexed412982413008%_)
       (traversals . _%traversals413056%_)
       ($%refinement413171 . _%$%refinement413171413191%_)
       ($%entries412987 . _%$%entries412987413018%_)
       ($obj . _%$obj412346%_)
       ($%nominal-predicates412985 . _%$%nominal-predicates412985413014%_)
       (operations . _%operations412405%_)
       ($%arithmetic413181 . _%$%arithmetic413181413211%_)
       ($%rules413173 . _%$%rules413173413195%_)
       (facts . _%facts413025%_)
       ($%predicates412983 . _%$%predicates412983413010%_)
       (rewrite? . _%rewrite?412630%_)
       ($%nominal-predicates413180 . _%$%nominal-predicates413180413209%_)
       ($%effects413175 . _%$%effects413175413199%_)
       (predicates . _%predicates412459%_)
       ($%split412981 . _%$%split412981413006%_)
       ($%tuple-changed?412988 . _%$%tuple-changed?412988413020%_)
       ($%entries413182 . _%$%entries413182413213%_)
       ($%arithmetic412986 . _%$%arithmetic412986413016%_)
       ($%projections412977 . _%$%projections412977412998%_)
       (nominal-predicates . _%nominal-predicates412348%_)
       ($%facts412975 . _%$%facts412975412994%_)
       (projections . _%projections412741%_)
       ($%indexed413177 . _%$%indexed413177413203%_)
       ($%traversals412989 . _%$%traversals412989413022%_)
       ($%facts413170 . _%$%facts413170413189%_)
       (arithmetic . _%arithmetic412914%_)
       ($%rules412978 . _%$%rules412978413000%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g416498_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416499_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416500_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416501_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416502_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416503_|
    (##structure
     gx#syntax-quote::t
     '::refine-type-info
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416504_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416505_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416506_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416507_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416508_|
    (##structure
     gx#syntax-quote::t
     ':boolean
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416509_|
    (##structure
     gx#syntax-quote::t
     'effects
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416510_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416511_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416512_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416513_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416514_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416515_|
    (##structure
     gx#syntax-quote::t
     'Values
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416516_|
    (##structure
     gx#syntax-quote::t
     'ProofPath
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416517_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416518_|
    (##structure
     gx#syntax-quote::t
     'indexed-operations
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416519_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416520_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g416521_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416522_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416523_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416524_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416525_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416526_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416527_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416528_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416529_|
    (##structure
     gx#syntax-quote::t
     'tuple-changed?
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416530_|
    (##structure
     gx#syntax-quote::t
     'traversals
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416497_|)
     #f))
  (define |gxc[1]#_g416531_|
    (gx#core-deserialize-mark
     '(0 (self . _%self412327%_) (stx . _%stx411968%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g416532_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416531_|)
     #f))
  (define |gxc[1]#_g416533_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416534_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416531_|)
     #f))
  (define |gxc[1]#_g416535_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416536_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416537_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416538_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416539_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416540_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416541_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416542_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416543_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416544_|
    (##structure
     gx#syntax-quote::t
     'local-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416545_|
    (##structure
     gx#syntax-quote::t
     '::local-references
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416546_|
    (gx#core-deserialize-mark
     '(0
       ($%entries411438 . _%$%entries411438411444%_)
       ($%join411494 . _%$%join411494411501%_)
       (join . _%join411328%_)
       ($obj . _%$obj411326%_)
       ($%entries411493 . _%$%entries411493411499%_)
       (entries . _%entries411385%_)
       ($%join411439 . _%$%join411439411446%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g416547_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416546_|)
     #f))
  (define |gxc[1]#_g416548_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416546_|)
     #f))
  (define |gxc[1]#_g416549_|
    (##structure
     gx#syntax-quote::t
     '::local-paths
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416550_|
    (gx#core-deserialize-mark
     '(0
       ($%facts411122 . _%$%facts411122411137%_)
       (context . _%context411061%_)
       (join . _%join410924%_)
       ($obj . _%$obj410922%_)
       (entries . _%entries410981%_)
       (bound . _%bound411067%_)
       ($%bound411038 . _%$%bound411038411052%_)
       ($%entries411117 . _%$%entries411117411127%_)
       (facts . _%facts411070%_)
       (refs . _%refs411064%_)
       ($%bound411121 . _%$%bound411121411135%_)
       ($%refs411120 . _%$%refs411120411133%_)
       ($%join411118 . _%$%join411118411129%_)
       ($%refs411037 . _%$%refs411037411050%_)
       ($%context411036 . _%$%context411036411048%_)
       ($%facts411039 . _%$%facts411039411054%_)
       ($%join411035 . _%$%join411035411046%_)
       ($%entries411034 . _%$%entries411034411044%_)
       ($%context411119 . _%$%context411119411131%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g416551_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416550_|)
     #f))
  (define |gxc[1]#_g416552_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416550_|)
     #f))
  (define |gxc[1]#_g416553_|
    (##structure
     gx#syntax-quote::t
     'context
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416550_|)
     #f))
  (define |gxc[1]#_g416554_|
    (##structure
     gx#syntax-quote::t
     'refs
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416550_|)
     #f))
  (define |gxc[1]#_g416555_|
    (##structure
     gx#syntax-quote::t
     'bound
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416550_|)
     #f))
  (define |gxc[1]#_g416556_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416550_|)
     #f))
  (define |gxc[1]#_g416557_|
    (##structure
     gx#syntax-quote::t
     '::local-index
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416558_|
    (gx#core-deserialize-mark
     '(0
       ($%calls409776 . _%$%calls409776409781%_)
       (calls . _%calls409723%_)
       ($%calls409819 . _%$%calls409819409824%_)
       ($obj . _%$obj409721%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g416559_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416558_|)
     #f))
  (define |gxc[1]#_g416560_|
    (gx#core-deserialize-mark
     '(0 (self . _%self409702%_) (stx . _%stx409623%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g416561_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416560_|)
     #f))
  (define |gxc[1]#_g416562_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416563_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416560_|)
     #f))
  (define |gxc[1]#_g416564_|
    (##structure
     gx#syntax-quote::t
     '::repeating-scan
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416565_|
    (gx#core-deserialize-mark
     '(0 (self . _%self406126%_) (stx . _%stx406119%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g416566_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416565_|)
     #f))
  (define |gxc[1]#_g416567_|
    (##structure
     gx#syntax-quote::t
     '::unproved-store
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416568_|
    (gx#core-deserialize-mark
     '(0 (self . _%self403631%_) (stx . _%stx403622%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g416569_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416568_|)
     #f))
  (define |gxc[1]#_g416570_|
    (##structure
     gx#syntax-quote::t
     '::union-result-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g416571_|
    (gx#core-deserialize-mark
     '(0 (self . _%self402816%_) (stx . _%stx402811%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g416572_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g416571_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416498_| 'facts)
                               |gxc[1]#_g416499_|
                               'facts:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g416500_|
                                'refinement)
                               |gxc[1]#_g416501_|
                               'refinement:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416503_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g416504_|
                                'projections)
                               |gxc[1]#_g416501_|
                               'projections:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416505_|))
                         (list (gx#datum->syntax |gxc[1]#_g416506_| 'rules)
                               |gxc[1]#_g416501_|
                               'rules:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416505_|))
                         (list (gx#datum->syntax |gxc[1]#_g416507_| 'rewrite?)
                               |gxc[1]#_g416501_|
                               'rewrite?:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416508_|))
                         (list (gx#datum->syntax |gxc[1]#_g416509_| 'effects)
                               |gxc[1]#_g416499_|
                               'effects:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g416510_| 'split)
                               |gxc[1]#_g416501_|
                               'split:
                               (list |gxc[1]#_g416502_|
                                     (list |gxc[1]#_g416511_|
                                           (list |gxc[1]#_g416512_|
                                                 (list |gxc[1]#_g416513_|
                                                       |gxc[1]#_g416514_|))
                                           (list |gxc[1]#_g416515_|
                                                 |gxc[1]#_g416516_|
                                                 |gxc[1]#_g416516_|))))
                         (list (gx#datum->syntax |gxc[1]#_g416517_| 'indexed)
                               |gxc[1]#_g416501_|
                               'indexed:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416518_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g416519_|
                                'predicates)
                               |gxc[1]#_g416501_|
                               'predicates:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416520_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g416521_|
                                'operations)
                               |gxc[1]#_g416501_|
                               'operations:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416505_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g416522_|
                                'nominal-predicates)
                               |gxc[1]#_g416501_|
                               'nominal-predicates:
                               (list |gxc[1]#_g416502_| |gxc[1]#_g416520_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g416523_|
                                'arithmetic)
                               |gxc[1]#_g416501_|
                               'arithmetic:
                               (list |gxc[1]#_g416524_|
                                     (list |gxc[1]#_g416525_|
                                           |gxc[1]#_g416526_|)))
                         (list (gx#datum->syntax |gxc[1]#_g416527_| 'entries)
                               |gxc[1]#_g416499_|
                               'entries:
                               (list |gxc[1]#_g416524_|
                                     (list |gxc[1]#_g416525_|
                                           |gxc[1]#_g416528_|)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g416529_|
                                'tuple-changed?)
                               |gxc[1]#_g416499_|
                               'tuple-changed?:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g416530_|
                                'traversals)
                               |gxc[1]#_g416499_|
                               'traversals:
                               '()))
                   |gxc[1]#_g416496_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'arithmetic
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'refinement
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'rewrite?
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'split
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'indexed
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416496_|)
       'nominal-predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#apply-lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416532_| 'stx)
                               |gxc[1]#_g416501_|
                               '#f
                               '())
                         (list |gxc[1]#_g416533_|
                               |gxc[1]#_g416501_|
                               'rules:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416505_|))
                         (list |gxc[1]#_g416535_|
                               |gxc[1]#_g416501_|
                               'rewrite?:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416508_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(effects required effects: ()))
                         (list |gxc[1]#_g416536_|
                               |gxc[1]#_g416501_|
                               'split:
                               (list |gxc[1]#_g416534_|
                                     (list |gxc[1]#_g416511_|
                                           (list |gxc[1]#_g416512_|
                                                 (list |gxc[1]#_g416513_|
                                                       |gxc[1]#_g416514_|))
                                           (list |gxc[1]#_g416515_|
                                                 |gxc[1]#_g416516_|
                                                 |gxc[1]#_g416516_|))))
                         (list |gxc[1]#_g416537_|
                               |gxc[1]#_g416501_|
                               'indexed:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416518_|))
                         (list |gxc[1]#_g416538_|
                               |gxc[1]#_g416501_|
                               'refinement:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416503_|))
                         (list |gxc[1]#_g416539_|
                               |gxc[1]#_g416501_|
                               'projections:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416505_|))
                         (list |gxc[1]#_g416540_|
                               |gxc[1]#_g416501_|
                               'arithmetic:
                               (list |gxc[1]#_g416534_|
                                     (list |gxc[1]#_g416525_|
                                           |gxc[1]#_g416526_|)))
                         (list |gxc[1]#_g416541_|
                               |gxc[1]#_g416501_|
                               'predicates:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416520_|))
                         (list |gxc[1]#_g416542_|
                               |gxc[1]#_g416501_|
                               'operations:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416505_|))
                         (list |gxc[1]#_g416543_|
                               |gxc[1]#_g416501_|
                               'nominal-predicates:
                               (list |gxc[1]#_g416534_| |gxc[1]#_g416520_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-definition%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-entry?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416544_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-call-facts
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((context required #f (:- ::proof-context))
           (bound required #f ())
           (formals required #f ())
           (args required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-references
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416547_| 'entries)
                               |gxc[1]#_g416501_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g416548_| 'join)
                               |gxc[1]#_g416501_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g416545_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416545_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#local-reference%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-references)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-paths
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416551_| 'entries)
                               |gxc[1]#_g416501_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g416552_| 'join)
                               |gxc[1]#_g416501_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure)))
                         (list (gx#datum->syntax |gxc[1]#_g416553_| 'context)
                               |gxc[1]#_g416499_|
                               'context:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g416554_| 'refs)
                               |gxc[1]#_g416499_|
                               'refs:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g416555_| 'bound)
                               |gxc[1]#_g416499_|
                               'bound:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g416556_| 'facts)
                               |gxc[1]#_g416499_|
                               'facts:
                               '()))
                   |gxc[1]#_g416549_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416549_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#local-opaque%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-visit
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths))
           (stx required #f ())
           (facts required #f ())
           (bound optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-begin%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416557_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416557_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416557_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416557_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416557_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416559_| 'calls)
                               |gxc[1]#_g416501_|
                               'calls:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g416557_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416557_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#find-local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416561_| 'stx)
                               |gxc[1]#_g416501_|
                               '#f
                               '())
                         (list |gxc[1]#_g416562_|
                               |gxc[1]#_g416501_|
                               'calls:
                               (list |gxc[1]#_g416563_| |gxc[1]#_g416528_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-index-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-index)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#infer-local-entries
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((context required #f (:- ::proof-context))
           (bindings required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-lambda%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-begin%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#known-proof-test?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (test required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-region%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#assume-predicate-checks
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (checks required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-site
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-expression
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-template-argument
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (body required #f ())
           (family required #f ())
           (index required #f ())
           (mutator optional #f ())
           (result? optional #f ())
           (slot-type optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-spine-traversal
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-loop
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#with-loop-parameters
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416564_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-repeating-scan
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416566_| 'stx)
                               |gxc[1]#_g416501_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(loop required loop: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(site required site: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#repeating-scan-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::repeating-scan)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#repeating-scan-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::repeating-scan)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#warn-repeated-traversal
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (target required #f ())
           (value required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416567_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-unproved-store
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416569_| 'stx)
                               |gxc[1]#_g416501_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(id required id: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(setters required setters: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(element required element: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#unproved-store-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::unproved-store)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#unproved-store-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::unproved-store)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416570_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416570_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416570_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416570_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g416570_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#apply-union-result-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g416572_| 'stx)
                               |gxc[1]#_g416501_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(target required target: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#union-result-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::union-result-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-structural-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-result-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#operand-evaluation-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (operands required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#check-argument-predicates!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (args required #f ())
           (checks required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-element-arguments
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (id required #f ())
           (args required #f ())
           (rule required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-immediate-thunk
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (args required #f ())
           (rule required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-values-call
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (op required #f ())
           (args required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-letrec%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#infer-source-checks
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (rules required #f (: HashTable))
           (rewrite? required #f ())
           (call-atoms required #f (: (Fn (List) (Maybe List))))
           (refinement required #f ())
           (projections required #f ())
           (arithmetic required #f ()))
          #f))
       '#t
       'lambda))))
