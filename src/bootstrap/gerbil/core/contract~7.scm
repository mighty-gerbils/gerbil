(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ContractRules[:0:]#maybe|
    (lambda (_%$stx84785%_)
      (let* ((_%$%g8478984803%_
              (lambda (_%$%g8479084799%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8479084799%_)))
             (_%$%g8478884845%_
              (lambda (_%$%g8479084807%_)
                (if (gx#stx-pair? _%$%g8479084807%_)
                    (let ((_%$%e8479284810%_ (gx#syntax-e _%$%g8479084807%_)))
                      (let ((_%$%hd8479384814%_ (##car _%$%e8479284810%_))
                            (_%$%tl8479484817%_ (##cdr _%$%e8479284810%_)))
                        (if (gx#stx-pair? _%$%tl8479484817%_)
                            (let ((_%$%e8479584820%_
                                   (gx#syntax-e _%$%tl8479484817%_)))
                              (let ((_%$%hd8479684824%_
                                     (##car _%$%e8479584820%_))
                                    (_%$%tl8479784827%_
                                     (##cdr _%$%e8479584820%_)))
                                (if (gx#stx-null? _%$%tl8479784827%_)
                                    (cons (gx#datum->syntax '#f '?)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'or)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'not)
                                                            (cons _%$%hd8479684824%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8478984803%_ _%$%g8479084807%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8478984803%_ _%$%g8479084807%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8478984803%_ _%$%g8479084807%_))))))
        (declare (not safe))
        (_%$%g8478884845%_ _%$stx84785%_))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range?|
    (lambda (_%$stx84849%_)
      (let* ((_%__stx151803151805%_ _%$stx84849%_)
             (_%$%g8485484883%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx151803151805%_))))
        (let ((_%__kont151806151807%_
               (lambda (_%$%g8485684979%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8485684979%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont151808151809%_
               (lambda (_%$%g8486784920%_ _%$%g8486884922%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx>=)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8486884922%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'fx<)
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8486784920%_ '())))
                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   '()))))))
          (let ((_%__match151848151849%_
                 (lambda (_%$%e8486984890%_
                          _%$%hd8487084894%_
                          _%$%tl8487184897%_
                          _%$%e8487284900%_
                          _%$%hd8487384904%_
                          _%$%tl8487484907%_)
                   (if (gx#stx-pair? _%$%tl8487484907%_)
                       (let ((_%$%e8487584910%_
                              (gx#syntax-e _%$%tl8487484907%_)))
                         (let ((_%$%tl8487784917%_ (##cdr _%$%e8487584910%_))
                               (_%$%hd8487684914%_ (##car _%$%e8487584910%_)))
                           (if (gx#stx-null? _%$%tl8487784917%_)
                               (_%__kont151808151809%_
                                _%$%hd8487684914%_
                                _%$%hd8487384904%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8485484883%_)))))
                       (let () (declare (not safe)) (_%$%g8485484883%_))))))
            (if (gx#stx-pair? _%__stx151803151805%_)
                (let ((_%$%e8485784945%_ (gx#syntax-e _%__stx151803151805%_)))
                  (let ((_%$%tl8485984952%_ (##cdr _%$%e8485784945%_))
                        (_%$%hd8485884949%_ (##car _%$%e8485784945%_)))
                    (if (gx#stx-pair? _%$%tl8485984952%_)
                        (let ((_%$%e8486084955%_
                               (gx#syntax-e _%$%tl8485984952%_)))
                          (let ((_%$%tl8486284962%_ (##cdr _%$%e8486084955%_))
                                (_%$%hd8486184959%_ (##car _%$%e8486084955%_)))
                            (if (gx#stx-datum? _%$%hd8486184959%_)
                                (let ((_%$%e8486384965%_
                                       (gx#stx-e _%$%hd8486184959%_)))
                                  (if (equal? _%$%e8486384965%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8486284962%_)
                                          (let ((_%$%e8486484969%_
                                                 (gx#syntax-e
                                                  _%$%tl8486284962%_)))
                                            (let ((_%$%tl8486684976%_
                                                   (##cdr _%$%e8486484969%_))
                                                  (_%$%hd8486584973%_
                                                   (##car _%$%e8486484969%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8486684976%_)
                                                  (_%__kont151806151807%_
                                                   _%$%hd8486584973%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8485484883%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8485484883%_)))
                                      (_%__match151848151849%_
                                       _%$%e8485784945%_
                                       _%$%hd8485884949%_
                                       _%$%tl8485984952%_
                                       _%$%e8486084955%_
                                       _%$%hd8486184959%_
                                       _%$%tl8486284962%_)))
                                (_%__match151848151849%_
                                 _%$%e8485784945%_
                                 _%$%hd8485884949%_
                                 _%$%tl8485984952%_
                                 _%$%e8486084955%_
                                 _%$%hd8486184959%_
                                 _%$%tl8486284962%_))))
                        (let () (declare (not safe)) (_%$%g8485484883%_)))))
                (let () (declare (not safe)) (_%$%g8485484883%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range-inclusive?|
    (lambda (_%$stx84999%_)
      (let* ((_%__stx151859151861%_ _%$stx84999%_)
             (_%$%g8500485033%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx151859151861%_))))
        (let ((_%__kont151862151863%_
               (lambda (_%$%g8500685129%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<=)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8500685129%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont151864151865%_
               (lambda (_%$%g8501785070%_ _%$%g8501885072%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<=)
                                                           (cons _%$%g8501885072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8501785070%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '()))))))
          (let ((_%__match151904151905%_
                 (lambda (_%$%e8501985040%_
                          _%$%hd8502085044%_
                          _%$%tl8502185047%_
                          _%$%e8502285050%_
                          _%$%hd8502385054%_
                          _%$%tl8502485057%_)
                   (if (gx#stx-pair? _%$%tl8502485057%_)
                       (let ((_%$%e8502585060%_
                              (gx#syntax-e _%$%tl8502485057%_)))
                         (let ((_%$%tl8502785067%_ (##cdr _%$%e8502585060%_))
                               (_%$%hd8502685064%_ (##car _%$%e8502585060%_)))
                           (if (gx#stx-null? _%$%tl8502785067%_)
                               (_%__kont151864151865%_
                                _%$%hd8502685064%_
                                _%$%hd8502385054%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8500485033%_)))))
                       (let () (declare (not safe)) (_%$%g8500485033%_))))))
            (if (gx#stx-pair? _%__stx151859151861%_)
                (let ((_%$%e8500785095%_ (gx#syntax-e _%__stx151859151861%_)))
                  (let ((_%$%tl8500985102%_ (##cdr _%$%e8500785095%_))
                        (_%$%hd8500885099%_ (##car _%$%e8500785095%_)))
                    (if (gx#stx-pair? _%$%tl8500985102%_)
                        (let ((_%$%e8501085105%_
                               (gx#syntax-e _%$%tl8500985102%_)))
                          (let ((_%$%tl8501285112%_ (##cdr _%$%e8501085105%_))
                                (_%$%hd8501185109%_ (##car _%$%e8501085105%_)))
                            (if (gx#stx-datum? _%$%hd8501185109%_)
                                (let ((_%$%e8501385115%_
                                       (gx#stx-e _%$%hd8501185109%_)))
                                  (if (equal? _%$%e8501385115%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8501285112%_)
                                          (let ((_%$%e8501485119%_
                                                 (gx#syntax-e
                                                  _%$%tl8501285112%_)))
                                            (let ((_%$%tl8501685126%_
                                                   (##cdr _%$%e8501485119%_))
                                                  (_%$%hd8501585123%_
                                                   (##car _%$%e8501485119%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8501685126%_)
                                                  (_%__kont151862151863%_
                                                   _%$%hd8501585123%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8500485033%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8500485033%_)))
                                      (_%__match151904151905%_
                                       _%$%e8500785095%_
                                       _%$%hd8500885099%_
                                       _%$%tl8500985102%_
                                       _%$%e8501085105%_
                                       _%$%hd8501185109%_
                                       _%$%tl8501285112%_)))
                                (_%__match151904151905%_
                                 _%$%e8500785095%_
                                 _%$%hd8500885099%_
                                 _%$%tl8500985102%_
                                 _%$%e8501085105%_
                                 _%$%hd8501185109%_
                                 _%$%tl8501285112%_))))
                        (let () (declare (not safe)) (_%$%g8500485033%_)))))
                (let () (declare (not safe)) (_%$%g8500485033%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#one-of|
    (lambda (_%$stx85149%_)
      (let* ((_%$%g8515385173%_
              (lambda (_%$%g8515485169%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8515485169%_)))
             (_%$%g8515285242%_
              (lambda (_%$%g8515485177%_)
                (if (gx#stx-pair? _%$%g8515485177%_)
                    (let ((_%$%e8515685180%_ (gx#syntax-e _%$%g8515485177%_)))
                      (let ((_%$%hd8515785184%_ (##car _%$%e8515685180%_))
                            (_%$%tl8515885187%_ (##cdr _%$%e8515685180%_)))
                        (if (gx#stx-pair/null? _%$%tl8515885187%_)
                            (let ((_g162210_
                                   (gx#syntax-split-splice
                                    _%$%tl8515885187%_
                                    '0)))
                              (begin
                                (let ((_g162211_
                                       (if (##values? _g162210_)
                                           (##values-length _g162210_)
                                           1)))
                                  (if (not (##fx= _g162211_ 2))
                                      (error "Context expects 2 values"
                                             _g162211_)))
                                (let ((_%$%target8515985190%_
                                       (##values-ref _g162210_ 0))
                                      (_%$%tl8516185193%_
                                       (##values-ref _g162210_ 1)))
                                  (if (gx#stx-null? _%$%tl8516185193%_)
                                      (letrec ((_%$%loop8516285196%_
                                                (lambda (_%$%hd8516085200%_
                                                         _%$%val8516685203%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd8516085200%_)
                                                      (let ((_%$%e8516385205%_
                                                             (gx#syntax-e
                                                              _%$%hd8516085200%_)))
                                                        (let ((_%$%lp-hd8516485209%_
                                                               (##car _%$%e8516385205%_))
                                                              (_%$%lp-tl8516585212%_
                                                               (##cdr _%$%e8516385205%_)))
                                                          (let ((__tmp162212
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd8516485209%_ _%$%val8516685203%_)))
                    (declare (not safe))
                    (_%$%loop8516285196%_ _%$%lp-tl8516585212%_ __tmp162212))))
              (let ((_%$%val8516785215%_ (reverse _%$%val8516685203%_)))
                (cons (gx#datum->syntax '#f 'lambda)
                      (cons (cons (gx#datum->syntax '#f 'o) '())
                            (cons (cons (gx#datum->syntax '#f 'or)
                                        (foldr (lambda (_%$%g8523385236%_
                                                        _%$%g8523485239%_)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'eq?)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'o)
                           (cons (cons (gx#datum->syntax '#f 'quasiquote)
                                       (cons _%$%g8523385236%_ '()))
                                 '())))
               _%$%g8523485239%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()
                                               _%$%val8516785215%_))
                                  '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop8516285196%_
                                           _%$%target8515985190%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g8515385173%_
                                         _%$%g8515485177%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8515385173%_ _%$%g8515485177%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8515385173%_ _%$%g8515485177%_))))))
        (declare (not safe))
        (_%$%g8515285242%_ _%$stx85149%_)))))
