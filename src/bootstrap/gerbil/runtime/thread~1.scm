(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g230280_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value229169%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g230281_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (##list |[1]#_g230280_|)
     #f))
  (begin
    (define |[:0:]#@make-system-thread|
      (let ((__tmp230260 (gx#datum->syntax '#f 'make-system-thread))
            (__tmp230259 (gx#datum->syntax '#f '__make-system-thread))
            (__tmp230258
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230260
         __tmp230259
         __tmp230258)))
    (define |[:0:]#@system-thread!|
      (let ((__tmp230263 (gx#datum->syntax '#f 'system-thread!))
            (__tmp230262 (gx#datum->syntax '#f '__system-thread!))
            (__tmp230261
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230263
         __tmp230262
         __tmp230261)))
    (define |[:0:]#@system-actor!|
      (let ((__tmp230266 (gx#datum->syntax '#f 'system-actor!))
            (__tmp230265 (gx#datum->syntax '#f '__system-actor!))
            (__tmp230264
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230266
         __tmp230265
         __tmp230264)))
    (define |[:0:]#@spawn|
      (let ((__tmp230269 (gx#datum->syntax '#f 'spawn))
            (__tmp230268 (gx#datum->syntax '#f '__spawn))
            (__tmp230267
             (cons (cons (gx#datum->syntax '#f 'f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230269
         __tmp230268
         __tmp230267)))
    (define |[:0:]#@spawn/name|
      (let ((__tmp230272 (gx#datum->syntax '#f 'spawn/name))
            (__tmp230271 (gx#datum->syntax '#f '__spawn/name))
            (__tmp230270
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230272
         __tmp230271
         __tmp230270)))
    (define |[:0:]#@spawn/group|
      (let ((__tmp230275 (gx#datum->syntax '#f 'spawn/group))
            (__tmp230274 (gx#datum->syntax '#f '__spawn/group))
            (__tmp230273
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230275
         __tmp230274
         __tmp230273)))
    (define |[:0:]#@spawn-actor|
      (let ((__tmp230278 (gx#datum->syntax '#f 'spawn-actor))
            (__tmp230277 (gx#datum->syntax '#f '__spawn-actor))
            (__tmp230276
             (cons (cons (gx#datum->syntax '#f 'f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'args)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f 'List) '())))
                         (cons (cons (gx#datum->syntax '#f 'name)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'tgroup)
                                           (cons (gx#datum->syntax '#f ':?)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':thread-group)
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230278
         __tmp230277
         __tmp230276)))
    (define |[:0:]#@unhandled-actor-exception-hook-set!|
      (let ((__tmp230283
             (gx#datum->syntax '#f 'unhandled-actor-exception-hook-set!))
            (__tmp230282
             (gx#datum->syntax '#f '__unhandled-actor-exception-hook-set!))
            (__tmp230279
             (cons (cons (gx#datum->syntax |[1]#_g230281_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':?)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230283
         __tmp230282
         __tmp230279)))
    (define |[:0:]#@with-lock|
      (let ((__tmp230287 (gx#datum->syntax '#f 'with-lock))
            (__tmp230286 (gx#datum->syntax '#f '__with-lock))
            (__tmp230285
             (cons (cons (gx#datum->syntax '#f 'mx)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':mutex) '())))
                   (cons (cons (gx#datum->syntax '#f 'proc)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'R)
                                                             '())))
                                           '())))
                         '())))
            (__tmp230284 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp230287
         __tmp230286
         __tmp230285
         __tmp230284)))
    (define |[:0:]#@with-dynamic-lock|
      (let ((__tmp230291 (gx#datum->syntax '#f 'with-dynamic-lock))
            (__tmp230290 (gx#datum->syntax '#f '__with-dynamic-lock))
            (__tmp230289
             (cons (cons (gx#datum->syntax '#f 'mx)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':mutex) '())))
                   (cons (cons (gx#datum->syntax '#f 'proc)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'R)
                                                             '())))
                                           '())))
                         '())))
            (__tmp230288 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp230291
         __tmp230290
         __tmp230289
         __tmp230288)))
    (define |[:0:]#@with-exception-stack-trace|
      (let ((__tmp230294 (gx#datum->syntax '#f 'with-exception-stack-trace))
            (__tmp230293 (gx#datum->syntax '#f '__with-exception-stack-trace))
            (__tmp230292
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'error-port)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':port)
                                           (cons (gx#datum->syntax '#f ':=)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'current-error-port)
                                                             '())
                                                       '())))))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230294
         __tmp230293
         __tmp230292)))
    (define |[:0:]#@thread-dead?|
      (let ((__tmp230297 (gx#datum->syntax '#f 'thread-dead?))
            (__tmp230296 (gx#datum->syntax '#f '__thread-dead?))
            (__tmp230295
             (cons (cons (gx#datum->syntax '#f 'thread)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':thread) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230297
         __tmp230296
         __tmp230295)))))
