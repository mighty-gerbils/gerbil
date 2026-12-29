(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g234114_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#check-procedure|
      (lambda (_%$stx232699%_)
        (let* ((_%$%g232703232717%_
                (lambda (_%$%g232704232713%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g232704232713%_)))
               (_%$%g232702232759%_
                (lambda (_%$%g232704232721%_)
                  (if (gx#stx-pair? _%$%g232704232721%_)
                      (let ((_%$%e232706232724%_
                             (gx#syntax-e _%$%g232704232721%_)))
                        (let ((_%$%hd232707232728%_
                               (##car _%$%e232706232724%_))
                              (_%$%tl232708232731%_
                               (##cdr _%$%e232706232724%_)))
                          (if (gx#stx-pair? _%$%tl232708232731%_)
                              (let ((_%$%e232709232734%_
                                     (gx#syntax-e _%$%tl232708232731%_)))
                                (let ((_%$%hd232710232738%_
                                       (##car _%$%e232709232734%_))
                                      (_%$%tl232711232741%_
                                       (##cdr _%$%e232709232734%_)))
                                  (if (gx#stx-null? _%$%tl232711232741%_)
                                      (cons (gx#datum->syntax '#f 'unless)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'procedure?)
                                                        (cons _%$%hd232710232738%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'error)
                                                              (cons '"expected procedure"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd232710232738%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g232703232717%_
                                         _%$%g232704232721%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g232703232717%_ _%$%g232704232721%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g232703232717%_ _%$%g232704232721%_))))))
          (declare (not safe))
          (_%$%g232702232759%_ _%$stx232699%_))))
    (define |gx[:0:]#core-syntax-case|
      (lambda (_%stx232763%_)
        (letrec ((_%generate232766%_
                  (lambda (_%tgt232915%_ _%kws232917%_ _%clauses232918%_)
                    (letrec ((_%generate-clause232920%_
                              (lambda (_%hd233853%_ _%E233855%_)
                                (let* ((_%__stx234002234004%_ _%hd233853%_)
                                       (_%$%g233859233886%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx234002234004%_))))
                                  (let ((_%__kont234005234006%_
                                         (lambda (_%$%g233861233982%_
                                                  _%$%g233862233984%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1232922%_
                                              _%hd233853%_
                                              _%$%g233862233984%_
                                              '#t
                                              _%$%g233861233982%_
                                              _%E233855%_))))
                                        (_%__kont234007234008%_
                                         (lambda (_%$%g233869233934%_
                                                  _%$%g233870233936%_
                                                  _%$%g233871233937%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1232922%_
                                              _%hd233853%_
                                              _%$%g233871233937%_
                                              _%$%g233870233936%_
                                              _%$%g233869233934%_
                                              _%E233855%_))))
                                        (_%__kont234009234010%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid syntax-case pattern"
                                            _%stx232763%_
                                            _%hd233853%_))))
                                    (let ((_%__match234037234038%_
                                           (lambda (_%$%e233872233904%_
                                                    _%$%hd233873233908%_
                                                    _%$%tl233874233911%_
                                                    _%$%e233875233914%_
                                                    _%$%hd233876233918%_
                                                    _%$%tl233877233921%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl233877233921%_)
                                                 (let ((_%$%e233878233924%_
                                                        (gx#syntax-e
                                                         _%$%tl233877233921%_)))
                                                   (let ((_%$%tl233880233931%_
                                                          (##cdr _%$%e233878233924%_))
                                                         (_%$%hd233879233928%_
                                                          (##car _%$%e233878233924%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl233880233931%_)
                                                         (_%__kont234007234008%_
                                                          _%$%hd233879233928%_
                                                          _%$%hd233876233918%_
                                                          _%$%hd233873233908%_)
                                                         (_%__kont234009234010%_))))
                                                 (_%__kont234009234010%_)))))
                                      (if (gx#stx-pair? _%__stx234002234004%_)
                                          (let ((_%$%e233863233962%_
                                                 (gx#syntax-e
                                                  _%__stx234002234004%_)))
                                            (let ((_%$%tl233865233969%_
                                                   (##cdr _%$%e233863233962%_))
                                                  (_%$%hd233864233966%_
                                                   (##car _%$%e233863233962%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl233865233969%_)
                                                  (let ((_%$%e233866233972%_
                                                         (gx#syntax-e
                                                          _%$%tl233865233969%_)))
                                                    (let ((_%$%tl233868233979%_
                                                           (##cdr _%$%e233866233972%_))
                                                          (_%$%hd233867233976%_
                                                           (##car _%$%e233866233972%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl233868233979%_)
                                                          (_%__kont234005234006%_
                                                           _%$%hd233867233976%_
                                                           _%$%hd233864233966%_)
                                                          (_%__match234037234038%_
                                                           _%$%e233863233962%_
                                                           _%$%hd233864233966%_
                                                           _%$%tl233865233969%_
                                                           _%$%e233866233972%_
                                                           _%$%hd233867233976%_
                                                           _%$%tl233868233979%_))))
                                                  (_%__kont234009234010%_))))
                                          (_%__kont234009234010%_)))))))
                             (_%generate1232922%_
                              (lambda (_%where233306%_
                                       _%hd233308%_
                                       _%fender233309%_
                                       _%body233310%_
                                       _%E233311%_)
                                (letrec ((_%recur233313%_
                                          (lambda (_%hd233316%_
                                                   _%tgt233318%_
                                                   _%K233319%_)
                                            (let* ((_%__stx234048234050%_
                                                    _%hd233316%_)
                                                   (_%$%g233322233334%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx234048234050%_))))
                                              (let ((_%__kont234051234052%_
                                                     (lambda (_%$%g233324233643%_
                                                              _%$%g233325233645%_)
                                                       (let* ((_%$%g233656233664%_
                                                               (lambda (_%$%g233657233660%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g233657233660%_)))
                      (_%$%g233655233845%_
                       (lambda (_%$%g233657233668%_)
                         (let* ((_%$%g233683233691%_
                                 (lambda (_%$%g233684233687%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g233684233687%_)))
                                (_%$%g233682233841%_
                                 (lambda (_%$%g233684233695%_)
                                   (let* ((_%$%g233711233719%_
                                           (lambda (_%$%g233712233715%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g233712233715%_)))
                                          (_%$%g233710233837%_
                                           (lambda (_%$%g233712233723%_)
                                             (let* ((_%$%g233739233747%_
                                                     (lambda (_%$%g233740233743%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g233740233743%_)))
                                                    (_%$%g233738233833%_
                                                     (lambda (_%$%g233740233751%_)
                                                       (let* ((_%$%g233767233775%_
                                                               (lambda (_%$%g233768233771%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g233768233771%_)))
                      (_%$%g233766233829%_
                       (lambda (_%$%g233768233779%_)
                         (let* ((_%$%g233795233803%_
                                 (lambda (_%$%g233796233799%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g233796233799%_)))
                                (_%$%g233794233825%_
                                 (lambda (_%$%g233796233807%_)
                                   (cons (gx#datum->syntax '#f 'if)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'stx-pair?)
                                                     (cons _%$%g233657233668%_
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons (cons (cons _%$%g233684233695%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'syntax-e)
                                                 (cons _%$%g233657233668%_
                                                       '()))
                                           '()))
                               '())
                         (cons (cons (gx#datum->syntax '#f 'let)
                                     (cons (cons (cons _%$%g233712233723%_
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##car)
                           (cons _%$%g233684233695%_ '()))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons _%$%g233740233751%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '##cdr)
                                 (cons _%$%g233684233695%_ '()))
                           '()))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g233768233779%_ '())))
                               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g233796233807%_
                                                           '())))))))
                           (declare (not safe))
                           (_%$%g233794233825%_ _%E233311%_))))
                      (__tmp234099
                       (let ((__tmp234100
                              (let ()
                                (declare (not safe))
                                (_%recur233313%_
                                 _%$%g233324233643%_
                                 _%$%g233740233751%_
                                 _%K233319%_))))
                         (declare (not safe))
                         (_%recur233313%_
                          _%$%g233325233645%_
                          _%$%g233712233723%_
                          __tmp234100))))
                 (declare (not safe))
                 (_%$%g233766233829%_ __tmp234099))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp234101
                                                     (gx#genident 'tl)))
                                               (declare (not safe))
                                               (_%$%g233738233833%_
                                                __tmp234101))))
                                          (__tmp234102 (gx#genident 'hd)))
                                     (declare (not safe))
                                     (_%$%g233710233837%_ __tmp234102))))
                                (__tmp234103 (gx#genident 'e)))
                           (declare (not safe))
                           (_%$%g233682233841%_ __tmp234103)))))
                 (declare (not safe))
                 (_%$%g233655233845%_ _%tgt233318%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont234053234054%_
                                                     (lambda ()
                                                       (if (gx#identifier?
                                                            _%hd233316%_)
                                                           (if (gx#underscore?
                                                                _%hd233316%_)
                                                               _%K233319%_
                                                               (if (let ((__tmp234104
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g233348233350%_)
                                    (gx#bound-identifier=?
                                     _%$%g233348233350%_
                                     _%hd233316%_))))
                             (declare (not safe))
                             (find __tmp234104 _%kws232917%_))
                           (let* ((_%$%g233356233371%_
                                   (lambda (_%$%g233357233367%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g233357233367%_)))
                                  (_%$%g233355233424%_
                                   (lambda (_%$%g233357233375%_)
                                     (if (gx#stx-pair? _%$%g233357233375%_)
                                         (let ((_%$%e233360233378%_
                                                (gx#syntax-e
                                                 _%$%g233357233375%_)))
                                           (let ((_%$%hd233361233382%_
                                                  (##car _%$%e233360233378%_))
                                                 (_%$%tl233362233385%_
                                                  (##cdr _%$%e233360233378%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl233362233385%_)
                                                 (let ((_%$%e233363233388%_
                                                        (gx#syntax-e
                                                         _%$%tl233362233385%_)))
                                                   (let ((_%$%hd233364233392%_
                                                          (##car _%$%e233363233388%_))
                                                         (_%$%tl233365233395%_
                                                          (##cdr _%$%e233363233388%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl233365233395%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'if)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'and)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'identifier?)
                                               (cons _%$%hd233361233382%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'core-identifier=?)
                                                     (cons _%$%hd233361233382%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%hd233364233392%_ '()))
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))
                             (cons _%K233319%_ (cons _%E233311%_ '()))))
                 (let ()
                   (declare (not safe))
                   (_%$%g233356233371%_ _%$%g233357233375%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g233356233371%_
                                                    _%$%g233357233375%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g233356233371%_
                                            _%$%g233357233375%_)))))
                                  (__tmp234105
                                   (list _%tgt233318%_ _%hd233316%_)))
                             (declare (not safe))
                             (_%$%g233355233424%_ __tmp234105))
                           (let* ((_%$%g233430233445%_
                                   (lambda (_%$%g233431233441%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g233431233441%_)))
                                  (_%$%g233429233490%_
                                   (lambda (_%$%g233431233449%_)
                                     (if (gx#stx-pair? _%$%g233431233449%_)
                                         (let ((_%$%e233434233452%_
                                                (gx#syntax-e
                                                 _%$%g233431233449%_)))
                                           (let ((_%$%hd233435233456%_
                                                  (##car _%$%e233434233452%_))
                                                 (_%$%tl233436233459%_
                                                  (##cdr _%$%e233434233452%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl233436233459%_)
                                                 (let ((_%$%e233437233462%_
                                                        (gx#syntax-e
                                                         _%$%tl233436233459%_)))
                                                   (let ((_%$%hd233438233466%_
                                                          (##car _%$%e233437233462%_))
                                                         (_%$%tl233439233469%_
                                                          (##cdr _%$%e233437233462%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl233439233469%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'let)
                                                               (cons (cons (cons _%$%hd233438233466%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         (cons _%$%hd233435233456%_ '()))
                                   '())
                             (cons _%K233319%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g233430233445%_ _%$%g233431233449%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g233430233445%_
                                                    _%$%g233431233449%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g233430233445%_
                                            _%$%g233431233449%_)))))
                                  (__tmp234106
                                   (list _%tgt233318%_ _%hd233316%_)))
                             (declare (not safe))
                             (_%$%g233429233490%_ __tmp234106))))
                   (if (gx#stx-null? _%hd233316%_)
                       (let* ((_%$%g233496233504%_
                               (lambda (_%$%g233497233500%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g233497233500%_)))
                              (_%$%g233495233523%_
                               (lambda (_%$%g233497233508%_)
                                 (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'stx-null?)
                                                   (cons _%$%g233497233508%_
                                                         '()))
                                             (cons _%K233319%_
                                                   (cons _%E233311%_ '())))))))
                         (declare (not safe))
                         (_%$%g233495233523%_ _%tgt233318%_))
                       (if (gx#stx-datum? _%hd233316%_)
                           (let* ((_%$%g233529233548%_
                                   (lambda (_%$%g233530233544%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g233530233544%_)))
                                  (_%$%g233528233607%_
                                   (lambda (_%$%g233530233552%_)
                                     (if (gx#stx-pair? _%$%g233530233552%_)
                                         (let ((_%$%e233534233555%_
                                                (gx#syntax-e
                                                 _%$%g233530233552%_)))
                                           (let ((_%$%hd233535233559%_
                                                  (##car _%$%e233534233555%_))
                                                 (_%$%tl233536233562%_
                                                  (##cdr _%$%e233534233555%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl233536233562%_)
                                                 (let ((_%$%e233537233565%_
                                                        (gx#syntax-e
                                                         _%$%tl233536233562%_)))
                                                   (let ((_%$%hd233538233569%_
                                                          (##car _%$%e233537233565%_))
                                                         (_%$%tl233539233572%_
                                                          (##cdr _%$%e233537233565%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl233539233572%_)
                                                         (let ((_%$%e233540233575%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl233539233572%_)))
                   (let ((_%$%hd233541233579%_ (##car _%$%e233540233575%_))
                         (_%$%tl233542233582%_ (##cdr _%$%e233540233575%_)))
                     (if (gx#stx-null? _%$%tl233542233582%_)
                         (cons (gx#datum->syntax '#f 'if)
                               (cons (cons _%$%hd233541233579%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'stx-e)
                                                       (cons _%$%hd233535233559%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote)
                                                             (cons _%$%hd233538233569%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons _%K233319%_
                                           (cons _%E233311%_ '()))))
                         (let ()
                           (declare (not safe))
                           (_%$%g233529233548%_ _%$%g233530233552%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g233529233548%_ _%$%g233530233552%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g233529233548%_
                                                    _%$%g233530233552%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g233529233548%_
                                            _%$%g233530233552%_)))))
                                  (__tmp234107
                                   (list _%tgt233318%_
                                         _%hd233316%_
                                         (let ((_%e233611%_
                                                (gx#stx-e _%hd233316%_)))
                                           (if (or (keyword? _%e233611%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (immediate? _%e233611%_)))
                                               (gx#datum->syntax '#f 'eq?)
                                               (if (number? _%e233611%_)
                                                   (gx#datum->syntax '#f 'eqv?)
                                                   (gx#datum->syntax
                                                    '#f
                                                    'equal?)))))))
                             (declare (not safe))
                             (_%$%g233528233607%_ __tmp234107))
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid syntax-case head"
                            _%stx232763%_
                            _%where233306%_
                            _%hd233316%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx234048234050%_)
                                                    (let ((_%$%e233326233633%_
                                                           (gx#syntax-e
                                                            _%__stx234048234050%_)))
                                                      (let ((_%$%tl233328233640%_
                                                             (##cdr _%$%e233326233633%_))
                                                            (_%$%hd233327233637%_
                                                             (##car _%$%e233326233633%_)))
                                                        (_%__kont234051234052%_
                                                         _%$%tl233328233640%_
                                                         _%$%hd233327233637%_)))
                                                    (_%__kont234053234054%_)))))))
                                  (let ((__tmp234108
                                         (cons (gx#datum->syntax '#f 'if)
                                               (cons _%fender233309%_
                                                     (cons _%body233310%_
                                                           (cons _%E233311%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%recur233313%_
                                     _%hd233308%_
                                     _%tgt232915%_
                                     __tmp234108)))))
                             (_%generate-clauses232923%_
                              (lambda (_%clauses233044%_)
                                (let _%lp233047%_ ((_%rest233050%_
                                                    _%clauses233044%_)
                                                   (_%E233052%_
                                                    (gx#genident 'E))
                                                   (_%r233053%_ '()))
                                  (let* ((_%__stx234084234086%_ _%rest233050%_)
                                         (_%$%g233056233068%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx234084234086%_))))
                                    (let ((_%__kont234087234088%_
                                           (lambda (_%$%g233058233133%_
                                                    _%$%g233059233135%_)
                                             (let* ((_%__stx234064234066%_
                                                     _%$%g233059233135%_)
                                                    (_%$%g233147233158%_
                                                     (lambda ()
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%__stx234064234066%_))))
                                               (let ((_%__kont234067234068%_
                                                      (lambda (_%$%g233149233287%_)
                                                        (if (gx#stx-null?
                                                             _%$%g233058233133%_)
                                                            (if (and (gx#stx-list?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g233149233287%_)
                             (not (gx#stx-null? _%$%g233149233287%_)))
                        (cons (cons _%E233052%_
                                    (cons (gx#stx-wrap-source
                                           (cons (gx#datum->syntax '#f 'lambda)
                                                 (cons '()
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'begin)
                           _%$%g233149233287%_)
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%$%g233059233135%_))
                                          '()))
                              _%r233053%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid else body"
                         _%stx232763%_
                         _%$%g233059233135%_))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; misplaced else"
                     _%stx232763%_
                     _%$%g233059233135%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont234069234070%_
                                                      (lambda ()
                                                        (let* ((_%$%g233169233177%_
                                                                (lambda (_%$%g233170233173%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g233170233173%_)))
                       (_%$%g233168233266%_
                        (lambda (_%$%g233170233181%_)
                          (let* ((_%$%g233200233208%_
                                  (lambda (_%$%g233201233204%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g233201233204%_)))
                                 (_%$%g233199233262%_
                                  (lambda (_%$%g233201233212%_)
                                    (let* ((_%$%g233228233236%_
                                            (lambda (_%$%g233229233232%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g233229233232%_)))
                                           (_%$%g233227233258%_
                                            (lambda (_%$%g233229233240%_)
                                              (let ((__tmp234109
                                                     (cons (cons _%E233052%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g233229233240%_ '()))
                   _%r233053%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%lp233047%_
                                                 _%$%g233058233133%_
                                                 _%$%g233170233181%_
                                                 __tmp234109))))
                                           (__tmp234110
                                            (gx#stx-wrap-source
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'lambda)
                                                   (cons '()
                                                         (cons _%$%g233201233212%_
                                                               '())))
                                             (gx#stx-source
                                              _%$%g233059233135%_))))
                                      (declare (not safe))
                                      (_%$%g233227233258%_ __tmp234110))))
                                 (__tmp234111
                                  (let ((__tmp234112
                                         (cons _%$%g233170233181%_ '())))
                                    (declare (not safe))
                                    (_%generate-clause232920%_
                                     _%$%g233059233135%_
                                     __tmp234112))))
                            (declare (not safe))
                            (_%$%g233199233262%_ __tmp234111))))
                       (__tmp234113 (gx#genident 'E)))
                  (declare (not safe))
                  (_%$%g233168233266%_ __tmp234113)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (gx#stx-pair?
                                                      _%__stx234064234066%_)
                                                     (let ((_%$%e233150233277%_
                                                            (gx#syntax-e
                                                             _%__stx234064234066%_)))
                                                       (let ((_%$%tl233152233284%_
                                                              (##cdr _%$%e233150233277%_))
                                                             (_%$%hd233151233281%_
                                                              (##car _%$%e233150233277%_)))
                                                         (if (gx#identifier?
                                                              _%$%hd233151233281%_)
                                                             (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          |gx[1]#_g234114_|
                          _%$%hd233151233281%_)
                         (_%__kont234067234068%_ _%$%tl233152233284%_)
                         (_%__kont234069234070%_))
                     (_%__kont234069234070%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont234069234070%_))))))
                                          (_%__kont234089234090%_
                                           (lambda ()
                                             (let* ((_%$%g233079233087%_
                                                     (lambda (_%$%g233080233083%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g233080233083%_)))
                                                    (_%$%g233078233112%_
                                                     (lambda (_%$%g233080233091%_)
                                                       (cons (cons _%E233052%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (gx#stx-wrap-source
                                  (cons (gx#datum->syntax '#f 'lambda)
                                        (cons '()
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'raise-syntax-error)
                                                          (cons '#f
                                                                (cons '"Bad syntax; invalid syntax-case clause"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g233080233091%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (gx#stx-source _%stx232763%_))
                                 '()))
                     _%r233053%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%$%g233078233112%_
                                                _%tgt232915%_)))))
                                      (if (gx#stx-pair? _%__stx234084234086%_)
                                          (let ((_%$%e233060233123%_
                                                 (gx#syntax-e
                                                  _%__stx234084234086%_)))
                                            (let ((_%$%tl233062233130%_
                                                   (##cdr _%$%e233060233123%_))
                                                  (_%$%hd233061233127%_
                                                   (##car _%$%e233060233123%_)))
                                              (_%__kont234087234088%_
                                               _%$%tl233062233130%_
                                               _%$%hd233061233127%_)))
                                          (_%__kont234089234090%_))))))))
                      (let* ((_%bind232925%_
                              (let ()
                                (declare (not safe))
                                (_%generate-clauses232923%_
                                 _%clauses232918%_)))
                             (_%$%g232928232945%_
                              (lambda (_%$%g232929232941%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g232929232941%_)))
                             (_%$%g232927233040%_
                              (lambda (_%$%g232929232949%_)
                                (if (gx#stx-pair/null? _%$%g232929232949%_)
                                    (let ((_g234115_
                                           (gx#syntax-split-splice
                                            _%$%g232929232949%_
                                            '0)))
                                      (begin
                                        (let ((_g234116_
                                               (if (##values? _g234115_)
                                                   (##values-length _g234115_)
                                                   1)))
                                          (if (not (##fx= _g234116_ 2))
                                              (error "Context expects 2 values"
                                                     _g234116_)))
                                        (let ((_%$%target232931232952%_
                                               (##values-ref _g234115_ 0))
                                              (_%$%tl232933232955%_
                                               (##values-ref _g234115_ 1)))
                                          (if (gx#stx-null?
                                               _%$%tl232933232955%_)
                                              (letrec ((_%$%loop232934232958%_
                                                        (lambda (_%$%hd232932232962%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%bind-try232938232965%_)
                  (if (gx#stx-pair? _%$%hd232932232962%_)
                      (let ((_%$%e232935232967%_
                             (gx#syntax-e _%$%hd232932232962%_)))
                        (let ((_%$%lp-hd232936232971%_
                               (##car _%$%e232935232967%_))
                              (_%$%lp-tl232937232974%_
                               (##cdr _%$%e232935232967%_)))
                          (let ((__tmp234117
                                 (cons _%$%lp-hd232936232971%_
                                       _%$%bind-try232938232965%_)))
                            (declare (not safe))
                            (_%$%loop232934232958%_
                             _%$%lp-tl232937232974%_
                             __tmp234117))))
                      (let* ((_%$%bind-try232939232977%_
                              (reverse _%$%bind-try232938232965%_))
                             (_%$%g232998233006%_
                              (lambda (_%$%g232999233002%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g232999233002%_)))
                             (_%$%g232997233036%_
                              (lambda (_%$%g232999233010%_)
                                (cons (gx#datum->syntax '#f 'let*)
                                      (cons (let ((__tmp234118
                                                   (lambda (_%$%g233027233030%_
                                                            _%$%g233028233033%_)
                                                     (cons _%$%g233027233030%_
                                                           _%$%g233028233033%_))))
                                              (declare (not safe))
                                              (foldr__0
                                               __tmp234118
                                               '()
                                               _%$%bind-try232939232977%_))
                                            (cons (cons _%$%g232999233010%_
                                                        '())
                                                  '())))))
                             (__tmp234119 (car (last _%bind232925%_))))
                        (declare (not safe))
                        (_%$%g232997233036%_ __tmp234119))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop232934232958%_
                                                   _%$%target232931232952%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g232928232945%_
                                                 _%$%g232929232949%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g232928232945%_
                                       _%$%g232929232949%_))))))
                        (declare (not safe))
                        (_%$%g232927233040%_ _%bind232925%_))))))
          (let* ((_%$%g232769232788%_
                  (lambda (_%$%g232770232784%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g232770232784%_)))
                 (_%$%g232768232911%_
                  (lambda (_%$%g232770232792%_)
                    (if (gx#stx-pair? _%$%g232770232792%_)
                        (let ((_%$%e232774232795%_
                               (gx#syntax-e _%$%g232770232792%_)))
                          (let ((_%$%hd232775232799%_
                                 (##car _%$%e232774232795%_))
                                (_%$%tl232776232802%_
                                 (##cdr _%$%e232774232795%_)))
                            (if (gx#stx-pair? _%$%tl232776232802%_)
                                (let ((_%$%e232777232805%_
                                       (gx#syntax-e _%$%tl232776232802%_)))
                                  (let ((_%$%hd232778232809%_
                                         (##car _%$%e232777232805%_))
                                        (_%$%tl232779232812%_
                                         (##cdr _%$%e232777232805%_)))
                                    (if (gx#stx-pair? _%$%tl232779232812%_)
                                        (let ((_%$%e232780232815%_
                                               (gx#syntax-e
                                                _%$%tl232779232812%_)))
                                          (let ((_%$%hd232781232819%_
                                                 (##car _%$%e232780232815%_))
                                                (_%$%tl232782232822%_
                                                 (##cdr _%$%e232780232815%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd232781232819%_)
                                                     (gx#stx-list?
                                                      _%$%tl232782232822%_))
                                                (let* ((_%$%g232846232854%_
                                                        (lambda (_%$%g232847232850%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g232847232850%_)))
                                                       (_%$%g232845232907%_
                                                        (lambda (_%$%g232847232858%_)
                                                          (let* ((_%$%g232873232881%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g232874232877%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g232874232877%_)))
                         (_%$%g232872232903%_
                          (lambda (_%$%g232874232885%_)
                            (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (cons _%$%g232847232858%_
                                                    (cons _%$%hd232778232809%_
                                                          '()))
                                              '())
                                        (cons _%$%g232874232885%_ '())))))
                         (__tmp234120
                          (let ((__tmp234121
                                 (gx#syntax->list _%$%hd232781232819%_)))
                            (declare (not safe))
                            (_%generate232766%_
                             _%$%g232847232858%_
                             __tmp234121
                             _%$%tl232782232822%_))))
                    (declare (not safe))
                    (_%$%g232872232903%_ __tmp234120))))
               (__tmp234122 (gx#genident 'e)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g232845232907%_
                                                   __tmp234122))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g232769232788%_
                                                   _%$%g232770232792%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g232769232788%_
                                           _%$%g232770232792%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g232769232788%_ _%$%g232770232792%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g232769232788%_ _%$%g232770232792%_))))))
            (declare (not safe))
            (_%$%g232768232911%_ _%stx232763%_)))))))
