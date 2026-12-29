(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g353699_|
    (##structure
     gx#syntax-quote::t
     '::generate-method-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353700_|
    (##structure
     gx#syntax-quote::t
     '::extract-receiver
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353701_|
    (##structure
     gx#syntax-quote::t
     '::collect-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353702_|
    (gx#core-deserialize-mark
     '(0
       ($%slots352067 . _%$%slots352067352076%_)
       (methods . _%methods351953%_)
       ($obj . _%$obj351897%_)
       ($%receiver352006 . _%$%receiver352006352013%_)
       (receiver . _%receiver352020%_)
       ($%methods352066 . _%$%methods352066352074%_)
       ($%slots352008 . _%$%slots352008352017%_)
       ($%receiver352065 . _%$%receiver352065352072%_)
       (slots . _%slots351899%_)
       ($%methods352007 . _%$%methods352007352015%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g353703_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353702_|)
     #f))
  (define |gxc[1]#_g353704_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353705_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353702_|)
     #f))
  (define |gxc[1]#_g353706_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353707_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353702_|)
     #f))
  (define |gxc[1]#_g353708_|
    (gx#core-deserialize-mark
     '(0 (self . _%self351878%_) (stx . _%stx351766%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g353709_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353708_|)
     #f))
  (define |gxc[1]#_g353710_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353711_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353708_|)
     #f))
  (define |gxc[1]#_g353712_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353713_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353714_|
    (##structure
     gx#syntax-quote::t
     '::subst-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g353715_|
    (gx#core-deserialize-mark
     '(0
       ($%methods351610 . _%$%methods351610351621%_)
       ($%receiver351608 . _%$%receiver351608351617%_)
       (methods . _%methods351555%_)
       ($obj . _%$obj351445%_)
       (receiver . _%receiver351628%_)
       ($%classes351687 . _%$%classes351687351700%_)
       ($%slots351686 . _%$%slots351686351698%_)
       ($%klass351684 . _%$%klass351684351694%_)
       ($%slots351611 . _%$%slots351611351623%_)
       (klass . _%klass351631%_)
       (classes . _%classes351447%_)
       (slots . _%slots351501%_)
       ($%classes351612 . _%$%classes351612351625%_)
       ($%klass351609 . _%$%klass351609351619%_)
       ($%receiver351683 . _%$%receiver351683351692%_)
       ($%methods351685 . _%$%methods351685351696%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g353716_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353715_|)
     #f))
  (define |gxc[1]#_g353717_|
    (##structure
     gx#syntax-quote::t
     'klass
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353715_|)
     #f))
  (define |gxc[1]#_g353718_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353715_|)
     #f))
  (define |gxc[1]#_g353719_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353715_|)
     #f))
  (define |gxc[1]#_g353720_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353715_|)
     #f))
  (define |gxc[1]#_g353721_|
    (gx#core-deserialize-mark
     '(0 (self . _%self351426%_) (stx . _%stx351281%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g353722_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353721_|)
     #f))
  (define |gxc[1]#_g353723_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (##list |gxc[1]#_g353721_|)
     #f))
  (define |gxc[1]#_g353724_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-spec~0~types#::generate-method-specializers?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353699_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::extract-receiver?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353700_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g353703_| 'receiver)
                               |gxc[1]#_g353704_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g353705_| 'methods)
                               |gxc[1]#_g353706_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g353707_| 'slots)
                               |gxc[1]#_g353706_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g353701_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353701_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g353709_| 'stx)
                               |gxc[1]#_g353706_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (list |gxc[1]#_g353710_|
                               |gxc[1]#_g353706_|
                               'methods:
                               (list |gxc[1]#_g353711_| |gxc[1]#_g353712_|))
                         (list |gxc[1]#_g353713_|
                               |gxc[1]#_g353706_|
                               'slots:
                               (list |gxc[1]#_g353711_| |gxc[1]#_g353712_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g353716_| 'receiver)
                               |gxc[1]#_g353704_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g353717_| 'klass)
                               |gxc[1]#_g353704_|
                               'klass:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g353718_| 'methods)
                               |gxc[1]#_g353706_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g353719_| 'slots)
                               |gxc[1]#_g353706_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g353720_| 'classes)
                               |gxc[1]#_g353706_|
                               'classes:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g353714_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g353714_|)
       'classes
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g353722_| 'stx)
                               |gxc[1]#_g353706_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(klass required klass: ()))
                         (list |gxc[1]#_g353710_|
                               |gxc[1]#_g353706_|
                               'methods:
                               (list |gxc[1]#_g353723_| |gxc[1]#_g353712_|))
                         (list |gxc[1]#_g353713_|
                               |gxc[1]#_g353706_|
                               'slots:
                               (list |gxc[1]#_g353723_| |gxc[1]#_g353712_|))
                         (list |gxc[1]#_g353724_|
                               |gxc[1]#_g353706_|
                               'classes:
                               (list |gxc[1]#_g353723_| |gxc[1]#_g353712_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#collect-object-refs-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-object-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#subst-object-refs-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::subst-object-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
