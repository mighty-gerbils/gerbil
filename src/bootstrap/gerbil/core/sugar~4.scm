(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-quote|
    (lambda (_%$stx19088%_)
      (let* ((_%$%g1909219106%_
              (lambda (_%$%g1909319102%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1909319102%_)))
             (_%$%g1909119148%_
              (lambda (_%$%g1909319110%_)
                (if (gx#stx-pair? _%$%g1909319110%_)
                    (let ((_%$%e1909519113%_ (gx#syntax-e _%$%g1909319110%_)))
                      (let ((_%$%hd1909619117%_ (##car _%$%e1909519113%_))
                            (_%$%tl1909719120%_ (##cdr _%$%e1909519113%_)))
                        (if (gx#stx-pair? _%$%tl1909719120%_)
                            (let ((_%$%e1909819123%_
                                   (gx#syntax-e _%$%tl1909719120%_)))
                              (let ((_%$%hd1909919127%_
                                     (##car _%$%e1909819123%_))
                                    (_%$%tl1910019130%_
                                     (##cdr _%$%e1909819123%_)))
                                (if (gx#stx-null? _%$%tl1910019130%_)
                                    (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%hd1909919127%_ '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1909219106%_ _%$%g1909319110%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1909219106%_ _%$%g1909319110%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1909219106%_ _%$%g1909319110%_))))))
        (declare (not safe))
        (_%$%g1909119148%_ _%$stx19088%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list|
    (lambda (_%$stx19152%_)
      (let* ((_%$%g1915619176%_
              (lambda (_%$%g1915719172%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1915719172%_)))
             (_%$%g1915519245%_
              (lambda (_%$%g1915719180%_)
                (if (gx#stx-pair? _%$%g1915719180%_)
                    (let ((_%$%e1915919183%_ (gx#syntax-e _%$%g1915719180%_)))
                      (let ((_%$%hd1916019187%_ (##car _%$%e1915919183%_))
                            (_%$%tl1916119190%_ (##cdr _%$%e1915919183%_)))
                        (if (gx#stx-pair/null? _%$%tl1916119190%_)
                            (let ((_g24088_
                                   (gx#syntax-split-splice
                                    _%$%tl1916119190%_
                                    '0)))
                              (begin
                                (let ((_g24089_
                                       (if (##values? _g24088_)
                                           (##values-length _g24088_)
                                           1)))
                                  (if (not (##fx= _g24089_ 2))
                                      (error "Context expects 2 values"
                                             _g24089_)))
                                (let ((_%$%target1916219193%_
                                       (##values-ref _g24088_ 0))
                                      (_%$%tl1916419196%_
                                       (##values-ref _g24088_ 1)))
                                  (if (gx#stx-null? _%$%tl1916419196%_)
                                      (letrec ((_%$%loop1916519199%_
                                                (lambda (_%$%hd1916319203%_
                                                         _%$%x1916919206%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1916319203%_)
                                                      (let ((_%$%e1916619208%_
                                                             (gx#syntax-e
                                                              _%$%hd1916319203%_)))
                                                        (let ((_%$%lp-hd1916719212%_
                                                               (##car _%$%e1916619208%_))
                                                              (_%$%lp-tl1916819215%_
                                                               (##cdr _%$%e1916619208%_)))
                                                          (let ((__tmp24090
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1916719212%_ _%$%x1916919206%_)))
                    (declare (not safe))
                    (_%$%loop1916519199%_ _%$%lp-tl1916819215%_ __tmp24090))))
              (let ((_%$%x1917019218%_ (reverse _%$%x1916919206%_)))
                (cons (gx#datum->syntax '#f 'list)
                      (foldr (lambda (_%$%g1923619239%_ _%$%g1923719242%_)
                               (cons _%$%g1923619239%_ _%$%g1923719242%_))
                             '()
                             _%$%x1917019218%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1916519199%_
                                           _%$%target1916219193%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1915619176%_
                                         _%$%g1915719180%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1915619176%_ _%$%g1915719180%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1915619176%_ _%$%g1915719180%_))))))
        (declare (not safe))
        (_%$%g1915519245%_ _%$stx19152%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list*|
    (lambda (_%$stx19250%_)
      (let* ((_%$%g1925419278%_
              (lambda (_%$%g1925519274%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1925519274%_)))
             (_%$%g1925319361%_
              (lambda (_%$%g1925519282%_)
                (if (gx#stx-pair? _%$%g1925519282%_)
                    (let ((_%$%e1925819285%_ (gx#syntax-e _%$%g1925519282%_)))
                      (let ((_%$%hd1925919289%_ (##car _%$%e1925819285%_))
                            (_%$%tl1926019292%_ (##cdr _%$%e1925819285%_)))
                        (if (gx#stx-pair? _%$%tl1926019292%_)
                            (let ((_%$%e1926119295%_
                                   (gx#syntax-e _%$%tl1926019292%_)))
                              (let ((_%$%hd1926219299%_
                                     (##car _%$%e1926119295%_))
                                    (_%$%tl1926319302%_
                                     (##cdr _%$%e1926119295%_)))
                                (if (gx#stx-pair/null? _%$%tl1926319302%_)
                                    (let ((_g24091_
                                           (gx#syntax-split-splice
                                            _%$%tl1926319302%_
                                            '0)))
                                      (begin
                                        (let ((_g24092_
                                               (if (##values? _g24091_)
                                                   (##values-length _g24091_)
                                                   1)))
                                          (if (not (##fx= _g24092_ 2))
                                              (error "Context expects 2 values"
                                                     _g24092_)))
                                        (let ((_%$%target1926419305%_
                                               (##values-ref _g24091_ 0))
                                              (_%$%tl1926619308%_
                                               (##values-ref _g24091_ 1)))
                                          (if (gx#stx-null? _%$%tl1926619308%_)
                                              (letrec ((_%$%loop1926719311%_
                                                        (lambda (_%$%hd1926519315%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%y1927119318%_)
                  (if (gx#stx-pair? _%$%hd1926519315%_)
                      (let ((_%$%e1926819320%_
                             (gx#syntax-e _%$%hd1926519315%_)))
                        (let ((_%$%lp-hd1926919324%_ (##car _%$%e1926819320%_))
                              (_%$%lp-tl1927019327%_
                               (##cdr _%$%e1926819320%_)))
                          (let ((__tmp24093
                                 (cons _%$%lp-hd1926919324%_
                                       _%$%y1927119318%_)))
                            (declare (not safe))
                            (_%$%loop1926719311%_
                             _%$%lp-tl1927019327%_
                             __tmp24093))))
                      (let ((_%$%y1927219330%_ (reverse _%$%y1927119318%_)))
                        (cons (gx#datum->syntax '#f 'cons*)
                              (cons _%$%hd1926219299%_
                                    (foldr (lambda (_%$%g1935219355%_
                                                    _%$%g1935319358%_)
                                             (cons _%$%g1935219355%_
                                                   _%$%g1935319358%_))
                                           '()
                                           _%$%y1927219330%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1926719311%_
                                                   _%$%target1926419305%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1925419278%_
                                                 _%$%g1925519282%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1925419278%_ _%$%g1925519282%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1925419278%_ _%$%g1925519282%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1925419278%_ _%$%g1925519282%_))))))
        (declare (not safe))
        (_%$%g1925319361%_ _%$stx19250%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-append|
    (lambda (_%$stx19366%_)
      (let* ((_%$%g1937019390%_
              (lambda (_%$%g1937119386%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1937119386%_)))
             (_%$%g1936919459%_
              (lambda (_%$%g1937119394%_)
                (if (gx#stx-pair? _%$%g1937119394%_)
                    (let ((_%$%e1937319397%_ (gx#syntax-e _%$%g1937119394%_)))
                      (let ((_%$%hd1937419401%_ (##car _%$%e1937319397%_))
                            (_%$%tl1937519404%_ (##cdr _%$%e1937319397%_)))
                        (if (gx#stx-pair/null? _%$%tl1937519404%_)
                            (let ((_g24094_
                                   (gx#syntax-split-splice
                                    _%$%tl1937519404%_
                                    '0)))
                              (begin
                                (let ((_g24095_
                                       (if (##values? _g24094_)
                                           (##values-length _g24094_)
                                           1)))
                                  (if (not (##fx= _g24095_ 2))
                                      (error "Context expects 2 values"
                                             _g24095_)))
                                (let ((_%$%target1937619407%_
                                       (##values-ref _g24094_ 0))
                                      (_%$%tl1937819410%_
                                       (##values-ref _g24094_ 1)))
                                  (if (gx#stx-null? _%$%tl1937819410%_)
                                      (letrec ((_%$%loop1937919413%_
                                                (lambda (_%$%hd1937719417%_
                                                         _%$%x1938319420%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1937719417%_)
                                                      (let ((_%$%e1938019422%_
                                                             (gx#syntax-e
                                                              _%$%hd1937719417%_)))
                                                        (let ((_%$%lp-hd1938119426%_
                                                               (##car _%$%e1938019422%_))
                                                              (_%$%lp-tl1938219429%_
                                                               (##cdr _%$%e1938019422%_)))
                                                          (let ((__tmp24096
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1938119426%_ _%$%x1938319420%_)))
                    (declare (not safe))
                    (_%$%loop1937919413%_ _%$%lp-tl1938219429%_ __tmp24096))))
              (let ((_%$%x1938419432%_ (reverse _%$%x1938319420%_)))
                (cons (gx#datum->syntax '#f 'append)
                      (foldr (lambda (_%$%g1945019453%_ _%$%g1945119456%_)
                               (cons _%$%g1945019453%_ _%$%g1945119456%_))
                             '()
                             _%$%x1938419432%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1937919413%_
                                           _%$%target1937619407%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1937019390%_
                                         _%$%g1937119394%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1937019390%_ _%$%g1937119394%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1937019390%_ _%$%g1937119394%_))))))
        (declare (not safe))
        (_%$%g1936919459%_ _%$stx19366%_)))))
