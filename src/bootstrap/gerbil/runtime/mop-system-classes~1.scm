(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g203693_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |[:0:]#defpred|
      (lambda (_%stx203204%_)
        (let* ((_%$%g203207203245%_
                (lambda (_%$%g203208203241%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g203208203241%_)))
               (_%$%g203206203412%_
                (lambda (_%$%g203208203249%_)
                  (if (gx#stx-pair? _%$%g203208203249%_)
                      (let ((_%$%e203213203252%_
                             (gx#syntax-e _%$%g203208203249%_)))
                        (let ((_%$%hd203214203256%_
                               (##car _%$%e203213203252%_))
                              (_%$%tl203215203259%_
                               (##cdr _%$%e203213203252%_)))
                          (if (gx#stx-pair? _%$%tl203215203259%_)
                              (let ((_%$%e203216203262%_
                                     (gx#syntax-e _%$%tl203215203259%_)))
                                (let ((_%$%hd203217203266%_
                                       (##car _%$%e203216203262%_))
                                      (_%$%tl203218203269%_
                                       (##cdr _%$%e203216203262%_)))
                                  (if (gx#stx-pair? _%$%hd203217203266%_)
                                      (let ((_%$%e203219203272%_
                                             (gx#syntax-e
                                              _%$%hd203217203266%_)))
                                        (let ((_%$%hd203220203276%_
                                               (##car _%$%e203219203272%_))
                                              (_%$%tl203221203279%_
                                               (##cdr _%$%e203219203272%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl203221203279%_)
                                              (let ((_%$%e203222203282%_
                                                     (gx#syntax-e
                                                      _%$%tl203221203279%_)))
                                                (let ((_%$%hd203223203286%_
                                                       (##car _%$%e203222203282%_))
                                                      (_%$%tl203224203289%_
                                                       (##cdr _%$%e203222203282%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl203224203289%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl203218203269%_)
                                                          (let ((_%$%e203225203292%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl203218203269%_)))
                    (let ((_%$%hd203226203296%_ (##car _%$%e203225203292%_))
                          (_%$%tl203227203299%_ (##cdr _%$%e203225203292%_)))
                      (if (gx#identifier? _%$%hd203226203296%_)
                          (if (gx#free-identifier=?
                               |[1]#_g203693_|
                               _%$%hd203226203296%_)
                              (if (gx#stx-pair? _%$%tl203227203299%_)
                                  (let ((_%$%e203228203302%_
                                         (gx#syntax-e _%$%tl203227203299%_)))
                                    (let ((_%$%hd203229203306%_
                                           (##car _%$%e203228203302%_))
                                          (_%$%tl203230203309%_
                                           (##cdr _%$%e203228203302%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%tl203230203309%_)
                                          (let ((_g203694_
                                                 (gx#syntax-split-splice
                                                  _%$%tl203230203309%_
                                                  '0)))
                                            (begin
                                              (let ((_g203695_
                                                     (if (##values? _g203694_)
                                                         (##values-length
                                                          _g203694_)
                                                         1)))
                                                (if (not (##fx= _g203695_ 2))
                                                    (error "Context expects 2 values"
                                                           _g203695_)))
                                              (let ((_%$%target203231203312%_
                                                     (##values-ref
                                                      _g203694_
                                                      0))
                                                    (_%$%tl203233203315%_
                                                     (##values-ref
                                                      _g203694_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl203233203315%_)
                                                    (letrec ((_%$%loop203234203318%_
                                                              (lambda (_%$%hd203232203322%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body203238203325%_)
                        (if (gx#stx-pair? _%$%hd203232203322%_)
                            (let ((_%$%e203235203327%_
                                   (gx#syntax-e _%$%hd203232203322%_)))
                              (let ((_%$%lp-hd203236203331%_
                                     (##car _%$%e203235203327%_))
                                    (_%$%lp-tl203237203334%_
                                     (##cdr _%$%e203235203327%_)))
                                (let ((__tmp203696
                                       (cons _%$%lp-hd203236203331%_
                                             _%$%body203238203325%_)))
                                  (declare (not safe))
                                  (_%$%loop203234203318%_
                                   _%$%lp-tl203237203334%_
                                   __tmp203696))))
                            (let* ((_%$%body203239203337%_
                                    (reverse _%$%body203238203325%_))
                                   (_%$%g203373203381%_
                                    (lambda (_%$%g203374203377%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g203374203377%_)))
                                   (_%$%g203372203408%_
                                    (lambda (_%$%g203374203385%_)
                                      (cons (gx#datum->syntax '#f 'def)
                                            (cons _%$%hd203220203276%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'begin-annotation)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@predicate)
                                  (cons _%$%g203374203385%_ '()))
                            (cons (cons (gx#datum->syntax '#f 'lambda)
                                        (cons (cons _%$%hd203223203286%_ '())
                                              (let ((__tmp203697
                                                     (lambda (_%$%g203399203402%_
                                                              _%$%g203400203405%_)
                                                       (cons _%$%g203399203402%_
                                                             _%$%g203400203405%_))))
                                                (declare (not safe))
                                                (foldr__0
                                                 __tmp203697
                                                 '()
                                                 _%$%body203239203337%_))))
                                  '())))
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (__tmp203698
                                    (let ()
                                      (declare (not safe))
                                      (|gerbil/core/contract~TypeReference[1]#resolve-type->type-descriptor|
                                       _%stx203204%_
                                       _%$%hd203229203306%_))))
                              (declare (not safe))
                              (_%$%g203372203408%_ __tmp203698))))))
              (let ()
                (declare (not safe))
                (_%$%loop203234203318%_ _%$%target203231203312%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g203207203245%_
                                                       _%$%g203208203249%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g203207203245%_
                                             _%$%g203208203249%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g203207203245%_ _%$%g203208203249%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g203207203245%_ _%$%g203208203249%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g203207203245%_ _%$%g203208203249%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g203207203245%_ _%$%g203208203249%_)))
              (let ()
                (declare (not safe))
                (_%$%g203207203245%_ _%$%g203208203249%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g203207203245%_
                                                 _%$%g203208203249%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g203207203245%_
                                         _%$%g203208203249%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g203207203245%_ _%$%g203208203249%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g203207203245%_ _%$%g203208203249%_))))))
          (declare (not safe))
          (_%$%g203206203412%_ _%stx203204%_))))
    (define |[:0:]#subtype-property-vector|
      (lambda (_%$stx203417%_)
        (let* ((_%$%g203421203441%_
                (lambda (_%$%g203422203437%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g203422203437%_)))
               (_%$%g203420203510%_
                (lambda (_%$%g203422203445%_)
                  (if (gx#stx-pair? _%$%g203422203445%_)
                      (let ((_%$%e203424203448%_
                             (gx#syntax-e _%$%g203422203445%_)))
                        (let ((_%$%hd203425203452%_
                               (##car _%$%e203424203448%_))
                              (_%$%tl203426203455%_
                               (##cdr _%$%e203424203448%_)))
                          (if (gx#stx-pair/null? _%$%tl203426203455%_)
                              (let ((_g203699_
                                     (gx#syntax-split-splice
                                      _%$%tl203426203455%_
                                      '0)))
                                (begin
                                  (let ((_g203700_
                                         (if (##values? _g203699_)
                                             (##values-length _g203699_)
                                             1)))
                                    (if (not (##fx= _g203700_ 2))
                                        (error "Context expects 2 values"
                                               _g203700_)))
                                  (let ((_%$%target203427203458%_
                                         (##values-ref _g203699_ 0))
                                        (_%$%tl203429203461%_
                                         (##values-ref _g203699_ 1)))
                                    (if (gx#stx-null? _%$%tl203429203461%_)
                                        (letrec ((_%$%loop203430203464%_
                                                  (lambda (_%$%hd203428203468%_
                                                           _%$%t203434203471%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd203428203468%_)
                                                        (let ((_%$%e203431203473%_
                                                               (gx#syntax-e
                                                                _%$%hd203428203468%_)))
                                                          (let ((_%$%lp-hd203432203477%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e203431203473%_))
                        (_%$%lp-tl203433203480%_ (##cdr _%$%e203431203473%_)))
                    (let ((__tmp203701
                           (cons _%$%lp-hd203432203477%_ _%$%t203434203471%_)))
                      (declare (not safe))
                      (_%$%loop203430203464%_
                       _%$%lp-tl203433203480%_
                       __tmp203701))))
                (let ((_%$%t203435203483%_ (reverse _%$%t203434203471%_)))
                  (cons (gx#datum->syntax '#f 'let)
                        (cons (cons (gx#datum->syntax '#f 'vec)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-vector)
                                                (cons '32 (cons '#f '())))
                                          '()))
                              (let ((__tmp203703
                                     (lambda (_%$%g203501203504%_
                                              _%$%g203502203507%_)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'vector-set!)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'vec)
                                                         (cons _%$%g203501203504%_
                                                               (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%$%g203502203507%_)))
                                    (__tmp203702
                                     (cons (gx#datum->syntax '#f 'vec) '())))
                                (declare (not safe))
                                (foldr__0
                                 __tmp203703
                                 __tmp203702
                                 _%$%t203435203483%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop203430203464%_
                                             _%$%target203427203458%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g203421203441%_
                                           _%$%g203422203445%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g203421203441%_ _%$%g203422203445%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g203421203441%_ _%$%g203422203445%_))))))
          (declare (not safe))
          (_%$%g203420203510%_ _%$stx203417%_))))))
