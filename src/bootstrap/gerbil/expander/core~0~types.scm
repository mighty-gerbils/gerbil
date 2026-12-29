(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gx[1]#_g240757_|
    (##structure
     gx#syntax-quote::t
     'expander-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240758_|
    (##structure
     gx#syntax-quote::t
     'root-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240759_|
    (##structure
     gx#syntax-quote::t
     'phi-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240760_|
    (##structure
     gx#syntax-quote::t
     'top-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240761_|
    (##structure
     gx#syntax-quote::t
     'module-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240762_|
    (##structure
     gx#syntax-quote::t
     'prelude-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240763_|
    (##structure
     gx#syntax-quote::t
     'local-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240764_|
    (##structure
     gx#syntax-quote::t
     'binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240765_|
    (##structure
     gx#syntax-quote::t
     'runtime-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240766_|
    (##structure
     gx#syntax-quote::t
     'local-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240767_|
    (##structure
     gx#syntax-quote::t
     'top-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240768_|
    (##structure
     gx#syntax-quote::t
     'module-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240769_|
    (##structure
     gx#syntax-quote::t
     'extern-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240770_|
    (##structure
     gx#syntax-quote::t
     'syntax-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240771_|
    (##structure
     gx#syntax-quote::t
     'import-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240772_|
    (##structure
     gx#syntax-quote::t
     'alias-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240773_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240774_|
    (##structure
     gx#syntax-quote::t
     'core-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240775_|
    (##structure
     gx#syntax-quote::t
     'expression-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240776_|
    (##structure
     gx#syntax-quote::t
     'special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240777_|
    (##structure
     gx#syntax-quote::t
     'definition-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240778_|
    (##structure
     gx#syntax-quote::t
     'top-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240779_|
    (##structure
     gx#syntax-quote::t
     'module-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240780_|
    (##structure
     gx#syntax-quote::t
     'feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240781_|
    (##structure
     gx#syntax-quote::t
     'private-feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240782_|
    (##structure
     gx#syntax-quote::t
     'reserved-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240783_|
    (##structure
     gx#syntax-quote::t
     'macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240784_|
    (##structure
     gx#syntax-quote::t
     'rename-macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240785_|
    (##structure
     gx#syntax-quote::t
     'user-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240786_|
    (##structure
     gx#syntax-quote::t
     'expander-mark
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/core~0~types#expander-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240757_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240758_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#phi-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-phi-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (super optional #f ()) (view optional #f ()))
          phi-context))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240759_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240760_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240761_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240762_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-local-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((super optional #f ())) local-context))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240763_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (key required #f ()) (phi required #f ()))
          binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240764_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240765_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240766_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240767_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-module-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (ctx required #f ()))
          module-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240768_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240769_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-syntax-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (e required #f ()))
          syntax-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240770_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#import-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-import-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (e required #f ())
           (ctx required #f ())
           (weak? required #f ()))
          import-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240771_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#alias-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-alias-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (e required #f ()))
          alias-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240772_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240773_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240773_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240773_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240773_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240773_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240774_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240775_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240776_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240777_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240778_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240779_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240780_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240780_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240780_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240780_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240780_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240781_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240781_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240781_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240781_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240781_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240782_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240782_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240782_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240782_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240782_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240783_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240783_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240783_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240783_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240783_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240784_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240784_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240784_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240784_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240784_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240785_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'trace
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240786_|)
       'trace
       '#f
       '#f))
    (define gerbil/expander/core~0~types#raise-syntax-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#eval-syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#eval-syntax+1
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand*
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (stop? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand-block
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expand-special required #f ())
           (begin-form optional #f ())
           (expand-e optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand-include%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (rpath optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-apply-expander
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((K required #f ()) (stx required #f ()) (method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-apply-user-expander
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ()) (stx required #f ()) (method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (phi optional #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#bind-identifier!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (val required #f ())
           (rebind? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (phi optional #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-bind!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ())
           (val required #f ())
           (rebind? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-top
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ()) (stop? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-root
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-rebind?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ()) (ignore rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-namespace
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#expander-binding?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((bind required #f ()) (is? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-bound-identifier?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (bound? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-quote-syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (src optional #f ())
           (ctx optional #f ())
           (marks optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((hd required #f ()) (rest rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-cons*
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((hd required #f ()) (rest rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-resolve-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx-path required #f ()) (rel optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-deserialize-mark
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((repr required #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-local-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-local-value
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))))
