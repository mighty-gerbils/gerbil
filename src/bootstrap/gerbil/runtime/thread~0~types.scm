(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g230252_|
    (##structure
     gx#syntax-quote::t
     ':false
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g230253_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g230254_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value229169%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g230255_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (##list |[1]#_g230254_|)
     #f))
  (define |[1]#_g230256_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g230257_|
    (##structure
     gx#syntax-quote::t
     'R
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/runtime/thread~0~types#system-thread-group
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() :thread-group))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#make-system-thread
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f (: :procedure)) (name required #f (: :symbol)))
          :thread))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#system-thread!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f (: :procedure)) (name required #f (: :symbol)))
          :thread))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#system-actor!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f (: :procedure)) (name required #f (: :symbol)))
          :thread))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#spawn
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((f required #f (: :procedure)) (args rest #f ())) :thread))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#spawn/name
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((name required #f ())
           (f required #f (: :procedure))
           (args rest #f ()))
          :thread))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#spawn/group
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((name required #f ())
           (f required #f (: :procedure))
           (args rest #f ()))
          :thread))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#spawn-actor
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((f required #f (: :procedure))
           (args required #f (: List))
           (name required #f (: :t))
           (tgroup required #f (:? :thread-group)))
          :thread))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#spawn-thread
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f ())
           (name optional #f ())
           (tgroup optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#thread-local-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ()) (default optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#__unhandled-actor-exception-hook
      (gerbil/core/contract~TypeInfo#union-of
       (list (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g230252_|)
             (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g230253_|))))
    (define gerbil/runtime/thread~0~types#unhandled-actor-exception-hook-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g230255_| 'new-value)
                               |[1]#_g230256_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(:? :procedure))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/thread~0~types#__with-lock
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g230257_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((mx required #f (: :mutex)) (proc required #f (: (Fn () R)))) R))
        '#t
        'lambda)))
    (define gerbil/runtime/thread~0~types#with-lock
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g230257_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((mx required #f (: :mutex)) (proc required #f (: (Fn () R)))) R))
        '#t
        'lambda)))
    (define gerbil/runtime/thread~0~types#__with-dynamic-lock
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g230257_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((mx required #f (: :mutex)) (proc required #f (: (Fn () R)))) R))
        '#t
        'lambda)))
    (define gerbil/runtime/thread~0~types#with-dynamic-lock
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g230257_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((mx required #f (: :mutex)) (proc required #f (: (Fn () R)))) R))
        '#t
        'lambda)))
    (define gerbil/runtime/thread~0~types#with-exception-stack-trace
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f (: :procedure))
           (error-port optional #f (: :port)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#dump-stack-trace!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((cont required #f ())
           (exn required #f ())
           (error-port optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/thread~0~types#thread-dead?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thread required #f (: :thread))) :boolean))
       '#t
       'lambda))))
