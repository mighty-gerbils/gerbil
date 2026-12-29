(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g286716_|
    (##structure
     gx#syntax-quote::t
     '::collect-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286717_|
    (##structure
     gx#syntax-quote::t
     '::lift-modules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286718_|
    (gx#core-deserialize-mark
     '(0 (self . _%self284126%_) (stx . _%stx284121%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g286719_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286718_|)
     #f))
  (define |gxc[1]#_g286720_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286721_|
    (##structure
     gx#syntax-quote::t
     '::find-runtime-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286722_|
    (##structure
     gx#syntax-quote::t
     '::find-lambda-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286723_|
    (##structure
     gx#syntax-quote::t
     '::count-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286724_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-empty
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286725_|
    (##structure
     gx#syntax-quote::t
     '::generate-loader
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286726_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286727_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286728_|
    (##structure
     gx#syntax-quote::t
     '::collect-expression-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286729_|
    (gx#core-deserialize-mark
     '(0
       (table . _%table283894%_)
       ($%table283990 . _%$%table283990283995%_)
       ($%table283947 . _%$%table283947283952%_)
       ($obj . _%$obj283892%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g286730_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286729_|)
     #f))
  (define |gxc[1]#_g286731_|
    (gx#core-deserialize-mark
     '(0 (self . _%self283873%_) (stx . _%stx283794%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g286732_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286731_|)
     #f))
  (define |gxc[1]#_g286733_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286734_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286731_|)
     #f))
  (define |gxc[1]#_g286735_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286736_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286737_|
    (gx#core-deserialize-mark
     '(0 (self . _%self283715%_) (stx . _%stx283710%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g286738_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286737_|)
     #f))
  (define |gxc[1]#_g286739_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286740_|
    (gx#core-deserialize-mark
     '(0 (self . _%self283631%_) (stx . _%stx283626%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g286741_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286740_|)
     #f))
  (define |gxc[1]#_g286742_|
    (##structure
     gx#syntax-quote::t
     'meta-state-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286743_|
    (gx#core-deserialize-mark
     '(0
       (ctx . _%ctx271730%_)
       (code . _%code271789%_)
       (phi . _%phi271673%_)
       (n . _%n271611%_)
       ($obj . _%$obj271609%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g286744_|
    (##structure
     gx#syntax-quote::t
     'ctx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286743_|)
     #f))
  (define |gxc[1]#_g286745_|
    (##structure
     gx#syntax-quote::t
     'phi
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286743_|)
     #f))
  (define |gxc[1]#_g286746_|
    (##structure
     gx#syntax-quote::t
     'n
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286743_|)
     #f))
  (define |gxc[1]#_g286747_|
    (##structure
     gx#syntax-quote::t
     'code
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g286743_|)
     #f))
  (define |gxc[1]#_g286748_|
    (##structure
     gx#syntax-quote::t
     'meta-state
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/compile~0~types#::collect-bindings?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286716_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286717_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286717_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286717_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286717_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286717_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-lift-modules
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286719_| 'stx)
                               |gxc[1]#_g286720_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(modules required modules: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::find-runtime-code?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286721_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::find-lambda-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286722_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::count-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286723_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-empty?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286724_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-loader?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286725_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286726_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-phi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286727_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286728_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286728_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286728_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286728_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286728_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-::collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286730_| 'table)
                               |gxc[1]#_g286720_|
                               'table:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g286728_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286728_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#apply-collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286732_| 'stx)
                               |gxc[1]#_g286720_|
                               '#f
                               '())
                         (list |gxc[1]#_g286733_|
                               |gxc[1]#_g286720_|
                               'table:
                               (list |gxc[1]#_g286734_| |gxc[1]#_g286735_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::generate-meta?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286736_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286736_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286736_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286736_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286736_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286738_| 'stx)
                               |gxc[1]#_g286720_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(state required state: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta-phi
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286741_| 'stx)
                               |gxc[1]#_g286720_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(state required state: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#lift-modules-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lift-modules)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-check-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((vals required #f ())
           (hd required #f ())
           (expr required #f ())
           (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-values-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((var required #f ())
           (i required #f ())
           (rest required #f ())
           (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-values->list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((var required #f ()) (i required #f ()) (count optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ())
           (stx required #f ())
           (compiled-body? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-let-values-bind
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((vals required #f ()) (hd required #f ()) (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-letrec-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ())
           (stx required #f ())
           (compiled-body? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-phi
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (data? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-import%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-provide%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-type-repr
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((expr required #f ()) (in-type-section? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-phi-define-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta-phi)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-phi-expr
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta-phi)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-block?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-meta-state-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286744_| 'ctx)
                               |gxc[1]#_g286720_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: expander-context)))
                         (list (gx#datum->syntax |gxc[1]#_g286745_| 'phi)
                               |gxc[1]#_g286720_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g286746_| 'n)
                               |gxc[1]#_g286720_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (U :fixnum :string))))
                         (list (gx#datum->syntax |gxc[1]#_g286747_| 'code)
                               |gxc[1]#_g286720_|
                               '#f
                               '()))
                   |gxc[1]#_g286742_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'ctx
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'phi
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286742_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-meta-state
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())) meta-state))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'src
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286748_|)
       'open
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#generate-meta-type-section
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((state required #f (: meta-state))
           (generate required #f (: :procedure)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-begin-phi!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((state required #f (: meta-state)) (phi required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#collect-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-expression-refs))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#collect-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-expression-refs))
           (stx required #f ()))
          #f))
       '#t
       'lambda))))
