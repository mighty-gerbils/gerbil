(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
    (lambda (_%stx30218%_ _%klass30220%_)
      (|gerbil/core/mop~MOP-5[1]#emit-system-class|
       _%stx30218%_
       _%klass30220%_
       '()
       '())))
  (define |gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
    (lambda (_%stx30175%_ _%klass30177%_ _%fields30178%_)
      (let* ((_%fields30210%_
              (let _%loop30180%_ ((_%rest30183%_ _%fields30178%_)
                                  (_%normalized30185%_ '()))
                (if (pair? _%rest30183%_)
                    (let ((_%field30187%_ (##car _%rest30183%_))
                          (_%rest30189%_ (##cdr _%rest30183%_)))
                      (if (memq _%field30187%_ _%rest30189%_)
                          (let ((_%$e30191%_
                                 (agetq _%field30187%_ _%normalized30185%_)))
                            (if _%$e30191%_
                                (let* ((_%normalized-field30198%_
                                        (make-symbol '"super-" _%$e30191%_))
                                       (__tmp31092
                                        (cons (cons _%field30187%_
                                                    _%normalized-field30198%_)
                                              _%normalized30185%_)))
                                  (declare (not safe))
                                  (_%loop30180%_ _%rest30189%_ __tmp31092))
                                (let* ((_%normalized-field30203%_
                                        (make-symbol '"super-" _%field30187%_))
                                       (__tmp31093
                                        (cons (cons _%field30187%_
                                                    _%normalized-field30203%_)
                                              _%normalized30185%_)))
                                  (declare (not safe))
                                  (_%loop30180%_ _%rest30189%_ __tmp31093))))
                          (let ((__tmp31094
                                 (cons (cons _%field30187%_ _%field30187%_)
                                       _%normalized30185%_)))
                            (declare (not safe))
                            (_%loop30180%_ _%rest30189%_ __tmp31094))))
                    (foldl (lambda (_%n30206%_ _%r30208%_)
                             (cons (cdr _%n30206%_) _%r30208%_))
                           '()
                           _%normalized30185%_))))
             (_%field-offsets30213%_ (##iota (length _%fields30210%_) '1)))
        (|gerbil/core/mop~MOP-5[1]#emit-system-class|
         _%stx30175%_
         _%klass30177%_
         _%fields30210%_
         _%field-offsets30213%_))))
  (define |gerbil/core/mop~MOP-5[1]#emit-system-class|
    (lambda (_%stx29824%_
             _%klass29826%_
             _%fields29827%_
             _%field-offsets29828%_)
      (let* ((_%$%g2983029902%_
              (lambda (_%$%g2983129898%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g2983129898%_)))
             (_%$%g2982930171%_
              (lambda (_%$%g2983129906%_)
                (if (gx#stx-pair? _%$%g2983129906%_)
                    (let ((_%$%e2984029909%_ (gx#syntax-e _%$%g2983129906%_)))
                      (let ((_%$%hd2984129913%_ (##car _%$%e2984029909%_))
                            (_%$%tl2984229916%_ (##cdr _%$%e2984029909%_)))
                        (if (gx#stx-pair? _%$%tl2984229916%_)
                            (let ((_%$%e2984329919%_
                                   (gx#syntax-e _%$%tl2984229916%_)))
                              (let ((_%$%hd2984429923%_
                                     (##car _%$%e2984329919%_))
                                    (_%$%tl2984529926%_
                                     (##cdr _%$%e2984329919%_)))
                                (if (gx#stx-pair? _%$%tl2984529926%_)
                                    (let ((_%$%e2984629929%_
                                           (gx#syntax-e _%$%tl2984529926%_)))
                                      (let ((_%$%hd2984729933%_
                                             (##car _%$%e2984629929%_))
                                            (_%$%tl2984829936%_
                                             (##cdr _%$%e2984629929%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2984729933%_)
                                            (let ((_g31095_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2984729933%_
                                                    '0)))
                                              (begin
                                                (let ((_g31096_
                                                       (if (##values? _g31095_)
                                                           (##values-length
                                                            _g31095_)
                                                           1)))
                                                  (if (not (##fx= _g31096_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31096_)))
                                                (let ((_%$%target2984929939%_
                                                       (##values-ref
                                                        _g31095_
                                                        0))
                                                      (_%$%tl2985129942%_
                                                       (##values-ref
                                                        _g31095_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2985129942%_)
                                                      (letrec ((_%$%loop2985229945%_
                                                                (lambda (_%$%hd2985029949%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field2985629952%_)
                          (if (gx#stx-pair? _%$%hd2985029949%_)
                              (let ((_%$%e2985329954%_
                                     (gx#syntax-e _%$%hd2985029949%_)))
                                (let ((_%$%lp-hd2985429958%_
                                       (##car _%$%e2985329954%_))
                                      (_%$%lp-tl2985529961%_
                                       (##cdr _%$%e2985329954%_)))
                                  (let ((__tmp31097
                                         (cons _%$%lp-hd2985429958%_
                                               _%$%field2985629952%_)))
                                    (declare (not safe))
                                    (_%$%loop2985229945%_
                                     _%$%lp-tl2985529961%_
                                     __tmp31097))))
                              (let ((_%$%field2985729964%_
                                     (reverse _%$%field2985629952%_)))
                                (if (gx#stx-pair? _%$%tl2984829936%_)
                                    (let ((_%$%e2985829967%_
                                           (gx#syntax-e _%$%tl2984829936%_)))
                                      (let ((_%$%hd2985929971%_
                                             (##car _%$%e2985829967%_))
                                            (_%$%tl2986029974%_
                                             (##cdr _%$%e2985829967%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2985929971%_)
                                            (let ((_g31098_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2985929971%_
                                                    '0)))
                                              (begin
                                                (let ((_g31099_
                                                       (if (##values? _g31098_)
                                                           (##values-length
                                                            _g31098_)
                                                           1)))
                                                  (if (not (##fx= _g31099_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31099_)))
                                                (let ((_%$%target2986129977%_
                                                       (##values-ref
                                                        _g31098_
                                                        0))
                                                      (_%$%tl2986329980%_
                                                       (##values-ref
                                                        _g31098_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2986329980%_)
                                                      (letrec ((_%$%loop2986429983%_
                                                                (lambda (_%$%hd2986229987%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field-offset2986829990%_)
                          (if (gx#stx-pair? _%$%hd2986229987%_)
                              (let ((_%$%e2986529992%_
                                     (gx#syntax-e _%$%hd2986229987%_)))
                                (let ((_%$%lp-hd2986629996%_
                                       (##car _%$%e2986529992%_))
                                      (_%$%lp-tl2986729999%_
                                       (##cdr _%$%e2986529992%_)))
                                  (let ((__tmp31100
                                         (cons _%$%lp-hd2986629996%_
                                               _%$%field-offset2986829990%_)))
                                    (declare (not safe))
                                    (_%$%loop2986429983%_
                                     _%$%lp-tl2986729999%_
                                     __tmp31100))))
                              (let ((_%$%field-offset2986930002%_
                                     (reverse _%$%field-offset2986829990%_)))
                                (if (gx#stx-pair? _%$%tl2986029974%_)
                                    (let ((_%$%e2987030005%_
                                           (gx#syntax-e _%$%tl2986029974%_)))
                                      (let ((_%$%hd2987130009%_
                                             (##car _%$%e2987030005%_))
                                            (_%$%tl2987230012%_
                                             (##cdr _%$%e2987030005%_)))
                                        (if (gx#stx-pair? _%$%hd2987130009%_)
                                            (let ((_%$%e2987330015%_
                                                   (gx#syntax-e
                                                    _%$%hd2987130009%_)))
                                              (let ((_%$%hd2987430019%_
                                                     (##car _%$%e2987330015%_))
                                                    (_%$%tl2987530022%_
                                                     (##cdr _%$%e2987330015%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl2987530022%_)
                                                    (let ((_%$%e2987630025%_
                                                           (gx#syntax-e
                                                            _%$%tl2987530022%_)))
                                                      (let ((_%$%hd2987730029%_
                                                             (##car _%$%e2987630025%_))
                                                            (_%$%tl2987830032%_
                                                             (##cdr _%$%e2987630025%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl2987830032%_)
                                                            (let ((_%$%e2987930035%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl2987830032%_)))
                      (let ((_%$%hd2988030039%_ (##car _%$%e2987930035%_))
                            (_%$%tl2988130042%_ (##cdr _%$%e2987930035%_)))
                        (if (gx#stx-pair? _%$%tl2988130042%_)
                            (let ((_%$%e2988230045%_
                                   (gx#syntax-e _%$%tl2988130042%_)))
                              (let ((_%$%hd2988330049%_
                                     (##car _%$%e2988230045%_))
                                    (_%$%tl2988430052%_
                                     (##cdr _%$%e2988230045%_)))
                                (if (gx#stx-pair/null? _%$%hd2988330049%_)
                                    (let ((_g31101_
                                           (gx#syntax-split-splice
                                            _%$%hd2988330049%_
                                            '0)))
                                      (begin
                                        (let ((_g31102_
                                               (if (##values? _g31101_)
                                                   (##values-length _g31101_)
                                                   1)))
                                          (if (not (##fx= _g31102_ 2))
                                              (error "Context expects 2 values"
                                                     _g31102_)))
                                        (let ((_%$%target2988530055%_
                                               (##values-ref _g31101_ 0))
                                              (_%$%tl2988730058%_
                                               (##values-ref _g31101_ 1)))
                                          (if (gx#stx-null? _%$%tl2988730058%_)
                                              (letrec ((_%$%loop2988830061%_
                                                        (lambda (_%$%hd2988630065%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%super2989230068%_)
                  (if (gx#stx-pair? _%$%hd2988630065%_)
                      (let ((_%$%e2988930070%_
                             (gx#syntax-e _%$%hd2988630065%_)))
                        (let ((_%$%lp-hd2989030074%_ (##car _%$%e2988930070%_))
                              (_%$%lp-tl2989130077%_
                               (##cdr _%$%e2988930070%_)))
                          (let ((__tmp31103
                                 (cons _%$%lp-hd2989030074%_
                                       _%$%super2989230068%_)))
                            (declare (not safe))
                            (_%$%loop2988830061%_
                             _%$%lp-tl2989130077%_
                             __tmp31103))))
                      (let ((_%$%super2989330080%_
                             (reverse _%$%super2989230068%_)))
                        (if (gx#stx-pair? _%$%tl2988430052%_)
                            (let ((_%$%e2989430083%_
                                   (gx#syntax-e _%$%tl2988430052%_)))
                              (let ((_%$%hd2989530087%_
                                     (##car _%$%e2989430083%_))
                                    (_%$%tl2989630090%_
                                     (##cdr _%$%e2989430083%_)))
                                (if (gx#stx-null? _%$%tl2989630090%_)
                                    (if (gx#stx-null? _%$%tl2987230012%_)
                                        (gx#stx-wrap-source
                                         (cons (gx#datum->syntax
                                                '#f
                                                'defsyntax)
                                               (cons _%$%hd2987730029%_
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'make-class-type-info)
                         (cons 'id:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%hd2984129913%_ '()))
                                     (cons 'name:
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'quote)
                                                       (cons _%$%hd2984429923%_
                                                             '()))
                                                 (cons 'type-identifier:
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%hd2987730029%_ '()))
                     (cons 'super:
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (foldr (lambda (_%$%g3015130157%_
                                                       _%$%g3015230160%_)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g3015130157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g3015230160%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%super2989330080%_))
                                 (cons 'slots:
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '@list)
                                                   '())
                                             (cons 'system?:
                                                   (cons '#t
                                                         (cons 'type-descriptor:
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'quote-syntax)
                                   (cons _%$%hd2988030039%_ '()))
                             (cons 'predicate:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%hd2989530087%_ '()))
                                         (cons 'accessors:
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            '@list)
                                                           '())
                                                     (cons 'mutators:
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                '@list)
                               '())
                         (cons 'unchecked-accessors:
                               (cons (cons (gx#datum->syntax '#f '@list) '())
                                     (cons 'unchecked-mutators:
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       '())
                                                 (cons 'slot-offsets:
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '@list)
                           (begin
                             (gx#syntax-check-splice-targets
                              _%$%field-offset2986930002%_
                              _%$%field2985729964%_)
                             (foldr (lambda (_%$%g3015330163%_
                                             _%$%g3015430166%_
                                             _%$%g3015530168%_)
                                      (cons (cons (gx#datum->syntax '#f '@list)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%g3015430166%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons ':: (cons _%$%g3015330163%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%$%g3015530168%_))
                                    '()
                                    _%$%field-offset2986930002%_
                                    _%$%field2985729964%_)))
                     '())))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gx#stx-source _%stx29824%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2983029902%_
                                           _%$%g2983129906%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2983029902%_ _%$%g2983129906%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2983029902%_ _%$%g2983129906%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop2988830061%_
                                                   _%$%target2988530055%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2983029902%_
                                                 _%$%g2983129906%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2983029902%_ _%$%g2983129906%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2983029902%_ _%$%g2983129906%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2983029902%_ _%$%g2983129906%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2983029902%_
                                                       _%$%g2983129906%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2983029902%_
                                               _%$%g2983129906%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2983029902%_
                                       _%$%g2983129906%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2986429983%_ _%$%target2986129977%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2983029902%_ _%$%g2983129906%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2983029902%_
                                               _%$%g2983129906%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2983029902%_
                                       _%$%g2983129906%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2985229945%_ _%$%target2984929939%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2983029902%_ _%$%g2983129906%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2983029902%_
                                               _%$%g2983129906%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2983029902%_ _%$%g2983129906%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2983029902%_ _%$%g2983129906%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2983029902%_ _%$%g2983129906%_)))))
             (__tmp31104
              (list (class-type-id _%klass29826%_)
                    (class-type-name _%klass29826%_)
                    _%fields29827%_
                    _%field-offsets29828%_
                    _%stx29824%_)))
        (declare (not safe))
        (_%$%g2982930171%_ __tmp31104))))
  (define |gerbil/core/mop~MOP-5[:0:]#defsystem-class-info|
    (lambda (_%stx30225%_)
      (let* ((_%$%g3022830263%_
              (lambda (_%$%g3022930259%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g3022930259%_)))
             (_%$%g3022730406%_
              (lambda (_%$%g3022930267%_)
                (if (gx#stx-pair? _%$%g3022930267%_)
                    (let ((_%$%e3023430270%_ (gx#syntax-e _%$%g3022930267%_)))
                      (let ((_%$%hd3023530274%_ (##car _%$%e3023430270%_))
                            (_%$%tl3023630277%_ (##cdr _%$%e3023430270%_)))
                        (if (gx#stx-pair? _%$%tl3023630277%_)
                            (let ((_%$%e3023730280%_
                                   (gx#syntax-e _%$%tl3023630277%_)))
                              (let ((_%$%hd3023830284%_
                                     (##car _%$%e3023730280%_))
                                    (_%$%tl3023930287%_
                                     (##cdr _%$%e3023730280%_)))
                                (if (gx#stx-pair? _%$%tl3023930287%_)
                                    (let ((_%$%e3024030290%_
                                           (gx#syntax-e _%$%tl3023930287%_)))
                                      (let ((_%$%hd3024130294%_
                                             (##car _%$%e3024030290%_))
                                            (_%$%tl3024230297%_
                                             (##cdr _%$%e3024030290%_)))
                                        (if (gx#stx-pair? _%$%tl3024230297%_)
                                            (let ((_%$%e3024330300%_
                                                   (gx#syntax-e
                                                    _%$%tl3024230297%_)))
                                              (let ((_%$%hd3024430304%_
                                                     (##car _%$%e3024330300%_))
                                                    (_%$%tl3024530307%_
                                                     (##cdr _%$%e3024330300%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd3024430304%_)
                                                    (let ((_g31105_
                                                           (gx#syntax-split-splice
                                                            _%$%hd3024430304%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g31106_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g31105_)
                           (##values-length _g31105_)
                           1)))
                  (if (not (##fx= _g31106_ 2))
                      (error "Context expects 2 values" _g31106_)))
                (let ((_%$%target3024630310%_ (##values-ref _g31105_ 0))
                      (_%$%tl3024830313%_ (##values-ref _g31105_ 1)))
                  (if (gx#stx-null? _%$%tl3024830313%_)
                      (letrec ((_%$%loop3024930316%_
                                (lambda (_%$%hd3024730320%_
                                         _%$%super3025330323%_)
                                  (if (gx#stx-pair? _%$%hd3024730320%_)
                                      (let ((_%$%e3025030325%_
                                             (gx#syntax-e _%$%hd3024730320%_)))
                                        (let ((_%$%lp-hd3025130329%_
                                               (##car _%$%e3025030325%_))
                                              (_%$%lp-tl3025230332%_
                                               (##cdr _%$%e3025030325%_)))
                                          (let ((__tmp31107
                                                 (cons _%$%lp-hd3025130329%_
                                                       _%$%super3025330323%_)))
                                            (declare (not safe))
                                            (_%$%loop3024930316%_
                                             _%$%lp-tl3025230332%_
                                             __tmp31107))))
                                      (let ((_%$%super3025430335%_
                                             (reverse _%$%super3025330323%_)))
                                        (if (gx#stx-pair? _%$%tl3024530307%_)
                                            (let ((_%$%e3025530338%_
                                                   (gx#syntax-e
                                                    _%$%tl3024530307%_)))
                                              (let ((_%$%hd3025630342%_
                                                     (##car _%$%e3025530338%_))
                                                    (_%$%tl3025730345%_
                                                     (##cdr _%$%e3025530338%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl3025730345%_)
                                                    (if (and (gx#identifier?
                                                              _%$%hd3023830284%_)
                                                             (gx#identifier?
                                                              _%$%hd3024130294%_)
                                                             (andmap gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (foldr (lambda (_%$%g3037730380%_
                                             _%$%g3037830383%_)
                                      (cons _%$%g3037730380%_
                                            _%$%g3037830383%_))
                                    '()
                                    _%$%super3025430335%_))
                     (gx#identifier? _%$%hd3025630342%_))
                (let* ((_%klass30386%_ (gx#eval-syntax _%$%hd3024130294%_))
                       (_%props30389%_ (class-type-properties _%klass30386%_))
                       (_%$e30394%_ (agetq 'system-type: _%props30389%_)))
                  (if _%$e30394%_
                      (let ((_%fields30401%_ (type-field-list _%$e30394%_)))
                        (|gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
                         _%stx30225%_
                         _%klass30386%_
                         _%fields30401%_))
                      (|gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
                       _%stx30225%_
                       _%klass30386%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g3022830263%_ _%$%g3022930267%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3022830263%_
                                                       _%$%g3022930267%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3022830263%_
                                               _%$%g3022930267%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop3024930316%_ _%$%target3024630310%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g3022830263%_ _%$%g3022930267%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3022830263%_
                                                       _%$%g3022930267%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3022830263%_
                                               _%$%g3022930267%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g3022830263%_ _%$%g3022930267%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g3022830263%_ _%$%g3022930267%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g3022830263%_ _%$%g3022930267%_))))))
        (declare (not safe))
        (_%$%g3022730406%_ _%stx30225%_)))))
