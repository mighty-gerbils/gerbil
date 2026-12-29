(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g319630_|
    (##structure
     gx#syntax-quote::t
     '::lift-top-lambdas
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-lift~0~types#::lift-top-lambdas?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g319630_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-lift~0~types#lift-case-lambda-clauses
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (id required #f ())
           (clauses required #f ())
           (gensym? optional #f ()))
          #f))
       '#t
       'lambda))))
