(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g288988_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g288989_|
    (##structure
     gx#syntax-quote::t
     'inference-answer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g288990_|
    (gx#core-deserialize-mark
     '(0
       (status . _%status288803%_)
       (proof . _%proof288741%_)
       ($obj . _%$obj288739%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g288991_|
    (##structure
     gx#syntax-quote::t
     'status
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g288990_|)
     #f))
  (define |gxc[1]#_g288992_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g288993_|
    (##structure
     gx#syntax-quote::t
     'proof
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g288990_|)
     #f))
  (define |gxc[1]#_g288994_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g288990_|)
     #f))
  (define |gxc[1]#_g288995_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g288990_|)
     #f))
  (define |gxc[1]#_g288996_|
    (##structure
     gx#syntax-quote::t
     'inference-guard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g288997_|
    (gx#core-deserialize-mark
     '(0
       (test . _%test288570%_)
       (arity . _%arity288627%_)
       ($obj . _%$obj288568%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g288998_|
    (##structure
     gx#syntax-quote::t
     'arity
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g288997_|)
     #f))
  (define |gxc[1]#_g288999_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g288997_|)
     #f))
  (begin
    (define gerbil/compiler/inference~0~types#inference-proof?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288988_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-answer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g288991_| 'status)
                               |gxc[1]#_g288992_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g288993_| 'proof)
                               |gxc[1]#_g288992_|
                               '#f
                               (list |gxc[1]#_g288994_|
                                     (list |gxc[1]#_g288995_|
                                           |gxc[1]#_g288988_|))))
                   |gxc[1]#_g288989_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-answer-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'status
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-answer-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288989_|)
       'proof
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-guard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g288998_| 'arity)
                               |gxc[1]#_g288992_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g288999_| 'test)
                               |gxc[1]#_g288992_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) :t)))))
                   |gxc[1]#_g288996_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-guard-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'arity
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g288996_|)
       'test
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-add-rule!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))
           (name required #f ())
           (head required #f ())
           (premises required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-obligations
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable)) (goal required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-consequences
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f ())
           (facts required #f ())
           (relation required #f ())
           (limit optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-query
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f ())
           (facts required #f ())
           (goal required #f ())
           (limit optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-search
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))
           (facts required #f ())
           (relation required #f ())
           (goal required #f ())
           (budget required #f ()))
          #f))
       '#t
       'lambda))))
