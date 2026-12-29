(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ClassMeta[1]#meta-object-methods!|
    (lambda (_%meta85249%_)
      (let ((_%$e85252%_
             (let ((__obj160827 _%meta85249%_))
               (if (##structure-direct-instance-of?
                    __obj160827
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj160827 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj160827
                    'methods)))))
        (if _%$e85252%_
            _%$e85252%_
            (let ((_%tab85258%_ (make-hash-table-eq)))
              (let ((__obj160828 _%meta85249%_))
                (if (##structure-direct-instance-of?
                     __obj160828
                     'gerbil/core#meta-object::t)
                    (##unchecked-structure-set!
                     __obj160828
                     _%tab85258%_
                     '1
                     '#f
                     '#f)
                    (class-slot-set!
                     gerbil/core/mop~MOP-2#meta-object::t
                     __obj160828
                     'methods
                     _%tab85258%_)))
              _%tab85258%_)))))
  (define |gerbil/core/contract~ClassMeta[:0:]#@call-meta-object|
    (lambda (_%stx85261%_)
      (let* ((_%$%g8526485295%_
              (lambda (_%$%g8526585291%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8526585291%_)))
             (_%$%g8526385407%_
              (lambda (_%$%g8526585299%_)
                (if (gx#stx-pair? _%$%g8526585299%_)
                    (let ((_%$%e8526985302%_ (gx#syntax-e _%$%g8526585299%_)))
                      (let ((_%$%hd8527085306%_ (##car _%$%e8526985302%_))
                            (_%$%tl8527185309%_ (##cdr _%$%e8526985302%_)))
                        (if (gx#stx-pair? _%$%tl8527185309%_)
                            (let ((_%$%e8527285312%_
                                   (gx#syntax-e _%$%tl8527185309%_)))
                              (let ((_%$%hd8527385316%_
                                     (##car _%$%e8527285312%_))
                                    (_%$%tl8527485319%_
                                     (##cdr _%$%e8527285312%_)))
                                (if (gx#stx-pair? _%$%tl8527485319%_)
                                    (let ((_%$%e8527585322%_
                                           (gx#syntax-e _%$%tl8527485319%_)))
                                      (let ((_%$%hd8527685326%_
                                             (##car _%$%e8527585322%_))
                                            (_%$%tl8527785329%_
                                             (##cdr _%$%e8527585322%_)))
                                        (if (gx#stx-pair? _%$%hd8527685326%_)
                                            (let ((_%$%e8527885332%_
                                                   (gx#syntax-e
                                                    _%$%hd8527685326%_)))
                                              (let ((_%$%hd8527985336%_
                                                     (##car _%$%e8527885332%_))
                                                    (_%$%tl8528085339%_
                                                     (##cdr _%$%e8527885332%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8528085339%_)
                                                    (let ((_g162213_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8528085339%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g162214_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g162213_)
                           (##values-length _g162213_)
                           1)))
                  (if (not (##fx= _g162214_ 2))
                      (error "Context expects 2 values" _g162214_)))
                (let ((_%$%target8528185342%_ (##values-ref _g162213_ 0))
                      (_%$%tl8528385345%_ (##values-ref _g162213_ 1)))
                  (if (gx#stx-null? _%$%tl8528385345%_)
                      (letrec ((_%$%loop8528485348%_
                                (lambda (_%$%hd8528285352%_
                                         _%$%arg8528885355%_)
                                  (if (gx#stx-pair? _%$%hd8528285352%_)
                                      (let ((_%$%e8528585357%_
                                             (gx#syntax-e _%$%hd8528285352%_)))
                                        (let ((_%$%lp-hd8528685361%_
                                               (##car _%$%e8528585357%_))
                                              (_%$%lp-tl8528785364%_
                                               (##cdr _%$%e8528585357%_)))
                                          (let ((__tmp162215
                                                 (cons _%$%lp-hd8528685361%_
                                                       _%$%arg8528885355%_)))
                                            (declare (not safe))
                                            (_%$%loop8528485348%_
                                             _%$%lp-tl8528785364%_
                                             __tmp162215))))
                                      (let ((_%$%arg8528985367%_
                                             (reverse _%$%arg8528885355%_)))
                                        (if (gx#stx-null? _%$%tl8527785329%_)
                                            (if (gx#identifier?
                                                 _%$%hd8527985336%_)
                                                (let ((_%meta85396%_
                                                       (gx#syntax-local-value
                                                        _%$%hd8527385316%_
                                                        false)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (class-instance?
                                                         gerbil/core/mop~MOP-2#meta-object::t
                                                         _%meta85396%_))
                                                      '#!void
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"not a meta-object"
                                                       _%stx85261%_
                                                       _%$%hd8527385316%_
                                                       _%meta85396%_))
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'let)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'meta)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         'syntax-local-value)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'syntax)
                                                    (cons _%$%hd8527385316%_
                                                          '()))
                                              '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'call-meta-object)
                                  (cons (gx#datum->syntax '#f 'meta)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%hd8527985336%_
                                                          '()))
                                              (foldr (lambda (_%$%g8539885401%_
                                                              _%$%g8539985404%_)
                                                       (cons _%$%g8539885401%_
                                                             _%$%g8539985404%_))
                                                     '()
                                                     _%$%arg8528985367%_))))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g8526485295%_
                                                   _%$%g8526585299%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8526485295%_
                                               _%$%g8526585299%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8528485348%_ _%$%target8528185342%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8526485295%_ _%$%g8526585299%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8526485295%_
                                                       _%$%g8526585299%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8526485295%_
                                               _%$%g8526585299%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8526485295%_ _%$%g8526585299%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8526485295%_ _%$%g8526585299%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8526485295%_ _%$%g8526585299%_))))))
        (declare (not safe))
        (_%$%g8526385407%_ _%stx85261%_))))
  (define |gerbil/core/contract~ClassMeta[:0:]#defmethod-for-meta|
    (lambda (_%stx85412%_)
      (let* ((_%$%g8541585460%_
              (lambda (_%$%g8541685456%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8541685456%_)))
             (_%$%g8541485628%_
              (lambda (_%$%g8541685464%_)
                (if (gx#stx-pair? _%$%g8541685464%_)
                    (let ((_%$%e8542285467%_ (gx#syntax-e _%$%g8541685464%_)))
                      (let ((_%$%hd8542385471%_ (##car _%$%e8542285467%_))
                            (_%$%tl8542485474%_ (##cdr _%$%e8542285467%_)))
                        (if (gx#stx-pair? _%$%tl8542485474%_)
                            (let ((_%$%e8542585477%_
                                   (gx#syntax-e _%$%tl8542485474%_)))
                              (let ((_%$%hd8542685481%_
                                     (##car _%$%e8542585477%_))
                                    (_%$%tl8542785484%_
                                     (##cdr _%$%e8542585477%_)))
                                (if (gx#stx-pair? _%$%tl8542785484%_)
                                    (let ((_%$%e8542885487%_
                                           (gx#syntax-e _%$%tl8542785484%_)))
                                      (let ((_%$%hd8542985491%_
                                             (##car _%$%e8542885487%_))
                                            (_%$%tl8543085494%_
                                             (##cdr _%$%e8542885487%_)))
                                        (if (gx#stx-pair? _%$%hd8542985491%_)
                                            (let ((_%$%e8543185497%_
                                                   (gx#syntax-e
                                                    _%$%hd8542985491%_)))
                                              (let ((_%$%hd8543285501%_
                                                     (##car _%$%e8543185497%_))
                                                    (_%$%tl8543385504%_
                                                     (##cdr _%$%e8543185497%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8543385504%_)
                                                    (let ((_g162216_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8543385504%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g162217_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g162216_)
                           (##values-length _g162216_)
                           1)))
                  (if (not (##fx= _g162217_ 2))
                      (error "Context expects 2 values" _g162217_)))
                (let ((_%$%target8543485507%_ (##values-ref _g162216_ 0))
                      (_%$%tl8543685510%_ (##values-ref _g162216_ 1)))
                  (if (gx#stx-null? _%$%tl8543685510%_)
                      (letrec ((_%$%loop8543785513%_
                                (lambda (_%$%hd8543585517%_
                                         _%$%arg8544185520%_)
                                  (if (gx#stx-pair? _%$%hd8543585517%_)
                                      (let ((_%$%e8543885522%_
                                             (gx#syntax-e _%$%hd8543585517%_)))
                                        (let ((_%$%lp-hd8543985526%_
                                               (##car _%$%e8543885522%_))
                                              (_%$%lp-tl8544085529%_
                                               (##cdr _%$%e8543885522%_)))
                                          (let ((__tmp162218
                                                 (cons _%$%lp-hd8543985526%_
                                                       _%$%arg8544185520%_)))
                                            (declare (not safe))
                                            (_%$%loop8543785513%_
                                             _%$%lp-tl8544085529%_
                                             __tmp162218))))
                                      (let ((_%$%arg8544285532%_
                                             (reverse _%$%arg8544185520%_)))
                                        (if (gx#stx-pair? _%$%tl8543085494%_)
                                            (let ((_%$%e8544385535%_
                                                   (gx#syntax-e
                                                    _%$%tl8543085494%_)))
                                              (let ((_%$%hd8544485539%_
                                                     (##car _%$%e8544385535%_))
                                                    (_%$%tl8544585542%_
                                                     (##cdr _%$%e8544385535%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8544585542%_)
                                                    (let ((_g162219_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8544585542%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g162220_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g162219_)
                           (##values-length _g162219_)
                           1)))
                  (if (not (##fx= _g162220_ 2))
                      (error "Context expects 2 values" _g162220_)))
                (let ((_%$%target8544685545%_ (##values-ref _g162219_ 0))
                      (_%$%tl8544885548%_ (##values-ref _g162219_ 1)))
                  (if (gx#stx-null? _%$%tl8544885548%_)
                      (letrec ((_%$%loop8544985551%_
                                (lambda (_%$%hd8544785555%_
                                         _%$%rest8545385558%_)
                                  (if (gx#stx-pair? _%$%hd8544785555%_)
                                      (let ((_%$%e8545085560%_
                                             (gx#syntax-e _%$%hd8544785555%_)))
                                        (let ((_%$%lp-hd8545185564%_
                                               (##car _%$%e8545085560%_))
                                              (_%$%lp-tl8545285567%_
                                               (##cdr _%$%e8545085560%_)))
                                          (let ((__tmp162221
                                                 (cons _%$%lp-hd8545185564%_
                                                       _%$%rest8545385558%_)))
                                            (declare (not safe))
                                            (_%$%loop8544985551%_
                                             _%$%lp-tl8545285567%_
                                             __tmp162221))))
                                      (let ((_%$%rest8545485570%_
                                             (reverse _%$%rest8545385558%_)))
                                        (if (gx#identifier? _%$%hd8543285501%_)
                                            (let ((_%meta85609%_
                                                   (gx#syntax-local-value
                                                    _%$%hd8542685481%_
                                                    false)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (class-instance?
                                                     gerbil/core/mop~MOP-2#meta-object::t
                                                     _%meta85609%_))
                                                  '#!void
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"not a meta-object"
                                                   _%stx85412%_
                                                   _%$%hd8542685481%_
                                                   _%meta85609%_))
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin-syntax)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'let)
                        (cons (cons (gx#datum->syntax '#f 'tab)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'meta-object-methods!)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'syntax-local-value)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'syntax)
                                (cons _%$%hd8542685481%_ '()))
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'hash-put!)
                                          (cons (gx#datum->syntax '#f 'tab)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd8543285501%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons (gx#datum->syntax '#f 'lambda)
                          (cons (foldr (lambda (_%$%g8561185616%_
                                                _%$%g8561285619%_)
                                         (cons _%$%g8561185616%_
                                               _%$%g8561285619%_))
                                       '()
                                       _%$%arg8544285532%_)
                                (cons _%$%hd8544485539%_
                                      (foldr (lambda (_%$%g8561385622%_
                                                      _%$%g8561485625%_)
                                               (cons _%$%g8561385622%_
                                                     _%$%g8561485625%_))
                                             '()
                                             _%$%rest8545485570%_))))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8541585460%_
                                               _%$%g8541685464%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8544985551%_ _%$%target8544685545%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8541585460%_ _%$%g8541685464%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8541585460%_
                                                       _%$%g8541685464%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8541585460%_
                                               _%$%g8541685464%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8543785513%_ _%$%target8543485507%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8541585460%_ _%$%g8541685464%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8541585460%_
                                                       _%$%g8541685464%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8541585460%_
                                               _%$%g8541685464%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8541585460%_ _%$%g8541685464%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8541585460%_ _%$%g8541685464%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8541585460%_ _%$%g8541685464%_))))))
        (declare (not safe))
        (_%$%g8541485628%_ _%stx85412%_)))))
