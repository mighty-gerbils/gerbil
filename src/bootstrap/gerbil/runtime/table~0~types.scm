(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g189078_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key187380%_)
       (default . _%default187454%_)
       (tab . _%tab187378%_)
       (seed . _%seed187413%_)
       (value . _%value187548%_)
       (size-hint . _%size-hint187704%_)
       (table . _%table187411%_))
     (gx#current-expander-context)))
  (define |[1]#_g189079_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189078_|)
     #f))
  (define |[1]#_g189080_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g189081_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189078_|)
     #f))
  (define |[1]#_g189082_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key187016%_)
       (default . _%default187090%_)
       (tab . _%tab187014%_)
       (seed . _%seed187049%_)
       (value . _%value187184%_)
       (size-hint . _%size-hint187340%_)
       (table . _%table187047%_))
     (gx#current-expander-context)))
  (define |[1]#_g189083_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189082_|)
     #f))
  (define |[1]#_g189084_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189082_|)
     #f))
  (define |[1]#_g189085_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key186652%_)
       (default . _%default186726%_)
       (tab . _%tab186650%_)
       (seed . _%seed186685%_)
       (value . _%value186820%_)
       (size-hint . _%size-hint186976%_)
       (table . _%table186683%_))
     (gx#current-expander-context)))
  (define |[1]#_g189086_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189085_|)
     #f))
  (define |[1]#_g189087_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189085_|)
     #f))
  (define |[1]#_g189088_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key186288%_)
       (default . _%default186362%_)
       (tab . _%tab186286%_)
       (seed . _%seed186321%_)
       (value . _%value186456%_)
       (size-hint . _%size-hint186612%_)
       (table . _%table186319%_))
     (gx#current-expander-context)))
  (define |[1]#_g189089_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189088_|)
     #f))
  (define |[1]#_g189090_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189088_|)
     #f))
  (define |[1]#_g189091_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key185924%_)
       (default . _%default185998%_)
       (tab . _%tab185922%_)
       (seed . _%seed185957%_)
       (value . _%value186092%_)
       (size-hint . _%size-hint186248%_)
       (table . _%table185955%_))
     (gx#current-expander-context)))
  (define |[1]#_g189092_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189091_|)
     #f))
  (define |[1]#_g189093_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (##list |[1]#_g189091_|)
     #f))
  (begin
    (define gerbil/runtime/table~0~types#&raw-table-count
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ())) :fixnum))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#&raw-table-free
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ())) :fixnum))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-raw-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (hash required #f ())
           (test required #f ())
           (seed optional #f ())
           (lock optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-raw-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (hash required #f ())
           (test required #f ())
           (seed optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#raw-table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-eq-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189079_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189081_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eq-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189079_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189081_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189083_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189084_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189083_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189084_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189086_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189087_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189086_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189087_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189089_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189090_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189089_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189090_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189092_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189093_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g189092_| 'size-hint)
                               |[1]#_g189080_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g189093_| 'seed)
                               |[1]#_g189080_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-gc-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (klass optional #f ())
           (flags optional #f ())
           (lock optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-gc-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (klass optional #f ())
           (flags optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#gc-table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))))
