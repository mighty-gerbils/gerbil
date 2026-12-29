(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#optimizer-info-init!
    (lambda ()
      (if (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
          '#!void
          (let ((__tmp477082
                 (let ((__obj477049
                        (##structure
                         gxc#optimizer-info::t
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
                   (let ()
                     (##fast-call gxc#optimizer-info:::init! __obj477049))
                   __obj477049)))
            (declare (not safe))
            (gxc#current-compile-optimizer-info __tmp477082)))))
  (define gxc#optimize!__%
    (lambda (_%ctx476177%_ _%rewrite?476178%_ _%method-modules476179%_)
      (let ((__tmp477084
             (lambda ()
               (let ((__tmp477086
                      (lambda ()
                        (gxc#optimizer-load-builtin-ssxi _%ctx476177%_)
                        (gxc#optimizer-load-ssxi-deps _%ctx476177%_)
                        (let* ((_%h476191%_
                                (##structure-ref
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-optimizer-info))
                                 '3
                                 gxc#optimizer-info::t
                                 '#f))
                               (_%key476194%_
                                (##structure-ref
                                 _%ctx476177%_
                                 '1
                                 gx#expander-context::t
                                 '#f))
                               (_%value476197%_ '#t)
                               (_%key476219%_
                                (let ((_%owner476211%_ _%h476191%_)
                                      (_%candidate476213%_ _%key476194%_))
                                  _%candidate476213%_))
                               (_%value476229%_
                                (let ((_%owner476221%_ _%h476191%_)
                                      (_%candidate476223%_ _%value476197%_))
                                  _%candidate476223%_)))
                          (##fast-call
                           __hash-put!
                           _%h476191%_
                           _%key476219%_
                           _%value476229%_))
                        (let* ((_%source476231%_
                                (##structure-ref
                                 _%ctx476177%_
                                 '11
                                 gx#module-context::t
                                 '#f))
                               (_%sources476233%_
                                (let ()
                                  (declare (not safe))
                                  (make-hash-table-eq)))
                               (_%methods476235%_ '())
                               (_%code476319%_
                                (gxc#check-source__%
                                 _%source476231%_
                                 _%rewrite?476178%_
                                 _%sources476233%_
                                 (lambda (_%decl476237%_)
                                   (if (and _%method-modules476179%_
                                            (fxzero? (let ()
                                                       (declare (not safe))
                                                       (gx#current-expander-phi))))
                                       (let* ((_%h476248%_
                                               _%method-modules476179%_)
                                              (_%key476251%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#current-expander-context)))
                                              (_%value476254%_ '#t))
                                         (if (##structure-instance-of?
                                              _%h476248%_
                                              'Table::template::t)
                                             (let* ((_%key476276%_
                                                     (let ((_%owner476268%_
                                                            _%h476248%_)
                                                           (_%candidate476270%_
                                                            _%key476251%_))
                                                       ((let* ((_%obj476273%_
                                                                _%owner476268%_)
                                                               (__method477050
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           method-ref
                           _%obj476273%_
                           '|[:0:]#Table::check-argument-0|))))
                  (if __method477050
                      (let ()
                        (declare (not safe))
                        (__method477050 _%obj476273%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method"
                                 _%obj476273%_
                                 '|[:0:]#Table::check-argument-0|))
                        '#!void)))
                _%candidate476270%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%value476286%_
                                                     (let ((_%owner476278%_
                                                            _%h476248%_)
                                                           (_%candidate476280%_
                                                            _%value476254%_))
                                                       ((let* ((_%obj476283%_
                                                                _%owner476278%_)
                                                               (__method477051
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           method-ref
                           _%obj476283%_
                           '|[:0:]#Table::check-argument-1|))))
                  (if __method477051
                      (let ()
                        (declare (not safe))
                        (__method477051 _%obj476283%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method"
                                 _%obj476283%_
                                 '|[:0:]#Table::check-argument-1|))
                        '#!void)))
                _%candidate476280%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                __hash-put!
                                                _%h476248%_
                                                _%key476276%_
                                                _%value476286%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (__raise-contract-violation
                                                  'gerbil/compiler/optimize
                                                  '(Table::template? h)
                                                  _%h476248%_))
                                               '#!void)))
                                       '#!void)
                                   (if (let* ((_%h476293%_ _%sources476233%_)
                                              (_%key476296%_
                                               (cadr _%decl476237%_))
                                              (_%key476317%_
                                               (let ((_%owner476309%_
                                                      _%h476293%_)
                                                     (_%candidate476311%_
                                                      _%key476296%_))
                                                 _%candidate476311%_)))
                                         (##fast-call
                                          __hash-get
                                          _%h476293%_
                                          _%key476317%_))
                                       '#!void
                                       (set! _%methods476235%_
                                             (cons _%decl476237%_
                                                   _%methods476235%_)))))))
                          (if _%rewrite?476178%_
                              (##structure-set!
                               _%ctx476177%_
                               (gxc#optimize-checked-source__%
                                _%code476319%_
                                _%sources476233%_)
                               '11
                               gx#module-context::t
                               '#f)
                              (let ()
                                (##structure-set!
                                 _%ctx476177%_
                                 _%code476319%_
                                 '11
                                 gx#module-context::t
                                 '#f)
                                (let ()
                                  (##fast-call
                                   gxc#apply-collect-top-level-declarations
                                   _%code476319%_))))
                          (reverse _%methods476235%_))))
                     (__tmp477085
                      (let () (declare (not safe)) (make-hash-table-eq))))
                 (##fast-call
                  call-with-parameters__1
                  __tmp477086
                  gxc#current-module-pragmas
                  __tmp477085))))
            (__tmp477083 (let () (declare (not safe)) (make-hash-table-eq))))
        (##fast-call
         call-with-parameters__1
         __tmp477084
         gxc#current-compile-local-type
         __tmp477083))))
  (define gxc#optimize!__0
    (lambda (_%ctx476327%_)
      (let* ((_%rewrite?476329%_ '#t) (_%method-modules476331%_ '#f))
        (gxc#optimize!__%
         _%ctx476327%_
         _%rewrite?476329%_
         _%method-modules476331%_))))
  (define gxc#optimize!__1
    (lambda (_%ctx476333%_ _%rewrite?476334%_)
      (let ((_%method-modules476336%_ '#f))
        (gxc#optimize!__%
         _%ctx476333%_
         _%rewrite?476334%_
         _%method-modules476336%_))))
  (define gxc#optimize!
    (lambda (_g477087_
             #!optional
             (_g477088_ '#!missing-argument)
             (_g477089_ '#!missing-argument))
      (cond ((##eq? _g477088_ '#!missing-argument)
             (gxc#optimize!__0 _g477087_))
            ((##eq? _g477089_ '#!missing-argument)
             (gxc#optimize!__1 _g477087_ _g477088_))
            (else (gxc#optimize!__% _g477087_ _g477088_ _g477089_)))))
  (define gxc#builtin-ssxi-path
    (lambda ()
      (path-expand
       '"builtin.ssxi"
       (path-directory
        (let ()
          (##fast-call
           gx#core-resolve-library-module-path__0
           ':gerbil/compiler))))))
  (define gxc#optimizer-load-builtin-ssxi
    (lambda (_%ctx476011%_)
      (letrec ((_%load-it!476013%_
                (lambda (_%id476023%_)
                  (if (let* ((_%h476033%_
                              (##structure-ref
                               (let ()
                                 (declare (not safe))
                                 (gxc#current-compile-optimizer-info))
                               '3
                               gxc#optimizer-info::t
                               '#f))
                             (_%key476036%_ _%id476023%_)
                             (_%key476057%_
                              (let ((_%owner476049%_ _%h476033%_)
                                    (_%candidate476051%_ _%key476036%_))
                                _%candidate476051%_)))
                        (##fast-call __hash-get _%h476033%_ _%key476057%_))
                      '#!void
                      (begin
                        (if (eq? _%id476023%_ 'gerbil/builtin)
                            (let* ((_%path476059%_ (gxc#builtin-ssxi-path))
                                   (_%id476062%_ _%id476023%_)
                                   (_%path476066%_ _%path476059%_)
                                   (_%id476072%_ _%id476062%_))
                              (gxc#__read-ssxi! _%path476066%_ _%id476072%_))
                            (let ((_%provider476110%_
                                   (let ((_%$e476107%_
                                          (let* ((_%h476081%_
                                                  gx#__module-registry)
                                                 (_%key476084%_ _%id476023%_)
                                                 (_%key476105%_
                                                  (let ((_%owner476097%_
                                                         _%h476081%_)
                                                        (_%candidate476099%_
                                                         _%key476084%_))
                                                    _%candidate476099%_)))
                                            (##fast-call
                                             __hash-get
                                             _%h476081%_
                                             _%key476105%_))))
                                     (if _%$e476107%_
                                         _%$e476107%_
                                         (let ((__tmp477090
                                                (let ()
                                                  (declare (not safe))
                                                  (make-symbol__1
                                                   '":"
                                                   _%id476023%_))))
                                           (##fast-call
                                            gx#core-resolve-library-module-path__0
                                            __tmp477090))))))
                              (if (##structure-instance-of?
                                   _%provider476110%_
                                   'gx#module-context::t)
                                  (gxc#optimizer-import-ssxi
                                   _%provider476110%_)
                                  (let* ((_%provider476112%_
                                          _%provider476110%_)
                                         (_%id476115%_ _%id476023%_)
                                         (_%provider476119%_
                                          _%provider476112%_)
                                         (_%id476126%_ _%id476115%_))
                                    (gxc#__load-adjacent-ssxi!
                                     _%provider476119%_
                                     _%id476126%_)))))
                        (let* ((_%h476135%_
                                (##structure-ref
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-optimizer-info))
                                 '3
                                 gxc#optimizer-info::t
                                 '#f))
                               (_%key476138%_ _%id476023%_)
                               (_%value476141%_ '#t)
                               (_%key476163%_
                                (let ((_%owner476155%_ _%h476135%_)
                                      (_%candidate476157%_ _%key476138%_))
                                  _%candidate476157%_))
                               (_%value476173%_
                                (let ((_%owner476165%_ _%h476135%_)
                                      (_%candidate476167%_ _%value476141%_))
                                  _%candidate476167%_)))
                          (##fast-call
                           __hash-put!
                           _%h476135%_
                           _%key476163%_
                           _%value476173%_)))))))
        (let* ((_%modid476015%_
                (##structure-ref _%ctx476011%_ '1 gx#expander-context::t '#f))
               (_%modid-str476017%_ (symbol->string _%modid476015%_)))
          (if (or (##string-prefix? '"gerbil/runtime" _%modid-str476017%_)
                  (##string-prefix? '"gerbil/core" _%modid-str476017%_))
              (for-each _%load-it!476013%_ '(gerbil/builtin))
              (for-each
               _%load-it!476013%_
               '(gerbil/builtin
                 gerbil/runtime/gambit
                 gerbil/runtime/util
                 gerbil/runtime/table
                 gerbil/runtime/control
                 gerbil/runtime/system
                 gerbil/runtime/c3
                 gerbil/runtime/mop
                 gerbil/runtime/mop-system-classes
                 gerbil/runtime/error
                 gerbil/runtime/interface
                 gerbil/runtime/hash
                 gerbil/runtime/thread
                 gerbil/runtime/readtable
                 gerbil/runtime/repl
                 gerbil/runtime/loader
                 gerbil/runtime/init
                 gerbil/runtime)))))))
  (define gxc#optimizer-load-ssxi-deps
    (lambda (_%ctx475818%_)
      (letrec* ((_%loaded475820%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '3
                  gxc#optimizer-info::t
                  '#f))
                (_%seen475823%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%visit-file475824%_
                 (lambda (_%mod476000%_)
                   (let ((_%$%prelude476001476003%_
                          (let ()
                            (##fast-call
                             gx#core-context-prelude__%
                             _%mod476000%_))))
                     (if _%$%prelude476001476003%_
                         (let ((_%prelude476005%_ _%$%prelude476001476003%_))
                           (declare (not safe))
                           (_%load-context475825%_ _%prelude476005%_))
                         '#f))
                   (let _%walk476007%_ ((_%mod476009%_ _%mod476000%_))
                     (for-each
                      _%visit-import475826%_
                      (##structure-ref
                       _%mod476009%_
                       '8
                       gx#module-context::t
                       '#f))
                     (for-each
                      _%walk476007%_
                      (##structure-ref
                       _%mod476009%_
                       '12
                       gx#module-context::t
                       '#f)))))
                (_%load-context475825%_
                 (lambda (_%mod475883%_)
                   (if (or (let* ((_%h475891%_ _%loaded475820%_)
                                  (_%key475894%_
                                   (##structure-ref
                                    _%mod475883%_
                                    '1
                                    gx#expander-context::t
                                    '#f))
                                  (_%key475915%_
                                   (let ((_%owner475907%_ _%h475891%_)
                                         (_%candidate475909%_ _%key475894%_))
                                     _%candidate475909%_)))
                             (##fast-call
                              __hash-get
                              _%h475891%_
                              _%key475915%_))
                           (let* ((_%h475926%_ _%seen475823%_)
                                  (_%key475929%_ _%mod475883%_)
                                  (_%key475950%_
                                   (let ((_%owner475942%_ _%h475926%_)
                                         (_%candidate475944%_ _%key475929%_))
                                     _%candidate475944%_)))
                             (##fast-call
                              __hash-get
                              _%h475926%_
                              _%key475950%_)))
                       '#!void
                       (begin
                         (let* ((_%h475957%_ _%seen475823%_)
                                (_%key475960%_ _%mod475883%_)
                                (_%value475963%_ '#t)
                                (_%key475985%_
                                 (let ((_%owner475977%_ _%h475957%_)
                                       (_%candidate475979%_ _%key475960%_))
                                   _%candidate475979%_))
                                (_%value475995%_
                                 (let ((_%owner475987%_ _%h475957%_)
                                       (_%candidate475989%_ _%value475963%_))
                                   _%candidate475989%_)))
                           (##fast-call
                            __hash-put!
                            _%h475957%_
                            _%key475985%_
                            _%value475995%_))
                         (if (##structure-instance-of?
                              _%mod475883%_
                              'gx#prelude-context::t)
                             (let ()
                               (for-each
                                _%visit-import475826%_
                                (##unchecked-structure-ref
                                 _%mod475883%_
                                 '7
                                 '#f
                                 '#f))
                               (gxc#optimizer-load-ssxi _%mod475883%_))
                             (if (##structure-instance-of?
                                  (##structure-ref
                                   _%mod475883%_
                                   '3
                                   gx#phi-context::t
                                   '#f)
                                  'gx#module-context::t)
                                 (let ((__tmp477091
                                        (##structure-ref
                                         _%mod475883%_
                                         '3
                                         gx#phi-context::t
                                         '#f)))
                                   (declare (not safe))
                                   (_%load-context475825%_ __tmp477091))
                                 (let ()
                                   (let ()
                                     (declare (not safe))
                                     (_%visit-file475824%_ _%mod475883%_))
                                   (gxc#optimizer-load-ssxi
                                    _%mod475883%_))))))))
                (_%visit-import475826%_
                 (lambda (_%in475873%_)
                   (if (or (##structure-instance-of?
                            _%in475873%_
                            'gx#module-context::t)
                           (##structure-instance-of?
                            _%in475873%_
                            'gx#prelude-context::t))
                       (let ()
                         (declare (not safe))
                         (_%load-context475825%_ _%in475873%_))
                       (if (##structure-direct-instance-of?
                            _%in475873%_
                            'gx#module-import::t)
                           (let ((__tmp477092
                                  (##unchecked-structure-ref
                                   _%in475873%_
                                   '1
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%visit-import475826%_ __tmp477092))
                           (if (##structure-direct-instance-of?
                                _%in475873%_
                                'gx#module-export::t)
                               (let ((__tmp477093
                                      (##unchecked-structure-ref
                                       _%in475873%_
                                       '1
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%visit-import475826%_ __tmp477093))
                               (if (##structure-direct-instance-of?
                                    _%in475873%_
                                    'gx#import-set::t)
                                   (let ((__tmp477094
                                          (##unchecked-structure-ref
                                           _%in475873%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%visit-import475826%_ __tmp477094))
                                   (let ()
                                     (declare (not safe))
                                     (error '"Unexpected module import"
                                            _%in475873%_)))))))))
        (let* ((_%h475833%_ _%seen475823%_)
               (_%key475836%_ _%ctx475818%_)
               (_%value475839%_ '#t)
               (_%key475861%_
                (let ((_%owner475853%_ _%h475833%_)
                      (_%candidate475855%_ _%key475836%_))
                  _%candidate475855%_))
               (_%value475871%_
                (let ((_%owner475863%_ _%h475833%_)
                      (_%candidate475865%_ _%value475839%_))
                  _%candidate475865%_)))
          (##fast-call __hash-put! _%h475833%_ _%key475861%_ _%value475871%_))
        (let () (declare (not safe)) (_%visit-file475824%_ _%ctx475818%_)))))
  (define gxc#optimizer-load-ssxi
    (lambda (_%ctx475713%_)
      (if (and (##structure-instance-of? _%ctx475713%_ 'gx#module-context::t)
               (list? (##unchecked-structure-ref _%ctx475713%_ '7 '#f '#f)))
          '#!void
          (let* ((_%ht475715%_
                  (##structure-ref
                   (let ()
                     (declare (not safe))
                     (gxc#current-compile-optimizer-info))
                   '3
                   gxc#optimizer-info::t
                   '#f))
                 (_%id475719%_
                  (##structure-ref
                   _%ctx475713%_
                   '1
                   gx#expander-context::t
                   '#f))
                 (_%mod475753%_
                  (let* ((_%h475727%_ _%ht475715%_)
                         (_%key475730%_ _%id475719%_)
                         (_%key475751%_
                          (let ((_%owner475743%_ _%h475727%_)
                                (_%candidate475745%_ _%key475730%_))
                            _%candidate475745%_)))
                    (##fast-call __hash-get _%h475727%_ _%key475751%_)))
                 (_%$e475757%_ _%mod475753%_))
            (if _%$e475757%_
                _%$e475757%_
                (let* ((_%mod475760%_
                        (gxc#optimizer-import-ssxi _%ctx475713%_))
                       (_%val475765%_
                        (let ((_%$e475762%_ _%mod475760%_))
                          (if _%$e475762%_ _%$e475762%_ '#!void))))
                  (let* ((_%h475778%_ _%ht475715%_)
                         (_%key475781%_ _%id475719%_)
                         (_%value475784%_ _%val475765%_)
                         (_%key475806%_
                          (let ((_%owner475798%_ _%h475778%_)
                                (_%candidate475800%_ _%key475781%_))
                            _%candidate475800%_))
                         (_%value475816%_
                          (let ((_%owner475808%_ _%h475778%_)
                                (_%candidate475810%_ _%value475784%_))
                            _%candidate475810%_)))
                    (##fast-call
                     __hash-put!
                     _%h475778%_
                     _%key475806%_
                     _%value475816%_))
                  _%val475765%_))))))
  (define gxc#compiled-ssxi-sources
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       '#t)))
  (define gxc#optimizer-import-ssxi
    (lambda (_%ctx475635%_)
      (let ((_%$%path475636475638%_
             (if (##structure-instance-of? _%ctx475635%_ 'gx#module-context::t)
                 (##unchecked-structure-ref _%ctx475635%_ '7 '#f '#f)
                 (##structure-ref
                  _%ctx475635%_
                  '6
                  gx#prelude-context::t
                  '#f))))
        (if _%$%path475636475638%_
            (let ((_%path475640%_ _%$%path475636475638%_))
              (if (string? _%path475640%_)
                  (if (and (##structure-instance-of?
                            _%ctx475635%_
                            'gx#module-context::t)
                           (not (equal? (path-extension _%path475640%_)
                                        '".ssi")))
                      (let ((_%sidecar475642%_
                             (path-expand
                              (##string-append
                               (let ()
                                 (##fast-call
                                  gxc#compile-module-output-base
                                  _%ctx475635%_))
                               '".ssxi"))))
                        (if (##file-exists? _%sidecar475642%_)
                            (if (eq? _%ctx475635%_
                                     (let* ((_%h475653%_
                                             gxc#compiled-ssxi-sources)
                                            (_%key475656%_ _%sidecar475642%_)
                                            (_%key475677%_
                                             (let ((_%owner475669%_
                                                    _%h475653%_)
                                                   (_%candidate475671%_
                                                    _%key475656%_))
                                               _%candidate475671%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h475653%_
                                        _%key475677%_)))
                                (let* ((_%path475679%_ _%sidecar475642%_)
                                       (_%id475682%_
                                        (##unchecked-structure-ref
                                         _%ctx475635%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%path475686%_ _%path475679%_)
                                       (_%id475692%_ _%id475682%_))
                                  (gxc#__read-ssxi!
                                   _%path475686%_
                                   _%id475692%_))
                                (if (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimize))
                                    (if (eq? (let ()
                                               (declare (not safe))
                                               (gx#current-compilation-target))
                                             'C)
                                        (gxc#import-source-fixed-entries!
                                         _%ctx475635%_
                                         _%sidecar475642%_)
                                        '#f)
                                    '#f))
                            '#f))
                      (let* ((_%provider475696%_ _%path475640%_)
                             (_%id475699%_
                              (##structure-ref
                               _%ctx475635%_
                               '1
                               gx#expander-context::t
                               '#f))
                             (_%provider475703%_ _%provider475696%_)
                             (_%id475709%_ _%id475699%_))
                        (gxc#__load-adjacent-ssxi!
                         _%provider475703%_
                         _%id475709%_)))
                  '#f))
            '#f))))
  (define gxc#import-source-fixed-entries!
    (lambda (_%ctx475346%_ _%path475347%_)
      (letrec* ((_%entries475349%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '8
                  gxc#optimizer-info::t
                  '#f))
                (_%arities475352%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%read-arities475353%_
                 (lambda (_%port475518%_)
                   (if (equal? (read _%port475518%_)
                               (cons 'gerbil-ssxi
                                     (cons '1
                                           (cons (##structure-ref
                                                  _%ctx475346%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)
                                                 '()))))
                       (let _%loop475520%_ ()
                         (let ((_%record475523%_ (read _%port475518%_)))
                           (if (eof-object? _%record475523%_)
                               '#!void
                               (begin
                                 (let* ((_%$%record475524475539%_
                                         _%record475523%_)
                                        (_%$%E475527475543%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (error '"No clause matching"
                                                    _%$%record475524475539%_
                                                    '(['declare-type
                                                       name
                                                       _
                                                       arity])
                                                    '(_)))
                                           '#!void)))
                                   (let ((_%$%K475529475610%_
                                          (lambda (_%arity475554%_
                                                   _%name475555%_)
                                            (let* ((_%h475570%_
                                                    _%arities475352%_)
                                                   (_%key475573%_
                                                    _%name475555%_)
                                                   (_%value475576%_
                                                    _%arity475554%_)
                                                   (_%key475598%_
                                                    (let ((_%owner475590%_
                                                           _%h475570%_)
                                                          (_%candidate475592%_
                                                           _%key475573%_))
                                                      _%candidate475592%_))
                                                   (_%value475608%_
                                                    (let ((_%owner475600%_
                                                           _%h475570%_)
                                                          (_%candidate475602%_
                                                           _%value475576%_))
                                                      _%candidate475602%_)))
                                              (##fast-call
                                               __hash-put!
                                               _%h475570%_
                                               _%key475598%_
                                               _%value475608%_))))
                                         (_%$%K475528475548%_
                                          (lambda () '#!void)))
                                     (if (pair? _%$%record475524475539%_)
                                         (let ((_%$%tl475531475615%_
                                                (##cdr _%$%record475524475539%_))
                                               (_%$%hd475530475613%_
                                                (##car _%$%record475524475539%_)))
                                           (if (##eq? _%$%hd475530475613%_
                                                      'declare-type)
                                               (if (pair? _%$%tl475531475615%_)
                                                   (let ((_%$%tl475533475620%_
                                                          (##cdr _%$%tl475531475615%_))
                                                         (_%$%hd475532475618%_
                                                          (##car _%$%tl475531475615%_)))
                                                     (if (pair? _%$%tl475533475620%_)
                                                         (let ((_%$%tl475535475625%_
                                                                (##cdr _%$%tl475533475620%_)))
                                                           (if (pair? _%$%tl475535475625%_)
                                                               (let ((_%$%tl475537475630%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl475535475625%_))
                             (_%$%hd475536475628%_
                              (##car _%$%tl475535475625%_)))
                         (if (null? _%$%tl475537475630%_)
                             (let ((_%name475623%_ _%$%hd475532475618%_)
                                   (_%arity475633%_ _%$%hd475536475628%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K475529475610%_
                                  _%arity475633%_
                                  _%name475623%_)))
                             '#!void))
                       '#!void))
                 '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)
                                               '#!void))
                                         '#!void)))
                                 (let ()
                                   (declare (not safe))
                                   (_%loop475520%_))))))
                       '#!void)))
                (_%visit475354%_
                 (lambda (_%hd475377%_ _%rhs475378%_)
                   (let* ((_%__stx476375476376%_ _%hd475377%_)
                          (_%$%g475381475391%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx476375476376%_)))))
                     (let ((_%__kont476377476378%_
                            (lambda (_%$%g475383475411%_)
                              (if (and (fxzero? (let ()
                                                  (declare (not safe))
                                                  (gx#current-expander-phi)))
                                       (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g475383475411%_)))
                                  (let ((_%$%name475421475423%_
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g475383475411%_))))
                                    (if _%$%name475421475423%_
                                        (let* ((_%name475425%_
                                                _%$%name475421475423%_)
                                               (_%$%arity475426475462%_
                                                (let* ((_%h475436%_
                                                        _%arities475352%_)
                                                       (_%key475439%_
                                                        _%name475425%_)
                                                       (_%key475460%_
                                                        (let ((_%owner475452%_
                                                               _%h475436%_)
                                                              (_%candidate475454%_
                                                               _%key475439%_))
                                                          _%candidate475454%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h475436%_
                                                   _%key475460%_))))
                                          (if _%$%arity475426475462%_
                                              (let ((_%arity475464%_
                                                     _%$%arity475426475462%_))
                                                (if (eqv? _%arity475464%_
                                                          (gxc#fixed-entry-arity
                                                           _%$%g475383475411%_
                                                           _%rhs475378%_))
                                                    (let* ((_%h475475%_
                                                            _%entries475349%_)
                                                           (_%key475478%_
                                                            _%name475425%_)
                                                           (_%value475481%_
                                                            _%arity475464%_)
                                                           (_%key475503%_
                                                            (let ((_%owner475495%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h475475%_)
                          (_%candidate475497%_ _%key475478%_))
                      _%candidate475497%_))
                   (_%value475513%_
                    (let ((_%owner475505%_ _%h475475%_)
                          (_%candidate475507%_ _%value475481%_))
                      _%candidate475507%_)))
              (##fast-call
               __hash-put!
               _%h475475%_
               _%key475503%_
               _%value475513%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#f))
                                        '#f))
                                  '#!void)))
                           (_%__kont476379476380%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx476375476376%_))
                           (let ((_%$%e475384475403%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx476375476376%_))))
                             (let ((_%$%tl475386475408%_
                                    (##cdr _%$%e475384475403%_))
                                   (_%$%hd475385475406%_
                                    (##car _%$%e475384475403%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl475386475408%_))
                                   (_%__kont476377476378%_
                                    _%$%hd475385475406%_)
                                   (_%__kont476379476380%_))))
                           (_%__kont476379476380%_)))))))
        (##call-with-input-file _%path475347%_ _%read-arities475353%_)
        (if (##fxpositive?
             (let () (##fast-call hash-length _%arities475352%_)))
            (let ((__tmp477095
                   (lambda ()
                     (let ((__tmp477096
                            (lambda ()
                              (let* ((_%stx475358%_
                                      (##structure-ref
                                       _%ctx475346%_
                                       '11
                                       gx#module-context::t
                                       '#f))
                                     (_%visit475361%_ _%visit475354%_)
                                     (_%visit475368%_
                                      (let ((_%val475365%_ _%visit475361%_))
                                        _%val475365%_)))
                                (##fast-call
                                 gxc#__apply-module-proof-definitions__%
                                 '#f
                                 _%visit475368%_
                                 _%stx475358%_))
                              '#t)))
                       (##fast-call
                        call-with-parameters__1
                        __tmp477096
                        gx#current-expander-phi
                        '0)))))
              (##fast-call
               call-with-parameters__1
               __tmp477095
               gx#current-expander-context
               _%ctx475346%_))
            '#f))))
  (define gxc#__load-adjacent-ssxi!
    (lambda (_%provider475300%_ _%id475301%_)
      (let* ((_%provider475310%_ _%provider475300%_)
             (_%id475315%_ _%id475301%_))
        (if (equal? (path-extension _%provider475310%_) '".ssi")
            (let ((_%path475325%_
                   (##string-append
                    (path-strip-extension _%provider475310%_)
                    '".ssxi")))
              (if (##file-exists? _%path475325%_)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"Missing SSXI, rebuild the provider"
                     _%provider475310%_
                     _%id475315%_
                     _%path475325%_)))
              (let* ((_%path475327%_ _%path475325%_)
                     (_%id475330%_ _%id475315%_)
                     (_%path475334%_ _%path475327%_)
                     (_%id475342%_ _%id475330%_))
                (gxc#__read-ssxi! _%path475334%_ _%id475342%_)))
            '#f))))
  (define gxc#load-adjacent-ssxi!
    (lambda (_%provider475275%_ _%id475276%_)
      (let* ((_%provider475285%_ _%provider475275%_)
             (_%id475290%_ _%id475276%_))
        (gxc#__load-adjacent-ssxi! _%provider475285%_ _%id475290%_))))
  (define gxc#__read-ssxi!
    (lambda (_%path474076%_ _%id474077%_)
      (let* ((_%path474086%_ _%path474076%_) (_%id474091%_ _%id474077%_))
        (letrec ((_%decode474101%_
                  (lambda (_%type474674%_)
                    (letrec ((_%procedure474676%_
                              (lambda (_%make475190%_ _%args475191%_)
                                (let* ((_%$%args475192475211%_ _%args475191%_)
                                       (_%$%E475195475215%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%args475192475211%_
                                                   '([arity
                                                      dispatch
                                                      signature:
                                                      sig])
                                                   '([arity dispatch])))
                                          '#!void)))
                                  (let ((_%$%K475201475246%_
                                         (lambda (_%sig475242%_
                                                  _%dispatch475243%_
                                                  _%arity475244%_)
                                           (_%make475190%_
                                            _%arity475244%_
                                            _%dispatch475243%_
                                            'signature:
                                            (let ((_g477052_
                                                   gxc#make-!signature)
                                                  (_g477053_ _%sig475242%_))
                                              (if (list? _g477053_)
                                                  (##apply _g477052_ _g477053_)
                                                  (apply _g477052_
                                                         _g477053_))))))
                                        (_%$%K475196475222%_
                                         (lambda (_%dispatch475219%_
                                                  _%arity475220%_)
                                           (_%make475190%_
                                            _%arity475220%_
                                            _%dispatch475219%_))))
                                    (let* ((_%__match476425476426%_
                                            (lambda (_%$%hd475197475225%_
                                                     _%$%tl475198475227%_
                                                     _%$%hd475199475232%_
                                                     _%$%tl475200475234%_)
                                              (let ((_%arity475230%_
                                                     _%$%hd475197475225%_)
                                                    (_%dispatch475237%_
                                                     _%$%hd475199475232%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E475195475215%_)))))
                                           (_%__match476419476420%_
                                            (lambda (_%$%hd475197475225%_
                                                     _%$%tl475198475227%_)
                                              (let ((_%arity475230%_
                                                     _%$%hd475197475225%_))
                                                (declare (not safe))
                                                (_%$%E475195475215%_)))))
                                      (if (pair? _%$%args475192475211%_)
                                          (let ((_%$%tl475203475251%_
                                                 (##cdr _%$%args475192475211%_))
                                                (_%$%hd475202475249%_
                                                 (##car _%$%args475192475211%_)))
                                            (if (pair? _%$%tl475203475251%_)
                                                (let ((_%$%tl475205475258%_
                                                       (##cdr _%$%tl475203475251%_))
                                                      (_%$%hd475204475256%_
                                                       (##car _%$%tl475203475251%_)))
                                                  (if (pair? _%$%tl475205475258%_)
                                                      (let ((_%$%tl475207475265%_
                                                             (##cdr _%$%tl475205475258%_))
                                                            (_%$%hd475206475263%_
                                                             (##car _%$%tl475205475258%_)))
                                                        (if (##eq? _%$%hd475206475263%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'signature:)
                    (if (pair? _%$%tl475207475265%_)
                        (let ((_%$%tl475209475270%_
                               (##cdr _%$%tl475207475265%_))
                              (_%$%hd475208475268%_
                               (##car _%$%tl475207475265%_)))
                          (if (null? _%$%tl475209475270%_)
                              (let ((_%arity475254%_ _%$%hd475202475249%_)
                                    (_%dispatch475261%_ _%$%hd475204475256%_)
                                    (_%sig475273%_ _%$%hd475208475268%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K475201475246%_
                                   _%sig475273%_
                                   _%dispatch475261%_
                                   _%arity475254%_)))
                              (_%__match476425476426%_
                               _%$%hd475202475249%_
                               _%$%tl475203475251%_
                               _%$%hd475204475256%_
                               _%$%tl475205475258%_)))
                        (_%__match476425476426%_
                         _%$%hd475202475249%_
                         _%$%tl475203475251%_
                         _%$%hd475204475256%_
                         _%$%tl475205475258%_))
                    (_%__match476425476426%_
                     _%$%hd475202475249%_
                     _%$%tl475203475251%_
                     _%$%hd475204475256%_
                     _%$%tl475205475258%_)))
              (if (null? _%$%tl475205475258%_)
                  (let ((_%arity475230%_ _%$%hd475202475249%_)
                        (_%dispatch475237%_ _%$%hd475204475256%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K475196475222%_
                       _%dispatch475237%_
                       _%arity475230%_)))
                  (_%__match476425476426%_
                   _%$%hd475202475249%_
                   _%$%tl475203475251%_
                   _%$%hd475204475256%_
                   _%$%tl475205475258%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match476419476420%_
                                                 _%$%hd475202475249%_
                                                 _%$%tl475203475251%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E475195475215%_)))))))))
                      (let* ((_%$%type474677474787%_ _%type474674%_)
                             (_%$%else474695474795%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gxc#raise-compile-error
                                   '"Unknown SSXI type declaration"
                                   _%path474086%_
                                   _%type474674%_)))))
                        (let ((_%$%K474781475175%_
                               (lambda (_%expr475173%_)
                                 (let ()
                                   (##fast-call
                                    gxc#optimizer-resolve-type-expression
                                    _%path474086%_
                                    _%expr475173%_))))
                              (_%$%K474778475160%_
                               (lambda (_%args475158%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure474676%_
                                    gxc#make-!lambda
                                    _%args475158%_))))
                              (_%$%K474775475144%_
                               (lambda (_%clauses475138%_)
                                 (let ((__obj477054
                                        (##structure
                                         gxc#!case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp477097
                                          (map (lambda (_%$%g475139475141%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure474676%_
                                                    gxc#make-!lambda
                                                    _%$%g475139475141%_)))
                                               _%clauses475138%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj477054
                                      __tmp477097))
                                   __obj477054)))
                              (_%$%K474772475124%_
                               (lambda (_%args475122%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure474676%_
                                    gxc#make-!primitive-lambda
                                    _%args475122%_))))
                              (_%$%K474769475108%_
                               (lambda (_%clauses475102%_)
                                 (let ((__obj477055
                                        (##structure
                                         gxc#!primitive-case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp477098
                                          (map (lambda (_%$%g475103475105%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure474676%_
                                                    gxc#make-!primitive-lambda
                                                    _%$%g475103475105%_)))
                                               _%clauses475102%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj477055
                                      __tmp477098))
                                   __obj477055)))
                              (_%$%K474766475088%_
                               (lambda (_%fields475086%_)
                                 (let ((_g477056_ gxc#make-!class)
                                       (_g477057_ _%fields475086%_))
                                   (if (list? _g477057_)
                                       (##apply _g477056_ _g477057_)
                                       (apply _g477056_ _g477057_)))))
                              (_%$%K474761475067%_
                               (lambda (_%name475065%_)
                                 (##structure gxc#!alias::t _%name475065%_)))
                              (_%$%K474756475046%_
                               (lambda (_%klass475044%_)
                                 (let ((__obj477058
                                        (##structure
                                         gxc#!predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!predicate:::init!
                                      __obj477058
                                      _%klass475044%_))
                                   __obj477058)))
                              (_%$%K474751475025%_
                               (lambda (_%klass475023%_)
                                 (let ((__obj477059
                                        (##structure
                                         gxc#!primitive-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!primitive-predicate:::init!
                                      __obj477059
                                      _%klass475023%_))
                                   __obj477059)))
                              (_%$%K474746475004%_
                               (lambda (_%klass475002%_)
                                 (let ((__obj477060
                                        (##structure
                                         gxc#!instance-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#!instance-predicate:::init!
                                      __obj477060
                                      _%klass475002%_))
                                   __obj477060)))
                              (_%$%K474741474983%_
                               (lambda (_%klass474981%_)
                                 (let ((__obj477061
                                        (##structure
                                         gxc#!interface-satisfiability-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!interface-satisfiability-predicate:::init!
                                      __obj477061
                                      _%klass474981%_))
                                   __obj477061)))
                              (_%$%K474736474962%_
                               (lambda (_%klass474960%_)
                                 (let ((__obj477062
                                        (##structure
                                         gxc#!constructor::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!constructor:::init!
                                      __obj477062
                                      _%klass474960%_))
                                   __obj477062)))
                              (_%$%K474727474927%_
                               (lambda (_%checked?474923%_
                                        _%slot474924%_
                                        _%klass474925%_)
                                 (let ((__obj477063
                                        (##structure
                                         gxc#!accessor::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!accessor:::init!
                                      __obj477063
                                      _%klass474925%_
                                      _%slot474924%_
                                      _%checked?474923%_))
                                   __obj477063)))
                              (_%$%K474718474890%_
                               (lambda (_%checked?474886%_
                                        _%slot474887%_
                                        _%klass474888%_)
                                 (let ((__obj477064
                                        (##structure
                                         gxc#!mutator::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!mutator:::init!
                                      __obj477064
                                      _%klass474888%_
                                      _%slot474887%_
                                      _%checked?474886%_))
                                   __obj477064)))
                              (_%$%K474711474860%_
                               (lambda (_%methods474857%_ _%klass474858%_)
                                 (##structure
                                  gxc#!interface::t
                                  _%klass474858%_
                                  _%methods474857%_)))
                              (_%$%K474704474831%_
                               (lambda (_%dispatch474828%_ _%table474829%_)
                                 (let ((__obj477065
                                        (##structure
                                         gxc#!kw-lambda::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda:::init!
                                      __obj477065
                                      _%table474829%_
                                      _%dispatch474828%_))
                                   __obj477065)))
                              (_%$%K474697474802%_
                               (lambda (_%main474799%_ _%keys474800%_)
                                 (let ((__obj477066
                                        (##structure
                                         gxc#!kw-lambda-primary::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda-primary:::init!
                                      __obj477066
                                      _%keys474800%_
                                      _%main474799%_))
                                   __obj477066))))
                          (if (pair? _%$%type474677474787%_)
                              (let ((_%$%tl474783475180%_
                                     (##cdr _%$%type474677474787%_))
                                    (_%$%hd474782475178%_
                                     (##car _%$%type474677474787%_)))
                                (if (##eq? _%$%hd474782475178%_ '@type)
                                    (if (pair? _%$%tl474783475180%_)
                                        (let ((_%$%tl474785475185%_
                                               (##cdr _%$%tl474783475180%_))
                                              (_%$%hd474784475183%_
                                               (##car _%$%tl474783475180%_)))
                                          (if (null? _%$%tl474785475185%_)
                                              (let ((_%expr475188%_
                                                     _%$%hd474784475183%_))
                                                (declare (not safe))
                                                (_%$%K474781475175%_
                                                 _%expr475188%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else474695474795%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else474695474795%_)))
                                    (if (##eq? _%$%hd474782475178%_ '@lambda)
                                        (let ((_%args475168%_
                                               _%$%tl474783475180%_))
                                          (declare (not safe))
                                          (_%$%K474778475160%_ _%args475168%_))
                                        (if (##eq? _%$%hd474782475178%_
                                                   '@case-lambda)
                                            (let ((_%clauses475152%_
                                                   _%$%tl474783475180%_))
                                              (declare (not safe))
                                              (_%$%K474775475144%_
                                               _%clauses475152%_))
                                            (if (##eq? _%$%hd474782475178%_
                                                       '@primitive-lambda)
                                                (let ((_%args475132%_
                                                       _%$%tl474783475180%_))
                                                  (declare (not safe))
                                                  (_%$%K474772475124%_
                                                   _%args475132%_))
                                                (if (##eq? _%$%hd474782475178%_
                                                           '@primitive-case-lambda)
                                                    (let ((_%clauses475116%_
                                                           _%$%tl474783475180%_))
                                                      (declare (not safe))
                                                      (_%$%K474769475108%_
                                                       _%clauses475116%_))
                                                    (if (##eq? _%$%hd474782475178%_
                                                               '@class)
                                                        (let ((_%fields475096%_
                                                               _%$%tl474783475180%_))
                                                          (declare (not safe))
                                                          (_%$%K474766475088%_
                                                           _%fields475096%_))
                                                        (if (##eq? _%$%hd474782475178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '@alias)
                    (if (pair? _%$%tl474783475180%_)
                        (let ((_%$%tl474765475077%_
                               (##cdr _%$%tl474783475180%_))
                              (_%$%hd474764475075%_
                               (##car _%$%tl474783475180%_)))
                          (if (null? _%$%tl474765475077%_)
                              (let ((_%name475080%_ _%$%hd474764475075%_))
                                (##structure gxc#!alias::t _%name475080%_))
                              (let ()
                                (declare (not safe))
                                (_%$%else474695474795%_))))
                        (let () (declare (not safe)) (_%$%else474695474795%_)))
                    (if (##eq? _%$%hd474782475178%_ '@predicate)
                        (if (pair? _%$%tl474783475180%_)
                            (let ((_%$%tl474760475056%_
                                   (##cdr _%$%tl474783475180%_))
                                  (_%$%hd474759475054%_
                                   (##car _%$%tl474783475180%_)))
                              (if (null? _%$%tl474760475056%_)
                                  (let* ((_%klass475059%_ _%$%hd474759475054%_)
                                         (__obj477071
                                          (##structure
                                           gxc#!predicate::t
                                           '#f
                                           '#f)))
                                    (let ()
                                      (##fast-call
                                       gxc#!predicate:::init!
                                       __obj477071
                                       _%klass475059%_))
                                    __obj477071)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else474695474795%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else474695474795%_)))
                        (if (##eq? _%$%hd474782475178%_ '@primitive-predicate)
                            (if (pair? _%$%tl474783475180%_)
                                (let ((_%$%tl474755475035%_
                                       (##cdr _%$%tl474783475180%_))
                                      (_%$%hd474754475033%_
                                       (##car _%$%tl474783475180%_)))
                                  (if (null? _%$%tl474755475035%_)
                                      (let* ((_%klass475038%_
                                              _%$%hd474754475033%_)
                                             (__obj477070
                                              (##structure
                                               gxc#!primitive-predicate::t
                                               '#f
                                               '#f)))
                                        (let ()
                                          (##fast-call
                                           gxc#!primitive-predicate:::init!
                                           __obj477070
                                           _%klass475038%_))
                                        __obj477070)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else474695474795%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else474695474795%_)))
                            (if (##eq? _%$%hd474782475178%_
                                       '@instance-predicate)
                                (if (pair? _%$%tl474783475180%_)
                                    (let ((_%$%tl474750475014%_
                                           (##cdr _%$%tl474783475180%_))
                                          (_%$%hd474749475012%_
                                           (##car _%$%tl474783475180%_)))
                                      (if (null? _%$%tl474750475014%_)
                                          (let* ((_%klass475017%_
                                                  _%$%hd474749475012%_)
                                                 (__obj477069
                                                  (##structure
                                                   gxc#!instance-predicate::t
                                                   '#f
                                                   '#f)))
                                            (let ()
                                              (declare (not safe))
                                              (gxc#!instance-predicate:::init!
                                               __obj477069
                                               _%klass475017%_))
                                            __obj477069)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else474695474795%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else474695474795%_)))
                                (if (##eq? _%$%hd474782475178%_
                                           '@interface-satisfiability-predicate)
                                    (if (pair? _%$%tl474783475180%_)
                                        (let ((_%$%tl474745474993%_
                                               (##cdr _%$%tl474783475180%_))
                                              (_%$%hd474744474991%_
                                               (##car _%$%tl474783475180%_)))
                                          (if (null? _%$%tl474745474993%_)
                                              (let* ((_%klass474996%_
                                                      _%$%hd474744474991%_)
                                                     (__obj477068
                                                      (##structure
                                                       gxc#!interface-satisfiability-predicate::t
                                                       '#f
                                                       '#f)))
                                                (let ()
                                                  (##fast-call
                                                   gxc#!interface-satisfiability-predicate:::init!
                                                   __obj477068
                                                   _%klass474996%_))
                                                __obj477068)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else474695474795%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else474695474795%_)))
                                    (if (##eq? _%$%hd474782475178%_
                                               '@constructor)
                                        (if (pair? _%$%tl474783475180%_)
                                            (let ((_%$%tl474740474972%_
                                                   (##cdr _%$%tl474783475180%_))
                                                  (_%$%hd474739474970%_
                                                   (##car _%$%tl474783475180%_)))
                                              (if (null? _%$%tl474740474972%_)
                                                  (let* ((_%klass474975%_
                                                          _%$%hd474739474970%_)
                                                         (__obj477067
                                                          (##structure
                                                           gxc#!constructor::t
                                                           '#f
                                                           '#f)))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#!constructor:::init!
                                                       __obj477067
                                                       _%klass474975%_))
                                                    __obj477067)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else474695474795%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else474695474795%_)))
                                        (if (##eq? _%$%hd474782475178%_
                                                   '@accessor)
                                            (if (pair? _%$%tl474783475180%_)
                                                (let ((_%$%tl474731474937%_
                                                       (##cdr _%$%tl474783475180%_))
                                                      (_%$%hd474730474935%_
                                                       (##car _%$%tl474783475180%_)))
                                                  (if (pair? _%$%tl474731474937%_)
                                                      (let ((_%$%tl474733474944%_
                                                             (##cdr _%$%tl474731474937%_))
                                                            (_%$%hd474732474942%_
                                                             (##car _%$%tl474731474937%_)))
                                                        (if (pair? _%$%tl474733474944%_)
                                                            (let ((_%$%tl474735474951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl474733474944%_))
                          (_%$%hd474734474949%_ (##car _%$%tl474733474944%_)))
                      (if (null? _%$%tl474735474951%_)
                          (let ((_%klass474940%_ _%$%hd474730474935%_)
                                (_%slot474947%_ _%$%hd474732474942%_)
                                (_%checked?474954%_ _%$%hd474734474949%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K474727474927%_
                               _%checked?474954%_
                               _%slot474947%_
                               _%klass474940%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else474695474795%_))))
                    (let () (declare (not safe)) (_%$%else474695474795%_))))
              (let () (declare (not safe)) (_%$%else474695474795%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else474695474795%_)))
                                            (if (##eq? _%$%hd474782475178%_
                                                       '@mutator)
                                                (if (pair? _%$%tl474783475180%_)
                                                    (let ((_%$%tl474722474900%_
                                                           (##cdr _%$%tl474783475180%_))
                                                          (_%$%hd474721474898%_
                                                           (##car _%$%tl474783475180%_)))
                                                      (if (pair? _%$%tl474722474900%_)
                                                          (let ((_%$%tl474724474907%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl474722474900%_))
                        (_%$%hd474723474905%_ (##car _%$%tl474722474900%_)))
                    (if (pair? _%$%tl474724474907%_)
                        (let ((_%$%tl474726474914%_
                               (##cdr _%$%tl474724474907%_))
                              (_%$%hd474725474912%_
                               (##car _%$%tl474724474907%_)))
                          (if (null? _%$%tl474726474914%_)
                              (let ((_%klass474903%_ _%$%hd474721474898%_)
                                    (_%slot474910%_ _%$%hd474723474905%_)
                                    (_%checked?474917%_ _%$%hd474725474912%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K474718474890%_
                                   _%checked?474917%_
                                   _%slot474910%_
                                   _%klass474903%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else474695474795%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else474695474795%_))))
                  (let () (declare (not safe)) (_%$%else474695474795%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else474695474795%_)))
                                                (if (##eq? _%$%hd474782475178%_
                                                           '@interface)
                                                    (if (pair? _%$%tl474783475180%_)
                                                        (let ((_%$%tl474715474870%_
                                                               (##cdr _%$%tl474783475180%_))
                                                              (_%$%hd474714474868%_
                                                               (##car _%$%tl474783475180%_)))
                                                          (if (pair? _%$%tl474715474870%_)
                                                              (let ((_%$%tl474717474877%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl474715474870%_))
                            (_%$%hd474716474875%_
                             (##car _%$%tl474715474870%_)))
                        (if (null? _%$%tl474717474877%_)
                            (let ((_%klass474873%_ _%$%hd474714474868%_)
                                  (_%methods474880%_ _%$%hd474716474875%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K474711474860%_
                                 _%methods474880%_
                                 _%klass474873%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else474695474795%_))))
                      (let () (declare (not safe)) (_%$%else474695474795%_))))
                (let () (declare (not safe)) (_%$%else474695474795%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (##eq? _%$%hd474782475178%_
                                                               '@kw-lambda)
                                                        (if (pair? _%$%tl474783475180%_)
                                                            (let ((_%$%tl474708474841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl474783475180%_))
                          (_%$%hd474707474839%_ (##car _%$%tl474783475180%_)))
                      (if (pair? _%$%tl474708474841%_)
                          (let ((_%$%tl474710474848%_
                                 (##cdr _%$%tl474708474841%_))
                                (_%$%hd474709474846%_
                                 (##car _%$%tl474708474841%_)))
                            (if (null? _%$%tl474710474848%_)
                                (let ((_%table474844%_ _%$%hd474707474839%_)
                                      (_%dispatch474851%_
                                       _%$%hd474709474846%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K474704474831%_
                                     _%dispatch474851%_
                                     _%table474844%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else474695474795%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else474695474795%_))))
                    (let () (declare (not safe)) (_%$%else474695474795%_)))
                (if (##eq? _%$%hd474782475178%_ '@kw-lambda-dispatch)
                    (if (pair? _%$%tl474783475180%_)
                        (let ((_%$%tl474701474812%_
                               (##cdr _%$%tl474783475180%_))
                              (_%$%hd474700474810%_
                               (##car _%$%tl474783475180%_)))
                          (if (pair? _%$%tl474701474812%_)
                              (let ((_%$%tl474703474819%_
                                     (##cdr _%$%tl474701474812%_))
                                    (_%$%hd474702474817%_
                                     (##car _%$%tl474701474812%_)))
                                (if (null? _%$%tl474703474819%_)
                                    (let ((_%keys474815%_ _%$%hd474700474810%_)
                                          (_%main474822%_
                                           _%$%hd474702474817%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K474697474802%_
                                         _%main474822%_
                                         _%keys474815%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else474695474795%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%else474695474795%_))))
                        (let () (declare (not safe)) (_%$%else474695474795%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else474695474795%_))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%else474695474795%_)))))))))
          (let ()
            (declare (not safe))
            (gxc#verbose '"Loading SSXI " _%path474086%_))
          (##call-with-input-file
           _%path474086%_
           (lambda (_%port474103%_)
             (let ((_%header474110%_ (read _%port474103%_)))
               (if (equal? _%header474110%_
                           (cons 'gerbil-ssxi
                                 (cons '1 (cons _%id474091%_ '()))))
                   '#!void
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Incompatible SSXI header; rebuild the provider"
                      _%path474086%_
                      _%id474091%_
                      _%header474110%_))))
             (let _%loop474112%_ ()
               (let ((_%record474115%_ (read _%port474103%_)))
                 (if (eof-object? _%record474115%_)
                     '#!void
                     (begin
                       (let* ((_%$%record474116474204%_ _%record474115%_)
                              (_%$%else474127474212%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Unknown SSXI declaration"
                                    _%path474086%_
                                    _%record474115%_)))))
                         (let ((_%$%K474194474645%_
                                (lambda (_%arity474593%_
                                         _%type474594%_
                                         _%name474595%_)
                                  (let ((__tmp477099
                                         (let ()
                                           (declare (not safe))
                                           (_%decode474101%_ _%type474594%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name474595%_
                                     __tmp477099))
                                  (let* ((_%h474605%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '8
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%key474608%_ _%name474595%_)
                                         (_%value474611%_ _%arity474593%_)
                                         (_%key474633%_
                                          (let ((_%owner474625%_ _%h474605%_)
                                                (_%candidate474627%_
                                                 _%key474608%_))
                                            _%candidate474627%_))
                                         (_%value474643%_
                                          (let ((_%owner474635%_ _%h474605%_)
                                                (_%candidate474637%_
                                                 _%value474611%_))
                                            _%candidate474637%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h474605%_
                                     _%key474633%_
                                     _%value474643%_))))
                               (_%$%K474187474568%_
                                (lambda (_%type474565%_ _%name474566%_)
                                  (let ((__tmp477100
                                         (let ()
                                           (declare (not safe))
                                           (_%decode474101%_ _%type474565%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name474566%_
                                     __tmp477100))))
                               (_%$%K474180474539%_
                                (lambda (_%type474483%_ _%name474484%_)
                                  (let* ((_%h474499%_
                                          (let ()
                                            (##fast-call
                                             gxc#optimizer-case-dispatch)))
                                         (_%key474502%_ _%name474484%_)
                                         (_%value474505%_
                                          (let ()
                                            (declare (not safe))
                                            (_%decode474101%_ _%type474483%_)))
                                         (_%key474527%_
                                          (let ((_%owner474519%_ _%h474499%_)
                                                (_%candidate474521%_
                                                 _%key474502%_))
                                            _%candidate474521%_))
                                         (_%value474537%_
                                          (let ((_%owner474529%_ _%h474499%_)
                                                (_%candidate474531%_
                                                 _%value474505%_))
                                            _%candidate474531%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h474499%_
                                     _%key474527%_
                                     _%value474537%_))))
                               (_%$%K474173474457%_
                                (lambda (_%type474454%_ _%name474455%_)
                                  (let ((__tmp477101
                                         (let ()
                                           (declare (not safe))
                                           (_%decode474101%_ _%type474454%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-class!
                                     _%name474455%_
                                     __tmp477101))
                                  (let ((__tmp477102
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-resolve-class
                                            _%path474086%_
                                            'class::t))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name474455%_
                                     __tmp477102))))
                               (_%$%K474166474428%_
                                (lambda (_%type474425%_ _%name474426%_)
                                  (let ((__tmp477103
                                         (let ()
                                           (declare (not safe))
                                           (_%decode474101%_ _%type474425%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-builtin-class!
                                     _%name474426%_
                                     __tmp477103))))
                               (_%$%K474155474385%_
                                (lambda (_%rebind?474380%_
                                         _%impl474381%_
                                         _%method474382%_
                                         _%klass474383%_)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-declare-method!__%
                                     _%klass474383%_
                                     _%method474382%_
                                     _%impl474381%_
                                     _%rebind?474380%_))))
                               (_%$%K474150474359%_
                                (lambda (_%clauses474356%_ _%name474357%_)
                                  (let ()
                                    (##fast-call
                                     gxc#load-predicate-summary!
                                     _%name474357%_
                                     _%clauses474356%_))))
                               (_%$%K474143474330%_
                                (lambda (_%summary474327%_ _%name474328%_)
                                  (let ()
                                    (##fast-call
                                     gxc#register-higher-order-summary!
                                     _%name474328%_
                                     _%summary474327%_))))
                               (_%$%K474136474299%_
                                (lambda (_%premises474270%_
                                         _%head474271%_
                                         _%name474272%_)
                                  (let* ((_%rules474274%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '9
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%name474277%_ _%name474272%_)
                                         (_%head474280%_ _%head474271%_)
                                         (_%premises474283%_
                                          _%premises474270%_)
                                         (_%rules474287%_ _%rules474274%_))
                                    (##fast-call
                                     gxc#__inference-add-rule!
                                     _%rules474287%_
                                     _%name474277%_
                                     _%head474280%_
                                     _%premises474283%_))))
                               (_%$%K474129474244%_
                                (lambda (_%code474216%_ _%name474217%_)
                                  (let ((_%proc474219%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-lookup-type
                                            _%name474217%_))))
                                    (if (##structure-instance-of?
                                         _%proc474219%_
                                         'gxc#!lambda::t)
                                        '#!void
                                        (let ()
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           '"SSXI inline rule requires a procedure declaration"
                                           _%path474086%_
                                           _%name474217%_)))
                                    (let* ((_%type474221%_ _%proc474219%_)
                                           (_%code474224%_ _%code474216%_)
                                           (_%type474228%_ _%type474221%_))
                                      (##fast-call
                                       gxc#__install-compiled-inline-rule!
                                       _%type474228%_
                                       _%code474224%_))))))
                           (if (pair? _%$%record474116474204%_)
                               (let ((_%$%tl474196474650%_
                                      (##cdr _%$%record474116474204%_))
                                     (_%$%hd474195474648%_
                                      (##car _%$%record474116474204%_)))
                                 (if (##eq? _%$%hd474195474648%_ 'declare-type)
                                     (if (pair? _%$%tl474196474650%_)
                                         (let ((_%$%tl474198474655%_
                                                (##cdr _%$%tl474196474650%_))
                                               (_%$%hd474197474653%_
                                                (##car _%$%tl474196474650%_)))
                                           (if (pair? _%$%tl474198474655%_)
                                               (let ((_%$%tl474200474662%_
                                                      (##cdr _%$%tl474198474655%_))
                                                     (_%$%hd474199474660%_
                                                      (##car _%$%tl474198474655%_)))
                                                 (if (pair? _%$%tl474200474662%_)
                                                     (let ((_%$%tl474202474669%_
                                                            (##cdr _%$%tl474200474662%_))
                                                           (_%$%hd474201474667%_
                                                            (##car _%$%tl474200474662%_)))
                                                       (if (null? _%$%tl474202474669%_)
                                                           (let ((_%name474658%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd474197474653%_)
                         (_%type474665%_ _%$%hd474199474660%_)
                         (_%arity474672%_ _%$%hd474201474667%_))
                     (let ()
                       (declare (not safe))
                       (_%$%K474194474645%_
                        _%arity474672%_
                        _%type474665%_
                        _%name474658%_)))
                   (let () (declare (not safe)) (_%$%else474127474212%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (null? _%$%tl474200474662%_)
                                                         (let ((_%name474581%_
                                                                _%$%hd474197474653%_)
                                                               (_%type474588%_
                                                                _%$%hd474199474660%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K474187474568%_
                                                              _%type474588%_
                                                              _%name474581%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else474127474212%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else474127474212%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else474127474212%_)))
                                     (if (##eq? _%$%hd474195474648%_
                                                'declare-case-dispatch)
                                         (if (pair? _%$%tl474196474650%_)
                                             (let ((_%$%tl474184474549%_
                                                    (##cdr _%$%tl474196474650%_))
                                                   (_%$%hd474183474547%_
                                                    (##car _%$%tl474196474650%_)))
                                               (if (pair? _%$%tl474184474549%_)
                                                   (let ((_%$%tl474186474556%_
                                                          (##cdr _%$%tl474184474549%_))
                                                         (_%$%hd474185474554%_
                                                          (##car _%$%tl474184474549%_)))
                                                     (if (null? _%$%tl474186474556%_)
                                                         (let ((_%name474552%_
                                                                _%$%hd474183474547%_)
                                                               (_%type474559%_
                                                                _%$%hd474185474554%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K474180474539%_
                                                              _%type474559%_
                                                              _%name474552%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else474127474212%_))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else474127474212%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else474127474212%_)))
                                         (if (##eq? _%$%hd474195474648%_
                                                    'declare-class)
                                             (if (pair? _%$%tl474196474650%_)
                                                 (let ((_%$%tl474177474467%_
                                                        (##cdr _%$%tl474196474650%_))
                                                       (_%$%hd474176474465%_
                                                        (##car _%$%tl474196474650%_)))
                                                   (if (pair? _%$%tl474177474467%_)
                                                       (let ((_%$%tl474179474474%_
                                                              (##cdr _%$%tl474177474467%_))
                                                             (_%$%hd474178474472%_
                                                              (##car _%$%tl474177474467%_)))
                                                         (if (null? _%$%tl474179474474%_)
                                                             (let ((_%name474470%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd474176474465%_)
                           (_%type474477%_ _%$%hd474178474472%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K474173474457%_ _%type474477%_ _%name474470%_)))
                     (let () (declare (not safe)) (_%$%else474127474212%_))))
               (let () (declare (not safe)) (_%$%else474127474212%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else474127474212%_)))
                                             (if (##eq? _%$%hd474195474648%_
                                                        'declare-builtin-class)
                                                 (if (pair? _%$%tl474196474650%_)
                                                     (let ((_%$%tl474170474438%_
                                                            (##cdr _%$%tl474196474650%_))
                                                           (_%$%hd474169474436%_
                                                            (##car _%$%tl474196474650%_)))
                                                       (if (pair? _%$%tl474170474438%_)
                                                           (let ((_%$%tl474172474445%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##cdr _%$%tl474170474438%_))
                         (_%$%hd474171474443%_ (##car _%$%tl474170474438%_)))
                     (if (null? _%$%tl474172474445%_)
                         (let ((_%name474441%_ _%$%hd474169474436%_)
                               (_%type474448%_ _%$%hd474171474443%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K474166474428%_
                              _%type474448%_
                              _%name474441%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else474127474212%_))))
                   (let () (declare (not safe)) (_%$%else474127474212%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else474127474212%_)))
                                                 (if (##eq? _%$%hd474195474648%_
                                                            'declare-method)
                                                     (if (pair? _%$%tl474196474650%_)
                                                         (let ((_%$%tl474159474395%_
                                                                (##cdr _%$%tl474196474650%_))
                                                               (_%$%hd474158474393%_
                                                                (##car _%$%tl474196474650%_)))
                                                           (if (pair? _%$%tl474159474395%_)
                                                               (let ((_%$%tl474161474402%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl474159474395%_))
                             (_%$%hd474160474400%_
                              (##car _%$%tl474159474395%_)))
                         (if (pair? _%$%tl474161474402%_)
                             (let ((_%$%tl474163474409%_
                                    (##cdr _%$%tl474161474402%_))
                                   (_%$%hd474162474407%_
                                    (##car _%$%tl474161474402%_)))
                               (if (pair? _%$%tl474163474409%_)
                                   (let ((_%$%tl474165474416%_
                                          (##cdr _%$%tl474163474409%_))
                                         (_%$%hd474164474414%_
                                          (##car _%$%tl474163474409%_)))
                                     (if (null? _%$%tl474165474416%_)
                                         (let ((_%klass474398%_
                                                _%$%hd474158474393%_)
                                               (_%method474405%_
                                                _%$%hd474160474400%_)
                                               (_%impl474412%_
                                                _%$%hd474162474407%_)
                                               (_%rebind?474419%_
                                                _%$%hd474164474414%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K474155474385%_
                                              _%rebind?474419%_
                                              _%impl474412%_
                                              _%method474405%_
                                              _%klass474398%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else474127474212%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else474127474212%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else474127474212%_))))
                       (let () (declare (not safe)) (_%$%else474127474212%_))))
                 (let () (declare (not safe)) (_%$%else474127474212%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##eq? _%$%hd474195474648%_
                                                                'declare-predicate)
                                                         (if (pair? _%$%tl474196474650%_)
                                                             (let ((_%$%tl474154474369%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##cdr _%$%tl474196474650%_))
                           (_%$%hd474153474367%_ (##car _%$%tl474196474650%_)))
                       (let ((_%name474372%_ _%$%hd474153474367%_)
                             (_%clauses474374%_ _%$%tl474154474369%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K474150474359%_
                            _%clauses474374%_
                            _%name474372%_))))
                     (let () (declare (not safe)) (_%$%else474127474212%_)))
                 (if (##eq? _%$%hd474195474648%_ 'declare-higher-order-summary)
                     (if (pair? _%$%tl474196474650%_)
                         (let ((_%$%tl474147474340%_
                                (##cdr _%$%tl474196474650%_))
                               (_%$%hd474146474338%_
                                (##car _%$%tl474196474650%_)))
                           (if (pair? _%$%tl474147474340%_)
                               (let ((_%$%tl474149474347%_
                                      (##cdr _%$%tl474147474340%_))
                                     (_%$%hd474148474345%_
                                      (##car _%$%tl474147474340%_)))
                                 (if (null? _%$%tl474149474347%_)
                                     (let ((_%name474343%_
                                            _%$%hd474146474338%_)
                                           (_%summary474350%_
                                            _%$%hd474148474345%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K474143474330%_
                                          _%summary474350%_
                                          _%name474343%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else474127474212%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else474127474212%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else474127474212%_)))
                     (if (##eq? _%$%hd474195474648%_ 'declare-inference-rule)
                         (if (pair? _%$%tl474196474650%_)
                             (let ((_%$%tl474140474309%_
                                    (##cdr _%$%tl474196474650%_))
                                   (_%$%hd474139474307%_
                                    (##car _%$%tl474196474650%_)))
                               (if (pair? _%$%tl474140474309%_)
                                   (let ((_%$%tl474142474316%_
                                          (##cdr _%$%tl474140474309%_))
                                         (_%$%hd474141474314%_
                                          (##car _%$%tl474140474309%_)))
                                     (let ((_%name474312%_
                                            _%$%hd474139474307%_)
                                           (_%head474319%_
                                            _%$%hd474141474314%_)
                                           (_%premises474321%_
                                            _%$%tl474142474316%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K474136474299%_
                                          _%premises474321%_
                                          _%head474319%_
                                          _%name474312%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else474127474212%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else474127474212%_)))
                         (if (##eq? _%$%hd474195474648%_ 'declare-inline-rule!)
                             (if (pair? _%$%tl474196474650%_)
                                 (let ((_%$%tl474133474254%_
                                        (##cdr _%$%tl474196474650%_))
                                       (_%$%hd474132474252%_
                                        (##car _%$%tl474196474650%_)))
                                   (if (pair? _%$%tl474133474254%_)
                                       (let ((_%$%tl474135474261%_
                                              (##cdr _%$%tl474133474254%_))
                                             (_%$%hd474134474259%_
                                              (##car _%$%tl474133474254%_)))
                                         (if (null? _%$%tl474135474261%_)
                                             (let ((_%name474257%_
                                                    _%$%hd474132474252%_)
                                                   (_%code474264%_
                                                    _%$%hd474134474259%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K474129474244%_
                                                  _%code474264%_
                                                  _%name474257%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else474127474212%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else474127474212%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else474127474212%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else474127474212%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (let ()
                                 (declare (not safe))
                                 (_%$%else474127474212%_)))))
                       (let () (declare (not safe)) (_%loop474112%_))))))))
          '#t))))
  (define gxc#read-ssxi!
    (lambda (_%path474051%_ _%id474052%_)
      (let* ((_%path474061%_ _%path474051%_) (_%id474066%_ _%id474052%_))
        (gxc#__read-ssxi! _%path474061%_ _%id474066%_))))
  (define gxc#__write-ssxi
    (lambda (_%id474024%_ _%records474025%_ _%port474026%_)
      (let ((_%id474035%_ _%id474024%_))
        (letrec ((_%emit474047%_
                  (lambda (_%record474049%_)
                    (if (and (pair? _%record474049%_)
                             (eq? (##car _%record474049%_) 'begin))
                        (for-each _%emit474047%_ (##cdr _%record474049%_))
                        (begin
                          (write _%record474049%_ _%port474026%_)
                          (newline _%port474026%_))))))
          (let ((__tmp477104
                 (cons 'gerbil-ssxi (cons '1 (cons _%id474035%_ '())))))
            (declare (not safe))
            (_%emit474047%_ __tmp477104))
          (let () (declare (not safe)) (_%emit474047%_ _%records474025%_))))))
  (define gxc#write-ssxi
    (lambda (_%id474001%_ _%records474002%_ _%port474003%_)
      (let ((_%id474012%_ _%id474001%_))
        (gxc#__write-ssxi _%id474012%_ _%records474002%_ _%port474003%_))))
  (define gxc#check-source__%
    (lambda (_%stx473761%_
             _%generate-specializers?473762%_
             _%sources473763%_
             _%emit-method473764%_)
      (letrec* ((_%rules473766%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '9
                  gxc#optimizer-info::t
                  '#f))
                (_%calls473769%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%writes473770%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%candidates473771%_
                 (let* ((_%stx473937%_ _%stx473761%_)
                        (_%rules473940%_ _%rules473766%_)
                        (_%sources473943%_ _%sources473763%_)
                        (_%calls473946%_ _%calls473769%_)
                        (_%writes473949%_ _%writes473770%_)
                        (_%rules473953%_ _%rules473940%_)
                        (_%sources473970%_
                         (let ((_%val473962%_ _%sources473943%_))
                           (if (or (not _%val473962%_)
                                   (##structure-direct-instance-of?
                                    _%val473962%_
                                    'HashTable::t))
                               _%val473962%_
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (__raise-contract-violation
                                    'gerbil/compiler/optimize
                                    '((lambda (val)
                                        (or (not val) (HashTable? val)))
                                      val)
                                    _%val473962%_))
                                 '#!void))))
                        (_%calls473973%_ _%calls473946%_)
                        (_%writes473976%_ _%writes473949%_))
                   (##fast-call
                    gxc#__collect-source-bindings__%
                    _%stx473937%_
                    _%rules473953%_
                    _%sources473970%_
                    _%calls473973%_
                    _%writes473976%_))))
        (let ()
          (##fast-call gxc#apply-collect-top-level-type-info _%stx473761%_))
        (let* ((_%stx473773%_ _%stx473761%_)
               (_%emit473778%_
                (lambda (_%decl473776%_)
                  (let ((_g477072_ gxc#optimizer-declare-method!)
                        (_g477073_ (cdr _%decl473776%_)))
                    (if (list? _g477073_)
                        (##apply _g477072_ _g477073_)
                        (apply _g477072_ _g477073_)))
                  (_%emit-method473764%_ _%decl473776%_)))
               (_%emit473785%_
                (let ((_%val473782%_ _%emit473778%_)) _%val473782%_)))
          (gxc#__collect-method-declarations__%
           '#f
           _%emit473785%_
           _%stx473773%_))
        (let* ((_%predicate-facts473813%_
                (let* ((_%stx473792%_ _%stx473761%_)
                       (_%rules473795%_ _%rules473766%_)
                       (_%candidates473798%_ _%candidates473771%_)
                       (_%rules473802%_ _%rules473795%_)
                       (_%candidates473809%_ _%candidates473798%_))
                  (##fast-call
                   gxc#__infer-predicate-summaries!
                   _%stx473792%_
                   _%rules473802%_
                   _%candidates473809%_)))
               (_%arithmetic473834%_
                (let* ((_%rules473815%_ _%rules473766%_)
                       (_%predicates473818%_ _%predicate-facts473813%_)
                       (_%sources473821%_ _%sources473763%_)
                       (_%rules473825%_ _%rules473815%_))
                  (##fast-call
                   gxc#__make-arithmetic-context__%
                   _%rules473825%_
                   _%predicates473818%_
                   _%sources473821%_)))
               (_%stx473836%_
                (if _%generate-specializers?473762%_
                    (let ((__tmp477105
                           (let ()
                             (##fast-call
                              gxc#apply-generate-method-specializers
                              _%stx473761%_))))
                      (##fast-call gxc#apply-lift-top-lambdas __tmp477105))
                    _%stx473761%_)))
          (let () (##fast-call gxc#apply-collect-type-info _%stx473836%_))
          (let ((__tmp477107
                 (lambda ()
                   (letrec* ((_%guarded473840%_
                              (let ()
                                (##fast-call
                                 gxc#check-component-operations
                                 _%stx473836%_
                                 _%sources473763%_))))
                     (let ()
                       (##fast-call
                        gxc#refine-types!
                        _%guarded473840%_
                        _%calls473769%_
                        _%writes473770%_))
                     (let* ((_%pass473888%_
                             (let* ((_%calls473847%_ _%calls473769%_)
                                    (_%writes473850%_ _%writes473770%_)
                                    (_%changed?473853%_ '#f)
                                    (_%widen?473856%_ '#f)
                                    (_%calls473868%_ _%calls473847%_)
                                    (_%writes473884%_ _%writes473850%_))
                               (##fast-call
                                gxc#__make-::refine-type-info__%
                                '#f
                                _%changed?473853%_
                                _%widen?473856%_
                                _%calls473868%_
                                _%writes473884%_)))
                            (_%projections473891%_
                             (let ()
                               (declare (not safe))
                               (make-hash-table-eq)))
                            (_%checked473934%_
                             (let* ((_%stx473893%_ _%guarded473840%_)
                                    (_%rules473896%_ _%rules473766%_)
                                    (_%rewrite?473899%_
                                     _%generate-specializers?473762%_)
                                    (_%call-atoms473902%_
                                     _%predicate-facts473813%_)
                                    (_%refinement473905%_ _%pass473888%_)
                                    (_%projections473908%_
                                     _%projections473891%_)
                                    (_%arithmetic473911%_
                                     (let ()
                                       (##fast-call
                                        gxc#arithmetic-proof-lowerer
                                        _%arithmetic473834%_)))
                                    (_%rules473915%_ _%rules473896%_)
                                    (_%call-atoms473930%_
                                     (let ((_%val473927%_
                                            _%call-atoms473902%_))
                                       _%val473927%_)))
                               (##fast-call
                                gxc#__infer-source-checks
                                _%stx473893%_
                                _%rules473915%_
                                _%rewrite?473899%_
                                _%call-atoms473930%_
                                _%refinement473905%_
                                _%projections473908%_
                                _%arithmetic473911%_))))
                       (if (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%pass473888%_
                              'changed?))
                           (let ()
                             (##fast-call
                              gxc#refine-types!
                              _%checked473934%_
                              _%calls473769%_
                              _%writes473770%_))
                           '#!void)
                       (let ()
                         (##fast-call
                          gxc#apply-check-return-type__%
                          _%guarded473840%_
                          _%projections473891%_
                          _%sources473763%_))
                       (if _%generate-specializers?473762%_
                           (let ()
                             (##fast-call
                              gxc#optimize-arithmetic__%
                              _%checked473934%_
                              _%rules473766%_
                              _%predicate-facts473813%_
                              _%arithmetic473834%_))
                           _%guarded473840%_)))))
                (__tmp477106
                 (let ()
                   (##fast-call
                    gxc#arithmetic-result-refiner
                    _%arithmetic473834%_))))
            (##fast-call
             call-with-parameters__1
             __tmp477107
             gxc#current-primitive-result-refiner
             __tmp477106))))))
  (define gxc#check-source__0
    (lambda (_%stx473983%_ _%generate-specializers?473984%_)
      (let* ((_%sources473986%_
              (let () (declare (not safe)) (make-hash-table-eq)))
             (_%emit-method473988%_ void))
        (gxc#check-source__%
         _%stx473983%_
         _%generate-specializers?473984%_
         _%sources473986%_
         _%emit-method473988%_))))
  (define gxc#check-source__1
    (lambda (_%stx473990%_ _%generate-specializers?473991%_ _%sources473992%_)
      (let ((_%emit-method473994%_ void))
        (gxc#check-source__%
         _%stx473990%_
         _%generate-specializers?473991%_
         _%sources473992%_
         _%emit-method473994%_))))
  (define gxc#check-source
    (lambda (_g477108_
             _g477109_
             #!optional
             (_g477110_ '#!missing-argument)
             (_g477111_ '#!missing-argument))
      (cond ((##eq? _g477110_ '#!missing-argument)
             (gxc#check-source__0 _g477108_ _g477109_))
            ((##eq? _g477111_ '#!missing-argument)
             (gxc#check-source__1 _g477108_ _g477109_ _g477110_))
            (else
             (gxc#check-source__% _g477108_ _g477109_ _g477110_ _g477111_)))))
  (define gxc#optimize-checked-source__%
    (lambda (_%stx473747%_ _%sources473748%_)
      (let ()
        (##fast-call gxc#apply-collect-top-level-declarations _%stx473747%_))
      (let ((__tmp477112
             (let ()
               (##fast-call gxc#apply-optimize-annotated _%stx473747%_))))
        (##fast-call
         gxc#apply-optimize-call__%
         __tmp477112
         _%sources473748%_))))
  (define gxc#optimize-checked-source__0
    (lambda (_%stx473753%_)
      (let ((_%sources473755%_ '#f))
        (gxc#optimize-checked-source__% _%stx473753%_ _%sources473755%_))))
  (define gxc#optimize-checked-source
    (lambda (_g477113_ #!optional (_g477114_ '#!missing-argument))
      (cond ((##eq? _g477114_ '#!missing-argument)
             (gxc#optimize-checked-source__0 _g477113_))
            (else (gxc#optimize-checked-source__% _g477113_ _g477114_)))))
  (define gxc#optimize-source
    (lambda (_%stx473742%_)
      (let ((_%sources473744%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#optimize-checked-source__%
         (gxc#check-source__1 _%stx473742%_ '#t _%sources473744%_)
         _%sources473744%_))))
  (define gxc#::generate-ssxi::t
    (let ((__tmp477116 (list gxc#::generate-runtime-empty::t))
          (__tmp477115 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-ssxi::t
       '::generate-ssxi
       __tmp477116
       '()
       __tmp477115
       '#f)))
  (define gxc#::generate-ssxi?
    (let () (##fast-call __make-class-predicate gxc#::generate-ssxi::t)))
  (define gxc#make-::generate-ssxi
    (lambda _%$args473739%_
      (##apply make-instance gxc#::generate-ssxi::t _%$args473739%_)))
  (define gxc#::generate-ssxi-bind-methods!
    (let ((__tmp477117
           (lambda ()
             (force gxc#::generate-runtime-empty-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin
                gxc#generate-runtime-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin-syntax
                gxc#generate-ssxi-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin-annotation
                gxc#generate-ssxi-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#module
                gxc#generate-ssxi-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#define-values
                gxc#generate-ssxi-define-values%))
             (let () (##fast-call __seal-class! gxc#::generate-ssxi::t)))))
      (##fast-call make-atomic-promise __tmp477117)))
  (define gxc#apply-generate-ssxi
    (lambda (_%stx473729%_)
      (force gxc#::generate-ssxi-bind-methods!)
      (let* ((_%self473732%_
              (let ((__obj477075 (##structure gxc#::generate-ssxi::t)))
                __obj477075))
             (__tmp477118
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self473732%_
                   _%stx473729%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp477118
         gxc#current-compile-method
         _%self473732%_))))
  (define gxc#generate-ssxi-begin-syntax%
    (lambda (_%self473689%_ _%stx473690%_)
      (let* ((_%$%g473692473702%_
              (lambda (_%$%g473693473699%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g473693473699%_))))
             (_%$%g473691473726%_
              (lambda (_%$%g473693473705%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g473693473705%_))
                    (let ((_%$%e473695473707%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g473693473705%_))))
                      (let ((_%$%hd473696473710%_ (##car _%$%e473695473707%_))
                            (_%$%tl473697473712%_ (##cdr _%$%e473695473707%_)))
                        (let ((__tmp477120
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#generate-runtime-begin%
                                    _%self473689%_
                                    _%stx473690%_))))
                              (__tmp477119
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp477120
                           gx#current-expander-phi
                           __tmp477119))))
                    (let ()
                      (declare (not safe))
                      (_%$%g473692473702%_ _%$%g473693473705%_))))))
        (declare (not safe))
        (_%$%g473691473726%_ _%stx473690%_))))
  (define gxc#generate-ssxi-module%
    (lambda (_%self473628%_ _%stx473629%_)
      (let* ((_%$%g473631473645%_
              (lambda (_%$%g473632473642%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g473632473642%_))))
             (_%$%g473630473686%_
              (lambda (_%$%g473632473648%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g473632473648%_))
                    (let ((_%$%e473635473650%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g473632473648%_))))
                      (let ((_%$%hd473636473653%_ (##car _%$%e473635473650%_))
                            (_%$%tl473637473655%_ (##cdr _%$%e473635473650%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl473637473655%_))
                            (let ((_%$%e473638473658%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl473637473655%_))))
                              (let ((_%$%hd473639473661%_
                                     (##car _%$%e473638473658%_))
                                    (_%$%tl473640473663%_
                                     (##cdr _%$%e473638473658%_)))
                                (let* ((_%ctx473680%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd473639473661%_)))
                                       (_%code473682%_
                                        (##structure-ref
                                         _%ctx473680%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp477121
                                        (lambda ()
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self473628%_
                                             _%code473682%_)))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp477121
                                   gx#current-expander-context
                                   _%ctx473680%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g473631473645%_ _%$%g473632473648%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g473631473645%_ _%$%g473632473648%_))))))
        (declare (not safe))
        (_%$%g473630473686%_ _%stx473629%_))))
  (define gxc#fixed-entry-arity
    (lambda (_%id473453%_ _%rhs473454%_)
      (if (fxzero? (let () (declare (not safe)) (gx#current-expander-phi)))
          (if (let () (##fast-call gxc#mutable-binding? _%id473453%_))
              '#f
              (let _%recur473456%_ ((_%expr473458%_ _%rhs473454%_))
                (let* ((_%__stx476796476797%_ _%expr473458%_)
                       (_%$%g473462473497%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx476796476797%_)))))
                  (let ((_%__kont476798476799%_
                         (lambda (_%$%g473464473612%_)
                           (let ()
                             (declare (not safe))
                             (_%recur473456%_ _%$%g473464473612%_))))
                        (_%__kont476800476801%_
                         (lambda (_%$%g473474473555%_)
                           (length (let ((__tmp477122
                                          (lambda (_%$%g473575473578%_
                                                   _%$%g473576473580%_)
                                            (cons _%$%g473575473578%_
                                                  _%$%g473576473580%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp477122
                                      '()
                                      _%$%g473474473555%_)))))
                        (_%__kont476804476805%_ (lambda () '#f)))
                    (let* ((_%__match476853476854%_
                            (lambda (_%$%e473475473509%_
                                     _%$%hd473476473512%_
                                     _%$%tl473477473514%_
                                     _%$%e473478473517%_
                                     _%$%hd473479473520%_
                                     _%$%tl473480473522%_
                                     _%__splice476802476803%_
                                     _%$%target473481473525%_
                                     _%$%tl473483473527%_)
                              (letrec ((_%$%loop473484473530%_
                                        (lambda (_%$%hd473482473533%_
                                                 _%$%arg473488473535%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd473482473533%_))
                                              (let ((_%$%e473485473537%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd473482473533%_))))
                                                (let ((_%$%lp-tl473487473542%_
                                                       (##cdr _%$%e473485473537%_))
                                                      (_%$%lp-hd473486473540%_
                                                       (##car _%$%e473485473537%_)))
                                                  (let ((__tmp477123
                                                         (cons _%$%lp-hd473486473540%_
                                                               _%$%arg473488473535%_)))
                                                    (declare (not safe))
                                                    (_%$%loop473484473530%_
                                                     _%$%lp-tl473487473542%_
                                                     __tmp477123))))
                                              (let ((_%$%arg473489473545%_
                                                     (reverse _%$%arg473488473535%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl473480473522%_))
                                                    (let ((_%$%e473490473547%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl473480473522%_))))
                                                      (let ((_%$%tl473492473552%_
                                                             (##cdr _%$%e473490473547%_))
                                                            (_%$%hd473491473550%_
                                                             (##car _%$%e473490473547%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl473492473552%_))
                                                            (_%__kont476800476801%_
                                                             _%$%arg473489473545%_)
                                                            (_%__kont476804476805%_))))
                                                    (_%__kont476804476805%_)))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop473484473530%_
                                   _%$%target473481473525%_
                                   '())))))
                           (_%__match476837476838%_
                            (lambda (_%$%e473475473509%_
                                     _%$%hd473476473512%_
                                     _%$%tl473477473514%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd473476473512%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl473477473514%_))
                                      (let ((_%$%e473478473517%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl473477473514%_))))
                                        (let ((_%$%tl473480473522%_
                                               (##cdr _%$%e473478473517%_))
                                              (_%$%hd473479473520%_
                                               (##car _%$%e473478473517%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd473479473520%_))
                                              (let ((_%__splice476802476803%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd473479473520%_
                                                        '0))))
                                                (let ((_%$%tl473483473527%_
                                                       (##vector-ref
                                                        _%__splice476802476803%_
                                                        '1))
                                                      (_%$%target473481473525%_
                                                       (##vector-ref
                                                        _%__splice476802476803%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl473483473527%_))
                                                      (_%__match476853476854%_
                                                       _%$%e473475473509%_
                                                       _%$%hd473476473512%_
                                                       _%$%tl473477473514%_
                                                       _%$%e473478473517%_
                                                       _%$%hd473479473520%_
                                                       _%$%tl473480473522%_
                                                       _%__splice476802476803%_
                                                       _%$%target473481473525%_
                                                       _%$%tl473483473527%_)
                                                      (_%__kont476804476805%_))))
                                              (_%__kont476804476805%_))))
                                      (_%__kont476804476805%_))
                                  (_%__kont476804476805%_)))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx476796476797%_))
                          (let ((_%$%e473465473588%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx476796476797%_))))
                            (let ((_%$%tl473467473593%_
                                   (##cdr _%$%e473465473588%_))
                                  (_%$%hd473466473591%_
                                   (##car _%$%e473465473588%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd473466473591%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd473466473591%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl473467473593%_))
                                          (let ((_%$%e473468473596%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl473467473593%_))))
                                            (let ((_%$%tl473470473601%_
                                                   (##cdr _%$%e473468473596%_))
                                                  (_%$%hd473469473599%_
                                                   (##car _%$%e473468473596%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl473470473601%_))
                                                  (let ((_%$%e473471473604%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl473470473601%_))))
                                                    (let ((_%$%tl473473473609%_
                                                           (##cdr _%$%e473471473604%_))
                                                          (_%$%hd473472473607%_
                                                           (##car _%$%e473471473604%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl473473473609%_))
                                                          (_%__kont476798476799%_
                                                           _%$%hd473472473607%_)
                                                          (_%__kont476804476805%_))))
                                                  (_%__kont476804476805%_))))
                                          (_%__kont476804476805%_))
                                      (_%__match476837476838%_
                                       _%$%e473465473588%_
                                       _%$%hd473466473591%_
                                       _%$%tl473467473593%_))
                                  (_%__kont476804476805%_))))
                          (_%__kont476804476805%_)))))))
          '#f)))
  (define gxc#generate-ssxi-define-values%
    (lambda (_%self473121%_ _%stx473122%_)
      (letrec* ((_%generate-type473124%_
                 (lambda (_%sym473397%_)
                   (let ((_%$e473399%_
                          (let ()
                            (##fast-call
                             gxc#optimizer-lookup-class
                             _%sym473397%_))))
                     (if _%$e473399%_
                         (let ((_%klass473402%_ _%$e473399%_))
                           (let ()
                             (declare (not safe))
                             (gxc#verbose
                              '"generate class decl"
                              _%sym473397%_))
                           (cons 'declare-class
                                 (cons _%sym473397%_
                                       (cons (let ((__method477079
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%klass473402%_
                                                       'typedecl))))
                                               (if __method477079
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method477079
                                                      _%klass473402%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%klass473402%_
                                                              'typedecl))
                                                     '#!void)))
                                             '()))))
                         (let ((_%$e473404%_
                                (let ()
                                  (##fast-call
                                   gxc#optimizer-lookup-type
                                   _%sym473397%_))))
                           (if _%$e473404%_
                               (let ((_%type473407%_ _%$e473404%_))
                                 (let ()
                                   (declare (not safe))
                                   (gxc#verbose
                                    '"generate typedecl "
                                    _%sym473397%_
                                    '" "
                                    _%type473407%_))
                                 (if (##structure-instance-of?
                                      _%type473407%_
                                      'gxc#!class::t)
                                     (cons 'declare-type
                                           (cons _%sym473397%_
                                                 (cons (cons '@type
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call
                              gxc#optimizer-lookup-class-name
                              _%type473407%_))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (and (##structure-instance-of?
                                               _%type473407%_
                                               'gxc#!kw-lambda::t)
                                              (let ((__tmp477124
                                                     (##unchecked-structure-ref
                                                      _%type473407%_
                                                      '4
                                                      '#f
                                                      '#f)))
                                                (##fast-call
                                                 gxc#gensym-reference?
                                                 __tmp477124)))
                                         '(begin)
                                         (let ((_%$e473446%_
                                                (if (##structure-instance-of?
                                                     _%type473407%_
                                                     'gxc#!forall::t)
                                                    (let* ((_%h473420%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#optimizer-case-dispatch)))
                                                           (_%key473423%_
                                                            _%sym473397%_)
                                                           (_%key473444%_
                                                            (let ((_%owner473436%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h473420%_)
                          (_%candidate473438%_ _%key473423%_))
                      _%candidate473438%_)))
              (##fast-call __hash-get _%h473420%_ _%key473444%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f)))
                                           (if _%$e473446%_
                                               (let ((_%dispatch473449%_
                                                      _%$e473446%_))
                                                 (cons 'begin
                                                       (cons (cons 'declare-type
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym473397%_
                                 (cons (let ((__method477077
                                              (let ()
                                                (##fast-call
                                                 method-ref
                                                 _%type473407%_
                                                 'typedecl))))
                                         (if __method477077
                                             (let ()
                                               (declare (not safe))
                                               (__method477077 _%type473407%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (error '"Missing method"
                                                        _%type473407%_
                                                        'typedecl))
                                               '#!void)))
                                       '())))
                     (cons (cons 'declare-case-dispatch
                                 (cons _%sym473397%_
                                       (cons (let ((__method477078
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%dispatch473449%_
                                                       'typedecl))))
                                               (if __method477078
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method477078
                                                      _%dispatch473449%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%dispatch473449%_
                                                              'typedecl))
                                                     '#!void)))
                                             '())))
                           '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons 'declare-type
                                                     (cons _%sym473397%_
                                                           (cons (let ((__method477076
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%type473407%_
                                   'typedecl))))
                           (if __method477076
                               (let ()
                                 (declare (not safe))
                                 (__method477076 _%type473407%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%type473407%_
                                          'typedecl))
                                 '#!void)))
                         '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               '(begin)))))))
                (_%generate-e__476349476350%_
                 (lambda (_%id473304%_ _%rhs473305%_)
                   (let* ((_%sym473307%_
                           (if (let ()
                                 (##fast-call gx#identifier? _%id473304%_))
                               (let ()
                                 (##fast-call
                                  gxc#identifier-symbol
                                  _%id473304%_))
                               '#f))
                          (_%type473309%_
                           (let ()
                             (declare (not safe))
                             (_%generate-type473124%_ _%sym473307%_)))
                          (_%type473367%_
                           (let ((_%$e473311%_
                                  (if _%rhs473305%_
                                      (if (eq? (##car _%type473309%_)
                                               'declare-type)
                                          (gxc#fixed-entry-arity
                                           _%id473304%_
                                           _%rhs473305%_)
                                          '#f)
                                      '#f)))
                             (if _%$e473311%_
                                 (let ((_%arity473314%_ _%$e473311%_))
                                   (let* ((_%h473326%_
                                           (##structure-ref
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-compile-optimizer-info))
                                            '8
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%key473329%_ _%sym473307%_)
                                          (_%value473332%_ _%arity473314%_)
                                          (_%key473354%_
                                           (let ((_%owner473346%_ _%h473326%_)
                                                 (_%candidate473348%_
                                                  _%key473329%_))
                                             _%candidate473348%_))
                                          (_%value473364%_
                                           (let ((_%owner473356%_ _%h473326%_)
                                                 (_%candidate473358%_
                                                  _%value473332%_))
                                             _%candidate473358%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h473326%_
                                      _%key473354%_
                                      _%value473364%_))
                                   (append _%type473309%_
                                           (cons _%arity473314%_ '())))
                                 _%type473309%_)))
                          (_%proofs473384%_
                           (let* ((_%rules473369%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '9
                                    gxc#optimizer-info::t
                                    '#f))
                                  (_%name473372%_ _%sym473307%_)
                                  (_%rules473376%_ _%rules473369%_))
                             (##fast-call
                              gxc#__binding-proof-declarations
                              _%rules473376%_
                              _%name473372%_))))
                     (if (null? _%proofs473384%_)
                         _%type473367%_
                         (cons 'begin
                               (cons _%type473367%_ _%proofs473384%_))))))
                (_%generate-e__0__476351476352%_
                 (lambda (_%id473390%_)
                   (let ((_%rhs473392%_ '#f))
                     (declare (not safe))
                     (_%generate-e__476349476350%_
                      _%id473390%_
                      _%rhs473392%_))))
                (_%generate-e473125%_
                 (lambda (_g477125_ #!optional (_g477126_ '#!missing-argument))
                   (cond ((##eq? _g477126_ '#!missing-argument)
                          ((lambda (_%id473390%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__0__476351476352%_ _%id473390%_)))
                           _g477125_))
                         (else
                          ((lambda (_%id473394%_ _%rhs473395%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__476349476350%_
                                _%id473394%_
                                _%rhs473395%_)))
                           _g477125_
                           _g477126_))))))
        (let* ((_%__stx476856476857%_ _%stx473122%_)
               (_%$%g473130473169%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx476856476857%_)))))
          (let ((_%__kont476858476859%_
                 (lambda (_%$%g473132473283%_ _%$%g473133473284%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-e__476349476350%_
                      _%$%g473133473284%_
                      _%$%g473132473283%_))))
                (_%__kont476860476861%_
                 (lambda (_%$%g473146473220%_)
                   (let ((_%types473244%_
                          (map _%generate-e473125%_
                               (let ((__tmp477127
                                      (lambda (_%$%g473236473239%_
                                               _%$%g473237473241%_)
                                        (cons _%$%g473236473239%_
                                              _%$%g473237473241%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp477127
                                  '()
                                  _%$%g473146473220%_)))))
                     (cons 'begin _%types473244%_)))))
            (let* ((_%__match476911476912%_
                    (lambda (_%$%e473147473174%_
                             _%$%hd473148473177%_
                             _%$%tl473149473179%_
                             _%$%e473150473182%_
                             _%$%hd473151473185%_
                             _%$%tl473152473187%_
                             _%__splice476862476863%_
                             _%$%target473153473190%_
                             _%$%tl473155473192%_)
                      (letrec ((_%$%loop473156473195%_
                                (lambda (_%$%hd473154473198%_
                                         _%$%id473160473200%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd473154473198%_))
                                      (let ((_%$%e473157473202%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd473154473198%_))))
                                        (let ((_%$%lp-tl473159473207%_
                                               (##cdr _%$%e473157473202%_))
                                              (_%$%lp-hd473158473205%_
                                               (##car _%$%e473157473202%_)))
                                          (let ((__tmp477128
                                                 (cons _%$%lp-hd473158473205%_
                                                       _%$%id473160473200%_)))
                                            (declare (not safe))
                                            (_%$%loop473156473195%_
                                             _%$%lp-tl473159473207%_
                                             __tmp477128))))
                                      (let ((_%$%id473161473210%_
                                             (reverse _%$%id473160473200%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl473152473187%_))
                                            (let ((_%$%e473162473212%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl473152473187%_))))
                                              (let ((_%$%tl473164473217%_
                                                     (##cdr _%$%e473162473212%_))
                                                    (_%$%hd473163473215%_
                                                     (##car _%$%e473162473212%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl473164473217%_))
                                                    (_%__kont476860476861%_
                                                     _%$%id473161473210%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g473130473169%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g473130473169%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop473156473195%_
                           _%$%target473153473190%_
                           '())))))
                   (_%__match476903476904%_
                    (lambda (_%$%e473147473174%_
                             _%$%hd473148473177%_
                             _%$%tl473149473179%_
                             _%$%e473150473182%_
                             _%$%hd473151473185%_
                             _%$%tl473152473187%_)
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%hd473151473185%_))
                          (let ((_%__splice476862476863%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%hd473151473185%_
                                    '0))))
                            (let ((_%$%tl473155473192%_
                                   (##vector-ref _%__splice476862476863%_ '1))
                                  (_%$%target473153473190%_
                                   (##vector-ref _%__splice476862476863%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl473155473192%_))
                                  (_%__match476911476912%_
                                   _%$%e473147473174%_
                                   _%$%hd473148473177%_
                                   _%$%tl473149473179%_
                                   _%$%e473150473182%_
                                   _%$%hd473151473185%_
                                   _%$%tl473152473187%_
                                   _%__splice476862476863%_
                                   _%$%target473153473190%_
                                   _%$%tl473155473192%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g473130473169%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g473130473169%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx476856476857%_))
                  (let ((_%$%e473134473251%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx476856476857%_))))
                    (let ((_%$%tl473136473256%_ (##cdr _%$%e473134473251%_))
                          (_%$%hd473135473254%_ (##car _%$%e473134473251%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl473136473256%_))
                          (let ((_%$%e473137473259%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl473136473256%_))))
                            (let ((_%$%tl473139473264%_
                                   (##cdr _%$%e473137473259%_))
                                  (_%$%hd473138473262%_
                                   (##car _%$%e473137473259%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd473138473262%_))
                                  (let ((_%$%e473140473267%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd473138473262%_))))
                                    (let ((_%$%tl473142473272%_
                                           (##cdr _%$%e473140473267%_))
                                          (_%$%hd473141473270%_
                                           (##car _%$%e473140473267%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl473142473272%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl473139473264%_))
                                              (let ((_%$%e473143473275%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl473139473264%_))))
                                                (let ((_%$%tl473145473280%_
                                                       (##cdr _%$%e473143473275%_))
                                                      (_%$%hd473144473278%_
                                                       (##car _%$%e473143473275%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl473145473280%_))
                                                      (_%__kont476858476859%_
                                                       _%$%hd473144473278%_
                                                       _%$%hd473141473270%_)
                                                      (_%__match476903476904%_
                                                       _%$%e473134473251%_
                                                       _%$%hd473135473254%_
                                                       _%$%tl473136473256%_
                                                       _%$%e473137473259%_
                                                       _%$%hd473138473262%_
                                                       _%$%tl473139473264%_))))
                                              (_%__match476903476904%_
                                               _%$%e473134473251%_
                                               _%$%hd473135473254%_
                                               _%$%tl473136473256%_
                                               _%$%e473137473259%_
                                               _%$%hd473138473262%_
                                               _%$%tl473139473264%_))
                                          (_%__match476903476904%_
                                           _%$%e473134473251%_
                                           _%$%hd473135473254%_
                                           _%$%tl473136473256%_
                                           _%$%e473137473259%_
                                           _%$%hd473138473262%_
                                           _%$%tl473139473264%_))))
                                  (_%__match476903476904%_
                                   _%$%e473134473251%_
                                   _%$%hd473135473254%_
                                   _%$%tl473136473256%_
                                   _%$%e473137473259%_
                                   _%$%hd473138473262%_
                                   _%$%tl473139473264%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g473130473169%_)))))
                  (let () (declare (not safe)) (_%$%g473130473169%_)))))))))
  (define gxc#::method-declarations::t
    (let ((__tmp477130 (list gxc#::void::t))
          (__tmp477129 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::method-declarations::t
       '::method-declarations
       __tmp477130
       '(emit)
       __tmp477129
       '#f)))
  (define gxc#::method-declarations?
    (let () (##fast-call __make-class-predicate gxc#::method-declarations::t)))
  (define gxc#::method-declarations-emit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::method-declarations::t
       'emit)))
  (define gxc#::method-declarations-unchecked-emit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::method-declarations::t
       'emit)))
  (define gxc#&::method-declarations-emit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::method-declarations::t
       'emit)))
  (define gxc#&::method-declarations-unchecked-emit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::method-declarations::t
       'emit)))
  (define gxc#__make-::method-declarations__%
    (lambda (_%@@keywords473082%_ _%$%emit473079473083%_)
      (let* ((_%emit473086%_
              (if (eq? _%$%emit473079473083%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit473079473083%_))
             (_%emit473096%_ _%emit473086%_))
        (##structure gxc#::method-declarations::t _%emit473096%_))))
  (define gxc#__make-::method-declarations__@
    (letrec ((_g477132_
              (lambda (_g477133_
                       #!optional
                       (_g477135_ '#!missing-argument)
                       #!rest
                       _g477134_)
                (if (##vector? _g477133_)
                    (let _g477136_ ((_g477138_ _g477135_) (_g477139_ #f))
                      (cond ((##not (##pair? _g477138_))
                             (##apply gxc#__make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g477135_))
                            ((##keyword? (##car _g477138_))
                             (let _g477137_ ((_g477138_ _g477138_)
                                             (_g477131_ absent-value))
                               (if (##pair? _g477138_)
                                   (let ((_g477140_ (##car _g477138_))
                                         (_g477141_ (##cdr _g477138_)))
                                     (cond ((##not (##pair? _g477141_))
                                            (##apply keyword-dispatch
                                                     _g477133_
                                                     _g477132_
                                                     _g477135_))
                                           ((and (##eq? _g477140_ 'emit:)
                                                 (##eq? _g477131_
                                                        absent-value))
                                            (_g477137_
                                             (##cdr _g477141_)
                                             (##car _g477141_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477133_
                                                     _g477132_
                                                     _g477135_))))
                                   (if _g477139_
                                       (begin
                                         (##set-cdr! _g477139_ '())
                                         (##apply gxc#__make-::method-declarations__%
                                                  #f
                                                  _g477131_
                                                  _g477135_))
                                       (gxc#__make-::method-declarations__%
                                        #f
                                        _g477131_)))))
                            ((or (##eq? (##car _g477138_) '#!key)
                                 (##eq? (##car _g477138_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477133_
                                      _g477132_
                                      _g477135_))
                            (else (_g477136_ (##cdr _g477138_) _g477138_))))
                    (##apply gxc#__make-::method-declarations__%
                             _g477133_
                             (symbolic-table-ref _g477133_ 'emit: absent-value)
                             (if (##eq? _g477135_ '#!missing-argument)
                                 _g477134_
                                 (##cons _g477135_ _g477134_)))))))
      _g477132_))
  (define gxc#__make-::method-declarations
    (lambda _%$%args473080473118%_
      (gxc#__make-::method-declarations__@ '#(emit:) _%$%args473080473118%_)))
  (define gxc#make-::method-declarations__%
    (lambda (_%@@keywords473036%_ _%$%emit473033473037%_)
      (let* ((_%emit473040%_
              (if (eq? _%$%emit473033473037%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit473033473037%_))
             (_%emit473053%_
              (let ((_%val473050%_ _%emit473040%_))
                (if (procedure? _%val473050%_)
                    _%val473050%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize
                         '(procedure? val)
                         _%val473050%_))
                      '#!void)))))
        (gxc#__make-::method-declarations__% '#f _%emit473053%_))))
  (define gxc#make-::method-declarations__@
    (letrec ((_g477143_
              (lambda (_g477144_
                       #!optional
                       (_g477146_ '#!missing-argument)
                       #!rest
                       _g477145_)
                (if (##vector? _g477144_)
                    (let _g477147_ ((_g477149_ _g477146_) (_g477150_ #f))
                      (cond ((##not (##pair? _g477149_))
                             (##apply gxc#make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g477146_))
                            ((##keyword? (##car _g477149_))
                             (let _g477148_ ((_g477149_ _g477149_)
                                             (_g477142_ absent-value))
                               (if (##pair? _g477149_)
                                   (let ((_g477151_ (##car _g477149_))
                                         (_g477152_ (##cdr _g477149_)))
                                     (cond ((##not (##pair? _g477152_))
                                            (##apply keyword-dispatch
                                                     _g477144_
                                                     _g477143_
                                                     _g477146_))
                                           ((and (##eq? _g477151_ 'emit:)
                                                 (##eq? _g477142_
                                                        absent-value))
                                            (_g477148_
                                             (##cdr _g477152_)
                                             (##car _g477152_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477144_
                                                     _g477143_
                                                     _g477146_))))
                                   (if _g477150_
                                       (begin
                                         (##set-cdr! _g477150_ '())
                                         (##apply gxc#make-::method-declarations__%
                                                  #f
                                                  _g477142_
                                                  _g477146_))
                                       (gxc#make-::method-declarations__%
                                        #f
                                        _g477142_)))))
                            ((or (##eq? (##car _g477149_) '#!key)
                                 (##eq? (##car _g477149_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477144_
                                      _g477143_
                                      _g477146_))
                            (else (_g477147_ (##cdr _g477149_) _g477149_))))
                    (##apply gxc#make-::method-declarations__%
                             _g477144_
                             (symbolic-table-ref _g477144_ 'emit: absent-value)
                             (if (##eq? _g477146_ '#!missing-argument)
                                 _g477145_
                                 (##cons _g477146_ _g477145_)))))))
      _g477143_))
  (define gxc#make-::method-declarations
    (lambda _%$%args473034473075%_
      (gxc#make-::method-declarations__@ '#(emit:) _%$%args473034473075%_)))
  (define gxc#__::method-declarations-emit-set!
    (lambda (_%$obj473007%_ _%emit473008%_)
      (let* ((_%$obj473017%_ _%$obj473007%_) (_%emit473022%_ _%emit473008%_))
        (##unchecked-structure-set!
         _%$obj473017%_
         _%emit473022%_
         '1
         '#f
         '#f))))
  (define gxc#::method-declarations-emit-set!
    (lambda (_%$obj472974%_ _%emit472976%_)
      (let* ((_%$obj472989%_
              (let ((_%val472986%_ _%$obj472974%_))
                (if (##structure-direct-instance-of?
                     _%val472986%_
                     'gxc#::method-declarations::t)
                    _%val472986%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize
                         '(::method-declarations? val)
                         _%val472986%_))
                      '#!void))))
             (_%emit472997%_
              (let ((_%val472994%_ _%emit472976%_))
                (if (procedure? _%val472994%_)
                    _%val472994%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize
                         '(procedure? val)
                         _%val472994%_))
                      '#!void)))))
        (gxc#__::method-declarations-emit-set!
         _%$obj472989%_
         _%emit472997%_))))
  (define gxc#::method-declarations-bind-methods!
    (let ((__tmp477153
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin-syntax
                gxc#apply-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#call
                gxc#collect-method-declaration%))
             (let ()
               (##fast-call __seal-class! gxc#::method-declarations::t)))))
      (##fast-call make-atomic-promise __tmp477153)))
  (define gxc#__collect-method-declarations__%
    (lambda (_%@@keywords472915%_ _%$%emit472912472916%_ _%stx472917%_)
      (let* ((_%emit472919%_
              (if (eq? _%$%emit472912472916%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit472912472916%_))
             (_%emit472929%_ _%emit472919%_))
        (force gxc#::method-declarations-bind-methods!)
        (let* ((_%self472955%_
                (let* ((_%emit472941%_ _%emit472929%_)
                       (_%emit472948%_
                        (let ((_%val472945%_ _%emit472941%_)) _%val472945%_)))
                  (gxc#__make-::method-declarations__% '#f _%emit472948%_)))
               (__tmp477154
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self472955%_
                     _%stx472917%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp477154
           gxc#current-compile-method
           _%self472955%_)))))
  (define gxc#__collect-method-declarations__@
    (letrec ((_g477156_
              (lambda (_g477157_
                       #!optional
                       (_g477159_ '#!missing-argument)
                       #!rest
                       _g477158_)
                (if (##vector? _g477157_)
                    (let _g477160_ ((_g477162_ _g477159_) (_g477163_ #f))
                      (cond ((##not (##pair? _g477162_))
                             (##apply gxc#__collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g477159_))
                            ((##keyword? (##car _g477162_))
                             (let _g477161_ ((_g477162_ _g477162_)
                                             (_g477155_ absent-value))
                               (if (##pair? _g477162_)
                                   (let ((_g477164_ (##car _g477162_))
                                         (_g477165_ (##cdr _g477162_)))
                                     (cond ((##not (##pair? _g477165_))
                                            (##apply keyword-dispatch
                                                     _g477157_
                                                     _g477156_
                                                     _g477159_))
                                           ((and (##eq? _g477164_ 'emit:)
                                                 (##eq? _g477155_
                                                        absent-value))
                                            (_g477161_
                                             (##cdr _g477165_)
                                             (##car _g477165_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477157_
                                                     _g477156_
                                                     _g477159_))))
                                   (if _g477163_
                                       (begin
                                         (##set-cdr! _g477163_ '())
                                         (##apply gxc#__collect-method-declarations__%
                                                  #f
                                                  _g477155_
                                                  _g477159_))
                                       (gxc#__collect-method-declarations__%
                                        #f
                                        _g477155_)))))
                            ((or (##eq? (##car _g477162_) '#!key)
                                 (##eq? (##car _g477162_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477157_
                                      _g477156_
                                      _g477159_))
                            (else (_g477160_ (##cdr _g477162_) _g477162_))))
                    (##apply gxc#__collect-method-declarations__%
                             _g477157_
                             (symbolic-table-ref _g477157_ 'emit: absent-value)
                             (if (##eq? _g477159_ '#!missing-argument)
                                 _g477158_
                                 (##cons _g477159_ _g477158_)))))))
      _g477156_))
  (define gxc#__collect-method-declarations
    (lambda _%$%args472913472970%_
      (gxc#__collect-method-declarations__@ '#(emit:) _%$%args472913472970%_)))
  (define gxc#collect-method-declarations__%
    (lambda (_%@@keywords472868%_ _%$%emit472865472869%_ _%stx472870%_)
      (let* ((_%emit472873%_
              (if (eq? _%$%emit472865472869%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit472865472869%_))
             (_%emit472886%_
              (let ((_%val472883%_ _%emit472873%_))
                (if (procedure? _%val472883%_)
                    _%val472883%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize.ss\"@436.55-436.59"
                         '(procedure? val)
                         _%val472883%_))
                      '#!void)))))
        (gxc#__collect-method-declarations__%
         '#f
         _%emit472886%_
         _%stx472870%_))))
  (define gxc#collect-method-declarations__@
    (letrec ((_g477167_
              (lambda (_g477168_
                       #!optional
                       (_g477170_ '#!missing-argument)
                       #!rest
                       _g477169_)
                (if (##vector? _g477168_)
                    (let _g477171_ ((_g477173_ _g477170_) (_g477174_ #f))
                      (cond ((##not (##pair? _g477173_))
                             (##apply gxc#collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g477170_))
                            ((##keyword? (##car _g477173_))
                             (let _g477172_ ((_g477173_ _g477173_)
                                             (_g477166_ absent-value))
                               (if (##pair? _g477173_)
                                   (let ((_g477175_ (##car _g477173_))
                                         (_g477176_ (##cdr _g477173_)))
                                     (cond ((##not (##pair? _g477176_))
                                            (##apply keyword-dispatch
                                                     _g477168_
                                                     _g477167_
                                                     _g477170_))
                                           ((and (##eq? _g477175_ 'emit:)
                                                 (##eq? _g477166_
                                                        absent-value))
                                            (_g477172_
                                             (##cdr _g477176_)
                                             (##car _g477176_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477168_
                                                     _g477167_
                                                     _g477170_))))
                                   (if _g477174_
                                       (begin
                                         (##set-cdr! _g477174_ '())
                                         (##apply gxc#collect-method-declarations__%
                                                  #f
                                                  _g477166_
                                                  _g477170_))
                                       (gxc#collect-method-declarations__%
                                        #f
                                        _g477166_)))))
                            ((or (##eq? (##car _g477173_) '#!key)
                                 (##eq? (##car _g477173_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477168_
                                      _g477167_
                                      _g477170_))
                            (else (_g477171_ (##cdr _g477173_) _g477173_))))
                    (##apply gxc#collect-method-declarations__%
                             _g477168_
                             (symbolic-table-ref _g477168_ 'emit: absent-value)
                             (if (##eq? _g477170_ '#!missing-argument)
                                 _g477169_
                                 (##cons _g477170_ _g477169_)))))))
      _g477167_))
  (define gxc#collect-method-declarations
    (lambda _%$%args472866472908%_
      (gxc#collect-method-declarations__@ '#(emit:) _%$%args472866472908%_)))
  (define gxc#__collect-method-declaration%
    (lambda (_%self472837%_ _%stx472838%_)
      (let* ((_%self472847%_ _%self472837%_)
             (_%$%decl472858472860%_
              (let () (##fast-call gxc#method-declaration _%stx472838%_))))
        (if _%$%decl472858472860%_
            (let* ((_%decl472862%_ _%$%decl472858472860%_)
                   (__tmp477177
                    (##unchecked-structure-ref _%self472847%_ '1 '#f '#f)))
              (declare (not safe))
              (__tmp477177 _%decl472862%_))
            '#f))))
  (define gxc#collect-method-declaration%
    (lambda (_%self472815%_ _%stx472816%_)
      (let ((_%self472825%_ _%self472815%_))
        (gxc#__collect-method-declaration% _%self472825%_ _%stx472816%_))))
  (define gxc#generate-ssxi-begin-annotation%
    (lambda (_%self472513%_ _%stx472514%_)
      (let* ((_%__stx476914476915%_ _%stx472514%_)
             (_%$%g472518472582%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx476914476915%_)))))
        (let ((_%__kont476916476917%_
               (lambda (_%$%g472520472777%_
                        _%$%g472521472778%_
                        _%$%g472522472779%_)
                 (let* ((_%rule472802%_
                         (let ()
                           (##fast-call
                            gxc#procedure-specializer-rule
                            _%$%g472522472779%_
                            _%$%g472521472778%_
                            _%$%g472520472777%_)))
                        (_%binding472804%_
                         (let ()
                           (##fast-call
                            gxc#compile-resolve-identifier
                            _%$%g472520472777%_)))
                        (_%signature472809%_
                         (let ((__tmp477178
                                (##structure-ref
                                 _%binding472804%_
                                 '5
                                 gx#runtime-binding::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-meta-type-expression
                            _%stx472514%_
                            __tmp477178))))
                   (cons 'begin
                         (cons (cons 'declare-type
                                     (cons (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g472520472777%_))
                                           (cons (cons '@type
                                                       (cons _%signature472809%_
                                                             '()))
                                                 '())))
                               (cons (cons 'declare-inference-rule
                                           (cons (list-ref _%rule472802%_ '3)
                                                 (cons _%rule472802%_ '())))
                                     '()))))))
              (_%__kont476918476919%_
               (lambda (_%$%g472544472688%_ _%$%g472545472689%_)
                 (let* ((_%id472711%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%$%g472545472689%_)))
                        (_%type472713%_
                         (let ()
                           (##fast-call
                            gxc#optimizer-lookup-type
                            _%id472711%_))))
                   (cons 'declare-inline-rule!
                         (cons _%id472711%_
                               (cons (##structure-ref
                                      _%type472713%_
                                      '6
                                      gxc#!lambda::t
                                      '#f)
                                     '()))))))
              (_%__kont476920476921%_
               (lambda (_%$%g472567472611%_ _%$%g472568472612%_) '(begin))))
          (let* ((_%__match477045477046%_
                  (lambda (_%$%e472569472587%_
                           _%$%hd472570472590%_
                           _%$%tl472571472592%_
                           _%$%e472572472595%_
                           _%$%hd472573472598%_
                           _%$%tl472574472600%_
                           _%$%e472575472603%_
                           _%$%hd472576472606%_
                           _%$%tl472577472608%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl472577472608%_))
                        (_%__kont476920476921%_
                         _%$%hd472576472606%_
                         _%$%hd472573472598%_)
                        (let () (declare (not safe)) (_%$%g472518472582%_)))))
                 (_%__match477039477040%_
                  (lambda (_%$%e472569472587%_
                           _%$%hd472570472590%_
                           _%$%tl472571472592%_
                           _%$%e472572472595%_
                           _%$%hd472573472598%_
                           _%$%tl472574472600%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl472574472600%_))
                        (let ((_%$%e472575472603%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl472574472600%_))))
                          (let ((_%$%tl472577472608%_
                                 (##cdr _%$%e472575472603%_))
                                (_%$%hd472576472606%_
                                 (##car _%$%e472575472603%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl472577472608%_))
                                (_%__kont476920476921%_
                                 _%$%hd472576472606%_
                                 _%$%hd472573472598%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g472518472582%_)))))
                        (let () (declare (not safe)) (_%$%g472518472582%_)))))
                 (_%__match476991476992%_
                  (lambda (_%$%e472546472632%_
                           _%$%hd472547472635%_
                           _%$%tl472548472637%_
                           _%$%e472549472640%_
                           _%$%hd472550472643%_
                           _%$%tl472551472645%_
                           _%$%e472552472648%_
                           _%$%hd472553472651%_
                           _%$%tl472554472653%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@inline
                           _%$%hd472553472651%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl472554472653%_))
                            (let ((_%$%e472555472656%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl472554472653%_))))
                              (let ((_%$%tl472557472661%_
                                     (##cdr _%$%e472555472656%_))
                                    (_%$%hd472556472659%_
                                     (##car _%$%e472555472656%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl472557472661%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl472551472645%_))
                                        (let ((_%$%e472558472664%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl472551472645%_))))
                                          (let ((_%$%tl472560472669%_
                                                 (##cdr _%$%e472558472664%_))
                                                (_%$%hd472559472667%_
                                                 (##car _%$%e472558472664%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd472559472667%_))
                                                (let ((_%$%e472561472672%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd472559472667%_))))
                                                  (let ((_%$%tl472563472677%_
                                                         (##cdr _%$%e472561472672%_))
                                                        (_%$%hd472562472675%_
                                                         (##car _%$%e472561472672%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd472562472675%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd472562472675%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl472563472677%_))
                        (let ((_%$%e472564472680%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl472563472677%_))))
                          (let ((_%$%tl472566472685%_
                                 (##cdr _%$%e472564472680%_))
                                (_%$%hd472565472683%_
                                 (##car _%$%e472564472680%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl472566472685%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl472560472669%_))
                                    (_%__kont476918476919%_
                                     _%$%hd472565472683%_
                                     _%$%hd472556472659%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g472518472582%_)))
                                (_%__match477045477046%_
                                 _%$%e472546472632%_
                                 _%$%hd472547472635%_
                                 _%$%tl472548472637%_
                                 _%$%e472549472640%_
                                 _%$%hd472550472643%_
                                 _%$%tl472551472645%_
                                 _%$%e472558472664%_
                                 _%$%hd472559472667%_
                                 _%$%tl472560472669%_))))
                        (_%__match477045477046%_
                         _%$%e472546472632%_
                         _%$%hd472547472635%_
                         _%$%tl472548472637%_
                         _%$%e472549472640%_
                         _%$%hd472550472643%_
                         _%$%tl472551472645%_
                         _%$%e472558472664%_
                         _%$%hd472559472667%_
                         _%$%tl472560472669%_))
                    (_%__match477045477046%_
                     _%$%e472546472632%_
                     _%$%hd472547472635%_
                     _%$%tl472548472637%_
                     _%$%e472549472640%_
                     _%$%hd472550472643%_
                     _%$%tl472551472645%_
                     _%$%e472558472664%_
                     _%$%hd472559472667%_
                     _%$%tl472560472669%_))
                (_%__match477045477046%_
                 _%$%e472546472632%_
                 _%$%hd472547472635%_
                 _%$%tl472548472637%_
                 _%$%e472549472640%_
                 _%$%hd472550472643%_
                 _%$%tl472551472645%_
                 _%$%e472558472664%_
                 _%$%hd472559472667%_
                 _%$%tl472560472669%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match477045477046%_
                                                 _%$%e472546472632%_
                                                 _%$%hd472547472635%_
                                                 _%$%tl472548472637%_
                                                 _%$%e472549472640%_
                                                 _%$%hd472550472643%_
                                                 _%$%tl472551472645%_
                                                 _%$%e472558472664%_
                                                 _%$%hd472559472667%_
                                                 _%$%tl472560472669%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g472518472582%_)))
                                    (_%__match477039477040%_
                                     _%$%e472546472632%_
                                     _%$%hd472547472635%_
                                     _%$%tl472548472637%_
                                     _%$%e472549472640%_
                                     _%$%hd472550472643%_
                                     _%$%tl472551472645%_))))
                            (_%__match477039477040%_
                             _%$%e472546472632%_
                             _%$%hd472547472635%_
                             _%$%tl472548472637%_
                             _%$%e472549472640%_
                             _%$%hd472550472643%_
                             _%$%tl472551472645%_))
                        (_%__match477039477040%_
                         _%$%e472546472632%_
                         _%$%hd472547472635%_
                         _%$%tl472548472637%_
                         _%$%e472549472640%_
                         _%$%hd472550472643%_
                         _%$%tl472551472645%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx476914476915%_))
                (let ((_%$%e472523472721%_
                       (let () (##fast-call gx#stx-e _%__stx476914476915%_))))
                  (let ((_%$%tl472525472726%_ (##cdr _%$%e472523472721%_))
                        (_%$%hd472524472724%_ (##car _%$%e472523472721%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl472525472726%_))
                        (let ((_%$%e472526472729%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl472525472726%_))))
                          (let ((_%$%tl472528472734%_
                                 (##cdr _%$%e472526472729%_))
                                (_%$%hd472527472732%_
                                 (##car _%$%e472526472729%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd472527472732%_))
                                (let ((_%$%e472529472737%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd472527472732%_))))
                                  (let ((_%$%tl472531472742%_
                                         (##cdr _%$%e472529472737%_))
                                        (_%$%hd472530472740%_
                                         (##car _%$%e472529472737%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd472530472740%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@procedure-specializer
                                               _%$%hd472530472740%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl472531472742%_))
                                                (let ((_%$%e472532472745%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl472531472742%_))))
                                                  (let ((_%$%tl472534472750%_
                                                         (##cdr _%$%e472532472745%_))
                                                        (_%$%hd472533472748%_
                                                         (##car _%$%e472532472745%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl472534472750%_))
                                                        (let ((_%$%e472535472753%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl472534472750%_))))
                  (let ((_%$%tl472537472758%_ (##cdr _%$%e472535472753%_))
                        (_%$%hd472536472756%_ (##car _%$%e472535472753%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl472537472758%_))
                        (let ((_%$%e472538472761%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl472537472758%_))))
                          (let ((_%$%tl472540472766%_
                                 (##cdr _%$%e472538472761%_))
                                (_%$%hd472539472764%_
                                 (##car _%$%e472538472761%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl472540472766%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl472528472734%_))
                                    (let ((_%$%e472541472769%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl472528472734%_))))
                                      (let ((_%$%tl472543472774%_
                                             (##cdr _%$%e472541472769%_))
                                            (_%$%hd472542472772%_
                                             (##car _%$%e472541472769%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl472543472774%_))
                                            (_%__kont476916476917%_
                                             _%$%hd472539472764%_
                                             _%$%hd472536472756%_
                                             _%$%hd472533472748%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g472518472582%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g472518472582%_)))
                                (_%__match477039477040%_
                                 _%$%e472523472721%_
                                 _%$%hd472524472724%_
                                 _%$%tl472525472726%_
                                 _%$%e472526472729%_
                                 _%$%hd472527472732%_
                                 _%$%tl472528472734%_))))
                        (_%__match477039477040%_
                         _%$%e472523472721%_
                         _%$%hd472524472724%_
                         _%$%tl472525472726%_
                         _%$%e472526472729%_
                         _%$%hd472527472732%_
                         _%$%tl472528472734%_))))
                (_%__match477039477040%_
                 _%$%e472523472721%_
                 _%$%hd472524472724%_
                 _%$%tl472525472726%_
                 _%$%e472526472729%_
                 _%$%hd472527472732%_
                 _%$%tl472528472734%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match477039477040%_
                                                 _%$%e472523472721%_
                                                 _%$%hd472524472724%_
                                                 _%$%tl472525472726%_
                                                 _%$%e472526472729%_
                                                 _%$%hd472527472732%_
                                                 _%$%tl472528472734%_))
                                            (_%__match476991476992%_
                                             _%$%e472523472721%_
                                             _%$%hd472524472724%_
                                             _%$%tl472525472726%_
                                             _%$%e472526472729%_
                                             _%$%hd472527472732%_
                                             _%$%tl472528472734%_
                                             _%$%e472529472737%_
                                             _%$%hd472530472740%_
                                             _%$%tl472531472742%_))
                                        (_%__match477039477040%_
                                         _%$%e472523472721%_
                                         _%$%hd472524472724%_
                                         _%$%tl472525472726%_
                                         _%$%e472526472729%_
                                         _%$%hd472527472732%_
                                         _%$%tl472528472734%_))))
                                (_%__match477039477040%_
                                 _%$%e472523472721%_
                                 _%$%hd472524472724%_
                                 _%$%tl472525472726%_
                                 _%$%e472526472729%_
                                 _%$%hd472527472732%_
                                 _%$%tl472528472734%_))))
                        (let () (declare (not safe)) (_%$%g472518472582%_)))))
                (let () (declare (not safe)) (_%$%g472518472582%_))))))))
  (define gxc#!unspecified::typedecl
    (lambda (_%self472491%_)
      (let ((_%self472501%_ _%self472491%_)) '(@type (unspecified)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!unspecified::t
     'typedecl
     gxc#!unspecified::typedecl
     '#f))
  (define gxc#!abort::typedecl
    (lambda (_%self472347%_)
      (let ((_%self472357%_ _%self472347%_)) '(@type (abort)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!abort::t
     'typedecl
     gxc#!abort::typedecl
     '#f))
  (define gxc#!values::typedecl
    (lambda (_%self472203%_)
      (let ((_%self472213%_ _%self472203%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self472213%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!values::t
     'typedecl
     gxc#!values::typedecl
     '#f))
  (define gxc#!application::typedecl
    (lambda (_%self472059%_)
      (let ((_%self472069%_ _%self472059%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self472069%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!application::t
     'typedecl
     gxc#!application::typedecl
     '#f))
  (define gxc#!union::typedecl
    (lambda (_%self471915%_)
      (let ((_%self471925%_ _%self471915%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self471925%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!union::t
     'typedecl
     gxc#!union::typedecl
     '#f))
  (define gxc#!nullable::typedecl
    (lambda (_%self471771%_)
      (let ((_%self471781%_ _%self471771%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self471781%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!nullable::t
     'typedecl
     gxc#!nullable::typedecl
     '#f))
  (define gxc#!alias::typedecl
    (lambda (_%self471627%_)
      (let ((_%self471637%_ _%self471627%_))
        (cons '@alias
              (cons (##unchecked-structure-ref _%self471637%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!alias::t
     'typedecl
     gxc#!alias::typedecl
     '#f))
  (define gxc#!class::typedecl
    (lambda (_%self471371%_)
      (let* ((_%self471381%_ _%self471371%_)
             (_%$%self471392471408%_ _%self471381%_)
             (_%$%E471394471411%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%self471392471408%_
                         '((!class id
                                   super
                                   precendence-list
                                   slots
                                   fields
                                   constructor
                                   struct?
                                   final?
                                   system?
                                   metaclass
                                   methods))))
                '#!void))
             (_%$%K471395471447%_
              (lambda (_%methods471414%_
                       _%metaclass471415%_
                       _%system?471416%_
                       _%final?471417%_
                       _%struct?471418%_
                       _%constructor471419%_
                       _%fields471420%_
                       _%slots471421%_
                       _%precendence-list471422%_
                       _%super471423%_
                       _%id471424%_)
                (cons '@class
                      (cons _%id471424%_
                            (cons _%super471423%_
                                  (cons _%precendence-list471422%_
                                        (cons _%slots471421%_
                                              (cons _%fields471420%_
                                                    (cons _%constructor471419%_
                                                          (cons _%struct?471418%_
                                                                (cons _%final?471417%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%system?471416%_
                                    (cons _%metaclass471415%_
                                          (cons (if _%methods471414%_
                                                    (let ((_%h471435%_
                                                           _%methods471414%_))
                                                      (##fast-call
                                                       __hash->list
                                                       _%h471435%_))
                                                    '#f)
                                                '()))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
             (_%$%e471396471450%_
              (##unchecked-structure-ref _%$%self471392471408%_ '1 '#f '#f))
             (_%id471453%_ _%$%e471396471450%_)
             (_%$%e471397471455%_
              (##unchecked-structure-ref _%$%self471392471408%_ '2 '#f '#f))
             (_%super471458%_ _%$%e471397471455%_)
             (_%$%e471398471460%_
              (##unchecked-structure-ref _%$%self471392471408%_ '3 '#f '#f))
             (_%precendence-list471463%_ _%$%e471398471460%_)
             (_%$%e471399471465%_
              (##unchecked-structure-ref _%$%self471392471408%_ '4 '#f '#f))
             (_%slots471468%_ _%$%e471399471465%_)
             (_%$%e471400471470%_
              (##unchecked-structure-ref _%$%self471392471408%_ '5 '#f '#f))
             (_%fields471473%_ _%$%e471400471470%_)
             (_%$%e471401471475%_
              (##unchecked-structure-ref _%$%self471392471408%_ '6 '#f '#f))
             (_%constructor471478%_ _%$%e471401471475%_)
             (_%$%e471402471480%_
              (##unchecked-structure-ref _%$%self471392471408%_ '7 '#f '#f))
             (_%struct?471483%_ _%$%e471402471480%_)
             (_%$%e471403471485%_
              (##unchecked-structure-ref _%$%self471392471408%_ '8 '#f '#f))
             (_%final?471488%_ _%$%e471403471485%_)
             (_%$%e471404471490%_
              (##unchecked-structure-ref _%$%self471392471408%_ '9 '#f '#f))
             (_%system?471493%_ _%$%e471404471490%_)
             (_%$%e471405471495%_
              (##unchecked-structure-ref _%$%self471392471408%_ '10 '#f '#f))
             (_%metaclass471498%_ _%$%e471405471495%_)
             (_%$%e471406471500%_
              (##unchecked-structure-ref _%$%self471392471408%_ '11 '#f '#f))
             (_%methods471503%_ _%$%e471406471500%_))
        (declare (not safe))
        (_%$%K471395471447%_
         _%methods471503%_
         _%metaclass471498%_
         _%system?471493%_
         _%final?471488%_
         _%struct?471483%_
         _%constructor471478%_
         _%fields471473%_
         _%slots471468%_
         _%precendence-list471463%_
         _%super471458%_
         _%id471453%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class::t
     'typedecl
     gxc#!class::typedecl
     '#f))
  (define gxc#!predicate::typedecl
    (lambda (_%self471227%_)
      (let ((_%self471237%_ _%self471227%_))
        (cons '@predicate
              (cons (##unchecked-structure-ref _%self471237%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     'typedecl
     gxc#!predicate::typedecl
     '#f))
  (define gxc#!instance-predicate::typedecl
    (lambda (_%self471083%_)
      (let ((_%self471093%_ _%self471083%_))
        (cons '@instance-predicate
              (cons (##unchecked-structure-ref _%self471093%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     'typedecl
     gxc#!instance-predicate::typedecl
     '#f))
  (define gxc#!interface-satisfiability-predicate::typedecl
    (lambda (_%self470939%_)
      (let ((_%self470949%_ _%self470939%_))
        (cons '@interface-satisfiability-predicate
              (cons (##unchecked-structure-ref _%self470949%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     'typedecl
     gxc#!interface-satisfiability-predicate::typedecl
     '#f))
  (define gxc#!constructor::typedecl
    (lambda (_%self470795%_)
      (let ((_%self470805%_ _%self470795%_))
        (cons '@constructor
              (cons (##unchecked-structure-ref _%self470805%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     'typedecl
     gxc#!constructor::typedecl
     '#f))
  (define gxc#!accessor::typedecl
    (lambda (_%self470651%_)
      (let ((_%self470661%_ _%self470651%_))
        (cons '@accessor
              (cons (##unchecked-structure-ref _%self470661%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self470661%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self470661%_
                                 '4
                                 '#f
                                 '#f)
                                '())))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!accessor::t
     'typedecl
     gxc#!accessor::typedecl
     '#f))
  (define gxc#!mutator::typedecl
    (lambda (_%self470507%_)
      (let ((_%self470517%_ _%self470507%_))
        (cons '@mutator
              (cons (##unchecked-structure-ref _%self470517%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self470517%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self470517%_
                                 '4
                                 '#f
                                 '#f)
                                '())))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!mutator::t
     'typedecl
     gxc#!mutator::typedecl
     '#f))
  (define gxc#!interface::typedecl
    (lambda (_%self470363%_)
      (let ((_%self470373%_ _%self470363%_))
        (cons '@interface
              (cons (##unchecked-structure-ref _%self470373%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self470373%_ '2 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface::t
     'typedecl
     gxc#!interface::typedecl
     '#f))
  (define gxc#!fn::typedecl
    (lambda (_%self470219%_)
      (let ((_%self470229%_ _%self470219%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self470229%_))
                    '())))))
  (let ()
    (##fast-call bind-method!__% gxc#!fn::t 'typedecl gxc#!fn::typedecl '#f))
  (define gxc#!forall::typedecl
    (lambda (_%self470075%_)
      (let ((_%self470085%_ _%self470075%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self470085%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!forall::t
     'typedecl
     gxc#!forall::typedecl
     '#f))
  (define gxc#!lambda::typedecl
    (lambda (_%self469869%_)
      (let ((_%self469879%_ _%self469869%_))
        (letrec ((_%open?469892%_
                  (lambda (_%term469945%_)
                    (let ((_%$e469947%_
                           (##structure-instance-of?
                            _%term469945%_
                            'gxc#!parameter::t)))
                      (if _%$e469947%_
                          _%$e469947%_
                          (if (pair? _%term469945%_)
                              (let ((_%$e469950%_
                                     (let ((__tmp477179
                                            (##car _%term469945%_)))
                                       (declare (not safe))
                                       (_%open?469892%_ __tmp477179))))
                                (if _%$e469950%_
                                    _%$e469950%_
                                    (let ((__tmp477180 (##cdr _%term469945%_)))
                                      (declare (not safe))
                                      (_%open?469892%_ __tmp477180))))
                              '#f))))))
          (let* ((_%$%self469893469902%_ _%self469879%_)
                 (_%$%E469895469905%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%self469893469902%_
                             '((!lambda _ signature arity dispatch))))
                    '#!void))
                 (_%$%K469896469924%_
                  (lambda (_%dispatch469908%_
                           _%arity469909%_
                           _%signature469910%_)
                    (let ((_%entry469912%_
                           (if _%dispatch469908%_
                               (if (let ()
                                     (##fast-call
                                      gxc#gensym-reference?
                                      _%dispatch469908%_))
                                   '#f
                                   _%dispatch469908%_)
                               '#f)))
                      (if (and _%signature469910%_
                               (if (let ((__tmp477181
                                          (##unchecked-structure-ref
                                           _%signature469910%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%open?469892%_ __tmp477181))
                                   '#f
                                   (not (let ((__tmp477182
                                               (##unchecked-structure-ref
                                                _%signature469910%_
                                                '3
                                                '#f
                                                '#f)))
                                          (declare (not safe))
                                          (_%open?469892%_ __tmp477182)))))
                          (let ((_%signature469914%_ _%signature469910%_))
                            (cons '@lambda
                                  (cons _%arity469909%_
                                        (cons _%entry469912%_
                                              (cons 'signature:
                                                    (cons (cons 'return:
                                                                (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%signature469914%_
                               '1
                               '#f
                               '#f)
                              (cons 'effect:
                                    (cons (##unchecked-structure-ref
                                           _%signature469914%_
                                           '2
                                           '#f
                                           '#f)
                                          (cons 'arguments:
                                                (cons (##unchecked-structure-ref
                                                       _%signature469914%_
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (cons 'unchecked:
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature469914%_
                           '4
                           '#f
                           '#f)
                          (cons 'origin:
                                (cons (##unchecked-structure-ref
                                       _%signature469914%_
                                       '5
                                       '#f
                                       '#f)
                                      (if (and (pair? (##unchecked-structure-ref
                                                       _%signature469914%_
                                                       '1
                                                       '#f
                                                       '#f))
                                               (##unchecked-structure-ref
                                                _%signature469914%_
                                                '6
                                                '#f
                                                '#f))
                                          (cons 'declared-return?:
                                                (cons '#t '()))
                                          '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (cons '@lambda
                                (cons _%arity469909%_
                                      (cons _%entry469912%_ '())))))))
                 (_%$%e469897469927%_
                  (##unchecked-structure-ref
                   _%$%self469893469902%_
                   '1
                   '#f
                   '#f))
                 (_%$%e469898469930%_
                  (##unchecked-structure-ref
                   _%$%self469893469902%_
                   '2
                   '#f
                   '#f))
                 (_%signature469933%_ _%$%e469898469930%_)
                 (_%$%e469899469935%_
                  (##unchecked-structure-ref
                   _%$%self469893469902%_
                   '3
                   '#f
                   '#f))
                 (_%arity469938%_ _%$%e469899469935%_)
                 (_%$%e469900469940%_
                  (##unchecked-structure-ref
                   _%$%self469893469902%_
                   '4
                   '#f
                   '#f))
                 (_%dispatch469943%_ _%$%e469900469940%_))
            (declare (not safe))
            (_%$%K469896469924%_
             _%dispatch469943%_
             _%arity469938%_
             _%signature469933%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     'typedecl
     gxc#!lambda::typedecl
     '#f))
  (define gxc#!case-lambda::typedecl
    (lambda (_%self469720%_)
      (let ((_%self469730%_ _%self469720%_))
        (letrec ((_%clause-e469743%_
                  (lambda (_%clause469745%_)
                    (cdr (let ((__method477081
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%clause469745%_
                                   'typedecl))))
                           (if __method477081
                               (let ()
                                 (declare (not safe))
                                 (__method477081 _%clause469745%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%clause469745%_
                                          'typedecl))
                                 '#!void)))))))
          (cons '@case-lambda
                (map _%clause-e469743%_
                     (##unchecked-structure-ref
                      _%self469730%_
                      '3
                      '#f
                      '#f)))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!case-lambda::t
     'typedecl
     gxc#!case-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda::typedecl
    (lambda (_%self469576%_)
      (let ((_%self469586%_ _%self469576%_))
        (cons '@kw-lambda
              (cons (##unchecked-structure-ref _%self469586%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self469586%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     'typedecl
     gxc#!kw-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda-primary::typedecl
    (lambda (_%self469432%_)
      (let ((_%self469442%_ _%self469432%_))
        (cons '@kw-lambda-dispatch
              (cons (##unchecked-structure-ref _%self469442%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self469442%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     'typedecl
     gxc#!kw-lambda-primary::typedecl
     '#f))
  (define gxc#!primitive-predicate::typedecl
    (lambda (_%self469288%_)
      (let ((_%self469298%_ _%self469288%_))
        (cons '@primitive-predicate
              (cons (##unchecked-structure-ref _%self469298%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     'typedecl
     gxc#!primitive-predicate::typedecl
     '#f))
  (define gxc#!primitive-lambda::typedecl
    (lambda (_%self469144%_)
      (let ((_%self469154%_ _%self469144%_))
        (cons '@primitive-lambda
              (##cdr (gxc#!lambda::typedecl _%self469154%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     'typedecl
     gxc#!primitive-lambda::typedecl
     '#f))
  (define gxc#!primitive-case-lambda::typedecl
    (lambda (_%self469000%_)
      (let ((_%self469010%_ _%self469000%_))
        (cons '@primitive-case-lambda
              (##cdr (gxc#!case-lambda::typedecl _%self469010%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     'typedecl
     gxc#!primitive-case-lambda::typedecl
     '#f)))
