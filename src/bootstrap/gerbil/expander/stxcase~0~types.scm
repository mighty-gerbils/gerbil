(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gx[1]#_g254044_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/stxcase~0~types#syntax-pattern?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/stxcase~0~types#syntax-pattern-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/stxcase~0~types#syntax-pattern-depth
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'depth
       '#t
       '#f))
    (define gerbil/expander/stxcase~0~types#syntax-pattern-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stxcase~0~types#syntax-pattern-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/stxcase~0~types#syntax-pattern-depth-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'depth
       '#t
       '#f))
    (define gerbil/expander/stxcase~0~types#syntax-pattern-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stxcase~0~types#&syntax-pattern-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/stxcase~0~types#&syntax-pattern-depth
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'depth
       '#f
       '#f))
    (define gerbil/expander/stxcase~0~types#&syntax-pattern-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stxcase~0~types#&syntax-pattern-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/stxcase~0~types#&syntax-pattern-depth-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'depth
       '#f
       '#f))
    (define gerbil/expander/stxcase~0~types#&syntax-pattern-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g254044_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stxcase~0~types#macro-expand-syntax-case
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (identifier=? optional #f ())
           (unwrap-e optional #f ())
           (wrap-e optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/stxcase~0~types#syntax-check-splice-targets
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((hd required #f ()) (rest rest #f ())) #f))
       '#t
       'lambda))))
