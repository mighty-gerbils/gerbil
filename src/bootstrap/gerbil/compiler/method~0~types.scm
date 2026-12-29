(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g267117_|
    (##structure
     gx#syntax-quote::t
     '::void-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267118_|
    (##structure
     gx#syntax-quote::t
     '::void-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267119_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267120_|
    (##structure
     gx#syntax-quote::t
     '::walk-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267121_|
    (##structure
     gx#syntax-quote::t
     '::false-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267122_|
    (##structure
     gx#syntax-quote::t
     '::false-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267123_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267124_|
    (##structure
     gx#syntax-quote::t
     '::identity-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267125_|
    (##structure
     gx#syntax-quote::t
     '::identity-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267126_|
    (##structure
     gx#syntax-quote::t
     '::identity
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267127_|
    (##structure
     gx#syntax-quote::t
     '::module-proof-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267128_|
    (gx#core-deserialize-mark
     '(0
       ($%visit266575 . _%$%visit266575266580%_)
       (visit . _%visit266473%_)
       ($%visit266529 . _%$%visit266529266534%_)
       ($obj . _%$obj266471%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g267129_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g267128_|)
     #f))
  (define |gxc[1]#_g267130_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267131_|
    (gx#core-deserialize-mark
     '(0 (self . _%self266452%_) (stx . _%stx266367%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g267132_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g267131_|)
     #f))
  (define |gxc[1]#_g267133_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267134_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g267131_|)
     #f))
  (define |gxc[1]#_g267135_|
    (##structure
     gx#syntax-quote::t
     '::collect-proof-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267136_|
    (gx#core-deserialize-mark
     '(0
       (visit . _%visit265988%_)
       ($%visit266044 . _%$%visit266044266049%_)
       ($%visit266090 . _%$%visit266090266095%_)
       ($obj . _%$obj265986%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g267137_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g267136_|)
     #f))
  (define |gxc[1]#_g267138_|
    (gx#core-deserialize-mark
     '(0 (self . _%self265967%_) (stx . _%stx265882%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g267139_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g267138_|)
     #f))
  (define |gxc[1]#_g267140_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g267138_|)
     #f))
  (define |gxc[1]#_g267141_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g267142_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/method~0~types#compile-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) #f)
         (((self required #f ()) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::void-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267117_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267118_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267119_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::walk-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267120_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267121_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267122_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267123_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267124_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267125_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267126_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267127_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267127_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267127_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267127_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267127_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g267129_| 'visit)
                               |gxc[1]#_g267130_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g267127_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267127_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g267132_| 'stx)
                               |gxc[1]#_g267130_|
                               '#f
                               '())
                         (list |gxc[1]#_g267133_|
                               |gxc[1]#_g267130_|
                               'visit:
                               (list |gxc[1]#_g267134_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:t :t) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#visit-proof-define-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::module-proof-definitions))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#visit-proof-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::module-proof-definitions))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267135_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267135_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267135_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267135_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267135_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g267137_| 'visit)
                               |gxc[1]#_g267130_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g267135_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267135_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g267139_| 'stx)
                               |gxc[1]#_g267130_|
                               '#f
                               '())
                         (list |gxc[1]#_g267133_|
                               |gxc[1]#_g267130_|
                               'visit:
                               (list |gxc[1]#_g267140_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:t :t) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#collect-proof-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-proof-bindings))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::basic-xform-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267141_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::basic-xform?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g267142_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#xform-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ()) (stx required #f ()) (inner optional #f ()))
          #f))
       '#t
       'lambda))))
