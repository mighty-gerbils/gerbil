(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#do-raw-table-lock|
    (lambda (_%$stx184157%_)
      (let* ((_%$%g184161184179%_
              (lambda (_%$%g184162184175%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184162184175%_)))
             (_%$%g184160184235%_
              (lambda (_%$%g184162184183%_)
                (if (gx#stx-pair? _%$%g184162184183%_)
                    (let ((_%$%e184165184186%_
                           (gx#syntax-e _%$%g184162184183%_)))
                      (let ((_%$%hd184166184190%_ (##car _%$%e184165184186%_))
                            (_%$%tl184167184193%_ (##cdr _%$%e184165184186%_)))
                        (if (gx#stx-pair? _%$%tl184167184193%_)
                            (let ((_%$%e184168184196%_
                                   (gx#syntax-e _%$%tl184167184193%_)))
                              (let ((_%$%hd184169184200%_
                                     (##car _%$%e184168184196%_))
                                    (_%$%tl184170184203%_
                                     (##cdr _%$%e184168184196%_)))
                                (if (gx#stx-pair? _%$%tl184170184203%_)
                                    (let ((_%$%e184171184206%_
                                           (gx#syntax-e _%$%tl184170184203%_)))
                                      (let ((_%$%hd184172184210%_
                                             (##car _%$%e184171184206%_))
                                            (_%$%tl184173184213%_
                                             (##cdr _%$%e184171184206%_)))
                                        (if (gx#stx-null? _%$%tl184173184213%_)
                                            (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'lock)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '&raw-table-lock)
                                  (cons _%$%hd184169184200%_ '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f '__do-inline-lock!)
                            (cons (gx#datum->syntax '#f 'lock)
                                  (cons _%$%hd184172184210%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184161184179%_
                                               _%$%g184162184183%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184161184179%_
                                       _%$%g184162184183%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184161184179%_ _%$%g184162184183%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184161184179%_ _%$%g184162184183%_))))))
        (declare (not safe))
        (_%$%g184160184235%_ _%$stx184157%_))))
  (define |[:0:]#deftable|
    (lambda (_%stx184239%_)
      (let* ((_%$%g184242184264%_
              (lambda (_%$%g184243184260%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184243184260%_)))
             (_%$%g184241184577%_
              (lambda (_%$%g184243184268%_)
                (if (gx#stx-pair? _%$%g184243184268%_)
                    (let ((_%$%e184247184271%_
                           (gx#syntax-e _%$%g184243184268%_)))
                      (let ((_%$%hd184248184275%_ (##car _%$%e184247184271%_))
                            (_%$%tl184249184278%_ (##cdr _%$%e184247184271%_)))
                        (if (gx#stx-pair? _%$%tl184249184278%_)
                            (let ((_%$%e184250184281%_
                                   (gx#syntax-e _%$%tl184249184278%_)))
                              (let ((_%$%hd184251184285%_
                                     (##car _%$%e184250184281%_))
                                    (_%$%tl184252184288%_
                                     (##cdr _%$%e184250184281%_)))
                                (if (gx#stx-pair? _%$%tl184252184288%_)
                                    (let ((_%$%e184253184291%_
                                           (gx#syntax-e _%$%tl184252184288%_)))
                                      (let ((_%$%hd184254184295%_
                                             (##car _%$%e184253184291%_))
                                            (_%$%tl184255184298%_
                                             (##cdr _%$%e184253184291%_)))
                                        (if (gx#stx-pair? _%$%tl184255184298%_)
                                            (let ((_%$%e184256184301%_
                                                   (gx#syntax-e
                                                    _%$%tl184255184298%_)))
                                              (let ((_%$%hd184257184305%_
                                                     (##car _%$%e184256184301%_))
                                                    (_%$%tl184258184308%_
                                                     (##cdr _%$%e184256184301%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl184258184308%_)
                                                    (let* ((_%$%g184333184388%_
                                                            (lambda (_%$%g184334184384%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g184334184384%_)))
                                                           (_%$%g184332184573%_
                                                            (lambda (_%$%g184334184392%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g184334184392%_)
                          (let ((_%$%e184347184395%_
                                 (gx#syntax-e _%$%g184334184392%_)))
                            (let ((_%$%hd184348184399%_
                                   (##car _%$%e184347184395%_))
                                  (_%$%tl184349184402%_
                                   (##cdr _%$%e184347184395%_)))
                              (if (gx#stx-pair? _%$%tl184349184402%_)
                                  (let ((_%$%e184350184405%_
                                         (gx#syntax-e _%$%tl184349184402%_)))
                                    (let ((_%$%hd184351184409%_
                                           (##car _%$%e184350184405%_))
                                          (_%$%tl184352184412%_
                                           (##cdr _%$%e184350184405%_)))
                                      (if (gx#stx-pair? _%$%tl184352184412%_)
                                          (let ((_%$%e184353184415%_
                                                 (gx#syntax-e
                                                  _%$%tl184352184412%_)))
                                            (let ((_%$%hd184354184419%_
                                                   (##car _%$%e184353184415%_))
                                                  (_%$%tl184355184422%_
                                                   (##cdr _%$%e184353184415%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl184355184422%_)
                                                  (let ((_%$%e184356184425%_
                                                         (gx#syntax-e
                                                          _%$%tl184355184422%_)))
                                                    (let ((_%$%hd184357184429%_
                                                           (##car _%$%e184356184425%_))
                                                          (_%$%tl184358184432%_
                                                           (##cdr _%$%e184356184425%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl184358184432%_)
                                                          (let ((_%$%e184359184435%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl184358184432%_)))
                    (let ((_%$%hd184360184439%_ (##car _%$%e184359184435%_))
                          (_%$%tl184361184442%_ (##cdr _%$%e184359184435%_)))
                      (if (gx#stx-pair? _%$%tl184361184442%_)
                          (let ((_%$%e184362184445%_
                                 (gx#syntax-e _%$%tl184361184442%_)))
                            (let ((_%$%hd184363184449%_
                                   (##car _%$%e184362184445%_))
                                  (_%$%tl184364184452%_
                                   (##cdr _%$%e184362184445%_)))
                              (if (gx#stx-pair? _%$%tl184364184452%_)
                                  (let ((_%$%e184365184455%_
                                         (gx#syntax-e _%$%tl184364184452%_)))
                                    (let ((_%$%hd184366184459%_
                                           (##car _%$%e184365184455%_))
                                          (_%$%tl184367184462%_
                                           (##cdr _%$%e184365184455%_)))
                                      (if (gx#stx-pair? _%$%tl184367184462%_)
                                          (let ((_%$%e184368184465%_
                                                 (gx#syntax-e
                                                  _%$%tl184367184462%_)))
                                            (let ((_%$%hd184369184469%_
                                                   (##car _%$%e184368184465%_))
                                                  (_%$%tl184370184472%_
                                                   (##cdr _%$%e184368184465%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl184370184472%_)
                                                  (let ((_%$%e184371184475%_
                                                         (gx#syntax-e
                                                          _%$%tl184370184472%_)))
                                                    (let ((_%$%hd184372184479%_
                                                           (##car _%$%e184371184475%_))
                                                          (_%$%tl184373184482%_
                                                           (##cdr _%$%e184371184475%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl184373184482%_)
                                                          (let ((_%$%e184374184485%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl184373184482%_)))
                    (let ((_%$%hd184375184489%_ (##car _%$%e184374184485%_))
                          (_%$%tl184376184492%_ (##cdr _%$%e184374184485%_)))
                      (if (gx#stx-pair? _%$%tl184376184492%_)
                          (let ((_%$%e184377184495%_
                                 (gx#syntax-e _%$%tl184376184492%_)))
                            (let ((_%$%hd184378184499%_
                                   (##car _%$%e184377184495%_))
                                  (_%$%tl184379184502%_
                                   (##cdr _%$%e184377184495%_)))
                              (if (gx#stx-pair? _%$%tl184379184502%_)
                                  (let ((_%$%e184380184505%_
                                         (gx#syntax-e _%$%tl184379184502%_)))
                                    (let ((_%$%hd184381184509%_
                                           (##car _%$%e184380184505%_))
                                          (_%$%tl184382184512%_
                                           (##cdr _%$%e184380184505%_)))
                                      (if (gx#stx-null? _%$%tl184382184512%_)
                                          (cons (gx#datum->syntax '#f 'begin)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'def)
                                                            (cons (cons _%$%hd184348184399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons '#f '()))
                                      (cons (cons (gx#datum->syntax '#f 'seed)
                                                  (cons '0 '()))
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'make-raw-table)
                                      (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons _%$%hd184254184295%_
                                                  (cons _%$%hd184257184305%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'seed)
                                                              '())))))
                                '())))
              (cons (cons (gx#datum->syntax '#f 'def)
                          (cons (cons _%$%hd184351184409%_
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'size-hint)
                                                  (cons '#f '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'seed)
                                                        (cons '0 '()))
                                                  '())))
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'make-raw-table/lock)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'size-hint)
                                                  (cons _%$%hd184254184295%_
                                                        (cons _%$%hd184257184305%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'seed)
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (cons (cons (gx#datum->syntax '#f 'def)
                                (cons (cons _%$%hd184354184419%_
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'key)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'default)
                                                              '()))))
                                      (cons (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'table)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         '&raw-table-table)
                                        (cons (gx#datum->syntax '#f 'tab) '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'seed)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-seed)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f '__table-ref)
                            (cons (gx#datum->syntax '#f 'table)
                                  (cons (gx#datum->syntax '#f 'seed)
                                        (cons _%$%hd184254184295%_
                                              (cons _%$%hd184257184305%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'key)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'default)
                        '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'def)
                                      (cons (cons _%$%hd184357184429%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'tab)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'key)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'default)
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'do-raw-table-lock)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              (cons (cons _%$%hd184354184419%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'default)
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'def)
                                            (cons (cons _%$%hd184360184439%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'key)
                            (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'table)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '&raw-table-table)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'seed)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '&raw-table-seed)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'tab)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f '__table-set!)
                                        (cons (gx#datum->syntax '#f 'table)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'seed)
                                                    (cons _%$%hd184254184295%_
                                                          (cons _%$%hd184257184305%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'key)
                              (cons (gx#datum->syntax '#f 'value)
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons '()
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'set!)
                          (cons (cons (gx#datum->syntax '#f '&raw-table-free)
                                      (cons (gx#datum->syntax '#f 'tab) '()))
                                (cons (cons (gx#datum->syntax '#f 'fx-)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '&raw-table-free)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              '()))
                                                  (cons '1 '())))
                                      '())))
                    (cons (cons (gx#datum->syntax '#f 'set!)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&raw-table-count)
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-count)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons '()
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'set!)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&raw-table-count)
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-count)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (cons (cons (gx#datum->syntax '#f 'def)
                                                  (cons (cons _%$%hd184363184449%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            (cons (gx#datum->syntax '#f 'key)
                                  (cons (gx#datum->syntax '#f 'value) '()))))
                (cons (cons (gx#datum->syntax '#f 'when)
                            (cons (cons (gx#datum->syntax '#f '<)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '&raw-table-free)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          '()))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fxquotient)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'vector-length)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '&raw-table-table)
                                          (cons (gx#datum->syntax '#f 'tab)
                                                '()))
                                    '()))
                        (cons '4 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '__raw-table-rehash!)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        '())))
                      (cons (cons _%$%hd184360184439%_
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'value)
                                                    '()))))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'def)
                                                        (cons (cons _%$%hd184366184459%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'tab)
                                  (cons (gx#datum->syntax '#f 'key)
                                        (cons (gx#datum->syntax '#f 'value)
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'do-raw-table-lock)
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (cons _%$%hd184363184449%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'def)
                                                              (cons (cons _%$%hd184369184469%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons _%$%hd184372184479%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'default)
                                                          '())))))
                            (cons (cons (gx#datum->syntax '#f 'let)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'table)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '&raw-table-table)
                              (cons (gx#datum->syntax '#f 'tab) '()))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'seed)
                        (cons (cons (gx#datum->syntax '#f '&raw-table-seed)
                                    (cons (gx#datum->syntax '#f 'tab) '()))
                              '()))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '__table-update!)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'table)
                        (cons (gx#datum->syntax '#f 'seed)
                              (cons _%$%hd184254184295%_
                                    (cons _%$%hd184257184305%_
                                          (cons (gx#datum->syntax '#f 'key)
                                                (cons _%$%hd184372184479%_
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'default)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'lambda)
                                (cons '()
                                      (cons (cons (gx#datum->syntax '#f 'set!)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-free)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons (cons (gx#datum->syntax '#f 'fx-)
                            (cons (cons (gx#datum->syntax '#f '&raw-table-free)
                                        (cons (gx#datum->syntax '#f 'tab) '()))
                                  (cons '1 '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'def)
                            (cons (cons _%$%hd184372184479%_
                                        (cons (gx#datum->syntax '#f 'tab)
                                              (cons (gx#datum->syntax '#f 'key)
                                                    (cons _%$%hd184372184479%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'default)
                        '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (cons (cons (gx#datum->syntax '#f 'when)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '<)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '&raw-table-free)
                              (cons (gx#datum->syntax '#f 'tab) '()))
                        (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'vector-length)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '&raw-table-table)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'tab)
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons '4 '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '__raw-table-rehash!)
                        (cons (gx#datum->syntax '#f 'tab) '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd184369184469%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        (cons _%$%hd184372184479%_
                              (cons (gx#datum->syntax '#f 'default) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'def)
                                  (cons (cons _%$%hd184375184489%_
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'key)
                                                          (cons _%$%hd184372184479%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'default)
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'do-raw-table-lock)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (cons _%$%hd184372184479%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'tab)
                                    (cons (gx#datum->syntax '#f 'key)
                                          (cons _%$%hd184372184479%_
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'default)
                                                      '())))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (cons (cons (gx#datum->syntax '#f 'def)
                                        (cons (cons _%$%hd184378184499%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'table)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '&raw-table-table)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'tab)
                                                      '()))
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'seed)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '&raw-table-seed)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'tab)
                                                            '()))
                                                '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f '__table-del!)
                                    (cons (gx#datum->syntax '#f 'table)
                                          (cons (gx#datum->syntax '#f 'seed)
                                                (cons _%$%hd184254184295%_
                                                      (cons _%$%hd184257184305%_
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'key)
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx-)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons (gx#datum->syntax '#f 'def)
                                              (cons (cons _%$%hd184381184509%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'tab)
                        (cons (gx#datum->syntax '#f 'key) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'do-raw-table-lock)
                        (cons (gx#datum->syntax '#f 'tab)
                              (cons (cons _%$%hd184378184499%_
                                          (cons (gx#datum->syntax '#f 'tab)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'key)
                                                      '())))
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g184333184388%_
                                             _%$%g184334184392%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g184333184388%_
                                     _%$%g184334184392%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g184333184388%_ _%$%g184334184392%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g184333184388%_ _%$%g184334184392%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g184333184388%_
                                                     _%$%g184334184392%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g184333184388%_
                                             _%$%g184334184392%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g184333184388%_
                                     _%$%g184334184392%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g184333184388%_ _%$%g184334184392%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g184333184388%_ _%$%g184334184392%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g184333184388%_
                                                     _%$%g184334184392%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g184333184388%_
                                             _%$%g184334184392%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g184333184388%_
                                     _%$%g184334184392%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g184333184388%_ _%$%g184334184392%_)))))
                   (__tmp189094
                    (list (gx#stx-identifier
                           _%$%hd184251184285%_
                           '"make-"
                           _%$%hd184251184285%_)
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           '"make-"
                           _%$%hd184251184285%_
                           '"/lock")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-ref")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-ref/lock")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           '"__"
                           _%$%hd184251184285%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-set!/lock")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           '"__"
                           _%$%hd184251184285%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-update!/lock")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-delete!")
                          (gx#stx-identifier
                           _%$%hd184251184285%_
                           _%$%hd184251184285%_
                           '"-delete!/lock"))))
              (declare (not safe))
              (_%$%g184332184573%_ __tmp189094))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184242184264%_
                                                       _%$%g184243184268%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184242184264%_
                                               _%$%g184243184268%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184242184264%_
                                       _%$%g184243184268%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184242184264%_ _%$%g184243184268%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184242184264%_ _%$%g184243184268%_))))))
        (declare (not safe))
        (_%$%g184241184577%_ _%stx184239%_))))
  (define |[:0:]#probe-step|
    (lambda (_%$stx184581%_)
      (let* ((_%$%g184585184607%_
              (lambda (_%$%g184586184603%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184586184603%_)))
             (_%$%g184584184676%_
              (lambda (_%$%g184586184611%_)
                (if (gx#stx-pair? _%$%g184586184611%_)
                    (let ((_%$%e184590184614%_
                           (gx#syntax-e _%$%g184586184611%_)))
                      (let ((_%$%hd184591184618%_ (##car _%$%e184590184614%_))
                            (_%$%tl184592184621%_ (##cdr _%$%e184590184614%_)))
                        (if (gx#stx-pair? _%$%tl184592184621%_)
                            (let ((_%$%e184593184624%_
                                   (gx#syntax-e _%$%tl184592184621%_)))
                              (let ((_%$%hd184594184628%_
                                     (##car _%$%e184593184624%_))
                                    (_%$%tl184595184631%_
                                     (##cdr _%$%e184593184624%_)))
                                (if (gx#stx-pair? _%$%tl184595184631%_)
                                    (let ((_%$%e184596184634%_
                                           (gx#syntax-e _%$%tl184595184631%_)))
                                      (let ((_%$%hd184597184638%_
                                             (##car _%$%e184596184634%_))
                                            (_%$%tl184598184641%_
                                             (##cdr _%$%e184596184634%_)))
                                        (if (gx#stx-pair? _%$%tl184598184641%_)
                                            (let ((_%$%e184599184644%_
                                                   (gx#syntax-e
                                                    _%$%tl184598184641%_)))
                                              (let ((_%$%hd184600184648%_
                                                     (##car _%$%e184599184644%_))
                                                    (_%$%tl184601184651%_
                                                     (##cdr _%$%e184599184644%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl184601184651%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'next-probe)
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons _%$%hd184594184628%_
                                                (cons _%$%hd184597184638%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'fx*)
                          (cons _%$%hd184597184638%_
                                (cons _%$%hd184597184638%_ '())))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                    (cons (gx#datum->syntax '#f 'next-probe)
                                          (cons _%$%hd184600184648%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184585184607%_
                                                       _%$%g184586184611%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184585184607%_
                                               _%$%g184586184611%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184585184607%_
                                       _%$%g184586184611%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184585184607%_ _%$%g184586184611%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184585184607%_ _%$%g184586184611%_))))))
        (declare (not safe))
        (_%$%g184584184676%_ _%$stx184581%_))))
  (define |[:0:]#__table-ref|
    (lambda (_%$stx184680%_)
      (let* ((_%$%g184684184718%_
              (lambda (_%$%g184685184714%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184685184714%_)))
             (_%$%g184683184829%_
              (lambda (_%$%g184685184722%_)
                (if (gx#stx-pair? _%$%g184685184722%_)
                    (let ((_%$%e184692184725%_
                           (gx#syntax-e _%$%g184685184722%_)))
                      (let ((_%$%hd184693184729%_ (##car _%$%e184692184725%_))
                            (_%$%tl184694184732%_ (##cdr _%$%e184692184725%_)))
                        (if (gx#stx-pair? _%$%tl184694184732%_)
                            (let ((_%$%e184695184735%_
                                   (gx#syntax-e _%$%tl184694184732%_)))
                              (let ((_%$%hd184696184739%_
                                     (##car _%$%e184695184735%_))
                                    (_%$%tl184697184742%_
                                     (##cdr _%$%e184695184735%_)))
                                (if (gx#stx-pair? _%$%tl184697184742%_)
                                    (let ((_%$%e184698184745%_
                                           (gx#syntax-e _%$%tl184697184742%_)))
                                      (let ((_%$%hd184699184749%_
                                             (##car _%$%e184698184745%_))
                                            (_%$%tl184700184752%_
                                             (##cdr _%$%e184698184745%_)))
                                        (if (gx#stx-pair? _%$%tl184700184752%_)
                                            (let ((_%$%e184701184755%_
                                                   (gx#syntax-e
                                                    _%$%tl184700184752%_)))
                                              (let ((_%$%hd184702184759%_
                                                     (##car _%$%e184701184755%_))
                                                    (_%$%tl184703184762%_
                                                     (##cdr _%$%e184701184755%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl184703184762%_)
                                                    (let ((_%$%e184704184765%_
                                                           (gx#syntax-e
                                                            _%$%tl184703184762%_)))
                                                      (let ((_%$%hd184705184769%_
                                                             (##car _%$%e184704184765%_))
                                                            (_%$%tl184706184772%_
                                                             (##cdr _%$%e184704184765%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl184706184772%_)
                                                            (let ((_%$%e184707184775%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl184706184772%_)))
                      (let ((_%$%hd184708184779%_ (##car _%$%e184707184775%_))
                            (_%$%tl184709184782%_ (##cdr _%$%e184707184775%_)))
                        (if (gx#stx-pair? _%$%tl184709184782%_)
                            (let ((_%$%e184710184785%_
                                   (gx#syntax-e _%$%tl184709184782%_)))
                              (let ((_%$%hd184711184789%_
                                     (##car _%$%e184710184785%_))
                                    (_%$%tl184712184792%_
                                     (##cdr _%$%e184710184785%_)))
                                (if (gx#stx-null? _%$%tl184712184792%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd184702184759%_
                                            (cons _%$%hd184708184779%_ '()))
                                      (cons _%$%hd184699184749%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd184696184739%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'entries)
                                (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                            (cons (gx#datum->syntax '#f 'size)
                                                  (cons '2 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'start)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fxarithmetic-shift-left)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'fxmodulo)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'h)
                            (cons (gx#datum->syntax '#f 'entries) '())))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'loop)
                          (cons (cons (cons (gx#datum->syntax '#f 'probe)
                                            (cons (gx#datum->syntax '#f 'start)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'i)
                                                  (cons '1 '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'deleted)
                                                        (cons '#f '()))
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'k)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'vector-ref)
                            (cons _%$%hd184696184739%_
                                  (cons (gx#datum->syntax '#f 'probe) '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'eq?)
                                        (cons (gx#datum->syntax '#f 'k)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'macro-unused-obj)
                                                          '())
                                                    '())))
                                  (cons _%$%hd184711184789%_ '()))
                            (cons (cons (cons (gx#datum->syntax '#f 'eq?)
                                              (cons (gx#datum->syntax '#f 'k)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'macro-deleted-obj)
                        '())
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'loop)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe-step)
                        (cons (gx#datum->syntax '#f 'start)
                              (cons (gx#datum->syntax '#f 'i)
                                    (cons (gx#datum->syntax '#f 'size) '()))))
                  (cons (cons (gx#datum->syntax '#f 'fx+)
                              (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                        (cons (cons (gx#datum->syntax '#f 'or)
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                '())))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons _%$%hd184705184769%_
                                                    (cons _%$%hd184708184779%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-ref)
                                                          (cons _%$%hd184696184739%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'fx+)
                                    (cons (gx#datum->syntax '#f 'probe)
                                          (cons '1 '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'else)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'loop)
                        (cons (cons (gx#datum->syntax '#f 'probe-step)
                                    (cons (gx#datum->syntax '#f 'start)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'size)
                                                      '()))))
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons '1 '())))
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          '()))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184684184718%_
                                       _%$%g184685184722%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184684184718%_ _%$%g184685184722%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184684184718%_ _%$%g184685184722%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184684184718%_
                                                       _%$%g184685184722%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184684184718%_
                                               _%$%g184685184722%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184684184718%_
                                       _%$%g184685184722%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184684184718%_ _%$%g184685184722%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184684184718%_ _%$%g184685184722%_))))))
        (declare (not safe))
        (_%$%g184683184829%_ _%$stx184680%_))))
  (define |[:0:]#__table-set!|
    (lambda (_%$stx184833%_)
      (let* ((_%$%g184837184879%_
              (lambda (_%$%g184838184875%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184838184875%_)))
             (_%$%g184836185018%_
              (lambda (_%$%g184838184883%_)
                (if (gx#stx-pair? _%$%g184838184883%_)
                    (let ((_%$%e184847184886%_
                           (gx#syntax-e _%$%g184838184883%_)))
                      (let ((_%$%hd184848184890%_ (##car _%$%e184847184886%_))
                            (_%$%tl184849184893%_ (##cdr _%$%e184847184886%_)))
                        (if (gx#stx-pair? _%$%tl184849184893%_)
                            (let ((_%$%e184850184896%_
                                   (gx#syntax-e _%$%tl184849184893%_)))
                              (let ((_%$%hd184851184900%_
                                     (##car _%$%e184850184896%_))
                                    (_%$%tl184852184903%_
                                     (##cdr _%$%e184850184896%_)))
                                (if (gx#stx-pair? _%$%tl184852184903%_)
                                    (let ((_%$%e184853184906%_
                                           (gx#syntax-e _%$%tl184852184903%_)))
                                      (let ((_%$%hd184854184910%_
                                             (##car _%$%e184853184906%_))
                                            (_%$%tl184855184913%_
                                             (##cdr _%$%e184853184906%_)))
                                        (if (gx#stx-pair? _%$%tl184855184913%_)
                                            (let ((_%$%e184856184916%_
                                                   (gx#syntax-e
                                                    _%$%tl184855184913%_)))
                                              (let ((_%$%hd184857184920%_
                                                     (##car _%$%e184856184916%_))
                                                    (_%$%tl184858184923%_
                                                     (##cdr _%$%e184856184916%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl184858184923%_)
                                                    (let ((_%$%e184859184926%_
                                                           (gx#syntax-e
                                                            _%$%tl184858184923%_)))
                                                      (let ((_%$%hd184860184930%_
                                                             (##car _%$%e184859184926%_))
                                                            (_%$%tl184861184933%_
                                                             (##cdr _%$%e184859184926%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl184861184933%_)
                                                            (let ((_%$%e184862184936%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl184861184933%_)))
                      (let ((_%$%hd184863184940%_ (##car _%$%e184862184936%_))
                            (_%$%tl184864184943%_ (##cdr _%$%e184862184936%_)))
                        (if (gx#stx-pair? _%$%tl184864184943%_)
                            (let ((_%$%e184865184946%_
                                   (gx#syntax-e _%$%tl184864184943%_)))
                              (let ((_%$%hd184866184950%_
                                     (##car _%$%e184865184946%_))
                                    (_%$%tl184867184953%_
                                     (##cdr _%$%e184865184946%_)))
                                (if (gx#stx-pair? _%$%tl184867184953%_)
                                    (let ((_%$%e184868184956%_
                                           (gx#syntax-e _%$%tl184867184953%_)))
                                      (let ((_%$%hd184869184960%_
                                             (##car _%$%e184868184956%_))
                                            (_%$%tl184870184963%_
                                             (##cdr _%$%e184868184956%_)))
                                        (if (gx#stx-pair? _%$%tl184870184963%_)
                                            (let ((_%$%e184871184966%_
                                                   (gx#syntax-e
                                                    _%$%tl184870184963%_)))
                                              (let ((_%$%hd184872184970%_
                                                     (##car _%$%e184871184966%_))
                                                    (_%$%tl184873184973%_
                                                     (##cdr _%$%e184871184966%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl184873184973%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let*)
                                                          (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'h)
                                    (cons (cons (gx#datum->syntax '#f 'fxxor)
                                                (cons (cons _%$%hd184857184920%_
                                                            (cons _%$%hd184863184940%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons _%$%hd184854184910%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'size)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-length)
                                                      (cons _%$%hd184851184900%_
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax '#f 'entries)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'fxquotient)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'size)
                          (cons '2 '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'start)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'fxarithmetic-shift-left)
                          (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                      (cons (gx#datum->syntax '#f 'h)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'entries)
                                                  '())))
                                (cons '1 '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        (cons (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f 'loop)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'probe)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'start)
                          '()))
              (cons (cons (gx#datum->syntax '#f 'i) (cons '1 '()))
                    (cons (cons (gx#datum->syntax '#f 'deleted) (cons '#f '()))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'k)
                                (cons (cons (gx#datum->syntax '#f 'vector-ref)
                                            (cons _%$%hd184851184900%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'probe)
                                                        '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'cond)
                                      (cons (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'eq?)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'k)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'macro-unused-obj)
                                  '())
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'if)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'deleted)
                            (cons (cons (gx#datum->syntax '#f 'begin)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'vector-set!)
                                                    (cons _%$%hd184851184900%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'deleted)
                        (cons _%$%hd184863184940%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd184851184900%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'fx+)
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          (cons '1 '())))
                              (cons _%$%hd184866184950%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd184872184970%_
                                                                '())
                                                          '()))))
                                  (cons (cons (gx#datum->syntax '#f 'begin)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd184851184900%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'probe)
                              (cons _%$%hd184863184940%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'vector-set!)
                        (cons _%$%hd184851184900%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons _%$%hd184866184950%_ '()))))
                  (cons (cons _%$%hd184869184960%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '()))))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'eq?)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'k)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         'macro-deleted-obj)
                                        '())
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'loop)
                            (cons (cons (gx#datum->syntax '#f 'probe-step)
                                        (cons (gx#datum->syntax '#f 'start)
                                              (cons (gx#datum->syntax '#f 'i)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'size)
                                                          '()))))
                                  (cons (cons (gx#datum->syntax '#f 'fx+)
                                              (cons (gx#datum->syntax '#f 'i)
                                                    (cons '1 '())))
                                        (cons (cons (gx#datum->syntax '#f 'or)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'deleted)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (cons _%$%hd184860184930%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd184863184940%_
                                  (cons (gx#datum->syntax '#f 'k) '())))
                      (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                  (cons _%$%hd184851184900%_
                                        (cons (gx#datum->syntax '#f 'probe)
                                              (cons _%$%hd184863184940%_
                                                    '()))))
                            (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                        (cons _%$%hd184851184900%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fx+)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd184866184950%_
                                                          '()))))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'else)
                            (cons (cons (gx#datum->syntax '#f 'loop)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'probe-step)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'start)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'i)
                        (cons (gx#datum->syntax '#f 'size) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fx+)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'i)
                        (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'deleted)
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184837184879%_
                                                       _%$%g184838184883%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184837184879%_
                                               _%$%g184838184883%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184837184879%_
                                       _%$%g184838184883%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184837184879%_ _%$%g184838184883%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184837184879%_ _%$%g184838184883%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184837184879%_
                                                       _%$%g184838184883%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184837184879%_
                                               _%$%g184838184883%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184837184879%_
                                       _%$%g184838184883%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184837184879%_ _%$%g184838184883%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184837184879%_ _%$%g184838184883%_))))))
        (declare (not safe))
        (_%$%g184836185018%_ _%$stx184833%_))))
  (define |[:0:]#__table-update!|
    (lambda (_%$stx185022%_)
      (let* ((_%$%g185026185072%_
              (lambda (_%$%g185027185068%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g185027185068%_)))
             (_%$%g185025185225%_
              (lambda (_%$%g185027185076%_)
                (if (gx#stx-pair? _%$%g185027185076%_)
                    (let ((_%$%e185037185079%_
                           (gx#syntax-e _%$%g185027185076%_)))
                      (let ((_%$%hd185038185083%_ (##car _%$%e185037185079%_))
                            (_%$%tl185039185086%_ (##cdr _%$%e185037185079%_)))
                        (if (gx#stx-pair? _%$%tl185039185086%_)
                            (let ((_%$%e185040185089%_
                                   (gx#syntax-e _%$%tl185039185086%_)))
                              (let ((_%$%hd185041185093%_
                                     (##car _%$%e185040185089%_))
                                    (_%$%tl185042185096%_
                                     (##cdr _%$%e185040185089%_)))
                                (if (gx#stx-pair? _%$%tl185042185096%_)
                                    (let ((_%$%e185043185099%_
                                           (gx#syntax-e _%$%tl185042185096%_)))
                                      (let ((_%$%hd185044185103%_
                                             (##car _%$%e185043185099%_))
                                            (_%$%tl185045185106%_
                                             (##cdr _%$%e185043185099%_)))
                                        (if (gx#stx-pair? _%$%tl185045185106%_)
                                            (let ((_%$%e185046185109%_
                                                   (gx#syntax-e
                                                    _%$%tl185045185106%_)))
                                              (let ((_%$%hd185047185113%_
                                                     (##car _%$%e185046185109%_))
                                                    (_%$%tl185048185116%_
                                                     (##cdr _%$%e185046185109%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl185048185116%_)
                                                    (let ((_%$%e185049185119%_
                                                           (gx#syntax-e
                                                            _%$%tl185048185116%_)))
                                                      (let ((_%$%hd185050185123%_
                                                             (##car _%$%e185049185119%_))
                                                            (_%$%tl185051185126%_
                                                             (##cdr _%$%e185049185119%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl185051185126%_)
                                                            (let ((_%$%e185052185129%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl185051185126%_)))
                      (let ((_%$%hd185053185133%_ (##car _%$%e185052185129%_))
                            (_%$%tl185054185136%_ (##cdr _%$%e185052185129%_)))
                        (if (gx#stx-pair? _%$%tl185054185136%_)
                            (let ((_%$%e185055185139%_
                                   (gx#syntax-e _%$%tl185054185136%_)))
                              (let ((_%$%hd185056185143%_
                                     (##car _%$%e185055185139%_))
                                    (_%$%tl185057185146%_
                                     (##cdr _%$%e185055185139%_)))
                                (if (gx#stx-pair? _%$%tl185057185146%_)
                                    (let ((_%$%e185058185149%_
                                           (gx#syntax-e _%$%tl185057185146%_)))
                                      (let ((_%$%hd185059185153%_
                                             (##car _%$%e185058185149%_))
                                            (_%$%tl185060185156%_
                                             (##cdr _%$%e185058185149%_)))
                                        (if (gx#stx-pair? _%$%tl185060185156%_)
                                            (let ((_%$%e185061185159%_
                                                   (gx#syntax-e
                                                    _%$%tl185060185156%_)))
                                              (let ((_%$%hd185062185163%_
                                                     (##car _%$%e185061185159%_))
                                                    (_%$%tl185063185166%_
                                                     (##cdr _%$%e185061185159%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl185063185166%_)
                                                    (let ((_%$%e185064185169%_
                                                           (gx#syntax-e
                                                            _%$%tl185063185166%_)))
                                                      (let ((_%$%hd185065185173%_
                                                             (##car _%$%e185064185169%_))
                                                            (_%$%tl185066185176%_
                                                             (##cdr _%$%e185064185169%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl185066185176%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'let*)
                          (cons (cons (cons (gx#datum->syntax '#f 'h)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'fxxor)
                                                        (cons (cons _%$%hd185047185113%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd185053185133%_ '()))
                      (cons _%$%hd185044185103%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'size)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'vector-length)
                                                              (cons _%$%hd185041185093%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'entries)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'fxquotient)
                            (cons (gx#datum->syntax '#f 'size) (cons '2 '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'start)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'fxarithmetic-shift-left)
                                  (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                              (cons (gx#datum->syntax '#f 'h)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'entries)
                                                          '())))
                                        (cons '1 '())))
                            '()))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (gx#datum->syntax '#f 'loop)
                                                  (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'probe)
                            (cons (gx#datum->syntax '#f 'start) '()))
                      (cons (cons (gx#datum->syntax '#f 'i) (cons '1 '()))
                            (cons (cons (gx#datum->syntax '#f 'deleted)
                                        (cons '#f '()))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'let)
                            (cons (cons (gx#datum->syntax '#f 'k)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'vector-ref)
                                                    (cons _%$%hd185041185093%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'cond)
                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (gx#datum->syntax '#f 'k)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'macro-unused-obj)
                                          '())
                                    '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (cons (gx#datum->syntax '#f 'value)
                                                (cons (cons _%$%hd185056185143%_
                                                            (cons _%$%hd185059185153%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'slot)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'or)
                          (cons (gx#datum->syntax '#f 'deleted)
                                (cons (gx#datum->syntax '#f 'probe) '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'vector-set!)
                                                (cons _%$%hd185041185093%_
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'slot)
                                                            (cons _%$%hd185053185133%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-set!)
                                                      (cons _%$%hd185041185093%_
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fx+)
                                (cons (gx#datum->syntax '#f 'slot)
                                      (cons '1 '())))
                          (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'deleted)
                          (cons (cons _%$%hd185065185173%_ '())
                                (cons (cons _%$%hd185062185163%_ '()) '()))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'eq?)
                              (cons (gx#datum->syntax '#f 'k)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'macro-deleted-obj)
                                                '())
                                          '())))
                        (cons (cons (gx#datum->syntax '#f 'loop)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'probe-step)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'start)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'i)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'size)
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'fx+)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'i)
                                                            (cons '1 '())))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'or)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'deleted)
                          (cons (gx#datum->syntax '#f 'probe) '())))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '()))
                  (cons (cons (cons _%$%hd185050185123%_
                                    (cons _%$%hd185053185133%_
                                          (cons (gx#datum->syntax '#f 'k)
                                                '())))
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'value)
                                                      (cons (cons _%$%hd185056185143%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'vector-ref)
                                      (cons _%$%hd185041185093%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'fx+)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'probe)
                                                              (cons '1 '())))
                                                  '())))
                                '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'vector-set!)
                                                            (cons _%$%hd185041185093%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (gx#datum->syntax '#f 'probe)
                                (cons _%$%hd185053185133%_ '()))))
              (cons (cons (gx#datum->syntax '#f 'vector-set!)
                          (cons _%$%hd185041185093%_
                                (cons (cons (gx#datum->syntax '#f 'fx+)
                                            (cons (gx#datum->syntax '#f 'probe)
                                                  (cons '1 '())))
                                      (cons (gx#datum->syntax '#f 'value)
                                            '()))))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'else)
                                    (cons (cons (gx#datum->syntax '#f 'loop)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'probe-step)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'start)
                          (cons (gx#datum->syntax '#f 'i)
                                (cons (gx#datum->syntax '#f 'size) '()))))
              (cons (cons (gx#datum->syntax '#f 'fx+)
                          (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                    (cons (gx#datum->syntax '#f 'deleted) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g185026185072%_ _%$%g185027185076%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g185026185072%_
                                                       _%$%g185027185076%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g185026185072%_
                                               _%$%g185027185076%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185026185072%_
                                       _%$%g185027185076%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185026185072%_ _%$%g185027185076%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185026185072%_ _%$%g185027185076%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g185026185072%_
                                                       _%$%g185027185076%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g185026185072%_
                                               _%$%g185027185076%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185026185072%_
                                       _%$%g185027185076%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185026185072%_ _%$%g185027185076%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185026185072%_ _%$%g185027185076%_))))))
        (declare (not safe))
        (_%$%g185025185225%_ _%$stx185022%_))))
  (define |[:0:]#__table-del!|
    (lambda (_%$stx185229%_)
      (let* ((_%$%g185233185267%_
              (lambda (_%$%g185234185263%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g185234185263%_)))
             (_%$%g185232185378%_
              (lambda (_%$%g185234185271%_)
                (if (gx#stx-pair? _%$%g185234185271%_)
                    (let ((_%$%e185241185274%_
                           (gx#syntax-e _%$%g185234185271%_)))
                      (let ((_%$%hd185242185278%_ (##car _%$%e185241185274%_))
                            (_%$%tl185243185281%_ (##cdr _%$%e185241185274%_)))
                        (if (gx#stx-pair? _%$%tl185243185281%_)
                            (let ((_%$%e185244185284%_
                                   (gx#syntax-e _%$%tl185243185281%_)))
                              (let ((_%$%hd185245185288%_
                                     (##car _%$%e185244185284%_))
                                    (_%$%tl185246185291%_
                                     (##cdr _%$%e185244185284%_)))
                                (if (gx#stx-pair? _%$%tl185246185291%_)
                                    (let ((_%$%e185247185294%_
                                           (gx#syntax-e _%$%tl185246185291%_)))
                                      (let ((_%$%hd185248185298%_
                                             (##car _%$%e185247185294%_))
                                            (_%$%tl185249185301%_
                                             (##cdr _%$%e185247185294%_)))
                                        (if (gx#stx-pair? _%$%tl185249185301%_)
                                            (let ((_%$%e185250185304%_
                                                   (gx#syntax-e
                                                    _%$%tl185249185301%_)))
                                              (let ((_%$%hd185251185308%_
                                                     (##car _%$%e185250185304%_))
                                                    (_%$%tl185252185311%_
                                                     (##cdr _%$%e185250185304%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl185252185311%_)
                                                    (let ((_%$%e185253185314%_
                                                           (gx#syntax-e
                                                            _%$%tl185252185311%_)))
                                                      (let ((_%$%hd185254185318%_
                                                             (##car _%$%e185253185314%_))
                                                            (_%$%tl185255185321%_
                                                             (##cdr _%$%e185253185314%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl185255185321%_)
                                                            (let ((_%$%e185256185324%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl185255185321%_)))
                      (let ((_%$%hd185257185328%_ (##car _%$%e185256185324%_))
                            (_%$%tl185258185331%_ (##cdr _%$%e185256185324%_)))
                        (if (gx#stx-pair? _%$%tl185258185331%_)
                            (let ((_%$%e185259185334%_
                                   (gx#syntax-e _%$%tl185258185331%_)))
                              (let ((_%$%hd185260185338%_
                                     (##car _%$%e185259185334%_))
                                    (_%$%tl185261185341%_
                                     (##cdr _%$%e185259185334%_)))
                                (if (gx#stx-null? _%$%tl185261185341%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd185251185308%_
                                            (cons _%$%hd185257185328%_ '()))
                                      (cons _%$%hd185248185298%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd185245185288%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'entries)
                                (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                            (cons (gx#datum->syntax '#f 'size)
                                                  (cons '2 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'start)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fxarithmetic-shift-left)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'fxmodulo)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'h)
                            (cons (gx#datum->syntax '#f 'entries) '())))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'loop)
                          (cons (cons (cons (gx#datum->syntax '#f 'probe)
                                            (cons (gx#datum->syntax '#f 'start)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'i)
                                                  (cons '1 '()))
                                            '()))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'k)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'vector-ref)
                            (cons _%$%hd185245185288%_
                                  (cons (gx#datum->syntax '#f 'probe) '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'eq?)
                                        (cons (gx#datum->syntax '#f 'k)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'macro-unused-obj)
                                                          '())
                                                    '())))
                                  (cons (cons (gx#datum->syntax '#f 'void) '())
                                        '()))
                            (cons (cons (cons (gx#datum->syntax '#f 'eq?)
                                              (cons (gx#datum->syntax '#f 'k)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'macro-deleted-obj)
                        '())
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'loop)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe-step)
                        (cons (gx#datum->syntax '#f 'start)
                              (cons (gx#datum->syntax '#f 'i)
                                    (cons (gx#datum->syntax '#f 'size) '()))))
                  (cons (cons (gx#datum->syntax '#f 'fx+)
                              (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons _%$%hd185254185318%_
                                                    (cons _%$%hd185257185328%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd185245185288%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'probe)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'macro-deleted-obj)
                                          '())
                                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'vector-set!)
                        (cons _%$%hd185245185288%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'macro-absent-obj)
                                                '())
                                          '()))))
                  (cons (cons _%$%hd185260185338%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'else)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'loop)
                        (cons (cons (gx#datum->syntax '#f 'probe-step)
                                    (cons (gx#datum->syntax '#f 'start)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'size)
                                                      '()))))
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons '1 '())))
                                    '())))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185233185267%_
                                       _%$%g185234185271%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185233185267%_ _%$%g185234185271%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185233185267%_ _%$%g185234185271%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g185233185267%_
                                                       _%$%g185234185271%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g185233185267%_
                                               _%$%g185234185271%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185233185267%_
                                       _%$%g185234185271%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185233185267%_ _%$%g185234185271%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185233185267%_ _%$%g185234185271%_))))))
        (declare (not safe))
        (_%$%g185232185378%_ _%$stx185229%_))))
  (define |[:0:]#do-gc-table-lock|
    (lambda (_%$stx185382%_)
      (let* ((_%$%g185386185404%_
              (lambda (_%$%g185387185400%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g185387185400%_)))
             (_%$%g185385185459%_
              (lambda (_%$%g185387185408%_)
                (if (gx#stx-pair? _%$%g185387185408%_)
                    (let ((_%$%e185390185411%_
                           (gx#syntax-e _%$%g185387185408%_)))
                      (let ((_%$%hd185391185415%_ (##car _%$%e185390185411%_))
                            (_%$%tl185392185418%_ (##cdr _%$%e185390185411%_)))
                        (if (gx#stx-pair? _%$%tl185392185418%_)
                            (let ((_%$%e185393185421%_
                                   (gx#syntax-e _%$%tl185392185418%_)))
                              (let ((_%$%hd185394185425%_
                                     (##car _%$%e185393185421%_))
                                    (_%$%tl185395185428%_
                                     (##cdr _%$%e185393185421%_)))
                                (if (gx#stx-pair? _%$%tl185395185428%_)
                                    (let ((_%$%e185396185431%_
                                           (gx#syntax-e _%$%tl185395185428%_)))
                                      (let ((_%$%hd185397185435%_
                                             (##car _%$%e185396185431%_))
                                            (_%$%tl185398185438%_
                                             (##cdr _%$%e185396185431%_)))
                                        (if (gx#stx-null? _%$%tl185398185438%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   '__do-inline-lock!)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&gc-table-lock)
                                                              (cons _%$%hd185394185425%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons _%$%hd185397185435%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g185386185404%_
                                               _%$%g185387185408%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185386185404%_
                                       _%$%g185387185408%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185386185404%_ _%$%g185387185408%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185386185404%_ _%$%g185387185408%_))))))
        (declare (not safe))
        (_%$%g185385185459%_ _%$stx185382%_)))))
