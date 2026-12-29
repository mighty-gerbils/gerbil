(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g190163_|
    (##structure
     gx#syntax-quote::t
     'R
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/runtime/control~0~types#__make-promise
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))) (Promise R)))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#make-promise
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))) (Promise R)))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#__make-atomic-promise
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))) (Promise R)))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#make-atomic-promise
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))) (Promise R)))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#__call-with-parameters__case0
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))) R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#call-with-parameters__case0
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))) R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#__call-with-parameters__case1
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))
            (param required #f ())
            (val required #f ()))
           R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#call-with-parameters__case1
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))
            (param required #f ())
            (val required #f ()))
           R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#call-with-parameters
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((thunk required #f (: (Fn () R)))) R)
          (((thunk required #f (: (Fn () R)))
            (param required #f ())
            (val required #f ()))
           R)
          (((thunk required #f (: (Fn () R)))
            (param required #f ())
            (val required #f ())
            (rest rest #f ()))
           R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#__with-unwind-protect
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((K required #f (: (Fn () R))) (fini required #f (: (Fn () :t))))
           R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#with-unwind-protect
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((K required #f (: (Fn () R))) (fini required #f (: (Fn () :t))))
           R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#__with-unwind-protect!
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((K required #f (: (Fn () R))) (fini required #f (: (Fn () :t))))
           R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#with-unwind-protect!
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g190163_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((K required #f (: (Fn () R))) (fini required #f (: (Fn () :t))))
           R))
        '#t
        'lambda)))
    (define gerbil/runtime/control~0~types#keyword-dispatch
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((kwt required #f ()) (K required #f ()) (all-args rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/control~0~types#keyword-rest
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((kwt required #f ()) (drop rest #f ())) #f))
       '#t
       'lambda))))
