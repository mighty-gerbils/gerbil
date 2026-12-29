(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g261872_|
    (##structure
     gx#syntax-quote::t
     'symbol-table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261873_|
    (##structure
     gx#syntax-quote::t
     'compile-budgets
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261874_|
    (gx#core-deserialize-mark
     '(0
       ($%fixpoint260808 . _%$%fixpoint260808260815%_)
       ($%inference260809 . _%$%inference260809260817%_)
       ($obj . _%$obj260693%_)
       ($%fixpoint260873 . _%$%fixpoint260873260880%_)
       ($%reported260810 . _%$%reported260810260819%_)
       (inference . _%inference260695%_)
       ($%inference260874 . _%$%inference260874260882%_)
       (fixpoint . _%fixpoint260752%_)
       (reported . _%reported260826%_)
       ($%reported260875 . _%$%reported260875260884%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g261875_|
    (##structure
     gx#syntax-quote::t
     'fixpoint
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g261874_|)
     #f))
  (define |gxc[1]#_g261876_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261877_|
    (##structure
     gx#syntax-quote::t
     'inference
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g261874_|)
     #f))
  (define |gxc[1]#_g261878_|
    (##structure
     gx#syntax-quote::t
     'reported
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g261874_|)
     #f))
  (define |gxc[1]#_g261879_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261880_|
    (##structure
     gx#syntax-quote::t
     'CompilerBug
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/base~0~types#symbol-table?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#make-symbol-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() symbol-table))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#symbol-table-gensyms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'gensyms
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-bindings
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'bindings
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-phase-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'phase-resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'gensyms
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'bindings
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'phase-resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-gensyms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'gensyms
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-bindings
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'bindings
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-phase-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'phase-resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'gensyms
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'bindings
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'phase-resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'gensyms
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#symbol-table-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'bindings
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#symbol-table-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261872_|)
       'phase-resolutions
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#raise-compile-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ()) (stx required #f ()) (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-warning
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#report-compile-warning
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-budgets?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-fixpoint
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'fixpoint
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-inference
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'inference
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-reported
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'reported
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-unchecked-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'fixpoint
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-unchecked-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'inference
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-reported-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'reported
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-fixpoint
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'fixpoint
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-inference
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'inference
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-reported
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'reported
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-unchecked-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'fixpoint
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-unchecked-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'inference
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-reported-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'reported
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#make-compile-budgets
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g261875_| 'fixpoint)
                               |gxc[1]#_g261876_|
                               'fixpoint:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g261877_| 'inference)
                               |gxc[1]#_g261876_|
                               'inference:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g261878_| 'reported)
                               |gxc[1]#_g261879_|
                               'reported:
                               '()))
                   |gxc[1]#_g261873_|))
       '#f
       'lambda))
    (define gerbil/compiler/base~0~types#compile-budgets-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'fixpoint
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#compile-budgets-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261873_|)
       'inference
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#warn-budget-exhausted
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (limit required #f ())
           (stx required #f ())
           (message required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#CompilerBug?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'continuation
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'message
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'irritants
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'where
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'continuation
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'message
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'irritants
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'where
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'continuation
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'message
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'irritants
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'where
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'continuation
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'message
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'irritants
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261880_|)
       'where
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#raise-compiler-bug
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((where required #f ())
           (origin required #f ())
           (message required #f (: :string))
           (irritants required #f (: List)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#verbose
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((args rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())) (Maybe binding)))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-syntax-local-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#generate-runtime-temporary
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((top optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#generate-runtime-gensym-reference
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((sym required #f ()) (quote? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#runtime-identifier-properties
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (encode-type optional #f ())
           (lift-type optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#add-compile-job!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f ()) (name optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#execute-pending-compile-jobs!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((cores optional #f ())) #f))
       '#t
       'lambda))))
