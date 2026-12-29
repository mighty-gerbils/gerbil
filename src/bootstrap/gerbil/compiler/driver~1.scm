(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g482258_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482259_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482260_|
    (##structure
     gx#syntax-quote::t
     'make-ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482261_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482262_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482263_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482264_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-files
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482265_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482266_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482267_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-files-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482268_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482269_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482270_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-files
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482271_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482272_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482273_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-files-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482274_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g482275_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#with-driver-mutex|
      (lambda (_%$stx477245%_)
        (let* ((_%$%g477249477263%_
                (lambda (_%$%g477250477259%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g477250477259%_))))
               (_%$%g477248477305%_
                (lambda (_%$%g477250477267%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g477250477267%_))
                      (let ((_%$%e477252477270%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g477250477267%_))))
                        (let ((_%$%hd477253477274%_
                               (##car _%$%e477252477270%_))
                              (_%$%tl477254477277%_
                               (##cdr _%$%e477252477270%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl477254477277%_))
                              (let ((_%$%e477255477280%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl477254477277%_))))
                                (let ((_%$%hd477256477284%_
                                       (##car _%$%e477255477280%_))
                                      (_%$%tl477257477287%_
                                       (##cdr _%$%e477255477280%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl477257477287%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'with-lock))
                                            (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     '+driver-mutex+))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'lambda))
                      (cons '() (cons _%$%hd477256477284%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g477249477263%_
                                         _%$%g477250477267%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g477249477263%_ _%$%g477250477267%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g477249477263%_ _%$%g477250477267%_))))))
          (declare (not safe))
          (_%$%g477248477305%_ _%$stx477245%_))))
    (define |gxc[:0:]#@remove-output-file|
      (let ((__tmp482254
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'remove-output-file)))
            (__tmp482253
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__remove-output-file)))
            (__tmp482252
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482254
         __tmp482253
         __tmp482252)))
    (define |gxc[:0:]#@replace-output-file|
      (let ((__tmp482257
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'replace-output-file)))
            (__tmp482256
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__replace-output-file)))
            (__tmp482255
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'write-file))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':procedure))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482257
         __tmp482256
         __tmp482255)))
    (define |gxc[:0:]#ModuleDependencies|
      (let ((__obj482002
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj482002
         'gxc#ModuleDependencies::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj482002 'ModuleDependencies '3 '#f '#f)
        (##unchecked-structure-set! __obj482002 |gxc[1]#_g482258_| '5 '#f '#f)
        (##unchecked-structure-set! __obj482002 '(id imports files) '7 '#f '#f)
        (##unchecked-structure-set! __obj482002 '(id imports files) '9 '#f '#f)
        (##unchecked-structure-set! __obj482002 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj482002 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj482002 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj482002 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj482002 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj482002 |gxc[1]#_g482259_| '4 '#f '#f)
        (##unchecked-structure-set! __obj482002 |gxc[1]#_g482260_| '15 '#f '#f)
        (##unchecked-structure-set! __obj482002 |gxc[1]#_g482261_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj482002
         (cons (cons 'id |gxc[1]#_g482262_|)
               (cons (cons 'imports |gxc[1]#_g482263_|)
                     (cons (cons 'files |gxc[1]#_g482264_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj482002
         (cons (cons 'id |gxc[1]#_g482265_|)
               (cons (cons 'imports |gxc[1]#_g482266_|)
                     (cons (cons 'files |gxc[1]#_g482267_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj482002
         (cons (cons 'id |gxc[1]#_g482268_|)
               (cons (cons 'imports |gxc[1]#_g482269_|)
                     (cons (cons 'files |gxc[1]#_g482270_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj482002
         (cons (cons 'id |gxc[1]#_g482271_|)
               (cons (cons 'imports |gxc[1]#_g482272_|)
                     (cons (cons 'files |gxc[1]#_g482273_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj482002
         (cons (cons 'imports |gxc[1]#_g482274_|)
               (cons (cons 'files |gxc[1]#_g482274_|)
                     (cons (cons 'id |gxc[1]#_g482275_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set! __obj482002 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj482002 '() '22 '#f '#f)
        __obj482002))
    (define |gxc[:0:]#@module-file-id|
      (let ((__tmp482278
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-file-id)))
            (__tmp482277
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-file-id)))
            (__tmp482276
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'id))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':symbol))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482278
         __tmp482277
         __tmp482276)))
    (define |gxc[:0:]#@module-source-file?|
      (let ((__tmp482281
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-file?)))
            (__tmp482280
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-file?)))
            (__tmp482279
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482281
         __tmp482280
         __tmp482279)))
    (define |gxc[:0:]#@module-source-changed?|
      (let ((__tmp482284
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-changed?)))
            (__tmp482283
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-changed?)))
            (__tmp482282
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'ctx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'file))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':string))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482284
         __tmp482283
         __tmp482282)))
    (define |gxc[:0:]#@module-stale-source|
      (let ((__tmp482287
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-stale-source)))
            (__tmp482286
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-stale-source)))
            (__tmp482285
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'ctx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'path))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':string))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'checked))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'import-source))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482287
         __tmp482286
         __tmp482285)))
    (define |gxc[:0:]#@module-build-dependencies|
      (let ((__tmp482290
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-build-dependencies)))
            (__tmp482289
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-build-dependencies)))
            (__tmp482288
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'checked))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':=))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'make-hash-table-eq))
                     '())
               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482290
         __tmp482289
         __tmp482288)))
    (define |gxc[:0:]#@module-dependencies->datum|
      (let ((__tmp482293
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-dependencies->datum)))
            (__tmp482292
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-dependencies->datum)))
            (__tmp482291
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'dependencies))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'ModuleDependencies))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482293
         __tmp482292
         __tmp482291)))
    (define |gxc[:0:]#@compile-dependency-graph|
      (let ((__tmp482296
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-dependency-graph)))
            (__tmp482295
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-dependency-graph)))
            (__tmp482294
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'paths))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'opts))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '@list))
                                           '())
                                     '()))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482296
         __tmp482295
         __tmp482294)))
    (define |gxc[:0:]#@compile-module-source|
      (let ((__tmp482299
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-module-source)))
            (__tmp482298
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-module-source)))
            (__tmp482297
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'srcpath))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'opts))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '@list))
                                           '())
                                     '()))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482299
         __tmp482298
         __tmp482297)))
    (define |gxc[:0:]#@module-build-options|
      (let ((__tmp482302
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-build-options)))
            (__tmp482301
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-build-options)))
            (__tmp482300
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'modules))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482302
         __tmp482301
         __tmp482300)))
    (define |gxc[:0:]#@order-link-options|
      (let ((__tmp482305
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'order-link-options)))
            (__tmp482304
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__order-link-options)))
            (__tmp482303
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'options))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482305
         __tmp482304
         __tmp482303)))
    (define |gxc[:0:]#@delete-exe-stub-files|
      (let ((__tmp482308
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'delete-exe-stub-files)))
            (__tmp482307
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__delete-exe-stub-files)))
            (__tmp482306
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'output-scm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'keep-scm?))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'files))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482308
         __tmp482307
         __tmp482306)))
    (define |gxc[:0:]#@compile-ssxi-code|
      (let ((__tmp482311
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-ssxi-code)))
            (__tmp482310
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-ssxi-code)))
            (__tmp482309
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'ctx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'module-context))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'records))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482311
         __tmp482310
         __tmp482309)))
    (define |gxc[:0:]#@shell-quote|
      (let ((__tmp482314
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'shell-quote)))
            (__tmp482313
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__shell-quote)))
            (__tmp482312
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'str))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp482314
         __tmp482313
         __tmp482312)))))
