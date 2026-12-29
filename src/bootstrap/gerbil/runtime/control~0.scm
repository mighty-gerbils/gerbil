(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __make-promise
    (lambda (_%thunk190015%_)
      (let ((_%thunk190025%_ _%thunk190015%_))
        (##make-delay-promise _%thunk190025%_))))
  (define make-promise
    (lambda (_%thunk189989%_)
      (if (procedure? _%thunk189989%_)
          (let ((_%thunk190000%_ _%thunk189989%_))
            (declare (not safe))
            (__make-promise _%thunk190000%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/control.ss\"@11.25-11.30"
               'procedure?
               _%thunk189989%_))
            '#!void))))
  (define __make-atomic-promise
    (lambda (_%thunk189933%_)
      (let ((_%thunk189943%_ _%thunk189933%_))
        (let ((_%mx189967%_ (make-mutex 'promise))
              (_%inner189968%_
               (let ((_%thunk189961%_ _%thunk189943%_))
                 (declare (not safe))
                 (__make-promise _%thunk189961%_))))
          (let ((_%thunk189981%_
                 (lambda ()
                   (let ((_%once189975%_ (vector '0)))
                     (##dynamic-wind
                      (lambda ()
                        (declare (not interrupts-enabled))
                        (begin
                          (if (##fx= (##vector-cas! _%once189975%_ '0 '1 '0)
                                     '0)
                              '#!void
                              (error '"Cannot reenter atomic block"))
                          (mutex-lock! _%mx189967%_)))
                      (lambda () (##force-out-of-line _%inner189968%_))
                      (lambda () (mutex-unlock! _%mx189967%_)))))))
            (declare (not safe))
            (__make-promise _%thunk189981%_))))))
  (define make-atomic-promise
    (lambda (_%thunk189907%_)
      (if (procedure? _%thunk189907%_)
          (let ((_%thunk189918%_ _%thunk189907%_))
            (declare (not safe))
            (__make-atomic-promise _%thunk189918%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/control.ss\"@15.32-15.37"
               'procedure?
               _%thunk189907%_))
            '#!void))))
  (define __call-with-parameters__case0
    (lambda (_%thunk189882%_)
      (let ((_%thunk189892%_ _%thunk189882%_))
        (declare (not safe))
        (_%thunk189892%_))))
  (define call-with-parameters__case0
    (lambda (_%thunk189856%_)
      (if (procedure? _%thunk189856%_)
          (let ((_%thunk189867%_ _%thunk189856%_))
            (declare (not safe))
            (__call-with-parameters__case0 _%thunk189867%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/control.ss\"@32.6-32.11"
               'procedure?
               _%thunk189856%_))
            '#!void))))
  (define __call-with-parameters__case1
    (lambda (_%thunk189829%_ _%param189830%_ _%val189831%_)
      (let ((_%thunk189841%_ _%thunk189829%_))
        (##parameterize1 _%param189830%_ _%val189831%_ _%thunk189841%_))))
  (define call-with-parameters__case1
    (lambda (_%thunk189801%_ _%param189802%_ _%val189803%_)
      (if (procedure? _%thunk189801%_)
          (let ((_%thunk189814%_ _%thunk189801%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk189814%_
             _%param189802%_
             _%val189803%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/control.ss\"@35.6-35.11"
               'procedure?
               _%thunk189801%_))
            '#!void))))
  (define call-with-parameters__0
    (lambda (_%$%arg189096189723%_)
      (let ((_%thunk189730%_ _%$%arg189096189723%_))
        (if (procedure? _%thunk189730%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case0 _%thunk189730%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/control
                 'procedure?
                 _%thunk189730%_))
              '#!void)))))
  (define call-with-parameters__1
    (lambda (_%$%arg189097189736%_ _%$%arg189098189737%_ _%$%arg189099189738%_)
      (let* ((_%thunk189744%_ _%$%arg189097189736%_)
             (_%param189747%_ _%$%arg189098189737%_)
             (_%val189750%_ _%$%arg189099189738%_))
        (if (procedure? _%thunk189744%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case1
               _%thunk189744%_
               _%param189747%_
               _%val189750%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/control
                 'procedure?
                 _%thunk189744%_))
              '#!void)))))
  (define call-with-parameters__2
    (lambda (_%thunk189756%_ _%param189757%_ _%val189758%_ . _%rest189759%_)
      (if (procedure? _%thunk189756%_)
          (let* ((_%thunk189769%_ _%thunk189756%_)
                 (_%thunk189787%_
                  (lambda ()
                    (##apply call-with-parameters
                             _%thunk189769%_
                             _%rest189759%_)))
                 (_%param189790%_ _%param189757%_)
                 (_%val189793%_ _%val189758%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk189787%_
             _%param189790%_
             _%val189793%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/control.ss\"@38.6-38.11"
               'procedure?
               _%thunk189756%_))
            '#!void))))
  (define call-with-parameters
    (lambda _g190160_
      (let ((_g190161_ (##length _g190160_)))
        (cond ((##fx= _g190161_ 1) (apply call-with-parameters__0 _g190160_))
              ((##fx= _g190161_ 3) (apply call-with-parameters__1 _g190160_))
              ((##fx>= _g190161_ 3)
               (apply (lambda (_%thunk189756%_
                               _%param189757%_
                               _%val189758%_
                               .
                               _%rest189759%_)
                        (##apply call-with-parameters__2
                                 _%thunk189756%_
                                 _%param189757%_
                                 _%val189758%_
                                 _%rest189759%_))
                      _g190160_))
              (else
               (##raise-wrong-number-of-arguments-exception
                call-with-parameters
                _g190160_))))))
  (define __with-unwind-protect
    (lambda (_%K189690%_ _%fini189691%_)
      (let* ((_%K189701%_ _%K189690%_)
             (_%fini189706%_ _%fini189691%_)
             (_%once189717%_ (vector '0)))
        (##dynamic-wind
         (lambda ()
           (declare (not interrupts-enabled))
           (if (##fx= (##vector-cas! _%once189717%_ '0 '1 '0) '0)
               '#!void
               (error '"Cannot re-enter unwind protected block")))
         _%K189701%_
         _%fini189706%_))))
  (define with-unwind-protect
    (lambda (_%K189658%_ _%fini189659%_)
      (if (procedure? _%K189658%_)
          (let ((_%K189670%_ _%K189658%_))
            (if (procedure? _%fini189659%_)
                (let ((_%fini189677%_ _%fini189659%_))
                  (declare (not safe))
                  (__with-unwind-protect _%K189670%_ _%fini189677%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/control.ss\"@45.32-45.36"
                     'procedure?
                     _%fini189659%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/control.ss\"@44.32-44.33"
               'procedure?
               _%K189658%_))
            '#!void))))
  (define __with-unwind-protect!
    (lambda (_%K189613%_ _%fini189614%_)
      (let* ((_%K189624%_ _%K189613%_)
             (_%fini189629%_ _%fini189614%_)
             (_%unwinding189640%_ '#f)
             (_%E189645%_ (current-exception-handler)))
        (with-exception-handler
         (lambda (_%e189647%_)
           (##with-exception-handler
            _%E189645%_
            (lambda ()
              (if _%unwinding189640%_
                  '#!void
                  (begin
                    (set! _%unwinding189640%_ '#t)
                    (let () (declare (not safe)) (_%fini189629%_))))
              (let () (declare (not safe)) (_%E189645%_ _%e189647%_)))))
         (lambda ()
           (let ((_%result189651%_
                  (let () (declare (not safe)) (_%K189624%_))))
             (if _%unwinding189640%_
                 '#!void
                 (begin
                   (set! _%unwinding189640%_ '#t)
                   (let () (declare (not safe)) (_%fini189629%_))))
             _%result189651%_))))))
  (define with-unwind-protect!
    (lambda (_%K189581%_ _%fini189582%_)
      (if (procedure? _%K189581%_)
          (let ((_%K189593%_ _%K189581%_))
            (if (procedure? _%fini189582%_)
                (let ((_%fini189600%_ _%fini189582%_))
                  (declare (not safe))
                  (__with-unwind-protect! _%K189593%_ _%fini189600%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/control.ss\"@60.33-60.37"
                     'procedure?
                     _%fini189582%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/control.ss\"@59.33-59.34"
               'procedure?
               _%K189581%_))
            '#!void))))
  (define keyword-dispatch
    (lambda (_%kwt189460%_ _%K189461%_ . _%all-args189462%_)
      (letrec* ((_%table189464%_
                 (let ((_%val189576%_
                        (let ((_%$e189573%_ _%kwt189460%_))
                          (if _%$e189573%_ _%$e189573%_ '#()))))
                   (if (vector? _%val189576%_)
                       _%val189576%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (__raise-contract-violation
                            '"\"gerbil/runtime/control.ss\"@84.14-84.27"
                            '(vector? val)
                            _%val189576%_))
                         '#!void)))))
        (if (procedure? _%K189461%_)
            '#!void
            (error '"keyword-dispatch: expected procedure" _%K189461%_))
        (let ((_%keys189468%_
               (let () (##fast-call make-symbolic-table__% '#f '0))))
          (let _%lp189470%_ ((_%rest189472%_ _%all-args189462%_)
                             (_%args189473%_ '#f)
                             (_%tail189474%_ '#f))
            (let* ((_%$%rest189475189483%_ _%rest189472%_)
                   (_%$%else189477189491%_
                    (lambda ()
                      (if _%args189473%_
                          (begin
                            (##set-cdr! _%tail189474%_ '())
                            (##apply _%K189461%_
                                     (cons _%keys189468%_ _%args189473%_)))
                          (_%K189461%_ _%keys189468%_))))
                   (_%$%K189479189561%_
                    (lambda (_%hd-rest189494%_ _%hd189495%_)
                      (if (keyword? _%hd189495%_)
                          (let* ((_%$%hd-rest189497189504%_ _%hd-rest189494%_)
                                 (_%$%E189499189508%_
                                  (lambda ()
                                    (error '"No clause matching"
                                           _%$%hd-rest189497189504%_
                                           '([val . rest]))
                                    '#!void))
                                 (_%$%K189500189518%_
                                  (lambda (_%rest189511%_ _%val189512%_)
                                    (if _%kwt189460%_
                                        (let ((_%n189514%_
                                               (##vector-length
                                                _%table189464%_)))
                                          (if (and (##fxpositive? _%n189514%_)
                                                   (let ((_%pos189516%_
                                                          (##fxmodulo
                                                           (##keyword-hash
                                                            _%hd189495%_)
                                                           _%n189514%_)))
                                                     (eq? _%hd189495%_
                                                          (##vector-ref
                                                           _%table189464%_
                                                           _%pos189516%_))))
                                              '#!void
                                              (error '"Unexpected keyword argument"
                                                     _%K189461%_
                                                     _%hd189495%_)))
                                        '#!void)
                                    (if (eq? (let ()
                                               (##fast-call
                                                symbolic-table-ref
                                                _%keys189468%_
                                                _%hd189495%_
                                                absent-value))
                                             absent-value)
                                        '#!void
                                        (error '"Duplicate keyword argument"
                                               _%K189461%_
                                               _%hd189495%_))
                                    (let ()
                                      (##fast-call
                                       symbolic-table-set!
                                       _%keys189468%_
                                       _%hd189495%_
                                       _%val189512%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp189470%_
                                       _%rest189511%_
                                       _%args189473%_
                                       _%tail189474%_)))))
                            (if (pair? _%$%hd-rest189497189504%_)
                                (let ((_%$%hd189501189521%_
                                       (##car _%$%hd-rest189497189504%_))
                                      (_%$%tl189502189523%_
                                       (##cdr _%$%hd-rest189497189504%_)))
                                  (let* ((_%val189526%_ _%$%hd189501189521%_)
                                         (_%rest189528%_ _%$%tl189502189523%_))
                                    (declare (not safe))
                                    (_%$%K189500189518%_
                                     _%rest189528%_
                                     _%val189526%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E189499189508%_))))
                          (if (eq? _%hd189495%_ '#!key)
                              (let* ((_%$%hd-rest189530189537%_
                                      _%hd-rest189494%_)
                                     (_%$%E189532189541%_
                                      (lambda ()
                                        (error '"No clause matching"
                                               _%$%hd-rest189530189537%_
                                               '([val . rest]))
                                        '#!void))
                                     (_%$%K189533189547%_
                                      (lambda (_%rest189544%_ _%val189545%_)
                                        (if _%args189473%_
                                            (begin
                                              (##set-cdr!
                                               _%tail189474%_
                                               _%hd-rest189494%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%lp189470%_
                                                 _%rest189544%_
                                                 _%args189473%_
                                                 _%hd-rest189494%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%lp189470%_
                                               _%rest189544%_
                                               _%hd-rest189494%_
                                               _%hd-rest189494%_))))))
                                (if (pair? _%$%hd-rest189530189537%_)
                                    (let ((_%$%hd189534189550%_
                                           (##car _%$%hd-rest189530189537%_))
                                          (_%$%tl189535189552%_
                                           (##cdr _%$%hd-rest189530189537%_)))
                                      (let* ((_%val189555%_
                                              _%$%hd189534189550%_)
                                             (_%rest189557%_
                                              _%$%tl189535189552%_))
                                        (declare (not safe))
                                        (_%$%K189533189547%_
                                         _%rest189557%_
                                         _%val189555%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E189532189541%_))))
                              (if (eq? _%hd189495%_ '#!rest)
                                  (if _%args189473%_
                                      (begin
                                        (##set-cdr!
                                         _%tail189474%_
                                         _%hd-rest189494%_)
                                        (##apply _%K189461%_
                                                 (cons _%keys189468%_
                                                       _%args189473%_)))
                                      (##apply _%K189461%_
                                               (cons _%keys189468%_
                                                     _%hd-rest189494%_)))
                                  (if _%args189473%_
                                      (begin
                                        (##set-cdr!
                                         _%tail189474%_
                                         _%rest189472%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%lp189470%_
                                           _%hd-rest189494%_
                                           _%args189473%_
                                           _%rest189472%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%lp189470%_
                                         _%hd-rest189494%_
                                         _%rest189472%_
                                         _%rest189472%_)))))))))
              (if (pair? _%$%rest189475189483%_)
                  (let ((_%$%hd189480189564%_ (##car _%$%rest189475189483%_))
                        (_%$%tl189481189566%_ (##cdr _%$%rest189475189483%_)))
                    (let* ((_%hd189569%_ _%$%hd189480189564%_)
                           (_%hd-rest189571%_ _%$%tl189481189566%_))
                      (declare (not safe))
                      (_%$%K189479189561%_ _%hd-rest189571%_ _%hd189569%_)))
                  (let () (declare (not safe)) (_%$%else189477189491%_)))))))))
  (define keyword-rest
    (lambda (_%kwt189452%_ . _%drop189453%_)
      (let ((_%rest189455%_ '()))
        (let ((__tmp190162
               (lambda (_%k189457%_ _%v189458%_)
                 (if (memq _%k189457%_ _%drop189453%_)
                     '#!void
                     (set! _%rest189455%_
                           (cons _%k189457%_
                                 (cons _%v189458%_ _%rest189455%_)))))))
          (##fast-call raw-table-for-each _%kwt189452%_ __tmp190162))
        _%rest189455%_))))
