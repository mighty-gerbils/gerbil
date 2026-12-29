(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (inlining-limit 200))
  (define gxc#::optimize-annotated::t
    (let ((__tmp439831 (list gxc#::basic-xform::t))
          (__tmp439830 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::optimize-annotated::t
       '::optimize-annotated
       __tmp439831
       '()
       __tmp439830
       '#f)))
  (define gxc#::optimize-annotated?
    (let () (##fast-call __make-class-predicate gxc#::optimize-annotated::t)))
  (define gxc#make-::optimize-annotated
    (lambda _%$args436709%_
      (##apply make-instance gxc#::optimize-annotated::t _%$args436709%_)))
  (define gxc#::optimize-annotated-bind-methods!
    (let ((__tmp439832
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::optimize-annotated::t
                '%#begin-annotation
                gxc#optimize-annotation%))
             (let ()
               (##fast-call __seal-class! gxc#::optimize-annotated::t)))))
      (##fast-call make-atomic-promise __tmp439832)))
  (define gxc#apply-optimize-annotated
    (lambda (_%stx436699%_)
      (force gxc#::optimize-annotated-bind-methods!)
      (let* ((_%self436702%_
              (let ((__obj439822 (##structure gxc#::optimize-annotated::t)))
                __obj439822))
             (__tmp439833
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self436702%_
                   _%stx436699%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp439833
         gxc#current-compile-method
         _%self436702%_))))
  (define gxc#::generate-runtime-repr::t
    (let ((__tmp439835 (list gxc#::generate-runtime::t))
          (__tmp439834 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-runtime-repr::t
       '::generate-runtime-repr
       __tmp439835
       '()
       __tmp439834
       '#f)))
  (define gxc#::generate-runtime-repr?
    (let ()
      (##fast-call __make-class-predicate gxc#::generate-runtime-repr::t)))
  (define gxc#make-::generate-runtime-repr
    (lambda _%$args436696%_
      (##apply make-instance gxc#::generate-runtime-repr::t _%$args436696%_)))
  (define gxc#::generate-runtime-repr-bind-methods!
    (let ((__tmp439836
           (lambda ()
             (force gxc#::generate-runtime-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-runtime-repr::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::generate-runtime-repr::t)))))
      (##fast-call make-atomic-promise __tmp439836)))
  (define gxc#apply-generate-runtime-repr
    (lambda (_%stx436686%_)
      (force gxc#::generate-runtime-repr-bind-methods!)
      (let* ((_%self436689%_
              (let ((__obj439824 (##structure gxc#::generate-runtime-repr::t)))
                __obj439824))
             (__tmp439837
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self436689%_
                   _%stx436686%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp439837
         gxc#current-compile-method
         _%self436689%_))))
  (define gxc#::push-match-vars::t
    (let ((__tmp439839 (list)) (__tmp439838 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::push-match-vars::t
       '::push-match-vars
       __tmp439839
       '(vars K)
       __tmp439838
       '#f)))
  (define gxc#::push-match-vars?
    (let () (##fast-call __make-class-predicate gxc#::push-match-vars::t)))
  (define gxc#make-::push-match-vars
    (lambda _%$args436683%_
      (##apply make-instance gxc#::push-match-vars::t _%$args436683%_)))
  (define gxc#::push-match-vars-vars
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::push-match-vars::t 'vars)))
  (define gxc#::push-match-vars-K
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::push-match-vars::t 'K)))
  (define gxc#::push-match-vars-vars-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::push-match-vars::t 'vars)))
  (define gxc#::push-match-vars-K-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::push-match-vars::t 'K)))
  (define gxc#&::push-match-vars-vars
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::push-match-vars::t
       'vars)))
  (define gxc#&::push-match-vars-K
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::push-match-vars::t
       'K)))
  (define gxc#&::push-match-vars-vars-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::push-match-vars::t
       'vars)))
  (define gxc#&::push-match-vars-K-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::push-match-vars::t
       'K)))
  (define gxc#::push-match-vars-bind-methods!
    (let ((__tmp439840
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#lambda
                gxc#xform-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#let-values
                gxc#push-match-vars-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#letrec-values
                gxc#push-match-vars-stop))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#if
                gxc#push-match-vars-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#call
                gxc#push-match-vars-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#begin-annotation
                gxc#push-match-vars-stop))
             (let () (##fast-call __seal-class! gxc#::push-match-vars::t)))))
      (##fast-call make-atomic-promise __tmp439840)))
  (define gxc#apply-push-match-vars__%
    (lambda (_%@@keywords436651%_
             _%$%vars436647436652%_
             _%$%K436648436653%_
             _%stx436654%_)
      (let* ((_%vars436657%_
              (if (eq? _%$%vars436647436652%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'vars:))
                  _%$%vars436647436652%_))
             (_%K436659%_
              (if (eq? _%$%K436648436653%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'K:))
                  _%$%K436648436653%_)))
        (force gxc#::push-match-vars-bind-methods!)
        (let* ((_%self436661%_
                (let ((__obj439826
                       (##structure gxc#::push-match-vars::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj439826
                   _%vars436657%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj439826
                   _%K436659%_
                   '2
                   '#f
                   '#f)
                  __obj439826))
               (__tmp439841
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self436661%_
                     _%stx436654%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp439841
           gxc#current-compile-method
           _%self436661%_)))))
  (define gxc#apply-push-match-vars__@
    (letrec ((_g439844_
              (lambda (_g439845_
                       #!optional
                       (_g439847_ '#!missing-argument)
                       #!rest
                       _g439846_)
                (if (##vector? _g439845_)
                    (let _g439848_ ((_g439850_ _g439847_) (_g439851_ #f))
                      (cond ((##not (##pair? _g439850_))
                             (##apply gxc#apply-push-match-vars__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g439847_))
                            ((##keyword? (##car _g439850_))
                             (let _g439849_ ((_g439850_ _g439850_)
                                             (_g439842_ absent-value)
                                             (_g439843_ absent-value))
                               (if (##pair? _g439850_)
                                   (let ((_g439852_ (##car _g439850_))
                                         (_g439853_ (##cdr _g439850_)))
                                     (cond ((##not (##pair? _g439853_))
                                            (##apply keyword-dispatch
                                                     _g439845_
                                                     _g439844_
                                                     _g439847_))
                                           ((and (##eq? _g439852_ 'vars:)
                                                 (##eq? _g439842_
                                                        absent-value))
                                            (_g439849_
                                             (##cdr _g439853_)
                                             (##car _g439853_)
                                             _g439843_))
                                           ((and (##eq? _g439852_ 'K:)
                                                 (##eq? _g439843_
                                                        absent-value))
                                            (_g439849_
                                             (##cdr _g439853_)
                                             _g439842_
                                             (##car _g439853_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g439845_
                                                     _g439844_
                                                     _g439847_))))
                                   (if _g439851_
                                       (begin
                                         (##set-cdr! _g439851_ '())
                                         (##apply gxc#apply-push-match-vars__%
                                                  #f
                                                  _g439842_
                                                  _g439843_
                                                  _g439847_))
                                       (gxc#apply-push-match-vars__%
                                        #f
                                        _g439842_
                                        _g439843_)))))
                            ((or (##eq? (##car _g439850_) '#!key)
                                 (##eq? (##car _g439850_) '#!rest))
                             (##apply keyword-dispatch
                                      _g439845_
                                      _g439844_
                                      _g439847_))
                            (else (_g439848_ (##cdr _g439850_) _g439850_))))
                    (##apply gxc#apply-push-match-vars__%
                             _g439845_
                             (symbolic-table-ref _g439845_ 'vars: absent-value)
                             (symbolic-table-ref _g439845_ 'K: absent-value)
                             (if (##eq? _g439847_ '#!missing-argument)
                                 _g439846_
                                 (##cons _g439847_ _g439846_)))))))
      _g439844_))
  (define gxc#apply-push-match-vars
    (lambda _%$%args436649436679%_
      (gxc#apply-push-match-vars__@ '#(K: vars:) _%$%args436649436679%_)))
  (define gxc#current-annotation-optimizer (make-parameter '()))
  (define gxc#optimize-annotation%
    (lambda (_%self436559%_ _%stx436560%_)
      (let* ((_%__stx436732436733%_ _%stx436560%_)
             (_%$%g436563436580%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx436732436733%_)))))
        (let ((_%__kont436734436735%_
               (lambda (_%$%g436565436616%_ _%$%g436566436617%_)
                 (let ((_%ann436633%_
                        (let () (##fast-call gx#stx-e _%$%g436566436617%_))))
                   (let ((__tmp439855
                          (lambda ()
                            (let ((_%$e436636%_ _%ann436633%_))
                              (if (eq? '@match _%$e436636%_)
                                  (if (memq '@no-optimize-match
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-annotation-optimizer)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g436565436616%_))
                                      (let ()
                                        (let ()
                                          (declare (not safe))
                                          (gxc#verbose
                                           '"Optimizing match expansion"))
                                        (gxc#optimize-match
                                         _%$%g436565436616%_)))
                                  (if (eq? '@syntax-case _%$e436636%_)
                                      (if (memq '@no-optimize-syntax-case
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#current-annotation-optimizer)))
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__0
                                             _%$%g436565436616%_))
                                          (let ()
                                            (let ()
                                              (declare (not safe))
                                              (gxc#verbose
                                               '"Optimizing syntax-case expansion"))
                                            (gxc#optimize-syntax-case
                                             _%$%g436565436616%_)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g436565436616%_)))))))
                         (__tmp439854
                          (cons _%ann436633%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-annotation-optimizer)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp439855
                      gxc#current-annotation-optimizer
                      __tmp439854)))))
              (_%__kont436736436737%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self436559%_
                    _%stx436560%_)))))
          (let ((_%__match436757436758%_
                 (lambda (_%$%e436567436592%_
                          _%$%hd436568436595%_
                          _%$%tl436569436597%_
                          _%$%e436570436600%_
                          _%$%hd436571436603%_
                          _%$%tl436572436605%_
                          _%$%e436573436608%_
                          _%$%hd436574436611%_
                          _%$%tl436575436613%_)
                   (let ((_%$%g436565436616%_ _%$%hd436574436611%_)
                         (_%$%g436566436617%_ _%$%hd436571436603%_))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%g436566436617%_))
                         (_%__kont436734436735%_
                          _%$%g436565436616%_
                          _%$%g436566436617%_)
                         (_%__kont436736436737%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx436732436733%_))
                (let ((_%$%e436567436592%_
                       (let () (##fast-call gx#stx-e _%__stx436732436733%_))))
                  (let ((_%$%tl436569436597%_ (##cdr _%$%e436567436592%_))
                        (_%$%hd436568436595%_ (##car _%$%e436567436592%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl436569436597%_))
                        (let ((_%$%e436570436600%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl436569436597%_))))
                          (let ((_%$%tl436572436605%_
                                 (##cdr _%$%e436570436600%_))
                                (_%$%hd436571436603%_
                                 (##car _%$%e436570436600%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl436572436605%_))
                                (let ((_%$%e436573436608%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl436572436605%_))))
                                  (let ((_%$%tl436575436613%_
                                         (##cdr _%$%e436573436608%_))
                                        (_%$%hd436574436611%_
                                         (##car _%$%e436573436608%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl436575436613%_))
                                        (_%__match436757436758%_
                                         _%$%e436567436592%_
                                         _%$%hd436568436595%_
                                         _%$%tl436569436597%_
                                         _%$%e436570436600%_
                                         _%$%hd436571436603%_
                                         _%$%tl436572436605%_
                                         _%$%e436573436608%_
                                         _%$%hd436574436611%_
                                         _%$%tl436575436613%_)
                                        (_%__kont436736436737%_))))
                                (_%__kont436736436737%_))))
                        (_%__kont436736436737%_))))
                (_%__kont436736436737%_)))))))
  (define gxc#optimize-match
    (lambda (_%stx435860%_)
      (let* ((_%$%g435862435892%_
              (lambda (_%$%g435863435889%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g435863435889%_))))
             (_%$%g435861436556%_
              (lambda (_%$%g435863435895%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g435863435895%_))
                    (let ((_%$%e435867435897%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g435863435895%_))))
                      (let ((_%$%hd435868435900%_ (##car _%$%e435867435897%_))
                            (_%$%tl435869435902%_ (##cdr _%$%e435867435897%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd435868435900%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd435868435900%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl435869435902%_))
                                    (let ((_%$%e435870435905%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl435869435902%_))))
                                      (let ((_%$%hd435871435908%_
                                             (##car _%$%e435870435905%_))
                                            (_%$%tl435872435910%_
                                             (##cdr _%$%e435870435905%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd435871435908%_))
                                            (let ((_%$%e435873435913%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd435871435908%_))))
                                              (let ((_%$%hd435874435916%_
                                                     (##car _%$%e435873435913%_))
                                                    (_%$%tl435875435918%_
                                                     (##cdr _%$%e435873435913%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd435874435916%_))
                                                    (let ((_%$%e435876435921%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd435874435916%_))))
                                                      (let ((_%$%hd435877435924%_
                                                             (##car _%$%e435876435921%_))
                                                            (_%$%tl435878435926%_
                                                             (##cdr _%$%e435876435921%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd435877435924%_))
                                                            (let ((_%$%e435879435929%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd435877435924%_))))
                      (let ((_%$%hd435880435932%_ (##car _%$%e435879435929%_))
                            (_%$%tl435881435934%_ (##cdr _%$%e435879435929%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl435881435934%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl435878435926%_))
                                (let ((_%$%e435882435937%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl435878435926%_))))
                                  (let ((_%$%hd435883435940%_
                                         (##car _%$%e435882435937%_))
                                        (_%$%tl435884435942%_
                                         (##cdr _%$%e435882435937%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl435884435942%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl435875435918%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl435872435910%_))
                                                (let ((_%$%e435885435945%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl435872435910%_))))
                                                  (let ((_%$%hd435886435948%_
                                                         (##car _%$%e435885435945%_))
                                                        (_%$%tl435887435950%_
                                                         (##cdr _%$%e435885435945%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl435887435950%_))
                                                        (let _%lp435979%_ ((_%body435981%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd435886435948%_)
                                   (_%negation435982%_
                                    (cons _%$%hd435880435932%_
                                          _%$%hd435883435940%_))
                                   (_%clauses435983%_ '())
                                   (_%konts435984%_ '()))
                  (let* ((_%__stx436940436941%_ _%body435981%_)
                         (_%$%g435987436027%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx436940436941%_)))))
                    (let ((_%__kont436942436943%_
                           (lambda (_%$%g435989436357%_)
                             (let* ((_%__stx436876436877%_ _%$%g435989436357%_)
                                    (_%$%g436371436401%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx436876436877%_)))))
                               (let ((_%__kont436878436879%_
                                      (lambda (_%$%g436373436496%_
                                               _%$%g436374436497%_
                                               _%$%g436375436498%_)
                                        (if (null? _%clauses435983%_)
                                            (let* ((_%$%negation436522436529%_
                                                    _%negation435982%_)
                                                   (_%$%E436524436532%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%negation436522436529%_
                                                               '([E
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          .
                          negate])))
              '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%K436525436538%_
                                                    (lambda (_%negate436535%_
                                                             _%E436536%_)
                                                      (let ((__tmp439856
                                                             (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (cons (cons _%E436536%_ '())
                                             (cons _%negate436535%_ '()))
                                       '())
                                 (cons (cons '%#let-values
                                             (cons (cons (cons (cons _%$%g436375436498%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (let ()
                               (##fast-call
                                gxc#compile-e__0
                                _%$%g436374436497%_))
                             '()))
                 '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons _%$%g436373436496%_
                                                         '())))
                                       '())))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp439856
                 _%stx435860%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%negation436522436529%_)
                                                  (let ((_%$%hd436526436541%_
                                                         (##car _%$%negation436522436529%_))
                                                        (_%$%tl436527436543%_
                                                         (##cdr _%$%negation436522436529%_)))
                                                    (let* ((_%E436546%_
                                                            _%$%hd436526436541%_)
                                                           (_%negate436548%_
                                                            _%$%tl436527436543%_))
                                                      (declare (not safe))
                                                      (_%$%K436525436538%_
                                                       _%negate436548%_
                                                       _%E436546%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E436524436532%_))))
                                            (gxc#optimize-match-body
                                             _%stx435860%_
                                             _%negation435982%_
                                             (cons (cons '#f
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                       (cons '() (cons _%$%g436373436496%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%clauses435983%_)
                                             (cons (cons _%$%g436375436498%_
                                                         (let ()
                                                           (##fast-call
                                                            gxc#compile-e__0
                                                            _%$%g436374436497%_)))
                                                   _%konts435984%_)))))
                                     (_%__kont436880436881%_
                                      (lambda ()
                                        (let* ((_%$%negation436407436414%_
                                                _%negation435982%_)
                                               (_%$%E436409436417%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%negation436407436414%_
                                                           '([E . negate])))
                                                  '#!void))
                                               (_%$%K436410436423%_
                                                (lambda (_%negate436420%_
                                                         _%E436421%_)
                                                  (let ((__tmp439857
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%E436421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%negate436420%_ '()))
                                   '())
                             (cons _%$%g435989436357%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#xform-wrap-source
                                                     __tmp439857
                                                     _%stx435860%_)))))
                                          (if (pair? _%$%negation436407436414%_)
                                              (let ((_%$%hd436411436426%_
                                                     (##car _%$%negation436407436414%_))
                                                    (_%$%tl436412436428%_
                                                     (##cdr _%$%negation436407436414%_)))
                                                (let* ((_%E436431%_
                                                        _%$%hd436411436426%_)
                                                       (_%negate436433%_
                                                        _%$%tl436412436428%_))
                                                  (declare (not safe))
                                                  (_%$%K436410436423%_
                                                   _%negate436433%_
                                                   _%E436431%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E436409436417%_)))))))
                                 (let ((_%$%g436370436435%_
                                        (lambda ()
                                          (if (null? _%clauses435983%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont436880436881%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g436371436401%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx436876436877%_))
                                       (let ((_%$%e436376436440%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx436876436877%_))))
                                         (let ((_%$%tl436378436445%_
                                                (##cdr _%$%e436376436440%_))
                                               (_%$%hd436377436443%_
                                                (##car _%$%e436376436440%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd436377436443%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#let-values
                                                      _%$%hd436377436443%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl436378436445%_))
                                                       (let ((_%$%e436379436448%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl436378436445%_))))
                 (let ((_%$%tl436381436453%_ (##cdr _%$%e436379436448%_))
                       (_%$%hd436380436451%_ (##car _%$%e436379436448%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd436380436451%_))
                       (let ((_%$%e436382436456%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd436380436451%_))))
                         (let ((_%$%tl436384436461%_
                                (##cdr _%$%e436382436456%_))
                               (_%$%hd436383436459%_
                                (##car _%$%e436382436456%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd436383436459%_))
                               (let ((_%$%e436385436464%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd436383436459%_))))
                                 (let ((_%$%tl436387436469%_
                                        (##cdr _%$%e436385436464%_))
                                       (_%$%hd436386436467%_
                                        (##car _%$%e436385436464%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd436386436467%_))
                                       (let ((_%$%e436388436472%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd436386436467%_))))
                                         (let ((_%$%tl436390436477%_
                                                (##cdr _%$%e436388436472%_))
                                               (_%$%hd436389436475%_
                                                (##car _%$%e436388436472%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl436390436477%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl436387436469%_))
                                                   (let ((_%$%e436391436480%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl436387436469%_))))
                                                     (let ((_%$%tl436393436485%_
                                                            (##cdr _%$%e436391436480%_))
                                                           (_%$%hd436392436483%_
                                                            (##car _%$%e436391436480%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl436393436485%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl436384436461%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl436381436453%_))
                           (let ((_%$%e436394436488%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl436381436453%_))))
                             (let ((_%$%tl436396436493%_
                                    (##cdr _%$%e436394436488%_))
                                   (_%$%hd436395436491%_
                                    (##car _%$%e436394436488%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl436396436493%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont436878436879%_
                                      _%$%hd436395436491%_
                                      _%$%hd436392436483%_
                                      _%$%hd436389436475%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g436370436435%_)))))
                           (let () (declare (not safe)) (_%$%g436370436435%_)))
                       (let () (declare (not safe)) (_%$%g436370436435%_)))
                   (let () (declare (not safe)) (_%$%g436370436435%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g436370436435%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g436370436435%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g436370436435%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g436370436435%_)))))
                       (let () (declare (not safe)) (_%$%g436370436435%_)))))
               (let () (declare (not safe)) (_%$%g436370436435%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g436370436435%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g436370436435%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g436370436435%_))))))))
                          (_%__kont436944436945%_
                           (lambda (_%$%g435999436088%_
                                    _%$%g436000436089%_
                                    _%$%g436001436090%_)
                             (let* ((_%__stx436760436761%_ _%$%g436000436089%_)
                                    (_%$%g436117436166%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx436760436761%_)))))
                               (let ((_%__kont436762436763%_
                                      (lambda (_%$%g436119436294%_
                                               _%$%g436120436295%_
                                               _%$%g436121436296%_)
                                        (let ((__tmp439859
                                               (cons (cons _%$%g436001436090%_
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                         (cons '() (cons _%$%g436119436294%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%clauses435983%_))
                                              (__tmp439858
                                               (cons (cons _%$%g436121436296%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__0
                                                              _%$%g436120436295%_)))
                                                     _%konts435984%_)))
                                          (declare (not safe))
                                          (_%lp435979%_
                                           _%$%g435999436088%_
                                           _%negation435982%_
                                           __tmp439859
                                           __tmp439858))))
                                     (_%__kont436764436765%_
                                      (lambda (_%$%g436152436195%_)
                                        (let ((__tmp439860
                                               (cons _%$%g436001436090%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-e__0
                                                        _%$%g436152436195%_)))))
                                          (declare (not safe))
                                          (_%lp435979%_
                                           _%$%g435999436088%_
                                           __tmp439860
                                           _%clauses435983%_
                                           _%konts435984%_)))))
                                 (let ((_%__match436853436854%_
                                        (lambda (_%$%e436153436171%_
                                                 _%$%hd436154436174%_
                                                 _%$%tl436155436176%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd436154436174%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl436155436176%_))
                                                  (let ((_%$%e436156436179%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl436155436176%_))))
                                                    (let ((_%$%tl436158436184%_
                                                           (##cdr _%$%e436156436179%_))
                                                          (_%$%hd436157436182%_
                                                           (##car _%$%e436156436179%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd436157436182%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '@match-else
                         _%$%hd436157436182%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl436158436184%_))
                          (let ((_%$%e436159436187%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl436158436184%_))))
                            (let ((_%$%tl436161436192%_
                                   (##cdr _%$%e436159436187%_))
                                  (_%$%hd436160436190%_
                                   (##car _%$%e436159436187%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl436161436192%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont436764436765%_
                                     _%$%hd436160436190%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g436117436166%_)))))
                          (let () (declare (not safe)) (_%$%g436117436166%_)))
                      (let () (declare (not safe)) (_%$%g436117436166%_)))
                  (let () (declare (not safe)) (_%$%g436117436166%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g436117436166%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g436117436166%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx436760436761%_))
                                       (let ((_%$%e436122436214%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx436760436761%_))))
                                         (let ((_%$%tl436124436219%_
                                                (##cdr _%$%e436122436214%_))
                                               (_%$%hd436123436217%_
                                                (##car _%$%e436122436214%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd436123436217%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#lambda
                                                      _%$%hd436123436217%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl436124436219%_))
                                                       (let ((_%$%e436125436222%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl436124436219%_))))
                 (let ((_%$%tl436127436227%_ (##cdr _%$%e436125436222%_))
                       (_%$%hd436126436225%_ (##car _%$%e436125436222%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%hd436126436225%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl436127436227%_))
                           (let ((_%$%e436128436230%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl436127436227%_))))
                             (let ((_%$%tl436130436235%_
                                    (##cdr _%$%e436128436230%_))
                                   (_%$%hd436129436233%_
                                    (##car _%$%e436128436230%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd436129436233%_))
                                   (let ((_%$%e436131436238%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd436129436233%_))))
                                     (let ((_%$%tl436133436243%_
                                            (##cdr _%$%e436131436238%_))
                                           (_%$%hd436132436241%_
                                            (##car _%$%e436131436238%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd436132436241%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#let-values
                                                  _%$%hd436132436241%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl436133436243%_))
                                                   (let ((_%$%e436134436246%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl436133436243%_))))
                                                     (let ((_%$%tl436136436251%_
                                                            (##cdr _%$%e436134436246%_))
                                                           (_%$%hd436135436249%_
                                                            (##car _%$%e436134436246%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd436135436249%_))
                                                           (let ((_%$%e436137436254%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd436135436249%_))))
                     (let ((_%$%tl436139436259%_ (##cdr _%$%e436137436254%_))
                           (_%$%hd436138436257%_ (##car _%$%e436137436254%_)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%hd436138436257%_))
                           (let ((_%$%e436140436262%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%hd436138436257%_))))
                             (let ((_%$%tl436142436267%_
                                    (##cdr _%$%e436140436262%_))
                                   (_%$%hd436141436265%_
                                    (##car _%$%e436140436262%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd436141436265%_))
                                   (let ((_%$%e436143436270%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd436141436265%_))))
                                     (let ((_%$%tl436145436275%_
                                            (##cdr _%$%e436143436270%_))
                                           (_%$%hd436144436273%_
                                            (##car _%$%e436143436270%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl436145436275%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl436142436267%_))
                                               (let ((_%$%e436146436278%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl436142436267%_))))
                                                 (let ((_%$%tl436148436283%_
                                                        (##cdr _%$%e436146436278%_))
                                                       (_%$%hd436147436281%_
                                                        (##car _%$%e436146436278%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl436148436283%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl436139436259%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl436136436251%_))
                       (let ((_%$%e436149436286%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl436136436251%_))))
                         (let ((_%$%tl436151436291%_
                                (##cdr _%$%e436149436286%_))
                               (_%$%hd436150436289%_
                                (##car _%$%e436149436286%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl436151436291%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl436130436235%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont436762436763%_
                                      _%$%hd436150436289%_
                                      _%$%hd436147436281%_
                                      _%$%hd436144436273%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g436117436166%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g436117436166%_)))))
                       (let () (declare (not safe)) (_%$%g436117436166%_)))
                   (let () (declare (not safe)) (_%$%g436117436166%_)))
               (let () (declare (not safe)) (_%$%g436117436166%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g436117436166%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g436117436166%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g436117436166%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g436117436166%_)))))
                   (let () (declare (not safe)) (_%$%g436117436166%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g436117436166%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g436117436166%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g436117436166%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g436117436166%_)))))
                           (let () (declare (not safe)) (_%$%g436117436166%_)))
                       (let () (declare (not safe)) (_%$%g436117436166%_)))))
               (let () (declare (not safe)) (_%$%g436117436166%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__match436853436854%_
                                                      _%$%e436122436214%_
                                                      _%$%hd436123436217%_
                                                      _%$%tl436124436219%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g436117436166%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g436117436166%_)))))))))
                      (let ((_%__match436981436982%_
                             (lambda (_%$%e436002436032%_
                                      _%$%hd436003436035%_
                                      _%$%tl436004436037%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#let-values
                                      _%$%hd436003436035%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl436004436037%_))
                                       (let ((_%$%e436005436040%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl436004436037%_))))
                                         (let ((_%$%tl436007436045%_
                                                (##cdr _%$%e436005436040%_))
                                               (_%$%hd436006436043%_
                                                (##car _%$%e436005436040%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd436006436043%_))
                                               (let ((_%$%e436008436048%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd436006436043%_))))
                                                 (let ((_%$%tl436010436053%_
                                                        (##cdr _%$%e436008436048%_))
                                                       (_%$%hd436009436051%_
                                                        (##car _%$%e436008436048%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd436009436051%_))
                                                       (let ((_%$%e436011436056%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd436009436051%_))))
                 (let ((_%$%tl436013436061%_ (##cdr _%$%e436011436056%_))
                       (_%$%hd436012436059%_ (##car _%$%e436011436056%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd436012436059%_))
                       (let ((_%$%e436014436064%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd436012436059%_))))
                         (let ((_%$%tl436016436069%_
                                (##cdr _%$%e436014436064%_))
                               (_%$%hd436015436067%_
                                (##car _%$%e436014436064%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl436016436069%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl436013436061%_))
                                   (let ((_%$%e436017436072%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl436013436061%_))))
                                     (let ((_%$%tl436019436077%_
                                            (##cdr _%$%e436017436072%_))
                                           (_%$%hd436018436075%_
                                            (##car _%$%e436017436072%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl436019436077%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl436010436053%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl436007436045%_))
                                                   (let ((_%$%e436020436080%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl436007436045%_))))
                                                     (let ((_%$%tl436022436085%_
                                                            (##cdr _%$%e436020436080%_))
                                                           (_%$%hd436021436083%_
                                                            (##car _%$%e436020436080%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl436022436085%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont436944436945%_
                                                              _%$%hd436021436083%_
                                                              _%$%hd436018436075%_
                                                              _%$%hd436015436067%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g435987436027%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g435987436027%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g435987436027%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g435987436027%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g435987436027%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g435987436027%_)))))
                       (let () (declare (not safe)) (_%$%g435987436027%_)))))
               (let () (declare (not safe)) (_%$%g435987436027%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g435987436027%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g435987436027%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g435987436027%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx436940436941%_))
                            (let ((_%$%e435990436333%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx436940436941%_))))
                              (let ((_%$%tl435992436338%_
                                     (##cdr _%$%e435990436333%_))
                                    (_%$%hd435991436336%_
                                     (##car _%$%e435990436333%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd435991436336%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd435991436336%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl435992436338%_))
                                            (let ((_%$%e435993436341%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl435992436338%_))))
                                              (let ((_%$%tl435995436346%_
                                                     (##cdr _%$%e435993436341%_))
                                                    (_%$%hd435994436344%_
                                                     (##car _%$%e435993436341%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd435994436344%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@match-body
                                                           _%$%hd435994436344%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl435995436346%_))
                                                            (let ((_%$%e435996436349%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl435995436346%_))))
                      (let ((_%$%tl435998436354%_ (##cdr _%$%e435996436349%_))
                            (_%$%hd435997436352%_ (##car _%$%e435996436349%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl435998436354%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont436942436943%_ _%$%hd435997436352%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g435987436027%_)))))
                    (let () (declare (not safe)) (_%$%g435987436027%_)))
                (let () (declare (not safe)) (_%$%g435987436027%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g435987436027%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g435987436027%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match436981436982%_
                                           _%$%e435990436333%_
                                           _%$%hd435991436336%_
                                           _%$%tl435992436338%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g435987436027%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g435987436027%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g435862435892%_ _%$%g435863435895%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g435862435892%_
                                                   _%$%g435863435895%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g435862435892%_
                                               _%$%g435863435895%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g435862435892%_
                                           _%$%g435863435895%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g435862435892%_ _%$%g435863435895%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g435862435892%_ _%$%g435863435895%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g435862435892%_ _%$%g435863435895%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g435862435892%_
                                                       _%$%g435863435895%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g435862435892%_
                                               _%$%g435863435895%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g435862435892%_
                                       _%$%g435863435895%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g435862435892%_ _%$%g435863435895%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g435862435892%_ _%$%g435863435895%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g435862435892%_ _%$%g435863435895%_))))))
        (declare (not safe))
        (_%$%g435861436556%_ _%stx435860%_))))
  (define gxc#optimize-match-body
    (lambda (_%stx435571%_
             _%negation435572%_
             _%clauses435573%_
             _%konts435574%_)
      (letrec ((_%push-variables435576%_
                (lambda (_%clause435820%_ _%kont435821%_)
                  (let ((_%$%clause435822435832%_ _%clause435820%_)
                        (_%$%kont435823435833%_ _%kont435821%_))
                    (let* ((_%$%E435825435836%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause435822435832%_
                                       _%$%kont435823435833%_
                                       '([clause-name . clause-lambda]
                                         [K . _])))
                              '#!void))
                           (_%$%K435826435843%_
                            (lambda (_%clause-lambda435839%_
                                     _%clause-name435840%_
                                     _%K435841%_)
                              (cons _%clause-name435840%_
                                    (gxc#apply-push-match-vars__%
                                     '#f
                                     '()
                                     _%K435841%_
                                     _%clause-lambda435839%_)))))
                      (if (pair? _%$%clause435822435832%_)
                          (let ((_%$%hd435829435846%_
                                 (##car _%$%clause435822435832%_))
                                (_%$%tl435830435848%_
                                 (##cdr _%$%clause435822435832%_)))
                            (let* ((_%clause-name435851%_ _%$%hd435829435846%_)
                                   (_%clause-lambda435853%_
                                    _%$%tl435830435848%_))
                              (if (pair? _%$%kont435823435833%_)
                                  (let* ((_%$%hd435827435855%_
                                          (##car _%$%kont435823435833%_))
                                         (_%K435858%_ _%$%hd435827435855%_))
                                    (declare (not safe))
                                    (_%$%K435826435843%_
                                     _%clause-lambda435853%_
                                     _%clause-name435851%_
                                     _%K435858%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E435825435836%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E435825435836%_)))))))
               (_%start-match435577%_
                (lambda (_%kont435754%_)
                  (let* ((_%$%g435756435772%_
                          (lambda (_%$%g435757435769%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g435757435769%_))))
                         (_%$%g435755435817%_
                          (lambda (_%$%g435757435775%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g435757435775%_))
                                (let ((_%$%e435759435777%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g435757435775%_))))
                                  (let ((_%$%hd435760435780%_
                                         (##car _%$%e435759435777%_))
                                        (_%$%tl435761435782%_
                                         (##cdr _%$%e435759435777%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd435760435780%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd435760435780%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl435761435782%_))
                                                (let ((_%$%e435762435785%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl435761435782%_))))
                                                  (let ((_%$%hd435763435788%_
                                                         (##car _%$%e435762435785%_))
                                                        (_%$%tl435764435790%_
                                                         (##cdr _%$%e435762435785%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd435763435788%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl435764435790%_))
                                                            (let ((_%$%e435765435793%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl435764435790%_))))
                      (let ((_%$%hd435766435796%_ (##car _%$%e435765435793%_))
                            (_%$%tl435767435798%_ (##cdr _%$%e435765435793%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl435767435798%_))
                            _%$%hd435766435796%_
                            (let ()
                              (declare (not safe))
                              (_%$%g435756435772%_ _%$%g435757435775%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g435756435772%_ _%$%g435757435775%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g435756435772%_ _%$%g435757435775%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g435756435772%_
                                                   _%$%g435757435775%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g435756435772%_
                                               _%$%g435757435775%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g435756435772%_
                                           _%$%g435757435775%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g435756435772%_
                                   _%$%g435757435775%_))))))
                    (declare (not safe))
                    (_%$%g435755435817%_ _%kont435754%_))))
               (_%match-body435578%_
                (lambda (_%blocks435653%_)
                  (let* ((_%$%blocks435654435663%_ _%blocks435653%_)
                         (_%$%E435656435666%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%blocks435654435663%_
                                     '([[#f . start] . rest])))
                            '#!void))
                         (_%$%K435657435737%_
                          (lambda (_%rest435669%_ _%start435670%_)
                            (let _%lp435672%_ ((_%rest435674%_ _%rest435669%_)
                                               (_%body435675%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%start-match435577%_
                                                   _%start435670%_))))
                              (let* ((_%$%rest435676435684%_ _%rest435674%_)
                                     (_%$%else435678435692%_
                                      (lambda () _%body435675%_))
                                     (_%$%K435680435725%_
                                      (lambda (_%rest435695%_ _%block435696%_)
                                        (let* ((_%$%block435697435704%_
                                                _%block435696%_)
                                               (_%$%E435699435707%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%block435697435704%_
                                                           '([K . kont])))
                                                  '#!void))
                                               (_%$%K435700435713%_
                                                (lambda (_%kont435710%_
                                                         _%K435711%_)
                                                  (let ((__tmp439861
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%K435711%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%kont435710%_ '()))
                                   '())
                             (cons _%body435675%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp435672%_
                                                     _%rest435695%_
                                                     __tmp439861)))))
                                          (if (pair? _%$%block435697435704%_)
                                              (let ((_%$%hd435701435716%_
                                                     (##car _%$%block435697435704%_))
                                                    (_%$%tl435702435718%_
                                                     (##cdr _%$%block435697435704%_)))
                                                (let* ((_%K435721%_
                                                        _%$%hd435701435716%_)
                                                       (_%kont435723%_
                                                        _%$%tl435702435718%_))
                                                  (declare (not safe))
                                                  (_%$%K435700435713%_
                                                   _%kont435723%_
                                                   _%K435721%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E435699435707%_)))))))
                                (if (pair? _%$%rest435676435684%_)
                                    (let ((_%$%hd435681435728%_
                                           (##car _%$%rest435676435684%_))
                                          (_%$%tl435682435730%_
                                           (##cdr _%$%rest435676435684%_)))
                                      (let* ((_%block435733%_
                                              _%$%hd435681435728%_)
                                             (_%rest435735%_
                                              _%$%tl435682435730%_))
                                        (declare (not safe))
                                        (_%$%K435680435725%_
                                         _%rest435735%_
                                         _%block435733%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else435678435692%_))))))))
                    (if (pair? _%$%blocks435654435663%_)
                        (let ((_%$%hd435658435740%_
                               (##car _%$%blocks435654435663%_))
                              (_%$%tl435659435742%_
                               (##cdr _%$%blocks435654435663%_)))
                          (if (pair? _%$%hd435658435740%_)
                              (let ((_%$%hd435660435745%_
                                     (##car _%$%hd435658435740%_))
                                    (_%$%tl435661435747%_
                                     (##cdr _%$%hd435658435740%_)))
                                (if (##eq? _%$%hd435660435745%_ '#f)
                                    (let* ((_%start435750%_
                                            _%$%tl435661435747%_)
                                           (_%rest435752%_
                                            _%$%tl435659435742%_))
                                      (declare (not safe))
                                      (_%$%K435657435737%_
                                       _%rest435752%_
                                       _%start435750%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E435656435666%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%E435656435666%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E435656435666%_)))))))
        (let ((__tmp439863
               (lambda ()
                 (let* ((_%clauses435581%_
                         (map _%push-variables435576%_
                              _%clauses435573%_
                              _%konts435574%_))
                        (_%blocks435583%_
                         (gxc#optimize-match-basic-blocks _%clauses435581%_))
                        (_%blocks435585%_
                         (gxc#optimize-match-fold-basic-blocks
                          _%blocks435583%_))
                        (_%body435587%_
                         (let ()
                           (declare (not safe))
                           (_%match-body435578%_ _%blocks435585%_)))
                        (_%bind435621%_
                         (map (lambda (_%$%e435588435590%_)
                                (let* ((_%$%$%e435588435592435599%_
                                        _%$%e435588435590%_)
                                       (_%$%E435594435603%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%$%e435588435592435599%_
                                                   '([K . kont])))
                                          '#!void))
                                       (_%$%K435595435609%_
                                        (lambda (_%kont435606%_ _%K435607%_)
                                          (cons (cons _%K435607%_ '())
                                                (cons _%kont435606%_ '())))))
                                  (if (pair? _%$%$%e435588435592435599%_)
                                      (let ((_%$%hd435596435612%_
                                             (##car _%$%$%e435588435592435599%_))
                                            (_%$%tl435597435614%_
                                             (##cdr _%$%$%e435588435592435599%_)))
                                        (let* ((_%K435617%_
                                                _%$%hd435596435612%_)
                                               (_%kont435619%_
                                                _%$%tl435597435614%_))
                                          (declare (not safe))
                                          (_%$%K435595435609%_
                                           _%kont435619%_
                                           _%K435617%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E435594435603%_)))))
                              _%konts435574%_))
                        (_%negate435650%_
                         (let* ((_%$%negation435622435629%_ _%negation435572%_)
                                (_%$%E435624435632%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%negation435622435629%_
                                            '([K . kont])))
                                   '#!void))
                                (_%$%K435625435638%_
                                 (lambda (_%kont435635%_ _%K435636%_)
                                   (cons (cons _%K435636%_ '())
                                         (cons _%kont435635%_ '())))))
                           (if (pair? _%$%negation435622435629%_)
                               (let ((_%$%hd435626435641%_
                                      (##car _%$%negation435622435629%_))
                                     (_%$%tl435627435643%_
                                      (##cdr _%$%negation435622435629%_)))
                                 (let* ((_%K435646%_ _%$%hd435626435641%_)
                                        (_%kont435648%_ _%$%tl435627435643%_))
                                   (declare (not safe))
                                   (_%$%K435625435638%_
                                    _%kont435648%_
                                    _%K435646%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E435624435632%_)))))
                        (__tmp439864
                         (cons '%#let-values
                               (cons (cons _%negate435650%_ '())
                                     (cons (cons '%#let-values
                                                 (cons _%bind435621%_
                                                       (cons _%body435587%_
                                                             '())))
                                           '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp439864
                    _%stx435571%_))))
              (__tmp439862
               (let ((__obj439827
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj439827))
                 __obj439827)))
          (##fast-call
           call-with-parameters__1
           __tmp439863
           gx#current-expander-context
           __tmp439862)))))
  (define gxc#optimize-match-basic-blocks
    (lambda (_%clauses435531%_)
      (let _%lp435533%_ ((_%rest435535%_ _%clauses435531%_)
                         (_%blocks435536%_ '()))
        (let* ((_%$%rest435537435545%_ _%rest435535%_)
               (_%$%else435539435553%_ (lambda () (reverse _%blocks435536%_)))
               (_%$%K435541435559%_
                (lambda (_%rest435556%_ _%clause435557%_)
                  (let ((__tmp439865
                         (gxc#optimize-match-lift-basic-blocks
                          _%clause435557%_
                          _%blocks435536%_)))
                    (declare (not safe))
                    (_%lp435533%_ _%rest435556%_ __tmp439865)))))
          (if (pair? _%$%rest435537435545%_)
              (let ((_%$%hd435542435562%_ (##car _%$%rest435537435545%_))
                    (_%$%tl435543435564%_ (##cdr _%$%rest435537435545%_)))
                (let* ((_%clause435567%_ _%$%hd435542435562%_)
                       (_%rest435569%_ _%$%tl435543435564%_))
                  (declare (not safe))
                  (_%$%K435541435559%_ _%rest435569%_ _%clause435567%_)))
              (let () (declare (not safe)) (_%$%else435539435553%_)))))))
  (define gxc#optimize-match-lift-basic-blocks
    (lambda (_%clause434879%_ _%blocks434880%_)
      (letrec ((_%bind->args434882%_
                (lambda (_%bind435526%_)
                  (let ((__tmp439866
                         (lambda (_%b435528%_ _%r435529%_)
                           (cons (cons '%#ref (cons (car _%b435528%_) '()))
                                 _%r435529%_))))
                    (##fast-call foldl__0 __tmp439866 '() _%bind435526%_))))
               (_%create-block434883%_
                (lambda (_%body435474%_
                         _%let-bind435475%_
                         _%bind435476%_
                         _%assert435477%_)
                  (let* ((_%id435479%_
                          (let ((__tmp439867 (##gensym '__match)))
                            (##fast-call make-symbol__0 __tmp439867)))
                         (_%id435481%_
                          (let ()
                            (##fast-call
                             gx#core-quote-syntax__0
                             _%id435479%_)))
                         (_%_435483%_
                          (let ()
                            (##fast-call
                             gxc#compile-bind-runtime!
                             _%id435481%_)))
                         (_%block435485%_
                          (cons _%id435481%_
                                (cons _%body435474%_
                                      (cons _%bind435476%_
                                            (cons _%assert435477%_ '())))))
                         (_%continue435487%_
                          (cons '%#call
                                (cons (cons '%#ref (cons _%id435481%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%bind->args434882%_
                                         _%bind435476%_)))))
                         (_%continue435523%_
                          (if (null? _%let-bind435475%_)
                              _%continue435487%_
                              (let ((_%locals435521%_
                                     (map (lambda (_%$%e435488435490%_)
                                            (let* ((_%$%$%e435488435492435499%_
                                                    _%$%e435488435490%_)
                                                   (_%$%E435494435503%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%$%e435488435492435499%_
                                                               '([id . expr])))
                                                      '#!void))
                                                   (_%$%K435495435509%_
                                                    (lambda (_%expr435506%_
                                                             _%id435507%_)
                                                      (cons (cons _%id435507%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%expr435506%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%$%e435488435492435499%_)
                                                  (let ((_%$%hd435496435512%_
                                                         (##car _%$%$%e435488435492435499%_))
                                                        (_%$%tl435497435514%_
                                                         (##cdr _%$%$%e435488435492435499%_)))
                                                    (let* ((_%id435517%_
                                                            _%$%hd435496435512%_)
                                                           (_%expr435519%_
                                                            _%$%tl435497435514%_))
                                                      (declare (not safe))
                                                      (_%$%K435495435509%_
                                                       _%expr435519%_
                                                       _%id435517%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E435494435503%_)))))
                                          _%let-bind435475%_)))
                                (cons '%#let-values
                                      (cons _%locals435521%_
                                            (cons _%continue435487%_ '())))))))
                    (values _%continue435523%_ _%block435485%_))))
               (_%basic-block434884%_
                (lambda (_%body435064%_ _%bind435065%_ _%assert435066%_)
                  (let* ((_%__stx437048437049%_ _%body435064%_)
                         (_%$%g435071435155%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx437048437049%_)))))
                    (let ((_%__kont437050437051%_
                           (lambda (_%$%g435073435410%_
                                    _%$%g435074435411%_
                                    _%$%g435075435412%_)
                             (let ((_g439868_
                                    (let ((__tmp439869
                                           (cons (cons _%$%g435075435412%_ '#t)
                                                 _%assert435066%_)))
                                      (declare (not safe))
                                      (_%create-block434883%_
                                       _%$%g435074435411%_
                                       '()
                                       _%bind435065%_
                                       __tmp439869))))
                               (begin
                                 #!void
                                 (let ((_%k-continue435430%_
                                        (##values-ref _g439868_ 0))
                                       (_%k-block435431%_
                                        (##values-ref _g439868_ 1)))
                                   (let* ((_%__stx437030437031%_
                                           _%$%g435073435410%_)
                                          (_%$%g435434435443%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx437030437031%_)))))
                                     (let ((_%__kont437032437033%_
                                            (lambda ()
                                              (values (cons '%#if
                                                            (cons _%$%g435075435412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%k-continue435430%_
                                (cons _%$%g435073435410%_ '()))))
              (cons _%k-block435431%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (_%__kont437034437035%_
                                            (lambda ()
                                              (let ((_g439870_
                                                     (let ((__tmp439871
                                                            (cons (cons _%$%g435075435412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f)
                          _%assert435066%_)))
               (declare (not safe))
               (_%create-block434883%_
                _%$%g435073435410%_
                '()
                _%bind435065%_
                __tmp439871))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  #!void
                                                  (let ((_%e-continue435450%_
                                                         (##values-ref
                                                          _g439870_
                                                          0))
                                                        (_%e-block435451%_
                                                         (##values-ref
                                                          _g439870_
                                                          1)))
                                                    (values (cons '%#if
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g435075435412%_
                                (cons _%k-continue435430%_
                                      (cons _%e-continue435450%_ '()))))
                    (cons _%k-block435431%_
                          (cons _%e-block435451%_ '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx437030437031%_))
                                           (let ((_%$%e435436435458%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx437030437031%_))))
                                             (let ((_%$%tl435438435463%_
                                                    (##cdr _%$%e435436435458%_))
                                                   (_%$%hd435437435461%_
                                                    (##car _%$%e435436435458%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd435437435461%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#call
                                                          _%$%hd435437435461%_))
                                                       (_%__kont437032437033%_)
                                                       (_%__kont437034437035%_))
                                                   (_%__kont437034437035%_))))
                                           (_%__kont437034437035%_)))))))))
                          (_%__kont437052437053%_
                           (lambda () (values _%body435064%_ '())))
                          (_%__kont437056437057%_
                           (lambda (_%$%g435119435239%_
                                    _%$%g435120435240%_
                                    _%$%g435121435241%_)
                             (let* ((_%let-bind435276%_
                                     (map cons
                                          (let ((__tmp439872
                                                 (lambda (_%$%g435261435264%_
                                                          _%$%g435262435266%_)
                                                   (cons _%$%g435261435264%_
                                                         _%$%g435262435266%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp439872
                                             '()
                                             _%$%g435121435241%_))
                                          (let ((__tmp439873
                                                 (lambda (_%$%g435268435271%_
                                                          _%$%g435269435273%_)
                                                   (cons _%$%g435268435271%_
                                                         _%$%g435269435273%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp439873
                                             '()
                                             _%$%g435120435240%_))))
                                    (_g439874_
                                     (let ((__tmp439875
                                            (let ()
                                              (##fast-call
                                               foldl__0
                                               cons
                                               _%bind435065%_
                                               _%let-bind435276%_))))
                                       (declare (not safe))
                                       (_%create-block434883%_
                                        _%$%g435119435239%_
                                        _%let-bind435276%_
                                        __tmp439875
                                        _%assert435066%_))))
                               (begin
                                 #!void
                                 (let ((_%continue435278%_
                                        (##values-ref _g439874_ 0))
                                       (_%block435279%_
                                        (##values-ref _g439874_ 1)))
                                   (values _%continue435278%_
                                           (cons _%block435279%_ '())))))))
                          (_%__kont437060437061%_
                           (lambda () (values _%body435064%_ '()))))
                      (let* ((_%__match437139437140%_
                              (lambda (_%$%e435122435167%_
                                       _%$%hd435123435170%_
                                       _%$%tl435124435172%_
                                       _%$%e435125435175%_
                                       _%$%hd435126435178%_
                                       _%$%tl435127435180%_
                                       _%__splice437058437059%_
                                       _%$%target435128435183%_
                                       _%$%tl435130435185%_)
                                (letrec ((_%$%loop435131435188%_
                                          (lambda (_%$%hd435129435191%_
                                                   _%$%expr435135435193%_
                                                   _%$%id435136435194%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd435129435191%_))
                                                (let ((_%$%e435132435196%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd435129435191%_))))
                                                  (let ((_%$%lp-tl435134435201%_
                                                         (##cdr _%$%e435132435196%_))
                                                        (_%$%lp-hd435133435199%_
                                                         (##car _%$%e435132435196%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd435133435199%_))
                                                        (let ((_%$%e435139435204%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd435133435199%_))))
                  (let ((_%$%tl435141435209%_ (##cdr _%$%e435139435204%_))
                        (_%$%hd435140435207%_ (##car _%$%e435139435204%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd435140435207%_))
                        (let ((_%$%e435142435212%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd435140435207%_))))
                          (let ((_%$%tl435144435217%_
                                 (##cdr _%$%e435142435212%_))
                                (_%$%hd435143435215%_
                                 (##car _%$%e435142435212%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl435144435217%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl435141435209%_))
                                    (let ((_%$%e435145435220%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl435141435209%_))))
                                      (let ((_%$%tl435147435225%_
                                             (##cdr _%$%e435145435220%_))
                                            (_%$%hd435146435223%_
                                             (##car _%$%e435145435220%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl435147435225%_))
                                            (let ((__tmp439877
                                                   (cons _%$%hd435146435223%_
                                                         _%$%expr435135435193%_))
                                                  (__tmp439876
                                                   (cons _%$%hd435143435215%_
                                                         _%$%id435136435194%_)))
                                              (declare (not safe))
                                              (_%$%loop435131435188%_
                                               _%$%lp-tl435134435201%_
                                               __tmp439877
                                               __tmp439876))
                                            (_%__kont437060437061%_))))
                                    (_%__kont437060437061%_))
                                (_%__kont437060437061%_))))
                        (_%__kont437060437061%_))))
                (_%__kont437060437061%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id435138435229%_
                                                       (reverse _%$%id435136435194%_))
                                                      (_%$%expr435137435228%_
                                                       (reverse _%$%expr435135435193%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl435127435180%_))
                                                      (let ((_%$%e435148435231%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl435127435180%_))))
                                                        (let ((_%$%tl435150435236%_
                                                               (##cdr _%$%e435148435231%_))
                                                              (_%$%hd435149435234%_
                                                               (##car _%$%e435148435231%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl435150435236%_))
                      (_%__kont437056437057%_
                       _%$%hd435149435234%_
                       _%$%expr435137435228%_
                       _%$%id435138435229%_)
                      (_%__kont437060437061%_))))
              (_%__kont437060437061%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop435131435188%_
                                     _%$%target435128435183%_
                                     '()
                                     '())))))
                             (_%__match437115437116%_
                              (lambda (_%$%e435088435287%_
                                       _%$%hd435089435290%_
                                       _%$%tl435090435292%_
                                       _%$%e435091435295%_
                                       _%$%hd435092435298%_
                                       _%$%tl435093435300%_
                                       _%__splice437054437055%_
                                       _%$%target435094435303%_
                                       _%$%tl435096435305%_)
                                (letrec ((_%$%loop435097435308%_
                                          (lambda (_%$%hd435095435311%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd435095435311%_))
                                                (let ((_%$%e435098435314%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd435095435311%_))))
                                                  (let ((_%$%lp-tl435100435319%_
                                                         (##cdr _%$%e435098435314%_))
                                                        (_%$%lp-hd435099435317%_
                                                         (##car _%$%e435098435314%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd435099435317%_))
                                                        (let ((_%$%e435101435322%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd435099435317%_))))
                  (let ((_%$%tl435103435327%_ (##cdr _%$%e435101435322%_))
                        (_%$%hd435102435325%_ (##car _%$%e435101435322%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd435102435325%_))
                        (let ((_%$%e435104435330%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd435102435325%_))))
                          (let ((_%$%tl435106435335%_
                                 (##cdr _%$%e435104435330%_))
                                (_%$%hd435105435333%_
                                 (##car _%$%e435104435330%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl435106435335%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl435103435327%_))
                                    (let ((_%$%e435107435338%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl435103435327%_))))
                                      (let ((_%$%tl435109435343%_
                                             (##cdr _%$%e435107435338%_))
                                            (_%$%hd435108435341%_
                                             (##car _%$%e435107435338%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd435108435341%_))
                                            (let ((_%$%e435110435346%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd435108435341%_))))
                                              (let ((_%$%tl435112435351%_
                                                     (##cdr _%$%e435110435346%_))
                                                    (_%$%hd435111435349%_
                                                     (##car _%$%e435110435346%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd435111435349%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd435111435349%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl435112435351%_))
                                                            (let ((_%$%e435113435354%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl435112435351%_))))
                      (let ((_%$%tl435115435359%_ (##cdr _%$%e435113435354%_))
                            (_%$%hd435114435357%_ (##car _%$%e435113435354%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl435115435359%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl435109435343%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop435097435308%_
                                   _%$%lp-tl435100435319%_))
                                (_%__match437139437140%_
                                 _%$%e435088435287%_
                                 _%$%hd435089435290%_
                                 _%$%tl435090435292%_
                                 _%$%e435091435295%_
                                 _%$%hd435092435298%_
                                 _%$%tl435093435300%_
                                 _%__splice437054437055%_
                                 _%$%target435094435303%_
                                 _%$%tl435096435305%_))
                            (_%__match437139437140%_
                             _%$%e435088435287%_
                             _%$%hd435089435290%_
                             _%$%tl435090435292%_
                             _%$%e435091435295%_
                             _%$%hd435092435298%_
                             _%$%tl435093435300%_
                             _%__splice437054437055%_
                             _%$%target435094435303%_
                             _%$%tl435096435305%_))))
                    (_%__match437139437140%_
                     _%$%e435088435287%_
                     _%$%hd435089435290%_
                     _%$%tl435090435292%_
                     _%$%e435091435295%_
                     _%$%hd435092435298%_
                     _%$%tl435093435300%_
                     _%__splice437054437055%_
                     _%$%target435094435303%_
                     _%$%tl435096435305%_))
                (_%__match437139437140%_
                 _%$%e435088435287%_
                 _%$%hd435089435290%_
                 _%$%tl435090435292%_
                 _%$%e435091435295%_
                 _%$%hd435092435298%_
                 _%$%tl435093435300%_
                 _%__splice437054437055%_
                 _%$%target435094435303%_
                 _%$%tl435096435305%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match437139437140%_
                                                     _%$%e435088435287%_
                                                     _%$%hd435089435290%_
                                                     _%$%tl435090435292%_
                                                     _%$%e435091435295%_
                                                     _%$%hd435092435298%_
                                                     _%$%tl435093435300%_
                                                     _%__splice437054437055%_
                                                     _%$%target435094435303%_
                                                     _%$%tl435096435305%_))))
                                            (_%__match437139437140%_
                                             _%$%e435088435287%_
                                             _%$%hd435089435290%_
                                             _%$%tl435090435292%_
                                             _%$%e435091435295%_
                                             _%$%hd435092435298%_
                                             _%$%tl435093435300%_
                                             _%__splice437054437055%_
                                             _%$%target435094435303%_
                                             _%$%tl435096435305%_))))
                                    (_%__match437139437140%_
                                     _%$%e435088435287%_
                                     _%$%hd435089435290%_
                                     _%$%tl435090435292%_
                                     _%$%e435091435295%_
                                     _%$%hd435092435298%_
                                     _%$%tl435093435300%_
                                     _%__splice437054437055%_
                                     _%$%target435094435303%_
                                     _%$%tl435096435305%_))
                                (_%__match437139437140%_
                                 _%$%e435088435287%_
                                 _%$%hd435089435290%_
                                 _%$%tl435090435292%_
                                 _%$%e435091435295%_
                                 _%$%hd435092435298%_
                                 _%$%tl435093435300%_
                                 _%__splice437054437055%_
                                 _%$%target435094435303%_
                                 _%$%tl435096435305%_))))
                        (_%__match437139437140%_
                         _%$%e435088435287%_
                         _%$%hd435089435290%_
                         _%$%tl435090435292%_
                         _%$%e435091435295%_
                         _%$%hd435092435298%_
                         _%$%tl435093435300%_
                         _%__splice437054437055%_
                         _%$%target435094435303%_
                         _%$%tl435096435305%_))))
                (_%__match437139437140%_
                 _%$%e435088435287%_
                 _%$%hd435089435290%_
                 _%$%tl435090435292%_
                 _%$%e435091435295%_
                 _%$%hd435092435298%_
                 _%$%tl435093435300%_
                 _%__splice437054437055%_
                 _%$%target435094435303%_
                 _%$%tl435096435305%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl435093435300%_))
                                                    (let ((_%$%e435116435363%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl435093435300%_))))
                                                      (let ((_%$%tl435118435368%_
                                                             (##cdr _%$%e435116435363%_))
                                                            (_%$%hd435117435366%_
                                                             (##car _%$%e435116435363%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl435118435368%_))
                                                            (_%__kont437052437053%_)
                                                            (_%__match437139437140%_
                                                             _%$%e435088435287%_
                                                             _%$%hd435089435290%_
                                                             _%$%tl435090435292%_
                                                             _%$%e435091435295%_
                                                             _%$%hd435092435298%_
                                                             _%$%tl435093435300%_
                                                             _%__splice437054437055%_
                                                             _%$%target435094435303%_
                                                             _%$%tl435096435305%_))))
                                                    (_%__match437139437140%_
                                                     _%$%e435088435287%_
                                                     _%$%hd435089435290%_
                                                     _%$%tl435090435292%_
                                                     _%$%e435091435295%_
                                                     _%$%hd435092435298%_
                                                     _%$%tl435093435300%_
                                                     _%__splice437054437055%_
                                                     _%$%target435094435303%_
                                                     _%$%tl435096435305%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop435097435308%_
                                     _%$%target435094435303%_)))))
                             (_%__match437099437100%_
                              (lambda (_%$%e435088435287%_
                                       _%$%hd435089435290%_
                                       _%$%tl435090435292%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd435089435290%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl435090435292%_))
                                        (let ((_%$%e435091435295%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl435090435292%_))))
                                          (let ((_%$%tl435093435300%_
                                                 (##cdr _%$%e435091435295%_))
                                                (_%$%hd435092435298%_
                                                 (##car _%$%e435091435295%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd435092435298%_))
                                                (let ((_%__splice437054437055%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd435092435298%_
                                                          '0))))
                                                  (let ((_%$%tl435096435305%_
                                                         (##vector-ref
                                                          _%__splice437054437055%_
                                                          '1))
                                                        (_%$%target435094435303%_
                                                         (##vector-ref
                                                          _%__splice437054437055%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl435096435305%_))
                                                        (_%__match437115437116%_
                                                         _%$%e435088435287%_
                                                         _%$%hd435089435290%_
                                                         _%$%tl435090435292%_
                                                         _%$%e435091435295%_
                                                         _%$%hd435092435298%_
                                                         _%$%tl435093435300%_
                                                         _%__splice437054437055%_
                                                         _%$%target435094435303%_
                                                         _%$%tl435096435305%_)
                                                        (_%__kont437060437061%_))))
                                                (_%__kont437060437061%_))))
                                        (_%__kont437060437061%_))
                                    (_%__kont437060437061%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx437048437049%_))
                            (let ((_%$%e435076435378%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx437048437049%_))))
                              (let ((_%$%tl435078435383%_
                                     (##cdr _%$%e435076435378%_))
                                    (_%$%hd435077435381%_
                                     (##car _%$%e435076435378%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd435077435381%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd435077435381%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl435078435383%_))
                                            (let ((_%$%e435079435386%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl435078435383%_))))
                                              (let ((_%$%tl435081435391%_
                                                     (##cdr _%$%e435079435386%_))
                                                    (_%$%hd435080435389%_
                                                     (##car _%$%e435079435386%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl435081435391%_))
                                                    (let ((_%$%e435082435394%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl435081435391%_))))
                                                      (let ((_%$%tl435084435399%_
                                                             (##cdr _%$%e435082435394%_))
                                                            (_%$%hd435083435397%_
                                                             (##car _%$%e435082435394%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl435084435399%_))
                                                            (let ((_%$%e435085435402%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl435084435399%_))))
                      (let ((_%$%tl435087435407%_ (##cdr _%$%e435085435402%_))
                            (_%$%hd435086435405%_ (##car _%$%e435085435402%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl435087435407%_))
                            (_%__kont437050437051%_
                             _%$%hd435086435405%_
                             _%$%hd435083435397%_
                             _%$%hd435080435389%_)
                            (_%__kont437060437061%_))))
                    (_%__kont437060437061%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont437060437061%_))))
                                            (_%__kont437060437061%_))
                                        (_%__match437099437100%_
                                         _%$%e435076435378%_
                                         _%$%hd435077435381%_
                                         _%$%tl435078435383%_))
                                    (_%__kont437060437061%_))))
                            (_%__kont437060437061%_)))))))
               (_%fold-blocks434885%_
                (lambda (_%rest434983%_ _%blocks434984%_)
                  (let* ((_%$%rest434985435002%_ _%rest434983%_)
                         (_%$%E434988435006%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%rest434985435002%_
                                     '([[name body bind assert] . rest])
                                     '([])))
                            '#!void)))
                    (let ((_%$%K434990435026%_
                           (lambda (_%rest435017%_
                                    _%assert435018%_
                                    _%bind435019%_
                                    _%body435020%_
                                    _%name435021%_)
                             (let ((_g439878_
                                    (let ()
                                      (declare (not safe))
                                      (_%basic-block434884%_
                                       _%body435020%_
                                       _%bind435019%_
                                       _%assert435018%_))))
                               (begin
                                 #!void
                                 (let ((_%body435023%_
                                        (##values-ref _g439878_ 0))
                                       (_%body-blocks435024%_
                                        (##values-ref _g439878_ 1)))
                                   (let ((__tmp439880
                                          (let ()
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%rest435017%_
                                             _%body-blocks435024%_)))
                                         (__tmp439879
                                          (cons (cons _%name435021%_
                                                      (cons 'continue:
                                                            (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (reverse (map car _%bind435019%_))
                                      (cons _%body435023%_ '())))
                          (cons _%assert435018%_ (cons _%bind435019%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%blocks434984%_)))
                                     (declare (not safe))
                                     (_%fold-blocks434885%_
                                      __tmp439880
                                      __tmp439879)))))))
                          (_%$%K434989435011%_ (lambda () _%blocks434984%_)))
                      (let ((_%$%try-match434987435014%_
                             (lambda ()
                               (if (null? _%$%rest434985435002%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K434989435011%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E434988435006%_))))))
                        (if (pair? _%$%rest434985435002%_)
                            (let ((_%$%tl434992435031%_
                                   (##cdr _%$%rest434985435002%_))
                                  (_%$%hd434991435029%_
                                   (##car _%$%rest434985435002%_)))
                              (if (pair? _%$%hd434991435029%_)
                                  (let ((_%$%tl434994435036%_
                                         (##cdr _%$%hd434991435029%_))
                                        (_%$%hd434993435034%_
                                         (##car _%$%hd434991435029%_)))
                                    (if (pair? _%$%tl434994435036%_)
                                        (let ((_%$%tl434996435043%_
                                               (##cdr _%$%tl434994435036%_))
                                              (_%$%hd434995435041%_
                                               (##car _%$%tl434994435036%_)))
                                          (if (pair? _%$%tl434996435043%_)
                                              (let ((_%$%tl434998435050%_
                                                     (##cdr _%$%tl434996435043%_))
                                                    (_%$%hd434997435048%_
                                                     (##car _%$%tl434996435043%_)))
                                                (if (pair? _%$%tl434998435050%_)
                                                    (let ((_%$%tl435000435057%_
                                                           (##cdr _%$%tl434998435050%_))
                                                          (_%$%hd434999435055%_
                                                           (##car _%$%tl434998435050%_)))
                                                      (if (null? _%$%tl435000435057%_)
                                                          (let ((_%name435039%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd434993435034%_)
                        (_%body435046%_ _%$%hd434995435041%_)
                        (_%bind435053%_ _%$%hd434997435048%_)
                        (_%assert435060%_ _%$%hd434999435055%_)
                        (_%rest435062%_ _%$%tl434992435031%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K434990435026%_
                       _%rest435062%_
                       _%assert435060%_
                       _%bind435053%_
                       _%body435046%_
                       _%name435039%_)))
                  (let () (declare (not safe)) (_%$%E434988435006%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E434988435006%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E434988435006%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E434988435006%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E434988435006%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match434987435014%_)))))))))
        (let* ((_%$%clause434886434893%_ _%clause434879%_)
               (_%$%E434888434896%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause434886434893%_
                           '([name . body])))
                  '#!void))
               (_%$%K434889434971%_
                (lambda (_%body434899%_ _%name434900%_)
                  (let* ((_%$%g434902434918%_
                          (lambda (_%$%g434903434915%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g434903434915%_))))
                         (_%$%g434901434968%_
                          (lambda (_%$%g434903434921%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g434903434921%_))
                                (let ((_%$%e434905434923%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g434903434921%_))))
                                  (let ((_%$%hd434906434926%_
                                         (##car _%$%e434905434923%_))
                                        (_%$%tl434907434928%_
                                         (##cdr _%$%e434905434923%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd434906434926%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd434906434926%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl434907434928%_))
                                                (let ((_%$%e434908434931%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl434907434928%_))))
                                                  (let ((_%$%hd434909434934%_
                                                         (##car _%$%e434908434931%_))
                                                        (_%$%tl434910434936%_
                                                         (##cdr _%$%e434908434931%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd434909434934%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl434910434936%_))
                                                            (let ((_%$%e434911434939%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl434910434936%_))))
                      (let ((_%$%hd434912434942%_ (##car _%$%e434911434939%_))
                            (_%$%tl434913434944%_ (##cdr _%$%e434911434939%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl434913434944%_))
                            (let ((_g439881_
                                   (let ()
                                     (declare (not safe))
                                     (_%basic-block434884%_
                                      _%$%hd434912434942%_
                                      '()
                                      '()))))
                              (begin
                                #!void
                                (let ((_%body434965%_
                                       (##values-ref _g439881_ 0))
                                      (_%body-blocks434966%_
                                       (##values-ref _g439881_ 1)))
                                  (let ((__tmp439882
                                         (cons (cons _%name434900%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body434965%_ '())))
                         (cons '() '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%blocks434880%_)))
                                    (declare (not safe))
                                    (_%fold-blocks434885%_
                                     _%body-blocks434966%_
                                     __tmp439882)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g434902434918%_ _%$%g434903434921%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g434902434918%_ _%$%g434903434921%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g434902434918%_ _%$%g434903434921%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g434902434918%_
                                                   _%$%g434903434921%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g434902434918%_
                                               _%$%g434903434921%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g434902434918%_
                                           _%$%g434903434921%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g434902434918%_
                                   _%$%g434903434921%_))))))
                    (declare (not safe))
                    (_%$%g434901434968%_ _%body434899%_)))))
          (if (pair? _%$%clause434886434893%_)
              (let ((_%$%hd434890434974%_ (##car _%$%clause434886434893%_))
                    (_%$%tl434891434976%_ (##cdr _%$%clause434886434893%_)))
                (let* ((_%name434979%_ _%$%hd434890434974%_)
                       (_%body434981%_ _%$%tl434891434976%_))
                  (declare (not safe))
                  (_%$%K434889434971%_ _%body434981%_ _%name434979%_)))
              (let () (declare (not safe)) (_%$%E434888434896%_)))))))
  (define gxc#optimize-match-fold-basic-blocks
    (lambda (_%blocks434488%_)
      (let _%lp434490%_ ((_%rest434492%_ _%blocks434488%_)
                         (_%blocks434493%_ '()))
        (let* ((_%$%rest434494434502%_ _%rest434492%_)
               (_%$%else434496434550%_
                (lambda ()
                  (let ((__tmp439883
                         (lambda (_%block434510%_ _%r434511%_)
                           (let* ((_%$%block434512434523%_ _%block434510%_)
                                  (_%$%E434514434526%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (error '"No clause matching"
                                              _%$%block434512434523%_
                                              '([name _ kont . _])))
                                     '#!void))
                                  (_%$%K434515434532%_
                                   (lambda (_%kont434529%_ _%name434530%_)
                                     (cons (cons _%name434530%_ _%kont434529%_)
                                           _%r434511%_))))
                             (if (pair? _%$%block434512434523%_)
                                 (let ((_%$%hd434516434535%_
                                        (##car _%$%block434512434523%_))
                                       (_%$%tl434517434537%_
                                        (##cdr _%$%block434512434523%_)))
                                   (let ((_%name434540%_ _%$%hd434516434535%_))
                                     (if (pair? _%$%tl434517434537%_)
                                         (let ((_%$%tl434519434542%_
                                                (##cdr _%$%tl434517434537%_)))
                                           (if (pair? _%$%tl434519434542%_)
                                               (let* ((_%$%hd434520434545%_
                                                       (##car _%$%tl434519434542%_))
                                                      (_%kont434548%_
                                                       _%$%hd434520434545%_))
                                                 (declare (not safe))
                                                 (_%$%K434515434532%_
                                                  _%kont434548%_
                                                  _%name434540%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E434514434526%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E434514434526%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E434514434526%_)))))))
                    (##fast-call foldl__0 __tmp439883 '() _%blocks434493%_))))
               (_%$%K434498434867%_
                (lambda (_%rest434553%_ _%block434554%_)
                  (let* ((_%$%block434555434580%_ _%block434554%_)
                         (_%$%E434558434584%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%block434555434580%_
                                     '([name restart: kont assert])
                                     '([name continue: kont assert bind])))
                            '#!void)))
                    (let ((_%$%K434570434838%_
                           (lambda (_%assert434760%_
                                    _%kont434761%_
                                    _%name434762%_)
                             (let* ((_%$%g434764434780%_
                                     (lambda (_%$%g434765434777%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g434765434777%_))))
                                    (_%$%g434763434835%_
                                     (lambda (_%$%g434765434783%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g434765434783%_))
                                           (let ((_%$%e434767434785%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g434765434783%_))))
                                             (let ((_%$%hd434768434788%_
                                                    (##car _%$%e434767434785%_))
                                                   (_%$%tl434769434790%_
                                                    (##cdr _%$%e434767434785%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd434768434788%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd434768434788%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl434769434790%_))
                                                           (let ((_%$%e434770434793%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl434769434790%_))))
                     (let ((_%$%hd434771434796%_ (##car _%$%e434770434793%_))
                           (_%$%tl434772434798%_ (##cdr _%$%e434770434793%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%hd434771434796%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl434772434798%_))
                               (let ((_%$%e434773434801%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl434772434798%_))))
                                 (let ((_%$%hd434774434804%_
                                        (##car _%$%e434773434801%_))
                                       (_%$%tl434775434806%_
                                        (##cdr _%$%e434773434801%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl434775434806%_))
                                       (let* ((_%body434824%_
                                               (gxc#optimize-match-block
                                                _%$%hd434774434804%_
                                                _%assert434760%_
                                                '()
                                                _%rest434553%_))
                                              (_%block434826%_
                                               (cons _%name434762%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body434824%_ '())))
                         (cons _%assert434760%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%blocks434828%_
                                               (cons _%block434826%_
                                                     _%blocks434493%_))
                                              (_%rest434830%_
                                               (gxc#optimize-match-prune-blocks
                                                _%rest434553%_
                                                _%blocks434828%_))
                                              (_%rest434832%_
                                               (gxc#optimize-match-fuse-restart-blocks
                                                _%rest434830%_
                                                _%blocks434828%_)))
                                         (declare (not safe))
                                         (_%lp434490%_
                                          _%rest434832%_
                                          _%blocks434828%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g434764434780%_
                                          _%$%g434765434783%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g434764434780%_ _%$%g434765434783%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g434764434780%_ _%$%g434765434783%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g434764434780%_ _%$%g434765434783%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g434764434780%_ _%$%g434765434783%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g434764434780%_
                                                      _%$%g434765434783%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g434764434780%_
                                              _%$%g434765434783%_))))))
                               (declare (not safe))
                               (_%$%g434763434835%_ _%kont434761%_))))
                          (_%$%K434559434721%_
                           (lambda (_%bind434588%_
                                    _%assert434589%_
                                    _%kont434590%_
                                    _%name434591%_)
                             (let* ((_%$%g434593434619%_
                                     (lambda (_%$%g434594434616%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g434594434616%_))))
                                    (_%$%g434592434718%_
                                     (lambda (_%$%g434594434622%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g434594434622%_))
                                           (let ((_%$%e434597434624%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g434594434622%_))))
                                             (let ((_%$%hd434598434627%_
                                                    (##car _%$%e434597434624%_))
                                                   (_%$%tl434599434629%_
                                                    (##cdr _%$%e434597434624%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd434598434627%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd434598434627%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl434599434629%_))
                                                           (let ((_%$%e434600434632%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl434599434629%_))))
                     (let ((_%$%hd434601434635%_ (##car _%$%e434600434632%_))
                           (_%$%tl434602434637%_ (##cdr _%$%e434600434632%_)))
                       (if (let ()
                             (##fast-call
                              gx#stx-pair/null?
                              _%$%hd434601434635%_))
                           (let ((_g439884_
                                  (let ()
                                    (##fast-call
                                     gx#syntax-split-splice
                                     _%$%hd434601434635%_
                                     '0))))
                             (begin
                               #!void
                               (let ((_%$%target434603434640%_
                                      (##values-ref _g439884_ 0))
                                     (_%$%tl434605434642%_
                                      (##values-ref _g439884_ 1)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl434605434642%_))
                                     (letrec ((_%$%loop434606434645%_
                                               (lambda (_%$%hd434604434648%_
                                                        _%$%id434610434650%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd434604434648%_))
                                                     (let ((_%$%e434607434652%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd434604434648%_))))
                                                       (let ((_%$%lp-hd434608434655%_
                                                              (##car _%$%e434607434652%_))
                                                             (_%$%lp-tl434609434657%_
                                                              (##cdr _%$%e434607434652%_)))
                                                         (let ((__tmp439885
                                                                (cons _%$%lp-hd434608434655%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%id434610434650%_)))
                   (declare (not safe))
                   (_%$%loop434606434645%_
                    _%$%lp-tl434609434657%_
                    __tmp439885))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%id434611434660%_
                                                            (reverse _%$%id434610434650%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl434602434637%_))
                                                           (let ((_%$%e434612434662%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl434602434637%_))))
                     (let ((_%$%hd434613434665%_ (##car _%$%e434612434662%_))
                           (_%$%tl434614434667%_ (##cdr _%$%e434612434662%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl434614434667%_))
                           (let* ((_%body434700%_
                                   (gxc#optimize-match-block
                                    _%$%hd434613434665%_
                                    _%assert434589%_
                                    _%bind434588%_
                                    _%rest434553%_))
                                  (_%block434709%_
                                   (cons _%name434591%_
                                         (cons 'continue:
                                               (cons (cons '%#lambda
                                                           (cons (let ((__tmp439886
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (lambda (_%$%g434701434704%_
                                         _%$%g434702434706%_)
                                  (cons _%$%g434701434704%_
                                        _%$%g434702434706%_))))
                           (##fast-call
                            foldr__0
                            __tmp439886
                            '()
                            _%$%id434611434660%_))
                         (cons _%body434700%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%assert434589%_
                                                           (cons _%bind434588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (_%blocks434711%_
                                   (cons _%block434709%_ _%blocks434493%_))
                                  (_%rest434713%_
                                   (gxc#optimize-match-prune-blocks
                                    _%rest434553%_
                                    _%blocks434711%_))
                                  (_%rest434715%_
                                   (gxc#optimize-match-fuse-restart-blocks
                                    _%rest434713%_
                                    _%blocks434711%_)))
                             (declare (not safe))
                             (_%lp434490%_ _%rest434715%_ _%blocks434711%_))
                           (let ()
                             (declare (not safe))
                             (_%$%g434593434619%_ _%$%g434594434622%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g434593434619%_ _%$%g434594434622%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop434606434645%_
                                          _%$%target434603434640%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g434593434619%_
                                        _%$%g434594434622%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g434593434619%_ _%$%g434594434622%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g434593434619%_ _%$%g434594434622%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g434593434619%_ _%$%g434594434622%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g434593434619%_
                                                      _%$%g434594434622%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g434593434619%_
                                              _%$%g434594434622%_))))))
                               (declare (not safe))
                               (_%$%g434592434718%_ _%kont434590%_)))))
                      (let* ((_%__match437225437226%_
                              (lambda (_%$%hd434560434724%_
                                       _%$%tl434561434726%_
                                       _%$%hd434562434731%_
                                       _%$%tl434563434733%_
                                       _%$%hd434564434736%_
                                       _%$%tl434565434738%_
                                       _%$%hd434566434743%_
                                       _%$%tl434567434745%_
                                       _%$%hd434568434750%_
                                       _%$%tl434569434752%_)
                                (let ((_%name434729%_ _%$%hd434560434724%_)
                                      (_%kont434741%_ _%$%hd434564434736%_)
                                      (_%assert434748%_ _%$%hd434566434743%_)
                                      (_%bind434755%_ _%$%hd434568434750%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E434558434584%_)))))
                             (_%__match437219437220%_
                              (lambda (_%$%hd434560434724%_
                                       _%$%tl434561434726%_
                                       _%$%hd434562434731%_
                                       _%$%tl434563434733%_
                                       _%$%hd434564434736%_
                                       _%$%tl434565434738%_
                                       _%$%hd434566434743%_
                                       _%$%tl434567434745%_)
                                (let ((_%name434729%_ _%$%hd434560434724%_)
                                      (_%kont434741%_ _%$%hd434564434736%_)
                                      (_%assert434748%_ _%$%hd434566434743%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E434558434584%_)))))
                             (_%__match437213437214%_
                              (lambda (_%$%hd434560434724%_
                                       _%$%tl434561434726%_
                                       _%$%hd434562434731%_
                                       _%$%tl434563434733%_
                                       _%$%hd434564434736%_
                                       _%$%tl434565434738%_)
                                (let ((_%name434729%_ _%$%hd434560434724%_)
                                      (_%kont434741%_ _%$%hd434564434736%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E434558434584%_)))))
                             (_%__match437207437208%_
                              (lambda (_%$%hd434560434724%_
                                       _%$%tl434561434726%_
                                       _%$%hd434562434731%_
                                       _%$%tl434563434733%_)
                                (let ((_%name434729%_ _%$%hd434560434724%_))
                                  (declare (not safe))
                                  (_%$%E434558434584%_))))
                             (_%__match437203437204%_
                              (lambda (_%$%hd434560434724%_
                                       _%$%tl434561434726%_
                                       _%$%hd434562434731%_
                                       _%$%tl434563434733%_)
                                (let ((_%name434729%_ _%$%hd434560434724%_))
                                  (declare (not safe))
                                  (_%$%E434558434584%_))))
                             (_%__match437197437198%_
                              (lambda (_%$%hd434560434724%_
                                       _%$%tl434561434726%_)
                                (let ((_%name434729%_ _%$%hd434560434724%_))
                                  (declare (not safe))
                                  (_%$%E434558434584%_)))))
                        (if (pair? _%$%block434555434580%_)
                            (let ((_%$%tl434572434843%_
                                   (##cdr _%$%block434555434580%_))
                                  (_%$%hd434571434841%_
                                   (##car _%$%block434555434580%_)))
                              (if (pair? _%$%tl434572434843%_)
                                  (let ((_%$%tl434574434850%_
                                         (##cdr _%$%tl434572434843%_))
                                        (_%$%hd434573434848%_
                                         (##car _%$%tl434572434843%_)))
                                    (if (##eq? _%$%hd434573434848%_ 'restart:)
                                        (if (pair? _%$%tl434574434850%_)
                                            (let ((_%$%tl434576434855%_
                                                   (##cdr _%$%tl434574434850%_))
                                                  (_%$%hd434575434853%_
                                                   (##car _%$%tl434574434850%_)))
                                              (if (pair? _%$%tl434576434855%_)
                                                  (let ((_%$%tl434578434862%_
                                                         (##cdr _%$%tl434576434855%_))
                                                        (_%$%hd434577434860%_
                                                         (##car _%$%tl434576434855%_)))
                                                    (if (null? _%$%tl434578434862%_)
                                                        (let ((_%name434846%_
                                                               _%$%hd434571434841%_)
                                                              (_%kont434858%_
                                                               _%$%hd434575434853%_)
                                                              (_%assert434865%_
                                                               _%$%hd434577434860%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K434570434838%_
                                                             _%assert434865%_
                                                             _%kont434858%_
                                                             _%name434846%_)))
                                                        (_%__match437203437204%_
                                                         _%$%hd434571434841%_
                                                         _%$%tl434572434843%_
                                                         _%$%hd434573434848%_
                                                         _%$%tl434574434850%_)))
                                                  (_%__match437203437204%_
                                                   _%$%hd434571434841%_
                                                   _%$%tl434572434843%_
                                                   _%$%hd434573434848%_
                                                   _%$%tl434574434850%_)))
                                            (_%__match437203437204%_
                                             _%$%hd434571434841%_
                                             _%$%tl434572434843%_
                                             _%$%hd434573434848%_
                                             _%$%tl434574434850%_))
                                        (if (##eq? _%$%hd434573434848%_
                                                   'continue:)
                                            (if (pair? _%$%tl434574434850%_)
                                                (let ((_%$%tl434565434738%_
                                                       (##cdr _%$%tl434574434850%_))
                                                      (_%$%hd434564434736%_
                                                       (##car _%$%tl434574434850%_)))
                                                  (if (pair? _%$%tl434565434738%_)
                                                      (let ((_%$%tl434567434745%_
                                                             (##cdr _%$%tl434565434738%_))
                                                            (_%$%hd434566434743%_
                                                             (##car _%$%tl434565434738%_)))
                                                        (if (pair? _%$%tl434567434745%_)
                                                            (let ((_%$%tl434569434752%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl434567434745%_))
                          (_%$%hd434568434750%_ (##car _%$%tl434567434745%_)))
                      (if (null? _%$%tl434569434752%_)
                          (let ((_%name434729%_ _%$%hd434571434841%_)
                                (_%kont434741%_ _%$%hd434564434736%_)
                                (_%assert434748%_ _%$%hd434566434743%_)
                                (_%bind434755%_ _%$%hd434568434750%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K434559434721%_
                               _%bind434755%_
                               _%assert434748%_
                               _%kont434741%_
                               _%name434729%_)))
                          (_%__match437225437226%_
                           _%$%hd434571434841%_
                           _%$%tl434572434843%_
                           _%$%hd434573434848%_
                           _%$%tl434574434850%_
                           _%$%hd434564434736%_
                           _%$%tl434565434738%_
                           _%$%hd434566434743%_
                           _%$%tl434567434745%_
                           _%$%hd434568434750%_
                           _%$%tl434569434752%_)))
                    (_%__match437219437220%_
                     _%$%hd434571434841%_
                     _%$%tl434572434843%_
                     _%$%hd434573434848%_
                     _%$%tl434574434850%_
                     _%$%hd434564434736%_
                     _%$%tl434565434738%_
                     _%$%hd434566434743%_
                     _%$%tl434567434745%_)))
              (_%__match437213437214%_
               _%$%hd434571434841%_
               _%$%tl434572434843%_
               _%$%hd434573434848%_
               _%$%tl434574434850%_
               _%$%hd434564434736%_
               _%$%tl434565434738%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match437207437208%_
                                                 _%$%hd434571434841%_
                                                 _%$%tl434572434843%_
                                                 _%$%hd434573434848%_
                                                 _%$%tl434574434850%_))
                                            (_%__match437203437204%_
                                             _%$%hd434571434841%_
                                             _%$%tl434572434843%_
                                             _%$%hd434573434848%_
                                             _%$%tl434574434850%_))))
                                  (_%__match437197437198%_
                                   _%$%hd434571434841%_
                                   _%$%tl434572434843%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E434558434584%_)))))))))
          (if (pair? _%$%rest434494434502%_)
              (let ((_%$%hd434499434870%_ (##car _%$%rest434494434502%_))
                    (_%$%tl434500434872%_ (##cdr _%$%rest434494434502%_)))
                (let* ((_%block434875%_ _%$%hd434499434870%_)
                       (_%rest434877%_ _%$%tl434500434872%_))
                  (declare (not safe))
                  (_%$%K434498434867%_ _%rest434877%_ _%block434875%_)))
              (let () (declare (not safe)) (_%$%else434496434550%_)))))))
  (define gxc#optimize-match-block
    (lambda (_%body429047%_ _%assert429048%_ _%bind429049%_ _%blocks429050%_)
      (letrec* ((_%env-assert429285%_ '())
                (_%env-type429286%_ '())
                (_%env-bind429287%_ '())
                (_%prefix-only?429288%_
                 (let ((_%context434483%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-annotation-optimizer))))
                   (if (pair? _%context434483%_)
                       (let ((_%$e434485%_
                              (eq? (##car _%context434483%_) '@syntax-case)))
                         (if _%$e434485%_
                             _%$e434485%_
                             (memq '@match:prefix _%context434483%_)))
                       '#f)))
                (_%block-index429289%_
                 (map (lambda (_%block434481%_)
                        (cons (let ((__tmp439887 (car _%block434481%_)))
                                (##fast-call
                                 gxc#identifier-symbol
                                 __tmp439887))
                              _%block434481%_))
                      _%blocks429050%_))
                (_%inline-cache429290%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%do-assert429291%_
                 (lambda (_%assert434405%_ _%K434406%_)
                   (if (pair? _%assert434405%_)
                       (let _%lp434408%_ ((_%rest434410%_ _%assert434405%_)
                                          (_%env-assert434411%_
                                           _%env-assert429285%_)
                                          (_%env-type434412%_
                                           _%env-type429286%_))
                         (let* ((_%$%rest434413434421%_ _%rest434410%_)
                                (_%$%else434415434429%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%do-assert!429297%_
                                      _%env-assert434411%_
                                      _%env-type434412%_
                                      _%K434406%_))))
                                (_%$%K434417434469%_
                                 (lambda (_%rest434432%_ _%assert434433%_)
                                   (let* ((_%$%assert434434434441%_
                                           _%assert434433%_)
                                          (_%$%E434436434444%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%assert434434434441%_
                                                      '([expr . val])))
                                             '#!void))
                                          (_%$%K434437434457%_
                                           (lambda (_%val434447%_
                                                    _%expr434448%_)
                                             (let* ((_%sexpr434450%_
                                                     (gxc#apply-generate-runtime-repr
                                                      _%expr434448%_))
                                                    (_%env-assert434452%_
                                                     (cons (cons _%sexpr434450%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%val434447%_)
                   _%env-assert434411%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%env-type434454%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%fold-assert-type429293%_
                                                        _%expr434448%_
                                                        _%val434447%_
                                                        _%env-type434412%_))))
                                               (declare (not safe))
                                               (_%lp434408%_
                                                _%rest434432%_
                                                _%env-assert434452%_
                                                _%env-type434454%_)))))
                                     (if (pair? _%$%assert434434434441%_)
                                         (let ((_%$%hd434438434460%_
                                                (##car _%$%assert434434434441%_))
                                               (_%$%tl434439434462%_
                                                (##cdr _%$%assert434434434441%_)))
                                           (let* ((_%expr434465%_
                                                   _%$%hd434438434460%_)
                                                  (_%val434467%_
                                                   _%$%tl434439434462%_))
                                             (declare (not safe))
                                             (_%$%K434437434457%_
                                              _%val434467%_
                                              _%expr434465%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E434436434444%_)))))))
                           (if (pair? _%$%rest434413434421%_)
                               (let ((_%$%hd434418434472%_
                                      (##car _%$%rest434413434421%_))
                                     (_%$%tl434419434474%_
                                      (##cdr _%$%rest434413434421%_)))
                                 (let* ((_%assert434477%_ _%$%hd434418434472%_)
                                        (_%rest434479%_ _%$%tl434419434474%_))
                                   (declare (not safe))
                                   (_%$%K434417434469%_
                                    _%rest434479%_
                                    _%assert434477%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else434415434429%_)))))
                       (_%K434406%_))))
                (_%predicate-type429292%_
                 (lambda (_%id434350%_)
                   (let* ((_%sym434352%_
                           (let ()
                             (##fast-call gxc#identifier-symbol _%id434350%_)))
                          (_%$e434354%_ _%sym434352%_))
                     (let ((_%$%default434356434387%_
                            (lambda ()
                              (let* ((_%$%g434359434366%_
                                      (let ()
                                        (##fast-call
                                         gxc#optimizer-resolve-type
                                         _%sym434352%_)))
                                     (_%$%else434361434374%_ (lambda () '#f))
                                     (_%$%K434363434379%_
                                      (lambda (_%t434377%_)
                                        (let ((__tmp439888
                                               (list 'predicate-type
                                                     _%id434350%_)))
                                          (##fast-call
                                           gxc#optimizer-resolve-class
                                           __tmp439888
                                           _%t434377%_)))))
                                (if (##structure-instance-of?
                                     _%$%g434359434366%_
                                     'gxc#!predicate::t)
                                    (let* ((_%$%e434364434382%_
                                            (##unchecked-structure-ref
                                             _%$%g434359434366%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%t434385%_ _%$%e434364434382%_))
                                      (declare (not safe))
                                      (_%$%K434363434379%_ _%t434385%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else434361434374%_))))))
                           (_%$%table434357434389%_
                            '#(#f
                               (##box? . 3)
                               #f
                               (##pair? . 0)
                               #f
                               (gx#stx-vector? . 7)
                               (gx#identifier? . 4)
                               #f
                               #f
                               #f
                               (vector? . 2)
                               #f
                               #f
                               #f
                               #f
                               #f
                               (null? . 1)
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-pair? . 5)
                               #f
                               (gx#stx-null? . 6)
                               #f
                               #f
                               #f
                               (##vector? . 2)
                               #f
                               (pair? . 0)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-datum? . 9)
                               (box? . 3)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (##null? . 1)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-box? . 8)
                               #f
                               #f
                               #f)))
                       (if (symbol? _%$e434354%_)
                           (let* ((_%h434392%_ (##symbol-hash _%$e434354%_))
                                  (_%ix434395%_ (##fxmodulo _%h434392%_ '63))
                                  (_%q434398%_
                                   (##vector-ref
                                    _%$%table434357434389%_
                                    _%ix434395%_)))
                             (if _%q434398%_
                                 (if (eq? (##car _%q434398%_) _%$e434354%_)
                                     (let ((_%x434402%_ (##cdr _%q434398%_)))
                                       (if (##fx< _%x434402%_ '5)
                                           (if (##fx< _%x434402%_ '2)
                                               (if (##fx= _%x434402%_ '0)
                                                   'pair
                                                   'null)
                                               (if (##fx= _%x434402%_ '2)
                                                   'vector
                                                   (if (##fx= _%x434402%_ '3)
                                                       'box
                                                       'identifier)))
                                           (if (##fx< _%x434402%_ '7)
                                               (if (##fx= _%x434402%_ '5)
                                                   'stx-pair
                                                   'stx-null)
                                               (if (##fx= _%x434402%_ '7)
                                                   'stx-vector
                                                   (if (##fx= _%x434402%_ '8)
                                                       'stx-box
                                                       'stx-datum)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%default434356434387%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%default434356434387%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%default434356434387%_)))))))
                (_%fold-assert-type429293%_
                 (lambda (_%expr433296%_ _%val433297%_ _%env433298%_)
                   (let* ((_%__stx437322437323%_ _%expr433296%_)
                          (_%$%g433306433485%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx437322437323%_)))))
                     (let ((_%__kont437324437325%_
                            (lambda (_%$%g433308434318%_ _%$%g433309434319%_)
                              (let ((_%$e434341%_
                                     (let ()
                                       (declare (not safe))
                                       (_%predicate-type429292%_
                                        _%$%g433309434319%_))))
                                (if _%$e434341%_
                                    (let ((_%t434344%_ _%$e434341%_))
                                      (cons (cons _%$%g433308434318%_
                                                  (cons _%t434344%_
                                                        (cons _%val433297%_
                                                              '())))
                                            _%env433298%_))
                                    _%env433298%_))))
                           (_%__kont437326437327%_
                            (lambda (_%$%g433331434007%_
                                     _%$%g433332434008%_
                                     _%$%g433333434009%_)
                              (let ((_%$e434034%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g433333434009%_))))
                                (if (or (eq? '##fx= _%$e434034%_)
                                        (eq? 'fx= _%$e434034%_))
                                    (let* ((_%__stx437228437229%_
                                            _%$%g433332434008%_)
                                           (_%$%g434041434070%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx437228437229%_)))))
                                      (let ((_%__kont437230437231%_
                                             (lambda (_%$%g434043434138%_
                                                      _%$%g434044434139%_)
                                               (let ((_%$e434164%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%countf-symbol429294%_
                                                         _%$%g434044434139%_))))
                                                 (if _%$e434164%_
                                                     (let ((_%sym434167%_
                                                            _%$e434164%_))
                                                       (cons (cons _%$%g434043434138%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym434167%_
                                 (cons (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g433331434007%_))
                                       (cons _%val433297%_ '()))))
                     _%env433298%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%env433298%_))))
                                            (_%__kont437232437233%_
                                             (lambda () _%env433298%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx437228437229%_))
                                            (let ((_%$%e434045434082%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx437228437229%_))))
                                              (let ((_%$%tl434047434087%_
                                                     (##cdr _%$%e434045434082%_))
                                                    (_%$%hd434046434085%_
                                                     (##car _%$%e434045434082%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd434046434085%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#call
                                                           _%$%hd434046434085%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl434047434087%_))
                                                            (let ((_%$%e434048434090%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl434047434087%_))))
                      (let ((_%$%tl434050434095%_ (##cdr _%$%e434048434090%_))
                            (_%$%hd434049434093%_ (##car _%$%e434048434090%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd434049434093%_))
                            (let ((_%$%e434051434098%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd434049434093%_))))
                              (let ((_%$%tl434053434103%_
                                     (##cdr _%$%e434051434098%_))
                                    (_%$%hd434052434101%_
                                     (##car _%$%e434051434098%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd434052434101%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd434052434101%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl434053434103%_))
                                            (let ((_%$%e434054434106%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl434053434103%_))))
                                              (let ((_%$%tl434056434111%_
                                                     (##cdr _%$%e434054434106%_))
                                                    (_%$%hd434055434109%_
                                                     (##car _%$%e434054434106%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl434056434111%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl434050434095%_))
                                                        (let ((_%$%e434057434114%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl434050434095%_))))
                  (let ((_%$%tl434059434119%_ (##cdr _%$%e434057434114%_))
                        (_%$%hd434058434117%_ (##car _%$%e434057434114%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd434058434117%_))
                        (let ((_%$%e434060434122%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd434058434117%_))))
                          (let ((_%$%tl434062434127%_
                                 (##cdr _%$%e434060434122%_))
                                (_%$%hd434061434125%_
                                 (##car _%$%e434060434122%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd434061434125%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#ref
                                       _%$%hd434061434125%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl434062434127%_))
                                        (let ((_%$%e434063434130%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl434062434127%_))))
                                          (let ((_%$%tl434065434135%_
                                                 (##cdr _%$%e434063434130%_))
                                                (_%$%hd434064434133%_
                                                 (##car _%$%e434063434130%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl434065434135%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl434059434119%_))
                                                    (_%__kont437230437231%_
                                                     _%$%hd434064434133%_
                                                     _%$%hd434055434109%_)
                                                    (_%__kont437232437233%_))
                                                (_%__kont437232437233%_))))
                                        (_%__kont437232437233%_))
                                    (_%__kont437232437233%_))
                                (_%__kont437232437233%_))))
                        (_%__kont437232437233%_))))
                (_%__kont437232437233%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont437232437233%_))))
                                            (_%__kont437232437233%_))
                                        (_%__kont437232437233%_))
                                    (_%__kont437232437233%_))))
                            (_%__kont437232437233%_))))
                    (_%__kont437232437233%_))
                (_%__kont437232437233%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont437232437233%_))))
                                            (_%__kont437232437233%_))))
                                    (if (or (eq? '##eq? _%$e434034%_)
                                            (eq? 'eq? _%$e434034%_)
                                            (eq? '##eqv? _%$e434034%_)
                                            (eq? 'eqv? _%$e434034%_)
                                            (eq? '##equal? _%$e434034%_)
                                            (eq? 'equal? _%$e434034%_)
                                            (eq? 'gx#free-identifier=?
                                                 _%$e434034%_)
                                            (eq? 'gx#stx-eq? _%$e434034%_))
                                        (let* ((_%sym434196%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%eqf-symbol429295%_
                                                   _%$e434034%_)))
                                               (_%__stx437296437297%_
                                                _%$%g433332434008%_)
                                               (_%$%g434199434212%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx437296437297%_)))))
                                          (let ((_%__kont437298437299%_
                                                 (lambda (_%$%g434201434240%_)
                                                   (cons (cons _%$%g434201434240%_
                                                               (cons _%sym434196%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%g433331434007%_))
                                   (cons _%val433297%_ '()))))
                 _%env433298%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont437300437301%_
                                                 (lambda () _%env433298%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%__stx437296437297%_))
                                                (let ((_%$%e434202434224%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%__stx437296437297%_))))
                                                  (let ((_%$%tl434204434229%_
                                                         (##cdr _%$%e434202434224%_))
                                                        (_%$%hd434203434227%_
                                                         (##car _%$%e434202434224%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd434203434227%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd434203434227%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl434204434229%_))
                        (let ((_%$%e434205434232%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl434204434229%_))))
                          (let ((_%$%tl434207434237%_
                                 (##cdr _%$%e434205434232%_))
                                (_%$%hd434206434235%_
                                 (##car _%$%e434205434232%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl434207434237%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont437298437299%_
                                   _%$%hd434206434235%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont437300437301%_)))))
                        (let () (declare (not safe)) (_%__kont437300437301%_)))
                    (let () (declare (not safe)) (_%__kont437300437301%_)))
                (let () (declare (not safe)) (_%__kont437300437301%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont437300437301%_)))))
                                        _%env433298%_)))))
                           (_%__kont437328437329%_
                            (lambda (_%$%g433358433911%_
                                     _%$%g433359433912%_
                                     _%$%g433360433913%_)
                              (let ((__tmp439889
                                     (cons (let ()
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              '%#call))
                                           (cons (cons (let ()
                                                         (##fast-call
                                                          gx#datum->syntax__0
                                                          '#f
                                                          '%#ref))
                                                       (cons _%$%g433360433913%_
                                                             '()))
                                                 (cons _%$%g433358433911%_
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#quote))
                           (cons _%$%g433359433912%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type429293%_
                                 __tmp439889
                                 _%val433297%_
                                 _%env433298%_))))
                           (_%__kont437330437331%_
                            (lambda (_%$%g433385433801%_
                                     _%$%g433386433802%_
                                     _%$%g433387433803%_)
                              (let ((_%$e433832%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g433387433803%_))))
                                (if (or (eq? 'gx#free-identifier=?
                                             _%$e433832%_)
                                        (eq? 'gx#stx-eq? _%$e433832%_))
                                    (let ((_%sym433840%_
                                           (let ()
                                             (declare (not safe))
                                             (_%eqf-symbol429295%_
                                              _%$e433832%_))))
                                      (cons (cons _%$%g433386433802%_
                                                  (cons _%sym433840%_
                                                        (cons _%$%g433385433801%_
                                                              (cons _%val433297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%env433298%_))
                                    _%env433298%_))))
                           (_%__kont437332437333%_
                            (lambda (_%$%g433418433685%_
                                     _%$%g433419433686%_
                                     _%$%g433420433687%_)
                              (let ((__tmp439890
                                     (cons (let ()
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              '%#call))
                                           (cons (cons (let ()
                                                         (##fast-call
                                                          gx#datum->syntax__0
                                                          '#f
                                                          '%#ref))
                                                       (cons _%$%g433420433687%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (##fast-call
                                                                gx#datum->syntax__0
                                                                '#f
                                                                '%#ref))
                                                             (cons _%$%g433418433685%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons (cons (let ()
                             (##fast-call
                              gx#datum->syntax__0
                              '#f
                              '%#quote-syntax))
                           (cons _%$%g433419433686%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type429293%_
                                 __tmp439890
                                 _%val433297%_
                                 _%env433298%_))))
                           (_%__kont437334437335%_
                            (lambda (_%$%g433451433569%_
                                     _%$%g433452433570%_
                                     _%$%g433453433571%_)
                              (let ((__tmp439891
                                     (let ()
                                       (##fast-call
                                        gxc#apply-expression-subst__%
                                        '#f
                                        _%$%g433453433571%_
                                        _%$%g433451433569%_
                                        _%$%g433452433570%_))))
                                (declare (not safe))
                                (_%fold-assert-type429293%_
                                 __tmp439891
                                 _%val433297%_
                                 _%env433298%_))))
                           (_%__kont437336437337%_ (lambda () _%env433298%_)))
                       (let* ((_%__match437721437722%_
                               (lambda (_%$%e433454433497%_
                                        _%$%hd433455433500%_
                                        _%$%tl433456433502%_
                                        _%$%e433457433505%_
                                        _%$%hd433458433508%_
                                        _%$%tl433459433510%_
                                        _%$%e433460433513%_
                                        _%$%hd433461433516%_
                                        _%$%tl433462433518%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd433461433516%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl433462433518%_))
                                         (let ((_%$%e433463433521%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl433462433518%_))))
                                           (let ((_%$%tl433465433526%_
                                                  (##cdr _%$%e433463433521%_))
                                                 (_%$%hd433464433524%_
                                                  (##car _%$%e433463433521%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd433464433524%_))
                                                 (let ((_%$%e433466433529%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd433464433524%_))))
                                                   (let ((_%$%tl433468433534%_
                                                          (##cdr _%$%e433466433529%_))
                                                         (_%$%hd433467433532%_
                                                          (##car _%$%e433466433529%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl433468433534%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl433465433526%_))
                                                             (let ((_%$%e433469433537%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl433465433526%_))))
                       (let ((_%$%tl433471433542%_ (##cdr _%$%e433469433537%_))
                             (_%$%hd433470433540%_
                              (##car _%$%e433469433537%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl433471433542%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl433459433510%_))
                                 (let ((_%$%e433472433545%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl433459433510%_))))
                                   (let ((_%$%tl433474433550%_
                                          (##cdr _%$%e433472433545%_))
                                         (_%$%hd433473433548%_
                                          (##car _%$%e433472433545%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd433473433548%_))
                                         (let ((_%$%e433475433553%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd433473433548%_))))
                                           (let ((_%$%tl433477433558%_
                                                  (##cdr _%$%e433475433553%_))
                                                 (_%$%hd433476433556%_
                                                  (##car _%$%e433475433553%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd433476433556%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#ref
                                                        _%$%hd433476433556%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl433477433558%_))
                                                         (let ((_%$%e433478433561%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl433477433558%_))))
                   (let ((_%$%tl433480433566%_ (##cdr _%$%e433478433561%_))
                         (_%$%hd433479433564%_ (##car _%$%e433478433561%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl433480433566%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl433474433550%_))
                             (_%__kont437334437335%_
                              _%$%hd433479433564%_
                              _%$%hd433470433540%_
                              _%$%hd433467433532%_)
                             (_%__kont437336437337%_))
                         (_%__kont437336437337%_))))
                 (_%__kont437336437337%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont437336437337%_))
                                                 (_%__kont437336437337%_))))
                                         (_%__kont437336437337%_))))
                                 (_%__kont437336437337%_))
                             (_%__kont437336437337%_))))
                     (_%__kont437336437337%_))
                 (_%__kont437336437337%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont437336437337%_))))
                                         (_%__kont437336437337%_))
                                     (_%__kont437336437337%_))))
                              (_%__match437661437662%_
                               (lambda (_%$%e433421433605%_
                                        _%$%hd433422433608%_
                                        _%$%tl433423433610%_
                                        _%$%e433424433613%_
                                        _%$%hd433425433616%_
                                        _%$%tl433426433618%_
                                        _%$%e433427433621%_
                                        _%$%hd433428433624%_
                                        _%$%tl433429433626%_
                                        _%$%e433430433629%_
                                        _%$%hd433431433632%_
                                        _%$%tl433432433634%_
                                        _%$%e433433433637%_
                                        _%$%hd433434433640%_
                                        _%$%tl433435433642%_
                                        _%$%e433436433645%_
                                        _%$%hd433437433648%_
                                        _%$%tl433438433650%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#quote-syntax
                                        _%$%hd433437433648%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl433438433650%_))
                                         (let ((_%$%e433439433653%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl433438433650%_))))
                                           (let ((_%$%tl433441433658%_
                                                  (##cdr _%$%e433439433653%_))
                                                 (_%$%hd433440433656%_
                                                  (##car _%$%e433439433653%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl433441433658%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl433435433642%_))
                                                     (let ((_%$%e433442433661%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl433435433642%_))))
                                                       (let ((_%$%tl433444433666%_
                                                              (##cdr _%$%e433442433661%_))
                                                             (_%$%hd433443433664%_
                                                              (##car _%$%e433442433661%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd433443433664%_))
                                                             (let ((_%$%e433445433669%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd433443433664%_))))
                       (let ((_%$%tl433447433674%_ (##cdr _%$%e433445433669%_))
                             (_%$%hd433446433672%_
                              (##car _%$%e433445433669%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd433446433672%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd433446433672%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl433447433674%_))
                                     (let ((_%$%e433448433677%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl433447433674%_))))
                                       (let ((_%$%tl433450433682%_
                                              (##cdr _%$%e433448433677%_))
                                             (_%$%hd433449433680%_
                                              (##car _%$%e433448433677%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl433450433682%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl433444433666%_))
                                                 (_%__kont437332437333%_
                                                  _%$%hd433449433680%_
                                                  _%$%hd433440433656%_
                                                  _%$%hd433431433632%_)
                                                 (_%__kont437336437337%_))
                                             (_%__kont437336437337%_))))
                                     (_%__kont437336437337%_))
                                 (_%__kont437336437337%_))
                             (_%__kont437336437337%_))))
                     (_%__kont437336437337%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont437336437337%_))
                                                 (_%__kont437336437337%_))))
                                         (_%__kont437336437337%_))
                                     (_%__kont437336437337%_))))
                              (_%__match437577437578%_
                               (lambda (_%$%e433388433721%_
                                        _%$%hd433389433724%_
                                        _%$%tl433390433726%_
                                        _%$%e433391433729%_
                                        _%$%hd433392433732%_
                                        _%$%tl433393433734%_
                                        _%$%e433394433737%_
                                        _%$%hd433395433740%_
                                        _%$%tl433396433742%_
                                        _%$%e433397433745%_
                                        _%$%hd433398433748%_
                                        _%$%tl433399433750%_
                                        _%$%e433400433753%_
                                        _%$%hd433401433756%_
                                        _%$%tl433402433758%_
                                        _%$%e433403433761%_
                                        _%$%hd433404433764%_
                                        _%$%tl433405433766%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd433404433764%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl433405433766%_))
                                         (let ((_%$%e433406433769%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl433405433766%_))))
                                           (let ((_%$%tl433408433774%_
                                                  (##cdr _%$%e433406433769%_))
                                                 (_%$%hd433407433772%_
                                                  (##car _%$%e433406433769%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl433408433774%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl433402433758%_))
                                                     (let ((_%$%e433409433777%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl433402433758%_))))
                                                       (let ((_%$%tl433411433782%_
                                                              (##cdr _%$%e433409433777%_))
                                                             (_%$%hd433410433780%_
                                                              (##car _%$%e433409433777%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd433410433780%_))
                                                             (let ((_%$%e433412433785%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd433410433780%_))))
                       (let ((_%$%tl433414433790%_ (##cdr _%$%e433412433785%_))
                             (_%$%hd433413433788%_
                              (##car _%$%e433412433785%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd433413433788%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#quote-syntax
                                    _%$%hd433413433788%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl433414433790%_))
                                     (let ((_%$%e433415433793%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl433414433790%_))))
                                       (let ((_%$%tl433417433798%_
                                              (##cdr _%$%e433415433793%_))
                                             (_%$%hd433416433796%_
                                              (##car _%$%e433415433793%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl433417433798%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl433411433782%_))
                                                 (_%__kont437330437331%_
                                                  _%$%hd433416433796%_
                                                  _%$%hd433407433772%_
                                                  _%$%hd433398433748%_)
                                                 (_%__kont437336437337%_))
                                             (_%__kont437336437337%_))))
                                     (_%__kont437336437337%_))
                                 (_%__kont437336437337%_))
                             (_%__kont437336437337%_))))
                     (_%__kont437336437337%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont437336437337%_))
                                                 (_%__kont437336437337%_))))
                                         (_%__kont437336437337%_))
                                     (_%__match437661437662%_
                                      _%$%e433388433721%_
                                      _%$%hd433389433724%_
                                      _%$%tl433390433726%_
                                      _%$%e433391433729%_
                                      _%$%hd433392433732%_
                                      _%$%tl433393433734%_
                                      _%$%e433394433737%_
                                      _%$%hd433395433740%_
                                      _%$%tl433396433742%_
                                      _%$%e433397433745%_
                                      _%$%hd433398433748%_
                                      _%$%tl433399433750%_
                                      _%$%e433400433753%_
                                      _%$%hd433401433756%_
                                      _%$%tl433402433758%_
                                      _%$%e433403433761%_
                                      _%$%hd433404433764%_
                                      _%$%tl433405433766%_))))
                              (_%__match437503437504%_
                               (lambda (_%$%e433361433847%_
                                        _%$%hd433362433850%_
                                        _%$%tl433363433852%_
                                        _%$%e433364433855%_
                                        _%$%hd433365433858%_
                                        _%$%tl433366433860%_
                                        _%$%e433367433863%_
                                        _%$%hd433368433866%_
                                        _%$%tl433369433868%_
                                        _%$%e433370433871%_
                                        _%$%hd433371433874%_
                                        _%$%tl433372433876%_
                                        _%$%e433373433879%_
                                        _%$%hd433374433882%_
                                        _%$%tl433375433884%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd433374433882%_))
                                     (let ((_%$%e433376433887%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd433374433882%_))))
                                       (let ((_%$%tl433378433892%_
                                              (##cdr _%$%e433376433887%_))
                                             (_%$%hd433377433890%_
                                              (##car _%$%e433376433887%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd433377433890%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#quote
                                                    _%$%hd433377433890%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl433378433892%_))
                                                     (let ((_%$%e433379433895%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl433378433892%_))))
                                                       (let ((_%$%tl433381433900%_
                                                              (##cdr _%$%e433379433895%_))
                                                             (_%$%hd433380433898%_
                                                              (##car _%$%e433379433895%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl433381433900%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl433375433884%_))
                         (let ((_%$%e433382433903%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl433375433884%_))))
                           (let ((_%$%tl433384433908%_
                                  (##cdr _%$%e433382433903%_))
                                 (_%$%hd433383433906%_
                                  (##car _%$%e433382433903%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl433384433908%_))
                                 (_%__kont437328437329%_
                                  _%$%hd433383433906%_
                                  _%$%hd433380433898%_
                                  _%$%hd433371433874%_)
                                 (_%__kont437336437337%_))))
                         (_%__kont437336437337%_))
                     (_%__kont437336437337%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont437336437337%_))
                                                 (_%__match437577437578%_
                                                  _%$%e433361433847%_
                                                  _%$%hd433362433850%_
                                                  _%$%tl433363433852%_
                                                  _%$%e433364433855%_
                                                  _%$%hd433365433858%_
                                                  _%$%tl433366433860%_
                                                  _%$%e433367433863%_
                                                  _%$%hd433368433866%_
                                                  _%$%tl433369433868%_
                                                  _%$%e433370433871%_
                                                  _%$%hd433371433874%_
                                                  _%$%tl433372433876%_
                                                  _%$%e433373433879%_
                                                  _%$%hd433374433882%_
                                                  _%$%tl433375433884%_
                                                  _%$%e433376433887%_
                                                  _%$%hd433377433890%_
                                                  _%$%tl433378433892%_))
                                             (_%__kont437336437337%_))))
                                     (_%__kont437336437337%_))))
                              (_%__match437437437438%_
                               (lambda (_%$%e433334433943%_
                                        _%$%hd433335433946%_
                                        _%$%tl433336433948%_
                                        _%$%e433337433951%_
                                        _%$%hd433338433954%_
                                        _%$%tl433339433956%_
                                        _%$%e433340433959%_
                                        _%$%hd433341433962%_
                                        _%$%tl433342433964%_
                                        _%$%e433343433967%_
                                        _%$%hd433344433970%_
                                        _%$%tl433345433972%_
                                        _%$%e433346433975%_
                                        _%$%hd433347433978%_
                                        _%$%tl433348433980%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl433348433980%_))
                                     (let ((_%$%e433349433983%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl433348433980%_))))
                                       (let ((_%$%tl433351433988%_
                                              (##cdr _%$%e433349433983%_))
                                             (_%$%hd433350433986%_
                                              (##car _%$%e433349433983%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd433350433986%_))
                                             (let ((_%$%e433352433991%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd433350433986%_))))
                                               (let ((_%$%tl433354433996%_
                                                      (##cdr _%$%e433352433991%_))
                                                     (_%$%hd433353433994%_
                                                      (##car _%$%e433352433991%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd433353433994%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd433353433994%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl433354433996%_))
                                                             (let ((_%$%e433355433999%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl433354433996%_))))
                       (let ((_%$%tl433357434004%_ (##cdr _%$%e433355433999%_))
                             (_%$%hd433356434002%_
                              (##car _%$%e433355433999%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl433357434004%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl433351433988%_))
                                 (_%__kont437326437327%_
                                  _%$%hd433356434002%_
                                  _%$%hd433347433978%_
                                  _%$%hd433344433970%_)
                                 (_%__match437503437504%_
                                  _%$%e433334433943%_
                                  _%$%hd433335433946%_
                                  _%$%tl433336433948%_
                                  _%$%e433337433951%_
                                  _%$%hd433338433954%_
                                  _%$%tl433339433956%_
                                  _%$%e433340433959%_
                                  _%$%hd433341433962%_
                                  _%$%tl433342433964%_
                                  _%$%e433343433967%_
                                  _%$%hd433344433970%_
                                  _%$%tl433345433972%_
                                  _%$%e433346433975%_
                                  _%$%hd433347433978%_
                                  _%$%tl433348433980%_))
                             (_%__match437503437504%_
                              _%$%e433334433943%_
                              _%$%hd433335433946%_
                              _%$%tl433336433948%_
                              _%$%e433337433951%_
                              _%$%hd433338433954%_
                              _%$%tl433339433956%_
                              _%$%e433340433959%_
                              _%$%hd433341433962%_
                              _%$%tl433342433964%_
                              _%$%e433343433967%_
                              _%$%hd433344433970%_
                              _%$%tl433345433972%_
                              _%$%e433346433975%_
                              _%$%hd433347433978%_
                              _%$%tl433348433980%_))))
                     (_%__match437503437504%_
                      _%$%e433334433943%_
                      _%$%hd433335433946%_
                      _%$%tl433336433948%_
                      _%$%e433337433951%_
                      _%$%hd433338433954%_
                      _%$%tl433339433956%_
                      _%$%e433340433959%_
                      _%$%hd433341433962%_
                      _%$%tl433342433964%_
                      _%$%e433343433967%_
                      _%$%hd433344433970%_
                      _%$%tl433345433972%_
                      _%$%e433346433975%_
                      _%$%hd433347433978%_
                      _%$%tl433348433980%_))
                 (_%__match437503437504%_
                  _%$%e433334433943%_
                  _%$%hd433335433946%_
                  _%$%tl433336433948%_
                  _%$%e433337433951%_
                  _%$%hd433338433954%_
                  _%$%tl433339433956%_
                  _%$%e433340433959%_
                  _%$%hd433341433962%_
                  _%$%tl433342433964%_
                  _%$%e433343433967%_
                  _%$%hd433344433970%_
                  _%$%tl433345433972%_
                  _%$%e433346433975%_
                  _%$%hd433347433978%_
                  _%$%tl433348433980%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match437503437504%_
                                                      _%$%e433334433943%_
                                                      _%$%hd433335433946%_
                                                      _%$%tl433336433948%_
                                                      _%$%e433337433951%_
                                                      _%$%hd433338433954%_
                                                      _%$%tl433339433956%_
                                                      _%$%e433340433959%_
                                                      _%$%hd433341433962%_
                                                      _%$%tl433342433964%_
                                                      _%$%e433343433967%_
                                                      _%$%hd433344433970%_
                                                      _%$%tl433345433972%_
                                                      _%$%e433346433975%_
                                                      _%$%hd433347433978%_
                                                      _%$%tl433348433980%_))))
                                             (_%__match437503437504%_
                                              _%$%e433334433943%_
                                              _%$%hd433335433946%_
                                              _%$%tl433336433948%_
                                              _%$%e433337433951%_
                                              _%$%hd433338433954%_
                                              _%$%tl433339433956%_
                                              _%$%e433340433959%_
                                              _%$%hd433341433962%_
                                              _%$%tl433342433964%_
                                              _%$%e433343433967%_
                                              _%$%hd433344433970%_
                                              _%$%tl433345433972%_
                                              _%$%e433346433975%_
                                              _%$%hd433347433978%_
                                              _%$%tl433348433980%_))))
                                     (_%__match437503437504%_
                                      _%$%e433334433943%_
                                      _%$%hd433335433946%_
                                      _%$%tl433336433948%_
                                      _%$%e433337433951%_
                                      _%$%hd433338433954%_
                                      _%$%tl433339433956%_
                                      _%$%e433340433959%_
                                      _%$%hd433341433962%_
                                      _%$%tl433342433964%_
                                      _%$%e433343433967%_
                                      _%$%hd433344433970%_
                                      _%$%tl433345433972%_
                                      _%$%e433346433975%_
                                      _%$%hd433347433978%_
                                      _%$%tl433348433980%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx437322437323%_))
                             (let ((_%$%e433310434262%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx437322437323%_))))
                               (let ((_%$%tl433312434267%_
                                      (##cdr _%$%e433310434262%_))
                                     (_%$%hd433311434265%_
                                      (##car _%$%e433310434262%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd433311434265%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd433311434265%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl433312434267%_))
                                             (let ((_%$%e433313434270%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl433312434267%_))))
                                               (let ((_%$%tl433315434275%_
                                                      (##cdr _%$%e433313434270%_))
                                                     (_%$%hd433314434273%_
                                                      (##car _%$%e433313434270%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd433314434273%_))
                                                     (let ((_%$%e433316434278%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd433314434273%_))))
                                                       (let ((_%$%tl433318434283%_
                                                              (##cdr _%$%e433316434278%_))
                                                             (_%$%hd433317434281%_
                                                              (##car _%$%e433316434278%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd433317434281%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd433317434281%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl433318434283%_))
                             (let ((_%$%e433319434286%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl433318434283%_))))
                               (let ((_%$%tl433321434291%_
                                      (##cdr _%$%e433319434286%_))
                                     (_%$%hd433320434289%_
                                      (##car _%$%e433319434286%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl433321434291%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl433315434275%_))
                                         (let ((_%$%e433322434294%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl433315434275%_))))
                                           (let ((_%$%tl433324434299%_
                                                  (##cdr _%$%e433322434294%_))
                                                 (_%$%hd433323434297%_
                                                  (##car _%$%e433322434294%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd433323434297%_))
                                                 (let ((_%$%e433325434302%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd433323434297%_))))
                                                   (let ((_%$%tl433327434307%_
                                                          (##cdr _%$%e433325434302%_))
                                                         (_%$%hd433326434305%_
                                                          (##car _%$%e433325434302%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd433326434305%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd433326434305%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl433327434307%_))
                         (let ((_%$%e433328434310%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl433327434307%_))))
                           (let ((_%$%tl433330434315%_
                                  (##cdr _%$%e433328434310%_))
                                 (_%$%hd433329434313%_
                                  (##car _%$%e433328434310%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl433330434315%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl433324434299%_))
                                     (_%__kont437324437325%_
                                      _%$%hd433329434313%_
                                      _%$%hd433320434289%_)
                                     (_%__match437437437438%_
                                      _%$%e433310434262%_
                                      _%$%hd433311434265%_
                                      _%$%tl433312434267%_
                                      _%$%e433313434270%_
                                      _%$%hd433314434273%_
                                      _%$%tl433315434275%_
                                      _%$%e433316434278%_
                                      _%$%hd433317434281%_
                                      _%$%tl433318434283%_
                                      _%$%e433319434286%_
                                      _%$%hd433320434289%_
                                      _%$%tl433321434291%_
                                      _%$%e433322434294%_
                                      _%$%hd433323434297%_
                                      _%$%tl433324434299%_))
                                 (_%__match437437437438%_
                                  _%$%e433310434262%_
                                  _%$%hd433311434265%_
                                  _%$%tl433312434267%_
                                  _%$%e433313434270%_
                                  _%$%hd433314434273%_
                                  _%$%tl433315434275%_
                                  _%$%e433316434278%_
                                  _%$%hd433317434281%_
                                  _%$%tl433318434283%_
                                  _%$%e433319434286%_
                                  _%$%hd433320434289%_
                                  _%$%tl433321434291%_
                                  _%$%e433322434294%_
                                  _%$%hd433323434297%_
                                  _%$%tl433324434299%_))))
                         (_%__match437437437438%_
                          _%$%e433310434262%_
                          _%$%hd433311434265%_
                          _%$%tl433312434267%_
                          _%$%e433313434270%_
                          _%$%hd433314434273%_
                          _%$%tl433315434275%_
                          _%$%e433316434278%_
                          _%$%hd433317434281%_
                          _%$%tl433318434283%_
                          _%$%e433319434286%_
                          _%$%hd433320434289%_
                          _%$%tl433321434291%_
                          _%$%e433322434294%_
                          _%$%hd433323434297%_
                          _%$%tl433324434299%_))
                     (_%__match437437437438%_
                      _%$%e433310434262%_
                      _%$%hd433311434265%_
                      _%$%tl433312434267%_
                      _%$%e433313434270%_
                      _%$%hd433314434273%_
                      _%$%tl433315434275%_
                      _%$%e433316434278%_
                      _%$%hd433317434281%_
                      _%$%tl433318434283%_
                      _%$%e433319434286%_
                      _%$%hd433320434289%_
                      _%$%tl433321434291%_
                      _%$%e433322434294%_
                      _%$%hd433323434297%_
                      _%$%tl433324434299%_))
                 (_%__match437437437438%_
                  _%$%e433310434262%_
                  _%$%hd433311434265%_
                  _%$%tl433312434267%_
                  _%$%e433313434270%_
                  _%$%hd433314434273%_
                  _%$%tl433315434275%_
                  _%$%e433316434278%_
                  _%$%hd433317434281%_
                  _%$%tl433318434283%_
                  _%$%e433319434286%_
                  _%$%hd433320434289%_
                  _%$%tl433321434291%_
                  _%$%e433322434294%_
                  _%$%hd433323434297%_
                  _%$%tl433324434299%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match437437437438%_
                                                  _%$%e433310434262%_
                                                  _%$%hd433311434265%_
                                                  _%$%tl433312434267%_
                                                  _%$%e433313434270%_
                                                  _%$%hd433314434273%_
                                                  _%$%tl433315434275%_
                                                  _%$%e433316434278%_
                                                  _%$%hd433317434281%_
                                                  _%$%tl433318434283%_
                                                  _%$%e433319434286%_
                                                  _%$%hd433320434289%_
                                                  _%$%tl433321434291%_
                                                  _%$%e433322434294%_
                                                  _%$%hd433323434297%_
                                                  _%$%tl433324434299%_))))
                                         (_%__kont437336437337%_))
                                     (_%__kont437336437337%_))))
                             (_%__kont437336437337%_))
                         (_%__match437721437722%_
                          _%$%e433310434262%_
                          _%$%hd433311434265%_
                          _%$%tl433312434267%_
                          _%$%e433313434270%_
                          _%$%hd433314434273%_
                          _%$%tl433315434275%_
                          _%$%e433316434278%_
                          _%$%hd433317434281%_
                          _%$%tl433318434283%_))
                     (_%__kont437336437337%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont437336437337%_))))
                                             (_%__kont437336437337%_))
                                         (_%__kont437336437337%_))
                                     (_%__kont437336437337%_))))
                             (_%__kont437336437337%_)))))))
                (_%countf-symbol429294%_
                 (lambda (_%id433288%_)
                   (let ((_%$e433290%_
                          (let ()
                            (##fast-call gxc#identifier-symbol _%id433288%_))))
                     (if (or (eq? '##vector-length _%$e433290%_)
                             (eq? 'vector-length _%$e433290%_))
                         'vector-length
                         (if (eq? 'values-count _%$e433290%_)
                             'values-count
                             '#f)))))
                (_%eqf-symbol429295%_
                 (lambda (_%sym433274%_)
                   (let ((_%$e433276%_ _%sym433274%_))
                     (if (or (eq? '##eq? _%$e433276%_) (eq? 'eq? _%$e433276%_))
                         'eq?
                         (if (or (eq? '##eqv? _%$e433276%_)
                                 (eq? 'eqv? _%$e433276%_))
                             'eqv?
                             (if (or (eq? '##equal? _%$e433276%_)
                                     (eq? 'equal? _%$e433276%_))
                                 'equal?
                                 (if (eq? 'gx#free-identifier=? _%$e433276%_)
                                     'free-identifier=?
                                     (if (eq? 'gx#stx-eq? _%$e433276%_)
                                         'stx-eq?
                                         '#f))))))))
                (_%eqf-symbol?429296%_
                 (lambda (_%sym433257%_)
                   (let ((_%$e433259%_ _%sym433257%_))
                     (if (or (eq? 'eq? _%$e433259%_)
                             (eq? 'eqv? _%$e433259%_)
                             (eq? 'equal? _%$e433259%_)
                             (eq? 'free-identifier=? _%$e433259%_)
                             (eq? 'stx-eq? _%$e433259%_))
                         '#t
                         '#f))))
                (_%do-assert!429297%_
                 (lambda (_%assert433248%_ _%type433249%_ _%K433250%_)
                   (let ((_%unwind-assert433252%_ _%env-assert429285%_)
                         (_%unwind-type433253%_ _%env-type429286%_))
                     (set! _%env-assert429285%_ _%assert433248%_)
                     (set! _%env-type429286%_ _%type433249%_)
                     (let ((_%val433255%_ (_%K433250%_)))
                       (set! _%env-assert429285%_ _%unwind-assert433252%_)
                       (set! _%env-type429286%_ _%unwind-type433253%_)
                       _%val433255%_))))
                (_%do-bind429298%_
                 (lambda (_%bind433245%_ _%K433246%_)
                   (if (pair? _%bind433245%_)
                       (let ((__tmp439892
                              (let ()
                                (declare (not safe))
                                (_%fold-bind-env429299%_
                                 _%bind433245%_
                                 _%env-bind429287%_))))
                         (declare (not safe))
                         (_%do-bind!429300%_ __tmp439892 _%K433246%_))
                       (_%K433246%_))))
                (_%fold-bind-env429299%_
                 (lambda (_%bind433175%_ _%env433176%_)
                   (let _%lp433178%_ ((_%rest433180%_ _%bind433175%_)
                                      (_%env433181%_ _%env433176%_))
                     (let* ((_%$%rest433182433190%_ _%rest433180%_)
                            (_%$%else433184433198%_ (lambda () _%env433181%_))
                            (_%$%K433186433233%_
                             (lambda (_%rest433201%_ _%bind433202%_)
                               (let* ((_%$%bind433203433210%_ _%bind433202%_)
                                      (_%$%E433205433213%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind433203433210%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K433206433221%_
                                       (lambda (_%expr433216%_ _%id433217%_)
                                         (let* ((_%sexpr433219%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr433216%_))
                                                (__tmp439893
                                                 (cons (cons _%sexpr433219%_
                                                             _%id433217%_)
                                                       _%env433181%_)))
                                           (declare (not safe))
                                           (_%lp433178%_
                                            _%rest433201%_
                                            __tmp439893)))))
                                 (if (pair? _%$%bind433203433210%_)
                                     (let ((_%$%hd433207433224%_
                                            (##car _%$%bind433203433210%_))
                                           (_%$%tl433208433226%_
                                            (##cdr _%$%bind433203433210%_)))
                                       (let* ((_%id433229%_
                                               _%$%hd433207433224%_)
                                              (_%expr433231%_
                                               _%$%tl433208433226%_))
                                         (declare (not safe))
                                         (_%$%K433206433221%_
                                          _%expr433231%_
                                          _%id433229%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E433205433213%_)))))))
                       (if (pair? _%$%rest433182433190%_)
                           (let ((_%$%hd433187433236%_
                                  (##car _%$%rest433182433190%_))
                                 (_%$%tl433188433238%_
                                  (##cdr _%$%rest433182433190%_)))
                             (let* ((_%bind433241%_ _%$%hd433187433236%_)
                                    (_%rest433243%_ _%$%tl433188433238%_))
                               (declare (not safe))
                               (_%$%K433186433233%_
                                _%rest433243%_
                                _%bind433241%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else433184433198%_)))))))
                (_%do-bind!429300%_
                 (lambda (_%env433168%_ _%K433169%_)
                   (let ((_%unwind433171%_ _%env-bind429287%_))
                     (set! _%env-bind429287%_ _%env433168%_)
                     (let ((_%val433173%_ (_%K433169%_)))
                       (set! _%env-bind429287%_ _%unwind433171%_)
                       _%val433173%_))))
                (_%do-splice!429301%_
                 (lambda (_%K433162%_)
                   (let ((_%unwind433164%_ _%prefix-only?429288%_))
                     (set! _%prefix-only?429288%_ '#t)
                     (let ((_%val433166%_ (_%K433162%_)))
                       (set! _%prefix-only?429288%_ _%unwind433164%_)
                       _%val433166%_))))
                (_%optimize-e429302%_
                 (lambda (_%expr432372%_)
                   (let* ((_%__stx437774437775%_ _%expr432372%_)
                          (_%$%g432379432552%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx437774437775%_)))))
                     (let ((_%__kont437776437777%_
                            (lambda (_%$%g432381433134%_
                                     _%$%g432382433135%_
                                     _%$%g432383433136%_)
                              (let ((_%$e433153%_
                                     (let ()
                                       (declare (not safe))
                                       (_%assert-e429305%_
                                        _%$%g432383433136%_))))
                                (if (eq? '#t _%$e433153%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%optimize-e429302%_
                                       _%$%g432382433135%_))
                                    (if (eq? '#f _%$e433153%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%optimize-e429302%_
                                           _%$%g432381433134%_))
                                        (let ((_%K433156%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-t__0__436721436722%_
                                                  _%$%g432382433135%_
                                                  _%$%g432383433136%_)))
                                              (_%E433157%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-f__436723436724%_
                                                  _%$%g432381433134%_
                                                  _%$%g432383433136%_))))
                                          (if (equal? (gxc#apply-generate-runtime-repr
                                                       _%K433156%_)
                                                      (gxc#apply-generate-runtime-repr
                                                       _%E433157%_))
                                              _%K433156%_
                                              (cons '%#if
                                                    (cons _%$%g432383433136%_
                                                          (cons _%K433156%_
                                                                (cons _%E433157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont437778437779%_
                            (lambda (_%$%g432396433063%_ _%$%g432397433064%_)
                              (let ((_%$e433084%_
                                     (let ()
                                       (declare (not safe))
                                       (_%lookup-block429310%_
                                        _%$%g432397433064%_))))
                                (if _%$e433084%_
                                    (let ((_%block433087%_ _%$e433084%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%nonlinear-block?429312%_
                                             _%block433087%_))
                                          _%expr432372%_
                                          (let ((__tmp439894
                                                 (let ((__tmp439895
                                                        (let ((__tmp439896
                                                               (lambda (_%$%g433088433091%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g433089433093%_)
                         (cons _%$%g433088433091%_ _%$%g433089433093%_))))
                  (##fast-call foldr__0 __tmp439896 '() _%$%g432396433063%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%inline-block429311%_
                                                    _%block433087%_
                                                    __tmp439895))))
                                            (declare (not safe))
                                            (_%optimize-e429302%_
                                             __tmp439894))))
                                    _%expr432372%_))))
                           (_%__kont437782437783%_
                            (lambda (_%$%g432425432955%_
                                     _%$%g432426432956%_
                                     _%$%g432427432957%_)
                              (let ((_%body432976%_
                                     (let ()
                                       (declare (not safe))
                                       (_%optimize-e429302%_
                                        _%$%g432425432955%_))))
                                (cons '%#let-values
                                      (cons (begin
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-check-splice-targets
                                                 _%$%g432426432956%_
                                                 _%$%g432427432957%_))
                                              (let ((__tmp439897
                                                     (lambda (_%$%g432977432981%_
                                                              _%$%g432978432983%_
                                                              _%$%g432979432985%_)
                                                       (cons (cons (cons _%$%g432978432983%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons _%$%g432977432981%_ '()))
                                 '()))
                     _%$%g432979432985%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 foldr__1
                                                 __tmp439897
                                                 '()
                                                 _%$%g432426432956%_
                                                 _%$%g432427432957%_)))
                                            (cons _%body432976%_ '()))))))
                           (_%__kont437786437787%_
                            (lambda (_%$%g432463432827%_
                                     _%$%g432464432828%_
                                     _%$%g432465432829%_)
                              (let ((__tmp439898
                                     (map cons
                                          (let ((__tmp439899
                                                 (lambda (_%$%g432847432850%_
                                                          _%$%g432848432852%_)
                                                   (cons _%$%g432847432850%_
                                                         _%$%g432848432852%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp439899
                                             '()
                                             _%$%g432465432829%_))
                                          (let ((__tmp439900
                                                 (lambda (_%$%g432854432857%_
                                                          _%$%g432855432859%_)
                                                   (cons _%$%g432854432857%_
                                                         _%$%g432855432859%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp439900
                                             '()
                                             _%$%g432464432828%_)))))
                                (declare (not safe))
                                (_%bind-e__0__436729436730%_
                                 __tmp439898
                                 _%$%g432463432827%_))))
                           (_%__kont437790437791%_
                            (lambda (_%$%g432495432688%_
                                     _%$%g432496432689%_
                                     _%$%g432497432690%_
                                     _%$%g432498432691%_
                                     _%$%g432499432692%_)
                              (let ((__tmp439901
                                     (lambda ()
                                       (let ((_%expr432734%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-e429302%_
                                                 _%$%g432497432690%_))))
                                         (cons '%#letrec-values
                                               (cons (cons (cons (cons _%$%g432499432692%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (cons '%#lambda
                                     (cons (let ((__tmp439902
                                                  (lambda (_%$%g432735432738%_
                                                           _%$%g432736432740%_)
                                                    (cons _%$%g432735432738%_
                                                          _%$%g432736432740%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp439902
                                              '()
                                              _%$%g432498432691%_))
                                           (cons _%expr432734%_ '())))
                               '()))
                   (let ((__tmp439903
                          (lambda (_%$%g432742432745%_ _%$%g432743432747%_)
                            (cons _%$%g432742432745%_ _%$%g432743432747%_))))
                     (##fast-call
                      foldr__0
                      __tmp439903
                      '()
                      _%$%g432496432689%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g432495432688%_
                                                           '())))))))
                                (declare (not safe))
                                (_%do-splice!429301%_ __tmp439901))))
                           (_%__kont437796437797%_ (lambda () _%expr432372%_)))
                       (let* ((_%__match437983437984%_
                               (lambda (_%$%e432500432564%_
                                        _%$%hd432501432567%_
                                        _%$%tl432502432569%_
                                        _%$%e432503432572%_
                                        _%$%hd432504432575%_
                                        _%$%tl432505432577%_
                                        _%$%e432506432580%_
                                        _%$%hd432507432583%_
                                        _%$%tl432508432585%_
                                        _%$%e432509432588%_
                                        _%$%hd432510432591%_
                                        _%$%tl432511432593%_
                                        _%$%e432512432596%_
                                        _%$%hd432513432599%_
                                        _%$%tl432514432601%_
                                        _%$%e432515432604%_
                                        _%$%hd432516432607%_
                                        _%$%tl432517432609%_
                                        _%$%e432518432612%_
                                        _%$%hd432519432615%_
                                        _%$%tl432520432617%_
                                        _%$%e432521432620%_
                                        _%$%hd432522432623%_
                                        _%$%tl432523432625%_
                                        _%__splice437792437793%_
                                        _%$%target432524432628%_
                                        _%$%tl432526432630%_)
                                 (letrec ((_%$%loop432527432633%_
                                           (lambda (_%$%hd432525432636%_
                                                    _%$%id432531432638%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd432525432636%_))
                                                 (let ((_%$%e432528432640%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd432525432636%_))))
                                                   (let ((_%$%lp-tl432530432645%_
                                                          (##cdr _%$%e432528432640%_))
                                                         (_%$%lp-hd432529432643%_
                                                          (##car _%$%e432528432640%_)))
                                                     (let ((__tmp439904
                                                            (cons _%$%lp-hd432529432643%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%id432531432638%_)))
               (declare (not safe))
               (_%$%loop432527432633%_ _%$%lp-tl432530432645%_ __tmp439904))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id432532432648%_
                                                        (reverse _%$%id432531432638%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl432523432625%_))
                                                       (let ((_%$%e432533432650%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl432523432625%_))))
                 (let ((_%$%tl432535432655%_ (##cdr _%$%e432533432650%_))
                       (_%$%hd432534432653%_ (##car _%$%e432533432650%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl432535432655%_))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl432517432609%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl432508432585%_))
                               (let ((_%__splice437794437795%_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice->vector
                                         _%$%tl432508432585%_
                                         '0))))
                                 (let ((_%$%tl432538432660%_
                                        (##vector-ref
                                         _%__splice437794437795%_
                                         '1))
                                       (_%$%target432536432658%_
                                        (##vector-ref
                                         _%__splice437794437795%_
                                         '0)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl432538432660%_))
                                       (letrec ((_%$%loop432539432663%_
                                                 (lambda (_%$%hd432537432666%_
                                                          _%$%bind432543432668%_)
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd432537432666%_))
                                                       (let ((_%$%e432540432670%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd432537432666%_))))
                 (let ((_%$%lp-tl432542432675%_ (##cdr _%$%e432540432670%_))
                       (_%$%lp-hd432541432673%_ (##car _%$%e432540432670%_)))
                   (let ((__tmp439905
                          (cons _%$%lp-hd432541432673%_
                                _%$%bind432543432668%_)))
                     (declare (not safe))
                     (_%$%loop432539432663%_
                      _%$%lp-tl432542432675%_
                      __tmp439905))))
               (let ((_%$%bind432544432678%_ (reverse _%$%bind432543432668%_)))
                 (if (let () (##fast-call gx#stx-pair? _%$%tl432505432577%_))
                     (let ((_%$%e432545432680%_
                            (let ()
                              (##fast-call gx#stx-e _%$%tl432505432577%_))))
                       (let ((_%$%tl432547432685%_ (##cdr _%$%e432545432680%_))
                             (_%$%hd432546432683%_
                              (##car _%$%e432545432680%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl432547432685%_))
                             (_%__kont437790437791%_
                              _%$%hd432546432683%_
                              _%$%bind432544432678%_
                              _%$%hd432534432653%_
                              _%$%id432532432648%_
                              _%$%hd432513432599%_)
                             (_%__kont437796437797%_))))
                     (_%__kont437796437797%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop432539432663%_
                                            _%$%target432536432658%_
                                            '())))
                                       (_%__kont437796437797%_))))
                               (_%__kont437796437797%_))
                           (_%__kont437796437797%_))
                       (_%__kont437796437797%_))))
               (_%__kont437796437797%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop432527432633%_
                                      _%$%target432524432628%_
                                      '())))))
                              (_%__match437925437926%_
                               (lambda (_%$%e432500432564%_
                                        _%$%hd432501432567%_
                                        _%$%tl432502432569%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#letrec-values
                                        _%$%hd432501432567%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl432502432569%_))
                                         (let ((_%$%e432503432572%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl432502432569%_))))
                                           (let ((_%$%tl432505432577%_
                                                  (##cdr _%$%e432503432572%_))
                                                 (_%$%hd432504432575%_
                                                  (##car _%$%e432503432572%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd432504432575%_))
                                                 (let ((_%$%e432506432580%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd432504432575%_))))
                                                   (let ((_%$%tl432508432585%_
                                                          (##cdr _%$%e432506432580%_))
                                                         (_%$%hd432507432583%_
                                                          (##car _%$%e432506432580%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd432507432583%_))
                                                         (let ((_%$%e432509432588%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd432507432583%_))))
                   (let ((_%$%tl432511432593%_ (##cdr _%$%e432509432588%_))
                         (_%$%hd432510432591%_ (##car _%$%e432509432588%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd432510432591%_))
                         (let ((_%$%e432512432596%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd432510432591%_))))
                           (let ((_%$%tl432514432601%_
                                  (##cdr _%$%e432512432596%_))
                                 (_%$%hd432513432599%_
                                  (##car _%$%e432512432596%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl432514432601%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl432511432593%_))
                                     (let ((_%$%e432515432604%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl432511432593%_))))
                                       (let ((_%$%tl432517432609%_
                                              (##cdr _%$%e432515432604%_))
                                             (_%$%hd432516432607%_
                                              (##car _%$%e432515432604%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd432516432607%_))
                                             (let ((_%$%e432518432612%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd432516432607%_))))
                                               (let ((_%$%tl432520432617%_
                                                      (##cdr _%$%e432518432612%_))
                                                     (_%$%hd432519432615%_
                                                      (##car _%$%e432518432612%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd432519432615%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#lambda
                                                            _%$%hd432519432615%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl432520432617%_))
                                                             (let ((_%$%e432521432620%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl432520432617%_))))
                       (let ((_%$%tl432523432625%_ (##cdr _%$%e432521432620%_))
                             (_%$%hd432522432623%_
                              (##car _%$%e432521432620%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair/null?
                                _%$%hd432522432623%_))
                             (let ((_%__splice437792437793%_
                                    (let ()
                                      (##fast-call
                                       gx#syntax-split-splice->vector
                                       _%$%hd432522432623%_
                                       '0))))
                               (let ((_%$%tl432526432630%_
                                      (##vector-ref
                                       _%__splice437792437793%_
                                       '1))
                                     (_%$%target432524432628%_
                                      (##vector-ref
                                       _%__splice437792437793%_
                                       '0)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl432526432630%_))
                                     (_%__match437983437984%_
                                      _%$%e432500432564%_
                                      _%$%hd432501432567%_
                                      _%$%tl432502432569%_
                                      _%$%e432503432572%_
                                      _%$%hd432504432575%_
                                      _%$%tl432505432577%_
                                      _%$%e432506432580%_
                                      _%$%hd432507432583%_
                                      _%$%tl432508432585%_
                                      _%$%e432509432588%_
                                      _%$%hd432510432591%_
                                      _%$%tl432511432593%_
                                      _%$%e432512432596%_
                                      _%$%hd432513432599%_
                                      _%$%tl432514432601%_
                                      _%$%e432515432604%_
                                      _%$%hd432516432607%_
                                      _%$%tl432517432609%_
                                      _%$%e432518432612%_
                                      _%$%hd432519432615%_
                                      _%$%tl432520432617%_
                                      _%$%e432521432620%_
                                      _%$%hd432522432623%_
                                      _%$%tl432523432625%_
                                      _%__splice437792437793%_
                                      _%$%target432524432628%_
                                      _%$%tl432526432630%_)
                                     (_%__kont437796437797%_))))
                             (_%__kont437796437797%_))))
                     (_%__kont437796437797%_))
                 (_%__kont437796437797%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont437796437797%_))))
                                             (_%__kont437796437797%_))))
                                     (_%__kont437796437797%_))
                                 (_%__kont437796437797%_))))
                         (_%__kont437796437797%_))))
                 (_%__kont437796437797%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont437796437797%_))))
                                         (_%__kont437796437797%_))
                                     (_%__kont437796437797%_))))
                              (_%__match437917437918%_
                               (lambda (_%$%e432466432755%_
                                        _%$%hd432467432758%_
                                        _%$%tl432468432760%_
                                        _%$%e432469432763%_
                                        _%$%hd432470432766%_
                                        _%$%tl432471432768%_
                                        _%__splice437788437789%_
                                        _%$%target432472432771%_
                                        _%$%tl432474432773%_)
                                 (letrec ((_%$%loop432475432776%_
                                           (lambda (_%$%hd432473432779%_
                                                    _%$%expr432479432781%_
                                                    _%$%id432480432782%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd432473432779%_))
                                                 (let ((_%$%e432476432784%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd432473432779%_))))
                                                   (let ((_%$%lp-tl432478432789%_
                                                          (##cdr _%$%e432476432784%_))
                                                         (_%$%lp-hd432477432787%_
                                                          (##car _%$%e432476432784%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd432477432787%_))
                                                         (let ((_%$%e432483432792%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd432477432787%_))))
                   (let ((_%$%tl432485432797%_ (##cdr _%$%e432483432792%_))
                         (_%$%hd432484432795%_ (##car _%$%e432483432792%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd432484432795%_))
                         (let ((_%$%e432486432800%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd432484432795%_))))
                           (let ((_%$%tl432488432805%_
                                  (##cdr _%$%e432486432800%_))
                                 (_%$%hd432487432803%_
                                  (##car _%$%e432486432800%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl432488432805%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl432485432797%_))
                                     (let ((_%$%e432489432808%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl432485432797%_))))
                                       (let ((_%$%tl432491432813%_
                                              (##cdr _%$%e432489432808%_))
                                             (_%$%hd432490432811%_
                                              (##car _%$%e432489432808%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl432491432813%_))
                                             (let ((__tmp439907
                                                    (cons _%$%hd432490432811%_
                                                          _%$%expr432479432781%_))
                                                   (__tmp439906
                                                    (cons _%$%hd432487432803%_
                                                          _%$%id432480432782%_)))
                                               (declare (not safe))
                                               (_%$%loop432475432776%_
                                                _%$%lp-tl432478432789%_
                                                __tmp439907
                                                __tmp439906))
                                             (_%__kont437796437797%_))))
                                     (_%__kont437796437797%_))
                                 (_%__kont437796437797%_))))
                         (_%__kont437796437797%_))))
                 (_%__kont437796437797%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id432482432817%_
                                                        (reverse _%$%id432480432782%_))
                                                       (_%$%expr432481432816%_
                                                        (reverse _%$%expr432479432781%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl432471432768%_))
                                                       (let ((_%$%e432492432819%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl432471432768%_))))
                 (let ((_%$%tl432494432824%_ (##cdr _%$%e432492432819%_))
                       (_%$%hd432493432822%_ (##car _%$%e432492432819%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl432494432824%_))
                       (_%__kont437786437787%_
                        _%$%hd432493432822%_
                        _%$%expr432481432816%_
                        _%$%id432482432817%_)
                       (_%__kont437796437797%_))))
               (_%__kont437796437797%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop432475432776%_
                                      _%$%target432472432771%_
                                      '()
                                      '())))))
                              (_%__match437893437894%_
                               (lambda (_%$%e432428432867%_
                                        _%$%hd432429432870%_
                                        _%$%tl432430432872%_
                                        _%$%e432431432875%_
                                        _%$%hd432432432878%_
                                        _%$%tl432433432880%_
                                        _%__splice437784437785%_
                                        _%$%target432434432883%_
                                        _%$%tl432436432885%_)
                                 (letrec ((_%$%loop432437432888%_
                                           (lambda (_%$%hd432435432891%_
                                                    _%$%xid432441432893%_
                                                    _%$%id432442432894%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd432435432891%_))
                                                 (let ((_%$%e432438432896%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd432435432891%_))))
                                                   (let ((_%$%lp-tl432440432901%_
                                                          (##cdr _%$%e432438432896%_))
                                                         (_%$%lp-hd432439432899%_
                                                          (##car _%$%e432438432896%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd432439432899%_))
                                                         (let ((_%$%e432445432904%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd432439432899%_))))
                   (let ((_%$%tl432447432909%_ (##cdr _%$%e432445432904%_))
                         (_%$%hd432446432907%_ (##car _%$%e432445432904%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd432446432907%_))
                         (let ((_%$%e432448432912%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd432446432907%_))))
                           (let ((_%$%tl432450432917%_
                                  (##cdr _%$%e432448432912%_))
                                 (_%$%hd432449432915%_
                                  (##car _%$%e432448432912%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl432450432917%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl432447432909%_))
                                     (let ((_%$%e432451432920%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl432447432909%_))))
                                       (let ((_%$%tl432453432925%_
                                              (##cdr _%$%e432451432920%_))
                                             (_%$%hd432452432923%_
                                              (##car _%$%e432451432920%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd432452432923%_))
                                             (let ((_%$%e432454432928%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd432452432923%_))))
                                               (let ((_%$%tl432456432933%_
                                                      (##cdr _%$%e432454432928%_))
                                                     (_%$%hd432455432931%_
                                                      (##car _%$%e432454432928%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd432455432931%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd432455432931%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl432456432933%_))
                                                             (let ((_%$%e432457432936%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl432456432933%_))))
                       (let ((_%$%tl432459432941%_ (##cdr _%$%e432457432936%_))
                             (_%$%hd432458432939%_
                              (##car _%$%e432457432936%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl432459432941%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl432453432925%_))
                                 (let ((__tmp439909
                                        (cons _%$%hd432458432939%_
                                              _%$%xid432441432893%_))
                                       (__tmp439908
                                        (cons _%$%hd432449432915%_
                                              _%$%id432442432894%_)))
                                   (declare (not safe))
                                   (_%$%loop432437432888%_
                                    _%$%lp-tl432440432901%_
                                    __tmp439909
                                    __tmp439908))
                                 (_%__match437917437918%_
                                  _%$%e432428432867%_
                                  _%$%hd432429432870%_
                                  _%$%tl432430432872%_
                                  _%$%e432431432875%_
                                  _%$%hd432432432878%_
                                  _%$%tl432433432880%_
                                  _%__splice437784437785%_
                                  _%$%target432434432883%_
                                  _%$%tl432436432885%_))
                             (_%__match437917437918%_
                              _%$%e432428432867%_
                              _%$%hd432429432870%_
                              _%$%tl432430432872%_
                              _%$%e432431432875%_
                              _%$%hd432432432878%_
                              _%$%tl432433432880%_
                              _%__splice437784437785%_
                              _%$%target432434432883%_
                              _%$%tl432436432885%_))))
                     (_%__match437917437918%_
                      _%$%e432428432867%_
                      _%$%hd432429432870%_
                      _%$%tl432430432872%_
                      _%$%e432431432875%_
                      _%$%hd432432432878%_
                      _%$%tl432433432880%_
                      _%__splice437784437785%_
                      _%$%target432434432883%_
                      _%$%tl432436432885%_))
                 (_%__match437917437918%_
                  _%$%e432428432867%_
                  _%$%hd432429432870%_
                  _%$%tl432430432872%_
                  _%$%e432431432875%_
                  _%$%hd432432432878%_
                  _%$%tl432433432880%_
                  _%__splice437784437785%_
                  _%$%target432434432883%_
                  _%$%tl432436432885%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match437917437918%_
                                                      _%$%e432428432867%_
                                                      _%$%hd432429432870%_
                                                      _%$%tl432430432872%_
                                                      _%$%e432431432875%_
                                                      _%$%hd432432432878%_
                                                      _%$%tl432433432880%_
                                                      _%__splice437784437785%_
                                                      _%$%target432434432883%_
                                                      _%$%tl432436432885%_))))
                                             (_%__match437917437918%_
                                              _%$%e432428432867%_
                                              _%$%hd432429432870%_
                                              _%$%tl432430432872%_
                                              _%$%e432431432875%_
                                              _%$%hd432432432878%_
                                              _%$%tl432433432880%_
                                              _%__splice437784437785%_
                                              _%$%target432434432883%_
                                              _%$%tl432436432885%_))))
                                     (_%__match437917437918%_
                                      _%$%e432428432867%_
                                      _%$%hd432429432870%_
                                      _%$%tl432430432872%_
                                      _%$%e432431432875%_
                                      _%$%hd432432432878%_
                                      _%$%tl432433432880%_
                                      _%__splice437784437785%_
                                      _%$%target432434432883%_
                                      _%$%tl432436432885%_))
                                 (_%__match437917437918%_
                                  _%$%e432428432867%_
                                  _%$%hd432429432870%_
                                  _%$%tl432430432872%_
                                  _%$%e432431432875%_
                                  _%$%hd432432432878%_
                                  _%$%tl432433432880%_
                                  _%__splice437784437785%_
                                  _%$%target432434432883%_
                                  _%$%tl432436432885%_))))
                         (_%__match437917437918%_
                          _%$%e432428432867%_
                          _%$%hd432429432870%_
                          _%$%tl432430432872%_
                          _%$%e432431432875%_
                          _%$%hd432432432878%_
                          _%$%tl432433432880%_
                          _%__splice437784437785%_
                          _%$%target432434432883%_
                          _%$%tl432436432885%_))))
                 (_%__match437917437918%_
                  _%$%e432428432867%_
                  _%$%hd432429432870%_
                  _%$%tl432430432872%_
                  _%$%e432431432875%_
                  _%$%hd432432432878%_
                  _%$%tl432433432880%_
                  _%__splice437784437785%_
                  _%$%target432434432883%_
                  _%$%tl432436432885%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id432444432945%_
                                                        (reverse _%$%id432442432894%_))
                                                       (_%$%xid432443432944%_
                                                        (reverse _%$%xid432441432893%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl432433432880%_))
                                                       (let ((_%$%e432460432947%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl432433432880%_))))
                 (let ((_%$%tl432462432952%_ (##cdr _%$%e432460432947%_))
                       (_%$%hd432461432950%_ (##car _%$%e432460432947%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl432462432952%_))
                       (_%__kont437782437783%_
                        _%$%hd432461432950%_
                        _%$%xid432443432944%_
                        _%$%id432444432945%_)
                       (_%__match437917437918%_
                        _%$%e432428432867%_
                        _%$%hd432429432870%_
                        _%$%tl432430432872%_
                        _%$%e432431432875%_
                        _%$%hd432432432878%_
                        _%$%tl432433432880%_
                        _%__splice437784437785%_
                        _%$%target432434432883%_
                        _%$%tl432436432885%_))))
               (_%__match437917437918%_
                _%$%e432428432867%_
                _%$%hd432429432870%_
                _%$%tl432430432872%_
                _%$%e432431432875%_
                _%$%hd432432432878%_
                _%$%tl432433432880%_
                _%__splice437784437785%_
                _%$%target432434432883%_
                _%$%tl432436432885%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop432437432888%_
                                      _%$%target432434432883%_
                                      '()
                                      '())))))
                              (_%__match437877437878%_
                               (lambda (_%$%e432428432867%_
                                        _%$%hd432429432870%_
                                        _%$%tl432430432872%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd432429432870%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl432430432872%_))
                                         (let ((_%$%e432431432875%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl432430432872%_))))
                                           (let ((_%$%tl432433432880%_
                                                  (##cdr _%$%e432431432875%_))
                                                 (_%$%hd432432432878%_
                                                  (##car _%$%e432431432875%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd432432432878%_))
                                                 (let ((_%__splice437784437785%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd432432432878%_
                                                           '0))))
                                                   (let ((_%$%tl432436432885%_
                                                          (##vector-ref
                                                           _%__splice437784437785%_
                                                           '1))
                                                         (_%$%target432434432883%_
                                                          (##vector-ref
                                                           _%__splice437784437785%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl432436432885%_))
                                                         (_%__match437893437894%_
                                                          _%$%e432428432867%_
                                                          _%$%hd432429432870%_
                                                          _%$%tl432430432872%_
                                                          _%$%e432431432875%_
                                                          _%$%hd432432432878%_
                                                          _%$%tl432433432880%_
                                                          _%__splice437784437785%_
                                                          _%$%target432434432883%_
                                                          _%$%tl432436432885%_)
                                                         (_%__kont437796437797%_))))
                                                 (_%__kont437796437797%_))))
                                         (_%__kont437796437797%_))
                                     (_%__match437925437926%_
                                      _%$%e432428432867%_
                                      _%$%hd432429432870%_
                                      _%$%tl432430432872%_))))
                              (_%__match437869437870%_
                               (lambda (_%$%e432398432993%_
                                        _%$%hd432399432996%_
                                        _%$%tl432400432998%_
                                        _%$%e432401433001%_
                                        _%$%hd432402433004%_
                                        _%$%tl432403433006%_
                                        _%$%e432404433009%_
                                        _%$%hd432405433012%_
                                        _%$%tl432406433014%_
                                        _%$%e432407433017%_
                                        _%$%hd432408433020%_
                                        _%$%tl432409433022%_
                                        _%__splice437780437781%_
                                        _%$%target432410433025%_
                                        _%$%tl432412433027%_)
                                 (letrec ((_%$%loop432413433030%_
                                           (lambda (_%$%hd432411433033%_
                                                    _%$%id432417433035%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd432411433033%_))
                                                 (let ((_%$%e432414433037%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd432411433033%_))))
                                                   (let ((_%$%lp-tl432416433042%_
                                                          (##cdr _%$%e432414433037%_))
                                                         (_%$%lp-hd432415433040%_
                                                          (##car _%$%e432414433037%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd432415433040%_))
                                                         (let ((_%$%e432419433045%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd432415433040%_))))
                   (let ((_%$%tl432421433050%_ (##cdr _%$%e432419433045%_))
                         (_%$%hd432420433048%_ (##car _%$%e432419433045%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd432420433048%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd432420433048%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl432421433050%_))
                                 (let ((_%$%e432422433053%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl432421433050%_))))
                                   (let ((_%$%tl432424433058%_
                                          (##cdr _%$%e432422433053%_))
                                         (_%$%hd432423433056%_
                                          (##car _%$%e432422433053%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl432424433058%_))
                                         (let ((__tmp439910
                                                (cons _%$%hd432423433056%_
                                                      _%$%id432417433035%_)))
                                           (declare (not safe))
                                           (_%$%loop432413433030%_
                                            _%$%lp-tl432416433042%_
                                            __tmp439910))
                                         (_%__kont437796437797%_))))
                                 (_%__kont437796437797%_))
                             (_%__kont437796437797%_))
                         (_%__kont437796437797%_))))
                 (_%__kont437796437797%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id432418433061%_
                                                        (reverse _%$%id432417433035%_)))
                                                   (_%__kont437778437779%_
                                                    _%$%id432418433061%_
                                                    _%$%hd432408433020%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop432413433030%_
                                      _%$%target432410433025%_
                                      '())))))
                              (_%__match437835437836%_
                               (lambda (_%$%e432398432993%_
                                        _%$%hd432399432996%_
                                        _%$%tl432400432998%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd432399432996%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl432400432998%_))
                                         (let ((_%$%e432401433001%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl432400432998%_))))
                                           (let ((_%$%tl432403433006%_
                                                  (##cdr _%$%e432401433001%_))
                                                 (_%$%hd432402433004%_
                                                  (##car _%$%e432401433001%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd432402433004%_))
                                                 (let ((_%$%e432404433009%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd432402433004%_))))
                                                   (let ((_%$%tl432406433014%_
                                                          (##cdr _%$%e432404433009%_))
                                                         (_%$%hd432405433012%_
                                                          (##car _%$%e432404433009%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd432405433012%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd432405433012%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl432406433014%_))
                         (let ((_%$%e432407433017%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl432406433014%_))))
                           (let ((_%$%tl432409433022%_
                                  (##cdr _%$%e432407433017%_))
                                 (_%$%hd432408433020%_
                                  (##car _%$%e432407433017%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl432409433022%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair/null?
                                        _%$%tl432403433006%_))
                                     (let ((_%__splice437780437781%_
                                            (let ()
                                              (##fast-call
                                               gx#syntax-split-splice->vector
                                               _%$%tl432403433006%_
                                               '0))))
                                       (let ((_%$%tl432412433027%_
                                              (##vector-ref
                                               _%__splice437780437781%_
                                               '1))
                                             (_%$%target432410433025%_
                                              (##vector-ref
                                               _%__splice437780437781%_
                                               '0)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl432412433027%_))
                                             (_%__match437869437870%_
                                              _%$%e432398432993%_
                                              _%$%hd432399432996%_
                                              _%$%tl432400432998%_
                                              _%$%e432401433001%_
                                              _%$%hd432402433004%_
                                              _%$%tl432403433006%_
                                              _%$%e432404433009%_
                                              _%$%hd432405433012%_
                                              _%$%tl432406433014%_
                                              _%$%e432407433017%_
                                              _%$%hd432408433020%_
                                              _%$%tl432409433022%_
                                              _%__splice437780437781%_
                                              _%$%target432410433025%_
                                              _%$%tl432412433027%_)
                                             (_%__kont437796437797%_))))
                                     (_%__kont437796437797%_))
                                 (_%__kont437796437797%_))))
                         (_%__kont437796437797%_))
                     (_%__kont437796437797%_))
                 (_%__kont437796437797%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont437796437797%_))))
                                         (_%__kont437796437797%_))
                                     (_%__match437877437878%_
                                      _%$%e432398432993%_
                                      _%$%hd432399432996%_
                                      _%$%tl432400432998%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx437774437775%_))
                             (let ((_%$%e432384433102%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx437774437775%_))))
                               (let ((_%$%tl432386433107%_
                                      (##cdr _%$%e432384433102%_))
                                     (_%$%hd432385433105%_
                                      (##car _%$%e432384433102%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd432385433105%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#if
                                            _%$%hd432385433105%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl432386433107%_))
                                             (let ((_%$%e432387433110%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl432386433107%_))))
                                               (let ((_%$%tl432389433115%_
                                                      (##cdr _%$%e432387433110%_))
                                                     (_%$%hd432388433113%_
                                                      (##car _%$%e432387433110%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl432389433115%_))
                                                     (let ((_%$%e432390433118%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl432389433115%_))))
                                                       (let ((_%$%tl432392433123%_
                                                              (##cdr _%$%e432390433118%_))
                                                             (_%$%hd432391433121%_
                                                              (##car _%$%e432390433118%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl432392433123%_))
                                                             (let ((_%$%e432393433126%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl432392433123%_))))
                       (let ((_%$%tl432395433131%_ (##cdr _%$%e432393433126%_))
                             (_%$%hd432394433129%_
                              (##car _%$%e432393433126%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl432395433131%_))
                             (_%__kont437776437777%_
                              _%$%hd432394433129%_
                              _%$%hd432391433121%_
                              _%$%hd432388433113%_)
                             (_%__kont437796437797%_))))
                     (_%__kont437796437797%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont437796437797%_))))
                                             (_%__kont437796437797%_))
                                         (_%__match437835437836%_
                                          _%$%e432384433102%_
                                          _%$%hd432385433105%_
                                          _%$%tl432386433107%_))
                                     (_%__kont437796437797%_))))
                             (_%__kont437796437797%_)))))))
                (_%optimize-t__436719436720%_
                 (lambda (_%expr432355%_ _%test432356%_ _%continue432357%_)
                   (let ((__tmp439912 (cons (cons _%test432356%_ '#t) '()))
                         (__tmp439911
                          (lambda () (_%continue432357%_ _%expr432355%_))))
                     (declare (not safe))
                     (_%do-assert429291%_ __tmp439912 __tmp439911))))
                (_%optimize-t__0__436721436722%_
                 (lambda (_%expr432363%_ _%test432364%_)
                   (let ((_%continue432366%_ _%optimize-e429302%_))
                     (declare (not safe))
                     (_%optimize-t__436719436720%_
                      _%expr432363%_
                      _%test432364%_
                      _%continue432366%_))))
                (_%optimize-t429303%_
                 (lambda (_g439913_
                          _g439914_
                          #!optional
                          (_g439915_ '#!missing-argument))
                   (cond ((##eq? _g439915_ '#!missing-argument)
                          ((lambda (_%expr432363%_ _%test432364%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__0__436721436722%_
                                _%expr432363%_
                                _%test432364%_)))
                           _g439913_
                           _g439914_))
                         (else
                          ((lambda (_%expr432368%_
                                    _%test432369%_
                                    _%continue432370%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__436719436720%_
                                _%expr432368%_
                                _%test432369%_
                                _%continue432370%_)))
                           _g439913_
                           _g439914_
                           _g439915_)))))
                (_%optimize-f__436723436724%_
                 (lambda (_%expr431453%_ _%test431454%_)
                   (let ((__tmp439933
                          (if _%test431454%_
                              (cons (cons _%test431454%_ '#f) '())
                              '()))
                         (__tmp439916
                          (lambda ()
                            (let* ((_%__stx438024438025%_ _%expr431453%_)
                                   (_%$%g431462431635%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx438024438025%_)))))
                              (let ((_%__kont438026438027%_
                                     (lambda (_%$%g431464432209%_
                                              _%$%g431465432210%_)
                                       (let ((_%$e432230%_
                                              (let ()
                                                (declare (not safe))
                                                (_%lookup-block429310%_
                                                 _%$%g431465432210%_))))
                                         (if _%$e432230%_
                                             (let ((_%block432233%_
                                                    _%$e432230%_))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (_%nonlinear-block?429312%_
                                                      _%block432233%_))
                                                   _%expr431453%_
                                                   (let* ((_%inline432242%_
                                                           (let ((__tmp439917
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp439918
                                 (lambda (_%$%g432234432237%_
                                          _%$%g432235432239%_)
                                   (cons _%$%g432234432237%_
                                         _%$%g432235432239%_))))
                            (##fast-call
                             foldr__0
                             __tmp439918
                             '()
                             _%$%g431464432209%_))))
                     (declare (not safe))
                     (_%inline-block429311%_ _%block432233%_ __tmp439917)))
                  (_%__stx437986437987%_ _%inline432242%_)
                  (_%$%g432245432266%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%__stx437986437987%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%__kont437988437989%_
                                                            (lambda (_%$%g432247432310%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g432248432311%_
                             _%$%g432249432312%_)
                      (let ((_%$e432334%_
                             (let ()
                               (declare (not safe))
                               (_%assert-e429305%_ _%$%g432249432312%_))))
                        (if (eq? '#t _%$e432334%_)
                            (if _%prefix-only?429288%_
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__436725436726%_
                                   _%$%g432248432311%_))
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-e429302%_ _%$%g432248432311%_)))
                            (if (eq? '#f _%$e432334%_)
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__436725436726%_
                                   _%$%g432247432310%_))
                                _%expr431453%_)))))
                   (_%__kont437990437991%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%optimize-f__0__436725436726%_ _%inline432242%_)))))
               (if (let () (##fast-call gx#stx-pair? _%__stx437986437987%_))
                   (let ((_%$%e432250432278%_
                          (let ()
                            (##fast-call gx#stx-e _%__stx437986437987%_))))
                     (let ((_%$%tl432252432283%_ (##cdr _%$%e432250432278%_))
                           (_%$%hd432251432281%_ (##car _%$%e432250432278%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd432251432281%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#if
                                  _%$%hd432251432281%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl432252432283%_))
                                   (let ((_%$%e432253432286%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl432252432283%_))))
                                     (let ((_%$%tl432255432291%_
                                            (##cdr _%$%e432253432286%_))
                                           (_%$%hd432254432289%_
                                            (##car _%$%e432253432286%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl432255432291%_))
                                           (let ((_%$%e432256432294%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl432255432291%_))))
                                             (let ((_%$%tl432258432299%_
                                                    (##cdr _%$%e432256432294%_))
                                                   (_%$%hd432257432297%_
                                                    (##car _%$%e432256432294%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl432258432299%_))
                                                   (let ((_%$%e432259432302%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl432258432299%_))))
                                                     (let ((_%$%tl432261432307%_
                                                            (##cdr _%$%e432259432302%_))
                                                           (_%$%hd432260432305%_
                                                            (##car _%$%e432259432302%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl432261432307%_))
                                                           (_%__kont437988437989%_
                                                            _%$%hd432260432305%_
                                                            _%$%hd432257432297%_
                                                            _%$%hd432254432289%_)
                                                           (_%__kont437990437991%_))))
                                                   (_%__kont437990437991%_))))
                                           (_%__kont437990437991%_))))
                                   (_%__kont437990437991%_))
                               (_%__kont437990437991%_))
                           (_%__kont437990437991%_))))
                   (_%__kont437990437991%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%expr431453%_))))
                                    (_%__kont438030438031%_
                                     (lambda (_%$%g431493432109%_
                                              _%$%g431494432110%_
                                              _%$%g431495432111%_)
                                       (let ((_%$e432128%_
                                              (let ()
                                                (declare (not safe))
                                                (_%assert-e429305%_
                                                 _%$%g431495432111%_))))
                                         (if (eq? '#t _%$e432128%_)
                                             (if _%prefix-only?429288%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__436725436726%_
                                                    _%$%g431494432110%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-e429302%_
                                                    _%$%g431494432110%_)))
                                             (if (eq? '#f _%$e432128%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__436725436726%_
                                                    _%$%g431493432109%_))
                                                 (let ((_%K432131%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-t__436719436720%_
                                                           _%$%g431494432110%_
                                                           _%$%g431495432111%_
                                                           _%optimize-f429304%_)))
                                                       (_%E432132%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-f__436723436724%_
                                                           _%$%g431493432109%_
                                                           _%$%g431495432111%_))))
                                                   (if (equal? (gxc#apply-generate-runtime-repr
                                                                _%K432131%_)
                                                               (gxc#apply-generate-runtime-repr
                                                                _%E432132%_))
                                                       _%K432131%_
                                                       (cons '%#if
                                                             (cons _%$%g431495432111%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%K432131%_ (cons _%E432132%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (_%__kont438032438033%_
                                     (lambda (_%$%g431508432039%_
                                              _%$%g431509432040%_
                                              _%$%g431510432041%_)
                                       (let ((_%body432060%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-f__0__436725436726%_
                                                 _%$%g431508432039%_))))
                                         (cons '%#let-values
                                               (cons (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-check-splice-targets
                                                          _%$%g431509432040%_
                                                          _%$%g431510432041%_))
                                                       (let ((__tmp439919
                                                              (lambda (_%$%g432061432065%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g432062432067%_
                               _%$%g432063432069%_)
                        (cons (cons (cons _%$%g432062432067%_ '())
                                    (cons (cons (let ()
                                                  (##fast-call
                                                   gx#datum->syntax__0
                                                   '#f
                                                   '%#ref))
                                                (cons _%$%g432061432065%_ '()))
                                          '()))
                              _%$%g432063432069%_))))
                 (##fast-call
                  foldr__1
                  __tmp439919
                  '()
                  _%$%g431509432040%_
                  _%$%g431510432041%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body432060%_
                                                           '()))))))
                                    (_%__kont438036438037%_
                                     (lambda (_%$%g431546431911%_
                                              _%$%g431547431912%_
                                              _%$%g431548431913%_)
                                       (let ((__tmp439920
                                              (map cons
                                                   (let ((__tmp439921
                                                          (lambda (_%$%g431931431934%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g431932431936%_)
                    (cons _%$%g431931431934%_ _%$%g431932431936%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp439921
                                                      '()
                                                      _%$%g431548431913%_))
                                                   (let ((__tmp439922
                                                          (lambda (_%$%g431938431941%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g431939431943%_)
                    (cons _%$%g431938431941%_ _%$%g431939431943%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp439922
                                                      '()
                                                      _%$%g431547431912%_)))))
                                         (declare (not safe))
                                         (_%bind-e__436727436728%_
                                          __tmp439920
                                          _%$%g431546431911%_
                                          _%optimize-f429304%_))))
                                    (_%__kont438040438041%_
                                     (lambda (_%$%g431578431771%_
                                              _%$%g431579431772%_
                                              _%$%g431580431773%_
                                              _%$%g431581431774%_
                                              _%$%g431582431775%_)
                                       (let ((__tmp439923
                                              (lambda ()
                                                (let ((_%expr431818%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%optimize-f__0__436725436726%_
                                                          _%$%g431580431773%_))))
                                                  (cons '%#letrec-values
                                                        (cons (cons (cons (cons _%$%g431582431775%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        '())
                                  (cons (cons '%#lambda
                                              (cons (let ((__tmp439924
                                                           (lambda (_%$%g431819431822%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g431820431824%_)
                     (cons _%$%g431819431822%_ _%$%g431820431824%_))))
              (##fast-call foldr__0 __tmp439924 '() _%$%g431581431774%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%expr431818%_ '())))
                                        '()))
                            (let ((__tmp439925
                                   (lambda (_%$%g431826431829%_
                                            _%$%g431827431831%_)
                                     (cons _%$%g431826431829%_
                                           _%$%g431827431831%_))))
                              (##fast-call
                               foldr__0
                               __tmp439925
                               '()
                               _%$%g431579431772%_)))
                      (cons _%$%g431578431771%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%do-splice!429301%_ __tmp439923))))
                                    (_%__kont438046438047%_
                                     (lambda () _%expr431453%_)))
                                (let* ((_%__match438233438234%_
                                        (lambda (_%$%e431583431647%_
                                                 _%$%hd431584431650%_
                                                 _%$%tl431585431652%_
                                                 _%$%e431586431655%_
                                                 _%$%hd431587431658%_
                                                 _%$%tl431588431660%_
                                                 _%$%e431589431663%_
                                                 _%$%hd431590431666%_
                                                 _%$%tl431591431668%_
                                                 _%$%e431592431671%_
                                                 _%$%hd431593431674%_
                                                 _%$%tl431594431676%_
                                                 _%$%e431595431679%_
                                                 _%$%hd431596431682%_
                                                 _%$%tl431597431684%_
                                                 _%$%e431598431687%_
                                                 _%$%hd431599431690%_
                                                 _%$%tl431600431692%_
                                                 _%$%e431601431695%_
                                                 _%$%hd431602431698%_
                                                 _%$%tl431603431700%_
                                                 _%$%e431604431703%_
                                                 _%$%hd431605431706%_
                                                 _%$%tl431606431708%_
                                                 _%__splice438042438043%_
                                                 _%$%target431607431711%_
                                                 _%$%tl431609431713%_)
                                          (letrec ((_%$%loop431610431716%_
                                                    (lambda (_%$%hd431608431719%_
                                                             _%$%id431614431721%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd431608431719%_))
                                                          (let ((_%$%e431611431723%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd431608431719%_))))
                    (let ((_%$%lp-tl431613431728%_ (##cdr _%$%e431611431723%_))
                          (_%$%lp-hd431612431726%_
                           (##car _%$%e431611431723%_)))
                      (let ((__tmp439926
                             (cons _%$%lp-hd431612431726%_
                                   _%$%id431614431721%_)))
                        (declare (not safe))
                        (_%$%loop431610431716%_
                         _%$%lp-tl431613431728%_
                         __tmp439926))))
                  (let ((_%$%id431615431731%_ (reverse _%$%id431614431721%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl431606431708%_))
                        (let ((_%$%e431616431733%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl431606431708%_))))
                          (let ((_%$%tl431618431738%_
                                 (##cdr _%$%e431616431733%_))
                                (_%$%hd431617431736%_
                                 (##car _%$%e431616431733%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl431618431738%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl431600431692%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl431591431668%_))
                                        (let ((_%__splice438044438045%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl431591431668%_
                                                  '0))))
                                          (let ((_%$%tl431621431743%_
                                                 (##vector-ref
                                                  _%__splice438044438045%_
                                                  '1))
                                                (_%$%target431619431741%_
                                                 (##vector-ref
                                                  _%__splice438044438045%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl431621431743%_))
                                                (letrec ((_%$%loop431622431746%_
                                                          (lambda (_%$%hd431620431749%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%bind431626431751%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd431620431749%_))
                        (let ((_%$%e431623431753%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd431620431749%_))))
                          (let ((_%$%lp-tl431625431758%_
                                 (##cdr _%$%e431623431753%_))
                                (_%$%lp-hd431624431756%_
                                 (##car _%$%e431623431753%_)))
                            (let ((__tmp439927
                                   (cons _%$%lp-hd431624431756%_
                                         _%$%bind431626431751%_)))
                              (declare (not safe))
                              (_%$%loop431622431746%_
                               _%$%lp-tl431625431758%_
                               __tmp439927))))
                        (let ((_%$%bind431627431761%_
                               (reverse _%$%bind431626431751%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl431588431660%_))
                              (let ((_%$%e431628431763%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl431588431660%_))))
                                (let ((_%$%tl431630431768%_
                                       (##cdr _%$%e431628431763%_))
                                      (_%$%hd431629431766%_
                                       (##car _%$%e431628431763%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl431630431768%_))
                                      (_%__kont438040438041%_
                                       _%$%hd431629431766%_
                                       _%$%bind431627431761%_
                                       _%$%hd431617431736%_
                                       _%$%id431615431731%_
                                       _%$%hd431596431682%_)
                                      (_%__kont438046438047%_))))
                              (_%__kont438046438047%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop431622431746%_
                                                     _%$%target431619431741%_
                                                     '())))
                                                (_%__kont438046438047%_))))
                                        (_%__kont438046438047%_))
                                    (_%__kont438046438047%_))
                                (_%__kont438046438047%_))))
                        (_%__kont438046438047%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop431610431716%_
                                               _%$%target431607431711%_
                                               '())))))
                                       (_%__match438175438176%_
                                        (lambda (_%$%e431583431647%_
                                                 _%$%hd431584431650%_
                                                 _%$%tl431585431652%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#letrec-values
                                                 _%$%hd431584431650%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl431585431652%_))
                                                  (let ((_%$%e431586431655%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl431585431652%_))))
                                                    (let ((_%$%tl431588431660%_
                                                           (##cdr _%$%e431586431655%_))
                                                          (_%$%hd431587431658%_
                                                           (##car _%$%e431586431655%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd431587431658%_))
                                                          (let ((_%$%e431589431663%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd431587431658%_))))
                    (let ((_%$%tl431591431668%_ (##cdr _%$%e431589431663%_))
                          (_%$%hd431590431666%_ (##car _%$%e431589431663%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd431590431666%_))
                          (let ((_%$%e431592431671%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd431590431666%_))))
                            (let ((_%$%tl431594431676%_
                                   (##cdr _%$%e431592431671%_))
                                  (_%$%hd431593431674%_
                                   (##car _%$%e431592431671%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd431593431674%_))
                                  (let ((_%$%e431595431679%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd431593431674%_))))
                                    (let ((_%$%tl431597431684%_
                                           (##cdr _%$%e431595431679%_))
                                          (_%$%hd431596431682%_
                                           (##car _%$%e431595431679%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl431597431684%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl431594431676%_))
                                              (let ((_%$%e431598431687%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl431594431676%_))))
                                                (let ((_%$%tl431600431692%_
                                                       (##cdr _%$%e431598431687%_))
                                                      (_%$%hd431599431690%_
                                                       (##car _%$%e431598431687%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd431599431690%_))
                                                      (let ((_%$%e431601431695%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd431599431690%_))))
                                                        (let ((_%$%tl431603431700%_
                                                               (##cdr _%$%e431601431695%_))
                                                              (_%$%hd431602431698%_
                                                               (##car _%$%e431601431695%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd431602431698%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd431602431698%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl431603431700%_))
                              (let ((_%$%e431604431703%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl431603431700%_))))
                                (let ((_%$%tl431606431708%_
                                       (##cdr _%$%e431604431703%_))
                                      (_%$%hd431605431706%_
                                       (##car _%$%e431604431703%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd431605431706%_))
                                      (let ((_%__splice438042438043%_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice->vector
                                                _%$%hd431605431706%_
                                                '0))))
                                        (let ((_%$%tl431609431713%_
                                               (##vector-ref
                                                _%__splice438042438043%_
                                                '1))
                                              (_%$%target431607431711%_
                                               (##vector-ref
                                                _%__splice438042438043%_
                                                '0)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl431609431713%_))
                                              (_%__match438233438234%_
                                               _%$%e431583431647%_
                                               _%$%hd431584431650%_
                                               _%$%tl431585431652%_
                                               _%$%e431586431655%_
                                               _%$%hd431587431658%_
                                               _%$%tl431588431660%_
                                               _%$%e431589431663%_
                                               _%$%hd431590431666%_
                                               _%$%tl431591431668%_
                                               _%$%e431592431671%_
                                               _%$%hd431593431674%_
                                               _%$%tl431594431676%_
                                               _%$%e431595431679%_
                                               _%$%hd431596431682%_
                                               _%$%tl431597431684%_
                                               _%$%e431598431687%_
                                               _%$%hd431599431690%_
                                               _%$%tl431600431692%_
                                               _%$%e431601431695%_
                                               _%$%hd431602431698%_
                                               _%$%tl431603431700%_
                                               _%$%e431604431703%_
                                               _%$%hd431605431706%_
                                               _%$%tl431606431708%_
                                               _%__splice438042438043%_
                                               _%$%target431607431711%_
                                               _%$%tl431609431713%_)
                                              (_%__kont438046438047%_))))
                                      (_%__kont438046438047%_))))
                              (_%__kont438046438047%_))
                          (_%__kont438046438047%_))
                      (_%__kont438046438047%_))))
              (_%__kont438046438047%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont438046438047%_))
                                          (_%__kont438046438047%_))))
                                  (_%__kont438046438047%_))))
                          (_%__kont438046438047%_))))
                  (_%__kont438046438047%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont438046438047%_))
                                              (_%__kont438046438047%_))))
                                       (_%__match438167438168%_
                                        (lambda (_%$%e431549431839%_
                                                 _%$%hd431550431842%_
                                                 _%$%tl431551431844%_
                                                 _%$%e431552431847%_
                                                 _%$%hd431553431850%_
                                                 _%$%tl431554431852%_
                                                 _%__splice438038438039%_
                                                 _%$%target431555431855%_
                                                 _%$%tl431557431857%_)
                                          (letrec ((_%$%loop431558431860%_
                                                    (lambda (_%$%hd431556431863%_
                                                             _%$%expr431562431865%_
                                                             _%$%id431563431866%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd431556431863%_))
                                                          (let ((_%$%e431559431868%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd431556431863%_))))
                    (let ((_%$%lp-tl431561431873%_ (##cdr _%$%e431559431868%_))
                          (_%$%lp-hd431560431871%_
                           (##car _%$%e431559431868%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd431560431871%_))
                          (let ((_%$%e431566431876%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd431560431871%_))))
                            (let ((_%$%tl431568431881%_
                                   (##cdr _%$%e431566431876%_))
                                  (_%$%hd431567431879%_
                                   (##car _%$%e431566431876%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd431567431879%_))
                                  (let ((_%$%e431569431884%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd431567431879%_))))
                                    (let ((_%$%tl431571431889%_
                                           (##cdr _%$%e431569431884%_))
                                          (_%$%hd431570431887%_
                                           (##car _%$%e431569431884%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl431571431889%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl431568431881%_))
                                              (let ((_%$%e431572431892%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl431568431881%_))))
                                                (let ((_%$%tl431574431897%_
                                                       (##cdr _%$%e431572431892%_))
                                                      (_%$%hd431573431895%_
                                                       (##car _%$%e431572431892%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl431574431897%_))
                                                      (let ((__tmp439929
                                                             (cons _%$%hd431573431895%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr431562431865%_))
                    (__tmp439928
                     (cons _%$%hd431570431887%_ _%$%id431563431866%_)))
                (declare (not safe))
                (_%$%loop431558431860%_
                 _%$%lp-tl431561431873%_
                 __tmp439929
                 __tmp439928))
              (_%__kont438046438047%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont438046438047%_))
                                          (_%__kont438046438047%_))))
                                  (_%__kont438046438047%_))))
                          (_%__kont438046438047%_))))
                  (let ((_%$%id431565431901%_ (reverse _%$%id431563431866%_))
                        (_%$%expr431564431900%_
                         (reverse _%$%expr431562431865%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl431554431852%_))
                        (let ((_%$%e431575431903%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl431554431852%_))))
                          (let ((_%$%tl431577431908%_
                                 (##cdr _%$%e431575431903%_))
                                (_%$%hd431576431906%_
                                 (##car _%$%e431575431903%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl431577431908%_))
                                (_%__kont438036438037%_
                                 _%$%hd431576431906%_
                                 _%$%expr431564431900%_
                                 _%$%id431565431901%_)
                                (_%__kont438046438047%_))))
                        (_%__kont438046438047%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop431558431860%_
                                               _%$%target431555431855%_
                                               '()
                                               '())))))
                                       (_%__match438143438144%_
                                        (lambda (_%$%e431511431951%_
                                                 _%$%hd431512431954%_
                                                 _%$%tl431513431956%_
                                                 _%$%e431514431959%_
                                                 _%$%hd431515431962%_
                                                 _%$%tl431516431964%_
                                                 _%__splice438034438035%_
                                                 _%$%target431517431967%_
                                                 _%$%tl431519431969%_)
                                          (letrec ((_%$%loop431520431972%_
                                                    (lambda (_%$%hd431518431975%_
                                                             _%$%xid431524431977%_
                                                             _%$%id431525431978%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd431518431975%_))
                                                          (let ((_%$%e431521431980%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd431518431975%_))))
                    (let ((_%$%lp-tl431523431985%_ (##cdr _%$%e431521431980%_))
                          (_%$%lp-hd431522431983%_
                           (##car _%$%e431521431980%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd431522431983%_))
                          (let ((_%$%e431528431988%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd431522431983%_))))
                            (let ((_%$%tl431530431993%_
                                   (##cdr _%$%e431528431988%_))
                                  (_%$%hd431529431991%_
                                   (##car _%$%e431528431988%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd431529431991%_))
                                  (let ((_%$%e431531431996%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd431529431991%_))))
                                    (let ((_%$%tl431533432001%_
                                           (##cdr _%$%e431531431996%_))
                                          (_%$%hd431532431999%_
                                           (##car _%$%e431531431996%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl431533432001%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl431530431993%_))
                                              (let ((_%$%e431534432004%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl431530431993%_))))
                                                (let ((_%$%tl431536432009%_
                                                       (##cdr _%$%e431534432004%_))
                                                      (_%$%hd431535432007%_
                                                       (##car _%$%e431534432004%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd431535432007%_))
                                                      (let ((_%$%e431537432012%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd431535432007%_))))
                                                        (let ((_%$%tl431539432017%_
                                                               (##cdr _%$%e431537432012%_))
                                                              (_%$%hd431538432015%_
                                                               (##car _%$%e431537432012%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd431538432015%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#ref
                             _%$%hd431538432015%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl431539432017%_))
                              (let ((_%$%e431540432020%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl431539432017%_))))
                                (let ((_%$%tl431542432025%_
                                       (##cdr _%$%e431540432020%_))
                                      (_%$%hd431541432023%_
                                       (##car _%$%e431540432020%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl431542432025%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl431536432009%_))
                                          (let ((__tmp439931
                                                 (cons _%$%hd431541432023%_
                                                       _%$%xid431524431977%_))
                                                (__tmp439930
                                                 (cons _%$%hd431532431999%_
                                                       _%$%id431525431978%_)))
                                            (declare (not safe))
                                            (_%$%loop431520431972%_
                                             _%$%lp-tl431523431985%_
                                             __tmp439931
                                             __tmp439930))
                                          (_%__match438167438168%_
                                           _%$%e431511431951%_
                                           _%$%hd431512431954%_
                                           _%$%tl431513431956%_
                                           _%$%e431514431959%_
                                           _%$%hd431515431962%_
                                           _%$%tl431516431964%_
                                           _%__splice438034438035%_
                                           _%$%target431517431967%_
                                           _%$%tl431519431969%_))
                                      (_%__match438167438168%_
                                       _%$%e431511431951%_
                                       _%$%hd431512431954%_
                                       _%$%tl431513431956%_
                                       _%$%e431514431959%_
                                       _%$%hd431515431962%_
                                       _%$%tl431516431964%_
                                       _%__splice438034438035%_
                                       _%$%target431517431967%_
                                       _%$%tl431519431969%_))))
                              (_%__match438167438168%_
                               _%$%e431511431951%_
                               _%$%hd431512431954%_
                               _%$%tl431513431956%_
                               _%$%e431514431959%_
                               _%$%hd431515431962%_
                               _%$%tl431516431964%_
                               _%__splice438034438035%_
                               _%$%target431517431967%_
                               _%$%tl431519431969%_))
                          (_%__match438167438168%_
                           _%$%e431511431951%_
                           _%$%hd431512431954%_
                           _%$%tl431513431956%_
                           _%$%e431514431959%_
                           _%$%hd431515431962%_
                           _%$%tl431516431964%_
                           _%__splice438034438035%_
                           _%$%target431517431967%_
                           _%$%tl431519431969%_))
                      (_%__match438167438168%_
                       _%$%e431511431951%_
                       _%$%hd431512431954%_
                       _%$%tl431513431956%_
                       _%$%e431514431959%_
                       _%$%hd431515431962%_
                       _%$%tl431516431964%_
                       _%__splice438034438035%_
                       _%$%target431517431967%_
                       _%$%tl431519431969%_))))
              (_%__match438167438168%_
               _%$%e431511431951%_
               _%$%hd431512431954%_
               _%$%tl431513431956%_
               _%$%e431514431959%_
               _%$%hd431515431962%_
               _%$%tl431516431964%_
               _%__splice438034438035%_
               _%$%target431517431967%_
               _%$%tl431519431969%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match438167438168%_
                                               _%$%e431511431951%_
                                               _%$%hd431512431954%_
                                               _%$%tl431513431956%_
                                               _%$%e431514431959%_
                                               _%$%hd431515431962%_
                                               _%$%tl431516431964%_
                                               _%__splice438034438035%_
                                               _%$%target431517431967%_
                                               _%$%tl431519431969%_))
                                          (_%__match438167438168%_
                                           _%$%e431511431951%_
                                           _%$%hd431512431954%_
                                           _%$%tl431513431956%_
                                           _%$%e431514431959%_
                                           _%$%hd431515431962%_
                                           _%$%tl431516431964%_
                                           _%__splice438034438035%_
                                           _%$%target431517431967%_
                                           _%$%tl431519431969%_))))
                                  (_%__match438167438168%_
                                   _%$%e431511431951%_
                                   _%$%hd431512431954%_
                                   _%$%tl431513431956%_
                                   _%$%e431514431959%_
                                   _%$%hd431515431962%_
                                   _%$%tl431516431964%_
                                   _%__splice438034438035%_
                                   _%$%target431517431967%_
                                   _%$%tl431519431969%_))))
                          (_%__match438167438168%_
                           _%$%e431511431951%_
                           _%$%hd431512431954%_
                           _%$%tl431513431956%_
                           _%$%e431514431959%_
                           _%$%hd431515431962%_
                           _%$%tl431516431964%_
                           _%__splice438034438035%_
                           _%$%target431517431967%_
                           _%$%tl431519431969%_))))
                  (let ((_%$%id431527432029%_ (reverse _%$%id431525431978%_))
                        (_%$%xid431526432028%_
                         (reverse _%$%xid431524431977%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl431516431964%_))
                        (let ((_%$%e431543432031%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl431516431964%_))))
                          (let ((_%$%tl431545432036%_
                                 (##cdr _%$%e431543432031%_))
                                (_%$%hd431544432034%_
                                 (##car _%$%e431543432031%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl431545432036%_))
                                (_%__kont438032438033%_
                                 _%$%hd431544432034%_
                                 _%$%xid431526432028%_
                                 _%$%id431527432029%_)
                                (_%__match438167438168%_
                                 _%$%e431511431951%_
                                 _%$%hd431512431954%_
                                 _%$%tl431513431956%_
                                 _%$%e431514431959%_
                                 _%$%hd431515431962%_
                                 _%$%tl431516431964%_
                                 _%__splice438034438035%_
                                 _%$%target431517431967%_
                                 _%$%tl431519431969%_))))
                        (_%__match438167438168%_
                         _%$%e431511431951%_
                         _%$%hd431512431954%_
                         _%$%tl431513431956%_
                         _%$%e431514431959%_
                         _%$%hd431515431962%_
                         _%$%tl431516431964%_
                         _%__splice438034438035%_
                         _%$%target431517431967%_
                         _%$%tl431519431969%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop431520431972%_
                                               _%$%target431517431967%_
                                               '()
                                               '())))))
                                       (_%__match438127438128%_
                                        (lambda (_%$%e431511431951%_
                                                 _%$%hd431512431954%_
                                                 _%$%tl431513431956%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#let-values
                                                 _%$%hd431512431954%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl431513431956%_))
                                                  (let ((_%$%e431514431959%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl431513431956%_))))
                                                    (let ((_%$%tl431516431964%_
                                                           (##cdr _%$%e431514431959%_))
                                                          (_%$%hd431515431962%_
                                                           (##car _%$%e431514431959%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair/null?
                                                             _%$%hd431515431962%_))
                                                          (let ((_%__splice438034438035%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (##fast-call
                            gx#syntax-split-splice->vector
                            _%$%hd431515431962%_
                            '0))))
                    (let ((_%$%tl431519431969%_
                           (##vector-ref _%__splice438034438035%_ '1))
                          (_%$%target431517431967%_
                           (##vector-ref _%__splice438034438035%_ '0)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl431519431969%_))
                          (_%__match438143438144%_
                           _%$%e431511431951%_
                           _%$%hd431512431954%_
                           _%$%tl431513431956%_
                           _%$%e431514431959%_
                           _%$%hd431515431962%_
                           _%$%tl431516431964%_
                           _%__splice438034438035%_
                           _%$%target431517431967%_
                           _%$%tl431519431969%_)
                          (_%__kont438046438047%_))))
                  (_%__kont438046438047%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont438046438047%_))
                                              (_%__match438175438176%_
                                               _%$%e431511431951%_
                                               _%$%hd431512431954%_
                                               _%$%tl431513431956%_))))
                                       (_%__match438097438098%_
                                        (lambda (_%$%e431496432077%_
                                                 _%$%hd431497432080%_
                                                 _%$%tl431498432082%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd431497432080%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl431498432082%_))
                                                  (let ((_%$%e431499432085%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl431498432082%_))))
                                                    (let ((_%$%tl431501432090%_
                                                           (##cdr _%$%e431499432085%_))
                                                          (_%$%hd431500432088%_
                                                           (##car _%$%e431499432085%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl431501432090%_))
                                                          (let ((_%$%e431502432093%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl431501432090%_))))
                    (let ((_%$%tl431504432098%_ (##cdr _%$%e431502432093%_))
                          (_%$%hd431503432096%_ (##car _%$%e431502432093%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl431504432098%_))
                          (let ((_%$%e431505432101%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl431504432098%_))))
                            (let ((_%$%tl431507432106%_
                                   (##cdr _%$%e431505432101%_))
                                  (_%$%hd431506432104%_
                                   (##car _%$%e431505432101%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl431507432106%_))
                                  (_%__kont438030438031%_
                                   _%$%hd431506432104%_
                                   _%$%hd431503432096%_
                                   _%$%hd431500432088%_)
                                  (_%__kont438046438047%_))))
                          (_%__kont438046438047%_))))
                  (_%__kont438046438047%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont438046438047%_))
                                              (_%__match438127438128%_
                                               _%$%e431496432077%_
                                               _%$%hd431497432080%_
                                               _%$%tl431498432082%_))))
                                       (_%__match438089438090%_
                                        (lambda (_%$%e431466432139%_
                                                 _%$%hd431467432142%_
                                                 _%$%tl431468432144%_
                                                 _%$%e431469432147%_
                                                 _%$%hd431470432150%_
                                                 _%$%tl431471432152%_
                                                 _%$%e431472432155%_
                                                 _%$%hd431473432158%_
                                                 _%$%tl431474432160%_
                                                 _%$%e431475432163%_
                                                 _%$%hd431476432166%_
                                                 _%$%tl431477432168%_
                                                 _%__splice438028438029%_
                                                 _%$%target431478432171%_
                                                 _%$%tl431480432173%_)
                                          (letrec ((_%$%loop431481432176%_
                                                    (lambda (_%$%hd431479432179%_
                                                             _%$%id431485432181%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd431479432179%_))
                                                          (let ((_%$%e431482432183%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd431479432179%_))))
                    (let ((_%$%lp-tl431484432188%_ (##cdr _%$%e431482432183%_))
                          (_%$%lp-hd431483432186%_
                           (##car _%$%e431482432183%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd431483432186%_))
                          (let ((_%$%e431487432191%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd431483432186%_))))
                            (let ((_%$%tl431489432196%_
                                   (##cdr _%$%e431487432191%_))
                                  (_%$%hd431488432194%_
                                   (##car _%$%e431487432191%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd431488432194%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd431488432194%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl431489432196%_))
                                          (let ((_%$%e431490432199%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl431489432196%_))))
                                            (let ((_%$%tl431492432204%_
                                                   (##cdr _%$%e431490432199%_))
                                                  (_%$%hd431491432202%_
                                                   (##car _%$%e431490432199%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl431492432204%_))
                                                  (let ((__tmp439932
                                                         (cons _%$%hd431491432202%_
                                                               _%$%id431485432181%_)))
                                                    (declare (not safe))
                                                    (_%$%loop431481432176%_
                                                     _%$%lp-tl431484432188%_
                                                     __tmp439932))
                                                  (_%__kont438046438047%_))))
                                          (_%__kont438046438047%_))
                                      (_%__kont438046438047%_))
                                  (_%__kont438046438047%_))))
                          (_%__kont438046438047%_))))
                  (let ((_%$%id431486432207%_ (reverse _%$%id431485432181%_)))
                    (_%__kont438026438027%_
                     _%$%id431486432207%_
                     _%$%hd431476432166%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop431481432176%_
                                               _%$%target431478432171%_
                                               '()))))))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx438024438025%_))
                                      (let ((_%$%e431466432139%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx438024438025%_))))
                                        (let ((_%$%tl431468432144%_
                                               (##cdr _%$%e431466432139%_))
                                              (_%$%hd431467432142%_
                                               (##car _%$%e431466432139%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd431467432142%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd431467432142%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl431468432144%_))
                                                      (let ((_%$%e431469432147%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl431468432144%_))))
                                                        (let ((_%$%tl431471432152%_
                                                               (##cdr _%$%e431469432147%_))
                                                              (_%$%hd431470432150%_
                                                               (##car _%$%e431469432147%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd431470432150%_))
                      (let ((_%$%e431472432155%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd431470432150%_))))
                        (let ((_%$%tl431474432160%_
                               (##cdr _%$%e431472432155%_))
                              (_%$%hd431473432158%_
                               (##car _%$%e431472432155%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd431473432158%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd431473432158%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl431474432160%_))
                                      (let ((_%$%e431475432163%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl431474432160%_))))
                                        (let ((_%$%tl431477432168%_
                                               (##cdr _%$%e431475432163%_))
                                              (_%$%hd431476432166%_
                                               (##car _%$%e431475432163%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl431477432168%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%tl431471432152%_))
                                                  (let ((_%__splice438028438029%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl431471432152%_
                                                            '0))))
                                                    (let ((_%$%tl431480432173%_
                                                           (##vector-ref
                                                            _%__splice438028438029%_
                                                            '1))
                                                          (_%$%target431478432171%_
                                                           (##vector-ref
                                                            _%__splice438028438029%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl431480432173%_))
                                                          (_%__match438089438090%_
                                                           _%$%e431466432139%_
                                                           _%$%hd431467432142%_
                                                           _%$%tl431468432144%_
                                                           _%$%e431469432147%_
                                                           _%$%hd431470432150%_
                                                           _%$%tl431471432152%_
                                                           _%$%e431472432155%_
                                                           _%$%hd431473432158%_
                                                           _%$%tl431474432160%_
                                                           _%$%e431475432163%_
                                                           _%$%hd431476432166%_
                                                           _%$%tl431477432168%_
                                                           _%__splice438028438029%_
                                                           _%$%target431478432171%_
                                                           _%$%tl431480432173%_)
                                                          (_%__kont438046438047%_))))
                                                  (_%__kont438046438047%_))
                                              (_%__kont438046438047%_))))
                                      (_%__kont438046438047%_))
                                  (_%__kont438046438047%_))
                              (_%__kont438046438047%_))))
                      (_%__kont438046438047%_))))
              (_%__kont438046438047%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match438097438098%_
                                                   _%$%e431466432139%_
                                                   _%$%hd431467432142%_
                                                   _%$%tl431468432144%_))
                                              (_%__kont438046438047%_))))
                                      (_%__kont438046438047%_))))))))
                     (declare (not safe))
                     (_%do-assert429291%_ __tmp439933 __tmp439916))))
                (_%optimize-f__0__436725436726%_
                 (lambda (_%expr432347%_)
                   (let ((_%test432349%_ '#f))
                     (declare (not safe))
                     (_%optimize-f__436723436724%_
                      _%expr432347%_
                      _%test432349%_))))
                (_%optimize-f429304%_
                 (lambda (_g439934_ #!optional (_g439935_ '#!missing-argument))
                   (cond ((##eq? _g439935_ '#!missing-argument)
                          ((lambda (_%expr432347%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__0__436725436726%_
                                _%expr432347%_)))
                           _g439934_))
                         (else
                          ((lambda (_%expr432351%_ _%test432352%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__436723436724%_
                                _%expr432351%_
                                _%test432352%_)))
                           _g439934_
                           _g439935_)))))
                (_%assert-e429305%_
                 (lambda (_%expr430390%_)
                   (let* ((_%sexpr430392%_
                           (gxc#apply-generate-runtime-repr _%expr430390%_))
                          (_%$e430394%_
                           (assoc _%sexpr430392%_ _%env-assert429285%_)))
                     (if _%$e430394%_
                         (##cdr _%$e430394%_)
                         (let _%assert430398%_ ((_%expr430400%_
                                                 _%expr430390%_))
                           (let* ((_%__stx438330438331%_ _%expr430400%_)
                                  (_%$%g430408430587%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx438330438331%_)))))
                             (let ((_%__kont438332438333%_
                                    (lambda (_%$%g430410431420%_
                                             _%$%g430411431421%_)
                                      (let ((_%$e431443%_
                                             (let ()
                                               (declare (not safe))
                                               (_%predicate-type429292%_
                                                _%$%g430411431421%_))))
                                        (if _%$e431443%_
                                            (let ((_%t431446%_ _%$e431443%_))
                                              (declare (not safe))
                                              (_%assert-type429306%_
                                               _%$%g430410431420%_
                                               _%t431446%_))
                                            '#!void))))
                                   (_%__kont438334438335%_
                                    (lambda (_%$%g430433431112%_
                                             _%$%g430434431113%_
                                             _%$%g430435431114%_)
                                      (let ((_%$e431139%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g430435431114%_))))
                                        (if (or (eq? '##fx= _%$e431139%_)
                                                (eq? 'fx= _%$e431139%_))
                                            (let* ((_%__stx438236438237%_
                                                    _%$%g430434431113%_)
                                                   (_%$%g431146431175%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx438236438237%_)))))
                                              (let ((_%__kont438238438239%_
                                                     (lambda (_%$%g431148431243%_
                                                              _%$%g431149431244%_)
                                                       (let ((_%$e431269%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%countf-symbol429294%_ _%$%g431149431244%_))))
                 (if _%$e431269%_
                     (let* ((_%sym431272%_ _%$e431269%_)
                            (__tmp439936
                             (let ()
                               (##fast-call gx#stx-e _%$%g430433431112%_))))
                       (declare (not safe))
                       (_%assert-count429307%_
                        _%$%g431148431243%_
                        _%sym431272%_
                        __tmp439936))
                     '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont438240438241%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx438236438237%_))
                                                    (let ((_%$%e431150431187%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx438236438237%_))))
                                                      (let ((_%$%tl431152431192%_
                                                             (##cdr _%$%e431150431187%_))
                                                            (_%$%hd431151431190%_
                                                             (##car _%$%e431150431187%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd431151431190%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd431151431190%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl431152431192%_))
                            (let ((_%$%e431153431195%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl431152431192%_))))
                              (let ((_%$%tl431155431200%_
                                     (##cdr _%$%e431153431195%_))
                                    (_%$%hd431154431198%_
                                     (##car _%$%e431153431195%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd431154431198%_))
                                    (let ((_%$%e431156431203%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd431154431198%_))))
                                      (let ((_%$%tl431158431208%_
                                             (##cdr _%$%e431156431203%_))
                                            (_%$%hd431157431206%_
                                             (##car _%$%e431156431203%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd431157431206%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd431157431206%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl431158431208%_))
                                                    (let ((_%$%e431159431211%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl431158431208%_))))
                                                      (let ((_%$%tl431161431216%_
                                                             (##cdr _%$%e431159431211%_))
                                                            (_%$%hd431160431214%_
                                                             (##car _%$%e431159431211%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl431161431216%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl431155431200%_))
                        (let ((_%$%e431162431219%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl431155431200%_))))
                          (let ((_%$%tl431164431224%_
                                 (##cdr _%$%e431162431219%_))
                                (_%$%hd431163431222%_
                                 (##car _%$%e431162431219%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd431163431222%_))
                                (let ((_%$%e431165431227%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd431163431222%_))))
                                  (let ((_%$%tl431167431232%_
                                         (##cdr _%$%e431165431227%_))
                                        (_%$%hd431166431230%_
                                         (##car _%$%e431165431227%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd431166431230%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd431166431230%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl431167431232%_))
                                                (let ((_%$%e431168431235%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl431167431232%_))))
                                                  (let ((_%$%tl431170431240%_
                                                         (##cdr _%$%e431168431235%_))
                                                        (_%$%hd431169431238%_
                                                         (##car _%$%e431168431235%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl431170431240%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl431164431224%_))
                                                            (_%__kont438238438239%_
                                                             _%$%hd431169431238%_
                                                             _%$%hd431160431214%_)
                                                            (_%__kont438240438241%_))
                                                        (_%__kont438240438241%_))))
                                                (_%__kont438240438241%_))
                                            (_%__kont438240438241%_))
                                        (_%__kont438240438241%_))))
                                (_%__kont438240438241%_))))
                        (_%__kont438240438241%_))
                    (_%__kont438240438241%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont438240438241%_))
                                                (_%__kont438240438241%_))
                                            (_%__kont438240438241%_))))
                                    (_%__kont438240438241%_))))
                            (_%__kont438240438241%_))
                        (_%__kont438240438241%_))
                    (_%__kont438240438241%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont438240438241%_))))
                                            (if (or (eq? '##eq? _%$e431139%_)
                                                    (eq? 'eq? _%$e431139%_)
                                                    (eq? '##eqv? _%$e431139%_)
                                                    (eq? 'eqv? _%$e431139%_)
                                                    (eq? '##equal?
                                                         _%$e431139%_)
                                                    (eq? 'equal? _%$e431139%_)
                                                    (eq? 'gx#free-identifier=?
                                                         _%$e431139%_)
                                                    (eq? 'gx#stx-eq?
                                                         _%$e431139%_))
                                                (let* ((_%__stx438304438305%_
                                                        _%$%g430434431113%_)
                                                       (_%$%g431302431315%_
                                                        (lambda ()
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%__stx438304438305%_)))))
                                                  (let ((_%__kont438306438307%_
                                                         (lambda (_%$%g431304431343%_)
                                                           (let ((__tmp439938
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (_%eqf-symbol429295%_ _%$e431139%_)))
                         (__tmp439937
                          (let () (##fast-call gx#stx-e _%$%g430433431112%_))))
                     (declare (not safe))
                     (_%assert-eqf429308%_
                      _%$%g431304431343%_
                      __tmp439938
                      __tmp439937))))
                (_%__kont438308438309%_ (lambda () '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%__stx438304438305%_))
                                                        (let ((_%$%e431305431327%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%__stx438304438305%_))))
                  (let ((_%$%tl431307431332%_ (##cdr _%$%e431305431327%_))
                        (_%$%hd431306431330%_ (##car _%$%e431305431327%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd431306431330%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd431306431330%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl431307431332%_))
                                (let ((_%$%e431308431335%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl431307431332%_))))
                                  (let ((_%$%tl431310431340%_
                                         (##cdr _%$%e431308431335%_))
                                        (_%$%hd431309431338%_
                                         (##car _%$%e431308431335%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl431310431340%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont438306438307%_
                                           _%$%hd431309431338%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont438308438309%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont438308438309%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont438308438309%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont438308438309%_)))))
                (let () (declare (not safe)) (_%__kont438308438309%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)))))
                                   (_%__kont438336438337%_
                                    (lambda (_%$%g430460431016%_
                                             _%$%g430461431017%_
                                             _%$%g430462431018%_)
                                      (let ((__tmp439939
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g430462431018%_ '()))
                 (cons _%$%g430460431016%_
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote))
                                   (cons _%$%g430461431017%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert430398%_ __tmp439939))))
                                   (_%__kont438338438339%_
                                    (lambda (_%$%g430487430908%_
                                             _%$%g430488430909%_
                                             _%$%g430489430910%_)
                                      (let ((_%$e430939%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g430489430910%_))))
                                        (if (or (eq? 'gx#free-identifier=?
                                                     _%$e430939%_)
                                                (eq? 'gx#stx-eq? _%$e430939%_))
                                            (let ((__tmp439940
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%eqf-symbol429295%_
                                                      _%$e430939%_))))
                                              (declare (not safe))
                                              (_%assert-eqf429308%_
                                               _%$%g430488430909%_
                                               __tmp439940
                                               _%$%g430487430908%_))
                                            '#!void))))
                                   (_%__kont438340438341%_
                                    (lambda (_%$%g430520430792%_
                                             _%$%g430521430793%_
                                             _%$%g430522430794%_)
                                      (let ((__tmp439941
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g430522430794%_ '()))
                 (cons (cons (let ()
                               (##fast-call gx#datum->syntax__0 '#f '%#ref))
                             (cons _%$%g430520430792%_ '()))
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote-syntax))
                                   (cons _%$%g430521430793%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert430398%_ __tmp439941))))
                                   (_%__kont438342438343%_
                                    (lambda (_%$%g430553430671%_
                                             _%$%g430554430672%_
                                             _%$%g430555430673%_)
                                      (let ((__tmp439942
                                             (let ()
                                               (##fast-call
                                                gxc#apply-expression-subst__%
                                                '#f
                                                _%$%g430555430673%_
                                                _%$%g430553430671%_
                                                _%$%g430554430672%_))))
                                        (declare (not safe))
                                        (_%assert430398%_ __tmp439942))))
                                   (_%__kont438344438345%_
                                    (lambda () '#!void)))
                               (let* ((_%__match438729438730%_
                                       (lambda (_%$%e430556430599%_
                                                _%$%hd430557430602%_
                                                _%$%tl430558430604%_
                                                _%$%e430559430607%_
                                                _%$%hd430560430610%_
                                                _%$%tl430561430612%_
                                                _%$%e430562430615%_
                                                _%$%hd430563430618%_
                                                _%$%tl430564430620%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd430563430618%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl430564430620%_))
                                                 (let ((_%$%e430565430623%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl430564430620%_))))
                                                   (let ((_%$%tl430567430628%_
                                                          (##cdr _%$%e430565430623%_))
                                                         (_%$%hd430566430626%_
                                                          (##car _%$%e430565430623%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd430566430626%_))
                                                         (let ((_%$%e430568430631%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd430566430626%_))))
                   (let ((_%$%tl430570430636%_ (##cdr _%$%e430568430631%_))
                         (_%$%hd430569430634%_ (##car _%$%e430568430631%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl430570430636%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl430567430628%_))
                             (let ((_%$%e430571430639%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl430567430628%_))))
                               (let ((_%$%tl430573430644%_
                                      (##cdr _%$%e430571430639%_))
                                     (_%$%hd430572430642%_
                                      (##car _%$%e430571430639%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl430573430644%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl430561430612%_))
                                         (let ((_%$%e430574430647%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl430561430612%_))))
                                           (let ((_%$%tl430576430652%_
                                                  (##cdr _%$%e430574430647%_))
                                                 (_%$%hd430575430650%_
                                                  (##car _%$%e430574430647%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd430575430650%_))
                                                 (let ((_%$%e430577430655%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd430575430650%_))))
                                                   (let ((_%$%tl430579430660%_
                                                          (##cdr _%$%e430577430655%_))
                                                         (_%$%hd430578430658%_
                                                          (##car _%$%e430577430655%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd430578430658%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd430578430658%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl430579430660%_))
                         (let ((_%$%e430580430663%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl430579430660%_))))
                           (let ((_%$%tl430582430668%_
                                  (##cdr _%$%e430580430663%_))
                                 (_%$%hd430581430666%_
                                  (##car _%$%e430580430663%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl430582430668%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl430576430652%_))
                                     (_%__kont438342438343%_
                                      _%$%hd430581430666%_
                                      _%$%hd430572430642%_
                                      _%$%hd430569430634%_)
                                     (_%__kont438344438345%_))
                                 (_%__kont438344438345%_))))
                         (_%__kont438344438345%_))
                     (_%__kont438344438345%_))
                 (_%__kont438344438345%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont438344438345%_))))
                                         (_%__kont438344438345%_))
                                     (_%__kont438344438345%_))))
                             (_%__kont438344438345%_))
                         (_%__kont438344438345%_))))
                 (_%__kont438344438345%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont438344438345%_))
                                             (_%__kont438344438345%_))))
                                      (_%__match438669438670%_
                                       (lambda (_%$%e430523430712%_
                                                _%$%hd430524430715%_
                                                _%$%tl430525430717%_
                                                _%$%e430526430720%_
                                                _%$%hd430527430723%_
                                                _%$%tl430528430725%_
                                                _%$%e430529430728%_
                                                _%$%hd430530430731%_
                                                _%$%tl430531430733%_
                                                _%$%e430532430736%_
                                                _%$%hd430533430739%_
                                                _%$%tl430534430741%_
                                                _%$%e430535430744%_
                                                _%$%hd430536430747%_
                                                _%$%tl430537430749%_
                                                _%$%e430538430752%_
                                                _%$%hd430539430755%_
                                                _%$%tl430540430757%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#quote-syntax
                                                _%$%hd430539430755%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl430540430757%_))
                                                 (let ((_%$%e430541430760%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl430540430757%_))))
                                                   (let ((_%$%tl430543430765%_
                                                          (##cdr _%$%e430541430760%_))
                                                         (_%$%hd430542430763%_
                                                          (##car _%$%e430541430760%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl430543430765%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl430537430749%_))
                                                             (let ((_%$%e430544430768%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl430537430749%_))))
                       (let ((_%$%tl430546430773%_ (##cdr _%$%e430544430768%_))
                             (_%$%hd430545430771%_
                              (##car _%$%e430544430768%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd430545430771%_))
                             (let ((_%$%e430547430776%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd430545430771%_))))
                               (let ((_%$%tl430549430781%_
                                      (##cdr _%$%e430547430776%_))
                                     (_%$%hd430548430779%_
                                      (##car _%$%e430547430776%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd430548430779%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd430548430779%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl430549430781%_))
                                             (let ((_%$%e430550430784%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl430549430781%_))))
                                               (let ((_%$%tl430552430789%_
                                                      (##cdr _%$%e430550430784%_))
                                                     (_%$%hd430551430787%_
                                                      (##car _%$%e430550430784%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl430552430789%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl430546430773%_))
                                                         (_%__kont438340438341%_
                                                          _%$%hd430551430787%_
                                                          _%$%hd430542430763%_
                                                          _%$%hd430533430739%_)
                                                         (_%__kont438344438345%_))
                                                     (_%__kont438344438345%_))))
                                             (_%__kont438344438345%_))
                                         (_%__kont438344438345%_))
                                     (_%__kont438344438345%_))))
                             (_%__kont438344438345%_))))
                     (_%__kont438344438345%_))
                 (_%__kont438344438345%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont438344438345%_))
                                             (_%__kont438344438345%_))))
                                      (_%__match438585438586%_
                                       (lambda (_%$%e430490430828%_
                                                _%$%hd430491430831%_
                                                _%$%tl430492430833%_
                                                _%$%e430493430836%_
                                                _%$%hd430494430839%_
                                                _%$%tl430495430841%_
                                                _%$%e430496430844%_
                                                _%$%hd430497430847%_
                                                _%$%tl430498430849%_
                                                _%$%e430499430852%_
                                                _%$%hd430500430855%_
                                                _%$%tl430501430857%_
                                                _%$%e430502430860%_
                                                _%$%hd430503430863%_
                                                _%$%tl430504430865%_
                                                _%$%e430505430868%_
                                                _%$%hd430506430871%_
                                                _%$%tl430507430873%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#ref
                                                _%$%hd430506430871%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl430507430873%_))
                                                 (let ((_%$%e430508430876%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl430507430873%_))))
                                                   (let ((_%$%tl430510430881%_
                                                          (##cdr _%$%e430508430876%_))
                                                         (_%$%hd430509430879%_
                                                          (##car _%$%e430508430876%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl430510430881%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl430504430865%_))
                                                             (let ((_%$%e430511430884%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl430504430865%_))))
                       (let ((_%$%tl430513430889%_ (##cdr _%$%e430511430884%_))
                             (_%$%hd430512430887%_
                              (##car _%$%e430511430884%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd430512430887%_))
                             (let ((_%$%e430514430892%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd430512430887%_))))
                               (let ((_%$%tl430516430897%_
                                      (##cdr _%$%e430514430892%_))
                                     (_%$%hd430515430895%_
                                      (##car _%$%e430514430892%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd430515430895%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#quote-syntax
                                            _%$%hd430515430895%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl430516430897%_))
                                             (let ((_%$%e430517430900%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl430516430897%_))))
                                               (let ((_%$%tl430519430905%_
                                                      (##cdr _%$%e430517430900%_))
                                                     (_%$%hd430518430903%_
                                                      (##car _%$%e430517430900%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl430519430905%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl430513430889%_))
                                                         (_%__kont438338438339%_
                                                          _%$%hd430518430903%_
                                                          _%$%hd430509430879%_
                                                          _%$%hd430500430855%_)
                                                         (_%__kont438344438345%_))
                                                     (_%__kont438344438345%_))))
                                             (_%__kont438344438345%_))
                                         (_%__kont438344438345%_))
                                     (_%__kont438344438345%_))))
                             (_%__kont438344438345%_))))
                     (_%__kont438344438345%_))
                 (_%__kont438344438345%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont438344438345%_))
                                             (_%__match438669438670%_
                                              _%$%e430490430828%_
                                              _%$%hd430491430831%_
                                              _%$%tl430492430833%_
                                              _%$%e430493430836%_
                                              _%$%hd430494430839%_
                                              _%$%tl430495430841%_
                                              _%$%e430496430844%_
                                              _%$%hd430497430847%_
                                              _%$%tl430498430849%_
                                              _%$%e430499430852%_
                                              _%$%hd430500430855%_
                                              _%$%tl430501430857%_
                                              _%$%e430502430860%_
                                              _%$%hd430503430863%_
                                              _%$%tl430504430865%_
                                              _%$%e430505430868%_
                                              _%$%hd430506430871%_
                                              _%$%tl430507430873%_))))
                                      (_%__match438511438512%_
                                       (lambda (_%$%e430463430952%_
                                                _%$%hd430464430955%_
                                                _%$%tl430465430957%_
                                                _%$%e430466430960%_
                                                _%$%hd430467430963%_
                                                _%$%tl430468430965%_
                                                _%$%e430469430968%_
                                                _%$%hd430470430971%_
                                                _%$%tl430471430973%_
                                                _%$%e430472430976%_
                                                _%$%hd430473430979%_
                                                _%$%tl430474430981%_
                                                _%$%e430475430984%_
                                                _%$%hd430476430987%_
                                                _%$%tl430477430989%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd430476430987%_))
                                             (let ((_%$%e430478430992%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd430476430987%_))))
                                               (let ((_%$%tl430480430997%_
                                                      (##cdr _%$%e430478430992%_))
                                                     (_%$%hd430479430995%_
                                                      (##car _%$%e430478430992%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd430479430995%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd430479430995%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl430480430997%_))
                                                             (let ((_%$%e430481431000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl430480430997%_))))
                       (let ((_%$%tl430483431005%_ (##cdr _%$%e430481431000%_))
                             (_%$%hd430482431003%_
                              (##car _%$%e430481431000%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl430483431005%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl430477430989%_))
                                 (let ((_%$%e430484431008%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl430477430989%_))))
                                   (let ((_%$%tl430486431013%_
                                          (##cdr _%$%e430484431008%_))
                                         (_%$%hd430485431011%_
                                          (##car _%$%e430484431008%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl430486431013%_))
                                         (_%__kont438336438337%_
                                          _%$%hd430485431011%_
                                          _%$%hd430482431003%_
                                          _%$%hd430473430979%_)
                                         (_%__kont438344438345%_))))
                                 (_%__kont438344438345%_))
                             (_%__kont438344438345%_))))
                     (_%__kont438344438345%_))
                 (_%__match438585438586%_
                  _%$%e430463430952%_
                  _%$%hd430464430955%_
                  _%$%tl430465430957%_
                  _%$%e430466430960%_
                  _%$%hd430467430963%_
                  _%$%tl430468430965%_
                  _%$%e430469430968%_
                  _%$%hd430470430971%_
                  _%$%tl430471430973%_
                  _%$%e430472430976%_
                  _%$%hd430473430979%_
                  _%$%tl430474430981%_
                  _%$%e430475430984%_
                  _%$%hd430476430987%_
                  _%$%tl430477430989%_
                  _%$%e430478430992%_
                  _%$%hd430479430995%_
                  _%$%tl430480430997%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont438344438345%_))))
                                             (_%__kont438344438345%_))))
                                      (_%__match438445438446%_
                                       (lambda (_%$%e430436431048%_
                                                _%$%hd430437431051%_
                                                _%$%tl430438431053%_
                                                _%$%e430439431056%_
                                                _%$%hd430440431059%_
                                                _%$%tl430441431061%_
                                                _%$%e430442431064%_
                                                _%$%hd430443431067%_
                                                _%$%tl430444431069%_
                                                _%$%e430445431072%_
                                                _%$%hd430446431075%_
                                                _%$%tl430447431077%_
                                                _%$%e430448431080%_
                                                _%$%hd430449431083%_
                                                _%$%tl430450431085%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl430450431085%_))
                                             (let ((_%$%e430451431088%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl430450431085%_))))
                                               (let ((_%$%tl430453431093%_
                                                      (##cdr _%$%e430451431088%_))
                                                     (_%$%hd430452431091%_
                                                      (##car _%$%e430451431088%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd430452431091%_))
                                                     (let ((_%$%e430454431096%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd430452431091%_))))
                                                       (let ((_%$%tl430456431101%_
                                                              (##cdr _%$%e430454431096%_))
                                                             (_%$%hd430455431099%_
                                                              (##car _%$%e430454431096%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd430455431099%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#quote
                            _%$%hd430455431099%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl430456431101%_))
                             (let ((_%$%e430457431104%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl430456431101%_))))
                               (let ((_%$%tl430459431109%_
                                      (##cdr _%$%e430457431104%_))
                                     (_%$%hd430458431107%_
                                      (##car _%$%e430457431104%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl430459431109%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl430453431093%_))
                                         (_%__kont438334438335%_
                                          _%$%hd430458431107%_
                                          _%$%hd430449431083%_
                                          _%$%hd430446431075%_)
                                         (_%__match438511438512%_
                                          _%$%e430436431048%_
                                          _%$%hd430437431051%_
                                          _%$%tl430438431053%_
                                          _%$%e430439431056%_
                                          _%$%hd430440431059%_
                                          _%$%tl430441431061%_
                                          _%$%e430442431064%_
                                          _%$%hd430443431067%_
                                          _%$%tl430444431069%_
                                          _%$%e430445431072%_
                                          _%$%hd430446431075%_
                                          _%$%tl430447431077%_
                                          _%$%e430448431080%_
                                          _%$%hd430449431083%_
                                          _%$%tl430450431085%_))
                                     (_%__match438511438512%_
                                      _%$%e430436431048%_
                                      _%$%hd430437431051%_
                                      _%$%tl430438431053%_
                                      _%$%e430439431056%_
                                      _%$%hd430440431059%_
                                      _%$%tl430441431061%_
                                      _%$%e430442431064%_
                                      _%$%hd430443431067%_
                                      _%$%tl430444431069%_
                                      _%$%e430445431072%_
                                      _%$%hd430446431075%_
                                      _%$%tl430447431077%_
                                      _%$%e430448431080%_
                                      _%$%hd430449431083%_
                                      _%$%tl430450431085%_))))
                             (_%__match438511438512%_
                              _%$%e430436431048%_
                              _%$%hd430437431051%_
                              _%$%tl430438431053%_
                              _%$%e430439431056%_
                              _%$%hd430440431059%_
                              _%$%tl430441431061%_
                              _%$%e430442431064%_
                              _%$%hd430443431067%_
                              _%$%tl430444431069%_
                              _%$%e430445431072%_
                              _%$%hd430446431075%_
                              _%$%tl430447431077%_
                              _%$%e430448431080%_
                              _%$%hd430449431083%_
                              _%$%tl430450431085%_))
                         (_%__match438511438512%_
                          _%$%e430436431048%_
                          _%$%hd430437431051%_
                          _%$%tl430438431053%_
                          _%$%e430439431056%_
                          _%$%hd430440431059%_
                          _%$%tl430441431061%_
                          _%$%e430442431064%_
                          _%$%hd430443431067%_
                          _%$%tl430444431069%_
                          _%$%e430445431072%_
                          _%$%hd430446431075%_
                          _%$%tl430447431077%_
                          _%$%e430448431080%_
                          _%$%hd430449431083%_
                          _%$%tl430450431085%_))
                     (_%__match438511438512%_
                      _%$%e430436431048%_
                      _%$%hd430437431051%_
                      _%$%tl430438431053%_
                      _%$%e430439431056%_
                      _%$%hd430440431059%_
                      _%$%tl430441431061%_
                      _%$%e430442431064%_
                      _%$%hd430443431067%_
                      _%$%tl430444431069%_
                      _%$%e430445431072%_
                      _%$%hd430446431075%_
                      _%$%tl430447431077%_
                      _%$%e430448431080%_
                      _%$%hd430449431083%_
                      _%$%tl430450431085%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match438511438512%_
                                                      _%$%e430436431048%_
                                                      _%$%hd430437431051%_
                                                      _%$%tl430438431053%_
                                                      _%$%e430439431056%_
                                                      _%$%hd430440431059%_
                                                      _%$%tl430441431061%_
                                                      _%$%e430442431064%_
                                                      _%$%hd430443431067%_
                                                      _%$%tl430444431069%_
                                                      _%$%e430445431072%_
                                                      _%$%hd430446431075%_
                                                      _%$%tl430447431077%_
                                                      _%$%e430448431080%_
                                                      _%$%hd430449431083%_
                                                      _%$%tl430450431085%_))))
                                             (_%__match438511438512%_
                                              _%$%e430436431048%_
                                              _%$%hd430437431051%_
                                              _%$%tl430438431053%_
                                              _%$%e430439431056%_
                                              _%$%hd430440431059%_
                                              _%$%tl430441431061%_
                                              _%$%e430442431064%_
                                              _%$%hd430443431067%_
                                              _%$%tl430444431069%_
                                              _%$%e430445431072%_
                                              _%$%hd430446431075%_
                                              _%$%tl430447431077%_
                                              _%$%e430448431080%_
                                              _%$%hd430449431083%_
                                              _%$%tl430450431085%_)))))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%__stx438330438331%_))
                                     (let ((_%$%e430412431364%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%__stx438330438331%_))))
                                       (let ((_%$%tl430414431369%_
                                              (##cdr _%$%e430412431364%_))
                                             (_%$%hd430413431367%_
                                              (##car _%$%e430412431364%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd430413431367%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#call
                                                    _%$%hd430413431367%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl430414431369%_))
                                                     (let ((_%$%e430415431372%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl430414431369%_))))
                                                       (let ((_%$%tl430417431377%_
                                                              (##cdr _%$%e430415431372%_))
                                                             (_%$%hd430416431375%_
                                                              (##car _%$%e430415431372%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd430416431375%_))
                                                             (let ((_%$%e430418431380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd430416431375%_))))
                       (let ((_%$%tl430420431385%_ (##cdr _%$%e430418431380%_))
                             (_%$%hd430419431383%_
                              (##car _%$%e430418431380%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd430419431383%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd430419431383%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl430420431385%_))
                                     (let ((_%$%e430421431388%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl430420431385%_))))
                                       (let ((_%$%tl430423431393%_
                                              (##cdr _%$%e430421431388%_))
                                             (_%$%hd430422431391%_
                                              (##car _%$%e430421431388%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl430423431393%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl430417431377%_))
                                                 (let ((_%$%e430424431396%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl430417431377%_))))
                                                   (let ((_%$%tl430426431401%_
                                                          (##cdr _%$%e430424431396%_))
                                                         (_%$%hd430425431399%_
                                                          (##car _%$%e430424431396%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd430425431399%_))
                                                         (let ((_%$%e430427431404%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd430425431399%_))))
                   (let ((_%$%tl430429431409%_ (##cdr _%$%e430427431404%_))
                         (_%$%hd430428431407%_ (##car _%$%e430427431404%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd430428431407%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd430428431407%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl430429431409%_))
                                 (let ((_%$%e430430431412%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl430429431409%_))))
                                   (let ((_%$%tl430432431417%_
                                          (##cdr _%$%e430430431412%_))
                                         (_%$%hd430431431415%_
                                          (##car _%$%e430430431412%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl430432431417%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl430426431401%_))
                                             (_%__kont438332438333%_
                                              _%$%hd430431431415%_
                                              _%$%hd430422431391%_)
                                             (_%__match438445438446%_
                                              _%$%e430412431364%_
                                              _%$%hd430413431367%_
                                              _%$%tl430414431369%_
                                              _%$%e430415431372%_
                                              _%$%hd430416431375%_
                                              _%$%tl430417431377%_
                                              _%$%e430418431380%_
                                              _%$%hd430419431383%_
                                              _%$%tl430420431385%_
                                              _%$%e430421431388%_
                                              _%$%hd430422431391%_
                                              _%$%tl430423431393%_
                                              _%$%e430424431396%_
                                              _%$%hd430425431399%_
                                              _%$%tl430426431401%_))
                                         (_%__match438445438446%_
                                          _%$%e430412431364%_
                                          _%$%hd430413431367%_
                                          _%$%tl430414431369%_
                                          _%$%e430415431372%_
                                          _%$%hd430416431375%_
                                          _%$%tl430417431377%_
                                          _%$%e430418431380%_
                                          _%$%hd430419431383%_
                                          _%$%tl430420431385%_
                                          _%$%e430421431388%_
                                          _%$%hd430422431391%_
                                          _%$%tl430423431393%_
                                          _%$%e430424431396%_
                                          _%$%hd430425431399%_
                                          _%$%tl430426431401%_))))
                                 (_%__match438445438446%_
                                  _%$%e430412431364%_
                                  _%$%hd430413431367%_
                                  _%$%tl430414431369%_
                                  _%$%e430415431372%_
                                  _%$%hd430416431375%_
                                  _%$%tl430417431377%_
                                  _%$%e430418431380%_
                                  _%$%hd430419431383%_
                                  _%$%tl430420431385%_
                                  _%$%e430421431388%_
                                  _%$%hd430422431391%_
                                  _%$%tl430423431393%_
                                  _%$%e430424431396%_
                                  _%$%hd430425431399%_
                                  _%$%tl430426431401%_))
                             (_%__match438445438446%_
                              _%$%e430412431364%_
                              _%$%hd430413431367%_
                              _%$%tl430414431369%_
                              _%$%e430415431372%_
                              _%$%hd430416431375%_
                              _%$%tl430417431377%_
                              _%$%e430418431380%_
                              _%$%hd430419431383%_
                              _%$%tl430420431385%_
                              _%$%e430421431388%_
                              _%$%hd430422431391%_
                              _%$%tl430423431393%_
                              _%$%e430424431396%_
                              _%$%hd430425431399%_
                              _%$%tl430426431401%_))
                         (_%__match438445438446%_
                          _%$%e430412431364%_
                          _%$%hd430413431367%_
                          _%$%tl430414431369%_
                          _%$%e430415431372%_
                          _%$%hd430416431375%_
                          _%$%tl430417431377%_
                          _%$%e430418431380%_
                          _%$%hd430419431383%_
                          _%$%tl430420431385%_
                          _%$%e430421431388%_
                          _%$%hd430422431391%_
                          _%$%tl430423431393%_
                          _%$%e430424431396%_
                          _%$%hd430425431399%_
                          _%$%tl430426431401%_))))
                 (_%__match438445438446%_
                  _%$%e430412431364%_
                  _%$%hd430413431367%_
                  _%$%tl430414431369%_
                  _%$%e430415431372%_
                  _%$%hd430416431375%_
                  _%$%tl430417431377%_
                  _%$%e430418431380%_
                  _%$%hd430419431383%_
                  _%$%tl430420431385%_
                  _%$%e430421431388%_
                  _%$%hd430422431391%_
                  _%$%tl430423431393%_
                  _%$%e430424431396%_
                  _%$%hd430425431399%_
                  _%$%tl430426431401%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont438344438345%_))
                                             (_%__kont438344438345%_))))
                                     (_%__kont438344438345%_))
                                 (_%__match438729438730%_
                                  _%$%e430412431364%_
                                  _%$%hd430413431367%_
                                  _%$%tl430414431369%_
                                  _%$%e430415431372%_
                                  _%$%hd430416431375%_
                                  _%$%tl430417431377%_
                                  _%$%e430418431380%_
                                  _%$%hd430419431383%_
                                  _%$%tl430420431385%_))
                             (_%__kont438344438345%_))))
                     (_%__kont438344438345%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont438344438345%_))
                                                 (_%__kont438344438345%_))
                                             (_%__kont438344438345%_))))
                                     (_%__kont438344438345%_))))))))))
                (_%assert-type429306%_
                 (lambda (_%id430290%_ _%t430291%_)
                   (let _%lp430293%_ ((_%rest430295%_ _%env-type429286%_))
                     (let* ((_%$%rest430296430304%_ _%rest430295%_)
                            (_%$%else430298430312%_ (lambda () '#!void))
                            (_%$%K430300430378%_
                             (lambda (_%rest430315%_ _%type-info430316%_)
                               (let* ((_%$%type-info430317430329%_
                                       _%type-info430316%_)
                                      (_%$%else430319430337%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp430293%_ _%rest430315%_))))
                                      (_%$%K430321430354%_
                                       (lambda (_%val430340%_
                                                _%xt430341%_
                                                _%xid430342%_)
                                         (if (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%id430290%_
                                                _%xid430342%_))
                                             (if (eq? _%t430291%_ _%xt430341%_)
                                                 _%val430340%_
                                                 (if _%val430340%_
                                                     (if (and (##structure-instance-of?
                                                               _%t430291%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt430341%_
                                                               'gxc#!class::t))
                                                         (if (let ()
                                                               (##fast-call
                                                                gxc#!class-subclass?
                                                                _%xt430341%_
                                                                _%t430291%_))
                                                             '#t
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#!type-disjoint?
                            _%xt430341%_
                            _%t430291%_))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp430293%_ _%rest430315%_))))
                 (if (and (memq _%t430291%_ '(pair null vector box))
                          (memq _%xt430341%_ '(pair null vector box)))
                     '#f
                     (if (and (memq _%t430291%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box))
                              (memq _%xt430341%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box)))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp430293%_ _%rest430315%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (and (##structure-instance-of?
                                                               _%t430291%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt430341%_
                                                               'gxc#!class::t)
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#!class-subclass?
                         _%t430291%_
                         _%xt430341%_)))
                 '#f
                 (let () (declare (not safe)) (_%lp430293%_ _%rest430315%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp430293%_
                                                _%rest430315%_))))))
                                 (if (pair? _%$%type-info430317430329%_)
                                     (let ((_%$%hd430322430357%_
                                            (##car _%$%type-info430317430329%_))
                                           (_%$%tl430323430359%_
                                            (##cdr _%$%type-info430317430329%_)))
                                       (let ((_%xid430362%_
                                              _%$%hd430322430357%_))
                                         (if (pair? _%$%tl430323430359%_)
                                             (let ((_%$%hd430324430364%_
                                                    (##car _%$%tl430323430359%_))
                                                   (_%$%tl430325430366%_
                                                    (##cdr _%$%tl430323430359%_)))
                                               (let ((_%xt430369%_
                                                      _%$%hd430324430364%_))
                                                 (if (pair? _%$%tl430325430366%_)
                                                     (let ((_%$%hd430326430371%_
                                                            (##car _%$%tl430325430366%_))
                                                           (_%$%tl430327430373%_
                                                            (##cdr _%$%tl430325430366%_)))
                                                       (let ((_%val430376%_
                                                              _%$%hd430326430371%_))
                                                         (if (null? _%$%tl430327430373%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%$%K430321430354%_
                        _%val430376%_
                        _%xt430369%_
                        _%xid430362%_))
                     (let () (declare (not safe)) (_%$%else430319430337%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else430319430337%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else430319430337%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else430319430337%_)))))))
                       (if (pair? _%$%rest430296430304%_)
                           (let ((_%$%hd430301430381%_
                                  (##car _%$%rest430296430304%_))
                                 (_%$%tl430302430383%_
                                  (##cdr _%$%rest430296430304%_)))
                             (let* ((_%type-info430386%_ _%$%hd430301430381%_)
                                    (_%rest430388%_ _%$%tl430302430383%_))
                               (declare (not safe))
                               (_%$%K430300430378%_
                                _%rest430388%_
                                _%type-info430386%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else430298430312%_)))))))
                (_%assert-count429307%_
                 (lambda (_%id430186%_ _%sym430187%_ _%count430188%_)
                   (let _%lp430190%_ ((_%rest430192%_ _%env-type429286%_))
                     (let* ((_%$%rest430193430201%_ _%rest430192%_)
                            (_%$%else430195430209%_ (lambda () '#!void))
                            (_%$%K430197430278%_
                             (lambda (_%rest430212%_ _%type-info430213%_)
                               (let* ((_%$%type-info430214430228%_
                                       _%type-info430213%_)
                                      (_%$%else430216430236%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp430190%_ _%rest430212%_))))
                                      (_%$%K430218430247%_
                                       (lambda (_%val430239%_
                                                _%xcount430240%_
                                                _%xsym430241%_
                                                _%xid430242%_)
                                         (if (and (eq? _%sym430187%_
                                                       _%xsym430241%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-free-identifier=?
                                                     _%id430186%_
                                                     _%xid430242%_)))
                                             (if _%val430239%_
                                                 (fx= _%count430188%_
                                                      _%xcount430240%_)
                                                 (if (fx= _%count430188%_
                                                          _%xcount430240%_)
                                                     '#f
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%lp430190%_
                                                        _%rest430212%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%lp430190%_
                                                _%rest430212%_))))))
                                 (if (pair? _%$%type-info430214430228%_)
                                     (let ((_%$%hd430219430250%_
                                            (##car _%$%type-info430214430228%_))
                                           (_%$%tl430220430252%_
                                            (##cdr _%$%type-info430214430228%_)))
                                       (let ((_%xid430255%_
                                              _%$%hd430219430250%_))
                                         (if (pair? _%$%tl430220430252%_)
                                             (let ((_%$%hd430221430257%_
                                                    (##car _%$%tl430220430252%_))
                                                   (_%$%tl430222430259%_
                                                    (##cdr _%$%tl430220430252%_)))
                                               (let ((_%xsym430262%_
                                                      _%$%hd430221430257%_))
                                                 (if (pair? _%$%tl430222430259%_)
                                                     (let ((_%$%hd430223430264%_
                                                            (##car _%$%tl430222430259%_))
                                                           (_%$%tl430224430266%_
                                                            (##cdr _%$%tl430222430259%_)))
                                                       (let ((_%xcount430269%_
                                                              _%$%hd430223430264%_))
                                                         (if (pair? _%$%tl430224430266%_)
                                                             (let ((_%$%hd430225430271%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl430224430266%_))
                           (_%$%tl430226430273%_ (##cdr _%$%tl430224430266%_)))
                       (let ((_%val430276%_ _%$%hd430225430271%_))
                         (if (null? _%$%tl430226430273%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K430218430247%_
                                _%val430276%_
                                _%xcount430269%_
                                _%xsym430262%_
                                _%xid430255%_))
                             (let ()
                               (declare (not safe))
                               (_%$%else430216430236%_)))))
                     (let () (declare (not safe)) (_%$%else430216430236%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else430216430236%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else430216430236%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else430216430236%_)))))))
                       (if (pair? _%$%rest430193430201%_)
                           (let ((_%$%hd430198430281%_
                                  (##car _%$%rest430193430201%_))
                                 (_%$%tl430199430283%_
                                  (##cdr _%$%rest430193430201%_)))
                             (let* ((_%type-info430286%_ _%$%hd430198430281%_)
                                    (_%rest430288%_ _%$%tl430199430283%_))
                               (declare (not safe))
                               (_%$%K430197430278%_
                                _%rest430288%_
                                _%type-info430286%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else430195430209%_)))))))
                (_%assert-eqf429308%_
                 (lambda (_%id430073%_ _%sym430074%_ _%datum430075%_)
                   (letrec ((_%eqf430077%_
                             (lambda (_%sym430181%_)
                               (let ((_%$e430183%_ _%sym430181%_))
                                 (if (eq? 'eq? _%$e430183%_)
                                     eq?
                                     (if (eq? 'eqv? _%$e430183%_)
                                         eqv?
                                         (if (eq? 'equal? _%$e430183%_)
                                             equal?
                                             (if (eq? 'free-identifier=?
                                                      _%$e430183%_)
                                                 gxc#compile-free-identifier=?
                                                 (if (eq? 'stx-eq?
                                                          _%$e430183%_)
                                                     gx#stx-eq?
                                                     (let ()
                                                       (declare (not safe))
                                                       (gxc#raise-compile-error
                                                        '"Unexpected eqf symbol"
                                                        _%body429047%_
                                                        _%sym430181%_)))))))))))
                     (let _%lp430079%_ ((_%rest430081%_ _%env-type429286%_))
                       (let* ((_%$%rest430082430090%_ _%rest430081%_)
                              (_%$%else430084430098%_ (lambda () '#!void))
                              (_%$%K430086430169%_
                               (lambda (_%rest430101%_ _%type-info430102%_)
                                 (let* ((_%$%type-info430103430117%_
                                         _%type-info430102%_)
                                        (_%$%else430105430125%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%lp430079%_ _%rest430101%_))))
                                        (_%$%K430107430138%_
                                         (lambda (_%val430128%_
                                                  _%xdatum430129%_
                                                  _%xsym430130%_
                                                  _%xid430131%_)
                                           (if (and (eq? _%sym430074%_
                                                         _%xsym430130%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%id430073%_
                                                       _%xid430131%_)))
                                               (let ((_%=?430133%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%eqf430077%_
                                                         _%sym430074%_))))
                                                 (if _%val430128%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%=?430133%_
                                                        _%datum430075%_
                                                        _%xdatum430129%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%=?430133%_
                                                            _%datum430075%_
                                                            _%xdatum430129%_))
                                                         '#f
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%lp430079%_
                                                            _%rest430101%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp430079%_
                                                  _%rest430101%_))))))
                                   (if (pair? _%$%type-info430103430117%_)
                                       (let ((_%$%hd430108430141%_
                                              (##car _%$%type-info430103430117%_))
                                             (_%$%tl430109430143%_
                                              (##cdr _%$%type-info430103430117%_)))
                                         (let ((_%xid430146%_
                                                _%$%hd430108430141%_))
                                           (if (pair? _%$%tl430109430143%_)
                                               (let ((_%$%hd430110430148%_
                                                      (##car _%$%tl430109430143%_))
                                                     (_%$%tl430111430150%_
                                                      (##cdr _%$%tl430109430143%_)))
                                                 (let ((_%xsym430153%_
                                                        _%$%hd430110430148%_))
                                                   (if (pair? _%$%tl430111430150%_)
                                                       (let ((_%$%hd430112430155%_
                                                              (##car _%$%tl430111430150%_))
                                                             (_%$%tl430113430157%_
                                                              (##cdr _%$%tl430111430150%_)))
                                                         (let ((_%xdatum430160%_
                                                                _%$%hd430112430155%_))
                                                           (if (pair? _%$%tl430113430157%_)
                                                               (let ((_%$%hd430114430162%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%$%tl430113430157%_))
                             (_%$%tl430115430164%_
                              (##cdr _%$%tl430113430157%_)))
                         (let ((_%val430167%_ _%$%hd430114430162%_))
                           (if (null? _%$%tl430115430164%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%K430107430138%_
                                  _%val430167%_
                                  _%xdatum430160%_
                                  _%xsym430153%_
                                  _%xid430146%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else430105430125%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%else430105430125%_)))))
               (let () (declare (not safe)) (_%$%else430105430125%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else430105430125%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else430105430125%_)))))))
                         (if (pair? _%$%rest430082430090%_)
                             (let ((_%$%hd430087430172%_
                                    (##car _%$%rest430082430090%_))
                                   (_%$%tl430088430174%_
                                    (##cdr _%$%rest430082430090%_)))
                               (let* ((_%type-info430177%_
                                       _%$%hd430087430172%_)
                                      (_%rest430179%_ _%$%tl430088430174%_))
                                 (declare (not safe))
                                 (_%$%K430086430169%_
                                  _%rest430179%_
                                  _%type-info430177%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else430084430098%_))))))))
                (_%bind-e__436727436728%_
                 (lambda (_%bind429976%_ _%body429977%_ _%continue429978%_)
                   (let _%lp429980%_ ((_%rest429982%_ _%bind429976%_)
                                      (_%subst429983%_ '())
                                      (_%locals429984%_ '())
                                      (_%env429985%_ _%env-bind429287%_))
                     (let* ((_%$%rest429986429994%_ _%rest429982%_)
                            (_%$%else429988430008%_
                             (lambda ()
                               (let* ((_%body430002%_
                                       (if (null? _%subst429983%_)
                                           _%body429977%_
                                           (let ()
                                             (##fast-call
                                              gxc#apply-expression-subst*__%
                                              '#f
                                              _%subst429983%_
                                              _%body429977%_))))
                                      (_%body430005%_
                                       (let ((__tmp439943
                                              (lambda ()
                                                (_%continue429978%_
                                                 _%body430002%_))))
                                         (declare (not safe))
                                         (_%do-bind!429300%_
                                          _%env429985%_
                                          __tmp439943))))
                                 (if (null? _%locals429984%_)
                                     _%body430005%_
                                     (cons '%#let-values
                                           (cons _%locals429984%_
                                                 (cons _%body430005%_
                                                       '())))))))
                            (_%$%K429990430049%_
                             (lambda (_%rest430011%_ _%bind430012%_)
                               (let* ((_%$%bind430013430020%_ _%bind430012%_)
                                      (_%$%E430015430023%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind430013430020%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K430016430037%_
                                       (lambda (_%expr430026%_ _%id430027%_)
                                         (let* ((_%sexpr430029%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr430026%_))
                                                (_%$e430031%_
                                                 (let ()
                                                   (##fast-call
                                                    aget__0
                                                    _%sexpr430029%_
                                                    _%env-bind429287%_))))
                                           (if _%$e430031%_
                                               (let* ((_%xid430034%_
                                                       _%$e430031%_)
                                                      (__tmp439944
                                                       (cons (cons _%id430027%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%xid430034%_)
                     _%subst429983%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp429980%_
                                                  _%rest430011%_
                                                  __tmp439944
                                                  _%locals429984%_
                                                  _%env429985%_))
                                               (let ((__tmp439946
                                                      (cons (cons (cons _%id430027%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%expr430026%_ '()))
                    _%locals429984%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp439945
                                                      (cons (cons _%sexpr430029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%id430027%_)
                    _%env429985%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp429980%_
                                                  _%rest430011%_
                                                  _%subst429983%_
                                                  __tmp439946
                                                  __tmp439945)))))))
                                 (if (pair? _%$%bind430013430020%_)
                                     (let ((_%$%hd430017430040%_
                                            (##car _%$%bind430013430020%_))
                                           (_%$%tl430018430042%_
                                            (##cdr _%$%bind430013430020%_)))
                                       (let* ((_%id430045%_
                                               _%$%hd430017430040%_)
                                              (_%expr430047%_
                                               _%$%tl430018430042%_))
                                         (declare (not safe))
                                         (_%$%K430016430037%_
                                          _%expr430047%_
                                          _%id430045%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E430015430023%_)))))))
                       (if (pair? _%$%rest429986429994%_)
                           (let ((_%$%hd429991430052%_
                                  (##car _%$%rest429986429994%_))
                                 (_%$%tl429992430054%_
                                  (##cdr _%$%rest429986429994%_)))
                             (let* ((_%bind430057%_ _%$%hd429991430052%_)
                                    (_%rest430059%_ _%$%tl429992430054%_))
                               (declare (not safe))
                               (_%$%K429990430049%_
                                _%rest430059%_
                                _%bind430057%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else429988430008%_)))))))
                (_%bind-e__0__436729436730%_
                 (lambda (_%bind430064%_ _%body430065%_)
                   (let ((_%continue430067%_ _%optimize-e429302%_))
                     (declare (not safe))
                     (_%bind-e__436727436728%_
                      _%bind430064%_
                      _%body430065%_
                      _%continue430067%_))))
                (_%bind-e429309%_
                 (lambda (_g439947_
                          _g439948_
                          #!optional
                          (_g439949_ '#!missing-argument))
                   (cond ((##eq? _g439949_ '#!missing-argument)
                          ((lambda (_%bind430064%_ _%body430065%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__0__436729436730%_
                                _%bind430064%_
                                _%body430065%_)))
                           _g439947_
                           _g439948_))
                         (else
                          ((lambda (_%bind430069%_
                                    _%body430070%_
                                    _%continue430071%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__436727436728%_
                                _%bind430069%_
                                _%body430070%_
                                _%continue430071%_)))
                           _g439947_
                           _g439948_
                           _g439949_)))))
                (_%lookup-block429310%_
                 (lambda (_%id429973%_)
                   (if (pair? _%block-index429289%_)
                       (let ((__tmp439950
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id429973%_))))
                         (##fast-call
                          agetq__0
                          __tmp439950
                          _%block-index429289%_))
                       '#f)))
                (_%inline-block429311%_
                 (lambda (_%block429765%_ _%args429766%_)
                   (let* ((_%kont429768%_ (caddr _%block429765%_))
                          (_%$%g429770429796%_
                           (lambda (_%$%g429771429793%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g429771429793%_))))
                          (_%$%g429769429970%_
                           (lambda (_%$%g429771429799%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g429771429799%_))
                                 (let ((_%$%e429774429801%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g429771429799%_))))
                                   (let ((_%$%hd429775429804%_
                                          (##car _%$%e429774429801%_))
                                         (_%$%tl429776429806%_
                                          (##cdr _%$%e429774429801%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd429775429804%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd429775429804%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl429776429806%_))
                                                 (let ((_%$%e429777429809%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl429776429806%_))))
                                                   (let ((_%$%hd429778429812%_
                                                          (##car _%$%e429777429809%_))
                                                         (_%$%tl429779429814%_
                                                          (##cdr _%$%e429777429809%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd429778429812%_))
                                                         (let ((_g439951_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd429778429812%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target429780429817%_
                            (##values-ref _g439951_ 0))
                           (_%$%tl429782429819%_ (##values-ref _g439951_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl429782429819%_))
                           (letrec ((_%$%loop429783429822%_
                                     (lambda (_%$%hd429781429825%_
                                              _%$%id429787429827%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd429781429825%_))
                                           (let ((_%$%e429784429829%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%hd429781429825%_))))
                                             (let ((_%$%lp-hd429785429832%_
                                                    (##car _%$%e429784429829%_))
                                                   (_%$%lp-tl429786429834%_
                                                    (##cdr _%$%e429784429829%_)))
                                               (let ((__tmp439952
                                                      (cons _%$%lp-hd429785429832%_
                                                            _%$%id429787429827%_)))
                                                 (declare (not safe))
                                                 (_%$%loop429783429822%_
                                                  _%$%lp-tl429786429834%_
                                                  __tmp439952))))
                                           (let ((_%$%id429788429837%_
                                                  (reverse _%$%id429787429827%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl429779429814%_))
                                                 (let ((_%$%e429789429839%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl429779429814%_))))
                                                   (let ((_%$%hd429790429842%_
                                                          (##car _%$%e429789429839%_))
                                                         (_%$%tl429791429844%_
                                                          (##cdr _%$%e429789429839%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl429791429844%_))
                                                         (if (null? (let ((__tmp439953
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (lambda (_%$%g429867429870%_
                                            _%$%g429868429872%_)
                                     (cons _%$%g429867429870%_
                                           _%$%g429868429872%_))))
                              (##fast-call
                               foldr__0
                               __tmp439953
                               '()
                               _%$%id429788429837%_)))
                     _%$%hd429790429842%_
                     (let ((_%cached429907%_
                            (let* ((_%h429881%_ _%inline-cache429290%_)
                                   (_%key429884%_ _%block429765%_)
                                   (_%key429905%_
                                    (let ((_%owner429897%_ _%h429881%_)
                                          (_%candidate429899%_ _%key429884%_))
                                      _%candidate429899%_)))
                              (##fast-call
                               __hash-get
                               _%h429881%_
                               _%key429905%_))))
                       (if (and _%cached429907%_
                                (let ((__tmp439954 (car _%cached429907%_)))
                                  (##fast-call
                                   andmap__1
                                   eq?
                                   __tmp439954
                                   _%args429766%_)))
                           (cdr _%cached429907%_)
                           (let* ((_%subst429916%_
                                   (map cons
                                        (let ((__tmp439955
                                               (lambda (_%$%g429908429911%_
                                                        _%$%g429909429913%_)
                                                 (cons _%$%g429908429911%_
                                                       _%$%g429909429913%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp439955
                                           '()
                                           _%$%id429788429837%_))
                                        _%args429766%_))
                                  (_%body429918%_
                                   (let ()
                                     (##fast-call
                                      gxc#apply-expression-subst*__%
                                      '#f
                                      _%subst429916%_
                                      _%$%hd429790429842%_))))
                             (let* ((_%h429930%_ _%inline-cache429290%_)
                                    (_%key429933%_ _%block429765%_)
                                    (_%value429936%_
                                     (cons _%args429766%_ _%body429918%_))
                                    (_%key429958%_
                                     (let ((_%owner429950%_ _%h429930%_)
                                           (_%candidate429952%_ _%key429933%_))
                                       _%candidate429952%_))
                                    (_%value429968%_
                                     (let ((_%owner429960%_ _%h429930%_)
                                           (_%candidate429962%_
                                            _%value429936%_))
                                       _%candidate429962%_)))
                               (##fast-call
                                __hash-put!
                                _%h429930%_
                                _%key429958%_
                                _%value429968%_))
                             _%body429918%_))))
                 (let ()
                   (declare (not safe))
                   (_%$%g429770429796%_ _%$%g429771429799%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g429770429796%_
                                                    _%$%g429771429799%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop429783429822%_
                                _%$%target429780429817%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g429770429796%_ _%$%g429771429799%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g429770429796%_ _%$%g429771429799%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g429770429796%_
                                                    _%$%g429771429799%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g429770429796%_
                                                _%$%g429771429799%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g429770429796%_
                                            _%$%g429771429799%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g429770429796%_
                                    _%$%g429771429799%_))))))
                     (declare (not safe))
                     (_%$%g429769429970%_ _%kont429768%_))))
                (_%nonlinear-block?429312%_
                 (lambda (_%block429316%_)
                   (letrec ((_%nonlinear-expr?429318%_
                             (lambda (_%expr429424%_)
                               (let* ((_%__stx438800438801%_ _%expr429424%_)
                                      (_%$%g429430429496%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx438800438801%_)))))
                                 (let ((_%__kont438802438803%_ (lambda () '#t))
                                       (_%__kont438804438805%_
                                        (lambda (_%$%g429435429695%_)
                                          (let* ((_%__stx438782438783%_
                                                  _%$%g429435429695%_)
                                                 (_%$%g429713429722%_
                                                  (lambda ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx438782438783%_)))))
                                            (let ((_%__kont438784438785%_
                                                   (lambda () '#f))
                                                  (_%__kont438786438787%_
                                                   (lambda () '#t)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%__stx438782438783%_))
                                                  (let ((_%$%e429715429734%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%__stx438782438783%_))))
                                                    (let ((_%$%tl429717429739%_
                                                           (##cdr _%$%e429715429734%_))
                                                          (_%$%hd429716429737%_
                                                           (##car _%$%e429715429734%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd429716429737%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#call
                         _%$%hd429716429737%_))
                      (_%__kont438784438785%_)
                      (_%__kont438786438787%_))
                  (_%__kont438786438787%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont438786438787%_))))))
                                       (_%__kont438808438809%_
                                        (lambda (_%$%g429467429593%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%nonlinear-expr?429318%_
                                             _%$%g429467429593%_))))
                                       (_%__kont438810438811%_
                                        (lambda (_%$%g429477429540%_
                                                 _%$%g429478429541%_
                                                 _%$%g429479429542%_)
                                          (let ((_%$e429561%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%nonlinear-expr?429318%_
                                                    _%$%g429478429541%_))))
                                            (if _%$e429561%_
                                                _%$e429561%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%nonlinear-expr?429318%_
                                                   _%$%g429477429540%_))))))
                                       (_%__kont438812438813%_
                                        (lambda () '#f)))
                                   (let* ((_%__match438879438880%_
                                           (lambda (_%$%e429480429508%_
                                                    _%$%hd429481429511%_
                                                    _%$%tl429482429513%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#if
                                                    _%$%hd429481429511%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl429482429513%_))
                                                     (let ((_%$%e429483429516%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl429482429513%_))))
                                                       (let ((_%$%tl429485429521%_
                                                              (##cdr _%$%e429483429516%_))
                                                             (_%$%hd429484429519%_
                                                              (##car _%$%e429483429516%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl429485429521%_))
                                                             (let ((_%$%e429486429524%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl429485429521%_))))
                       (let ((_%$%tl429488429529%_ (##cdr _%$%e429486429524%_))
                             (_%$%hd429487429527%_
                              (##car _%$%e429486429524%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl429488429529%_))
                             (let ((_%$%e429489429532%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl429488429529%_))))
                               (let ((_%$%tl429491429537%_
                                      (##cdr _%$%e429489429532%_))
                                     (_%$%hd429490429535%_
                                      (##car _%$%e429489429532%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl429491429537%_))
                                     (_%__kont438810438811%_
                                      _%$%hd429490429535%_
                                      _%$%hd429487429527%_
                                      _%$%hd429484429519%_)
                                     (_%__kont438812438813%_))))
                             (_%__kont438812438813%_))))
                     (_%__kont438812438813%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont438812438813%_))
                                                 (_%__kont438812438813%_))))
                                          (_%__match438863438864%_
                                           (lambda (_%$%e429468429569%_
                                                    _%$%hd429469429572%_
                                                    _%$%tl429470429574%_
                                                    _%$%e429471429577%_
                                                    _%$%hd429472429580%_
                                                    _%$%tl429473429582%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl429473429582%_))
                                                 (let ((_%$%e429474429585%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl429473429582%_))))
                                                   (let ((_%$%tl429476429590%_
                                                          (##cdr _%$%e429474429585%_))
                                                         (_%$%hd429475429588%_
                                                          (##car _%$%e429474429585%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl429476429590%_))
                                                         (_%__kont438808438809%_
                                                          _%$%hd429475429588%_)
                                                         (_%__kont438812438813%_))))
                                                 (_%__kont438812438813%_))))
                                          (_%__match438847438848%_
                                           (lambda (_%$%e429436429611%_
                                                    _%$%hd429437429614%_
                                                    _%$%tl429438429616%_
                                                    _%$%e429439429619%_
                                                    _%$%hd429440429622%_
                                                    _%$%tl429441429624%_
                                                    _%__splice438806438807%_
                                                    _%$%target429442429627%_
                                                    _%$%tl429444429629%_)
                                             (letrec ((_%$%loop429445429632%_
                                                       (lambda (_%$%hd429443429635%_)
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd429443429635%_))
                                                             (let ((_%$%e429446429638%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd429443429635%_))))
                       (let ((_%$%lp-tl429448429643%_
                              (##cdr _%$%e429446429638%_))
                             (_%$%lp-hd429447429641%_
                              (##car _%$%e429446429638%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%$%lp-hd429447429641%_))
                             (let ((_%$%e429449429646%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%lp-hd429447429641%_))))
                               (let ((_%$%tl429451429651%_
                                      (##cdr _%$%e429449429646%_))
                                     (_%$%hd429450429649%_
                                      (##car _%$%e429449429646%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd429450429649%_))
                                     (let ((_%$%e429452429654%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd429450429649%_))))
                                       (let ((_%$%tl429454429659%_
                                              (##cdr _%$%e429452429654%_))
                                             (_%$%hd429453429657%_
                                              (##car _%$%e429452429654%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl429454429659%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl429451429651%_))
                                                 (let ((_%$%e429455429662%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl429451429651%_))))
                                                   (let ((_%$%tl429457429667%_
                                                          (##cdr _%$%e429455429662%_))
                                                         (_%$%hd429456429665%_
                                                          (##car _%$%e429455429662%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd429456429665%_))
                                                         (let ((_%$%e429458429670%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd429456429665%_))))
                   (let ((_%$%tl429460429675%_ (##cdr _%$%e429458429670%_))
                         (_%$%hd429459429673%_ (##car _%$%e429458429670%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd429459429673%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd429459429673%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl429460429675%_))
                                 (let ((_%$%e429461429678%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl429460429675%_))))
                                   (let ((_%$%tl429463429683%_
                                          (##cdr _%$%e429461429678%_))
                                         (_%$%hd429462429681%_
                                          (##car _%$%e429461429678%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl429463429683%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl429457429667%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop429445429632%_
                                                _%$%lp-tl429448429643%_))
                                             (_%__match438863438864%_
                                              _%$%e429436429611%_
                                              _%$%hd429437429614%_
                                              _%$%tl429438429616%_
                                              _%$%e429439429619%_
                                              _%$%hd429440429622%_
                                              _%$%tl429441429624%_))
                                         (_%__match438863438864%_
                                          _%$%e429436429611%_
                                          _%$%hd429437429614%_
                                          _%$%tl429438429616%_
                                          _%$%e429439429619%_
                                          _%$%hd429440429622%_
                                          _%$%tl429441429624%_))))
                                 (_%__match438863438864%_
                                  _%$%e429436429611%_
                                  _%$%hd429437429614%_
                                  _%$%tl429438429616%_
                                  _%$%e429439429619%_
                                  _%$%hd429440429622%_
                                  _%$%tl429441429624%_))
                             (_%__match438863438864%_
                              _%$%e429436429611%_
                              _%$%hd429437429614%_
                              _%$%tl429438429616%_
                              _%$%e429439429619%_
                              _%$%hd429440429622%_
                              _%$%tl429441429624%_))
                         (_%__match438863438864%_
                          _%$%e429436429611%_
                          _%$%hd429437429614%_
                          _%$%tl429438429616%_
                          _%$%e429439429619%_
                          _%$%hd429440429622%_
                          _%$%tl429441429624%_))))
                 (_%__match438863438864%_
                  _%$%e429436429611%_
                  _%$%hd429437429614%_
                  _%$%tl429438429616%_
                  _%$%e429439429619%_
                  _%$%hd429440429622%_
                  _%$%tl429441429624%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match438863438864%_
                                                  _%$%e429436429611%_
                                                  _%$%hd429437429614%_
                                                  _%$%tl429438429616%_
                                                  _%$%e429439429619%_
                                                  _%$%hd429440429622%_
                                                  _%$%tl429441429624%_))
                                             (_%__match438863438864%_
                                              _%$%e429436429611%_
                                              _%$%hd429437429614%_
                                              _%$%tl429438429616%_
                                              _%$%e429439429619%_
                                              _%$%hd429440429622%_
                                              _%$%tl429441429624%_))))
                                     (_%__match438863438864%_
                                      _%$%e429436429611%_
                                      _%$%hd429437429614%_
                                      _%$%tl429438429616%_
                                      _%$%e429439429619%_
                                      _%$%hd429440429622%_
                                      _%$%tl429441429624%_))))
                             (_%__match438863438864%_
                              _%$%e429436429611%_
                              _%$%hd429437429614%_
                              _%$%tl429438429616%_
                              _%$%e429439429619%_
                              _%$%hd429440429622%_
                              _%$%tl429441429624%_))))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl429441429624%_))
                         (let ((_%$%e429464429687%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl429441429624%_))))
                           (let ((_%$%tl429466429692%_
                                  (##cdr _%$%e429464429687%_))
                                 (_%$%hd429465429690%_
                                  (##car _%$%e429464429687%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl429466429692%_))
                                 (_%__kont438804438805%_ _%$%hd429465429690%_)
                                 (_%__kont438812438813%_))))
                         (_%__kont438812438813%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop429445429632%_
                                                  _%$%target429442429627%_)))))
                                          (_%__match438831438832%_
                                           (lambda (_%$%e429436429611%_
                                                    _%$%hd429437429614%_
                                                    _%$%tl429438429616%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#let-values
                                                    _%$%hd429437429614%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl429438429616%_))
                                                     (let ((_%$%e429439429619%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl429438429616%_))))
                                                       (let ((_%$%tl429441429624%_
                                                              (##cdr _%$%e429439429619%_))
                                                             (_%$%hd429440429622%_
                                                              (##car _%$%e429439429619%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%hd429440429622%_))
                                                             (let ((_%__splice438806438807%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%hd429440429622%_
                               '0))))
                       (let ((_%$%tl429444429629%_
                              (##vector-ref _%__splice438806438807%_ '1))
                             (_%$%target429442429627%_
                              (##vector-ref _%__splice438806438807%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl429444429629%_))
                             (_%__match438847438848%_
                              _%$%e429436429611%_
                              _%$%hd429437429614%_
                              _%$%tl429438429616%_
                              _%$%e429439429619%_
                              _%$%hd429440429622%_
                              _%$%tl429441429624%_
                              _%__splice438806438807%_
                              _%$%target429442429627%_
                              _%$%tl429444429629%_)
                             (_%__match438863438864%_
                              _%$%e429436429611%_
                              _%$%hd429437429614%_
                              _%$%tl429438429616%_
                              _%$%e429439429619%_
                              _%$%hd429440429622%_
                              _%$%tl429441429624%_))))
                     (_%__match438863438864%_
                      _%$%e429436429611%_
                      _%$%hd429437429614%_
                      _%$%tl429438429616%_
                      _%$%e429439429619%_
                      _%$%hd429440429622%_
                      _%$%tl429441429624%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont438812438813%_))
                                                 (_%__match438879438880%_
                                                  _%$%e429436429611%_
                                                  _%$%hd429437429614%_
                                                  _%$%tl429438429616%_)))))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%__stx438800438801%_))
                                         (let ((_%$%e429432429752%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%__stx438800438801%_))))
                                           (let ((_%$%tl429434429757%_
                                                  (##cdr _%$%e429432429752%_))
                                                 (_%$%hd429433429755%_
                                                  (##car _%$%e429432429752%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd429433429755%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#letrec-values
                                                        _%$%hd429433429755%_))
                                                     (_%__kont438802438803%_)
                                                     (_%__match438831438832%_
                                                      _%$%e429432429752%_
                                                      _%$%hd429433429755%_
                                                      _%$%tl429434429757%_))
                                                 (_%__kont438812438813%_))))
                                         (_%__kont438812438813%_))))))))
                     (let* ((_%kont429320%_ (caddr _%block429316%_))
                            (_%$%g429322429348%_
                             (lambda (_%$%g429323429345%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g429323429345%_))))
                            (_%$%g429321429421%_
                             (lambda (_%$%g429323429351%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%g429323429351%_))
                                   (let ((_%$%e429326429353%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%g429323429351%_))))
                                     (let ((_%$%hd429327429356%_
                                            (##car _%$%e429326429353%_))
                                           (_%$%tl429328429358%_
                                            (##cdr _%$%e429326429353%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd429327429356%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#lambda
                                                  _%$%hd429327429356%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl429328429358%_))
                                                   (let ((_%$%e429329429361%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl429328429358%_))))
                                                     (let ((_%$%hd429330429364%_
                                                            (##car _%$%e429329429361%_))
                                                           (_%$%tl429331429366%_
                                                            (##cdr _%$%e429329429361%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%hd429330429364%_))
                                                           (let ((_g439956_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%hd429330429364%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target429332429369%_
                              (##values-ref _g439956_ 0))
                             (_%$%tl429334429371%_ (##values-ref _g439956_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl429334429371%_))
                             (letrec ((_%$%loop429335429374%_
                                       (lambda (_%$%hd429333429377%_
                                                _%$%id429339429379%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd429333429377%_))
                                             (let ((_%$%e429336429381%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd429333429377%_))))
                                               (let ((_%$%lp-hd429337429384%_
                                                      (##car _%$%e429336429381%_))
                                                     (_%$%lp-tl429338429386%_
                                                      (##cdr _%$%e429336429381%_)))
                                                 (let ((__tmp439957
                                                        (cons _%$%lp-hd429337429384%_
                                                              _%$%id429339429379%_)))
                                                   (declare (not safe))
                                                   (_%$%loop429335429374%_
                                                    _%$%lp-tl429338429386%_
                                                    __tmp439957))))
                                             (let ((_%$%id429340429389%_
                                                    (reverse _%$%id429339429379%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl429331429366%_))
                                                   (let ((_%$%e429341429391%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl429331429366%_))))
                                                     (let ((_%$%hd429342429394%_
                                                            (##car _%$%e429341429391%_))
                                                           (_%$%tl429343429396%_
                                                            (##cdr _%$%e429341429391%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl429343429396%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%nonlinear-expr?429318%_
                                                              _%$%hd429342429394%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g429322429348%_
                                                              _%$%g429323429351%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g429322429348%_
                                                      _%$%g429323429351%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop429335429374%_
                                  _%$%target429332429369%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g429322429348%_ _%$%g429323429351%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g429322429348%_ _%$%g429323429351%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g429322429348%_
                                                      _%$%g429323429351%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g429322429348%_
                                                  _%$%g429323429351%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g429322429348%_
                                              _%$%g429323429351%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g429322429348%_
                                      _%$%g429323429351%_))))))
                       (declare (not safe))
                       (_%$%g429321429421%_ _%kont429320%_))))))
        (let ((__tmp439958
               (lambda ()
                 (let ((__tmp439959
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%optimize-e429302%_ _%body429047%_)))))
                   (declare (not safe))
                   (_%do-bind429298%_ _%bind429049%_ __tmp439959)))))
          (declare (not safe))
          (_%do-assert429291%_ _%assert429048%_ __tmp439958)))))
  (define gxc#optimize-match-prune-blocks
    (lambda (_%blocks428888%_ _%konts428889%_)
      (letrec* ((_%rtab428891%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
        (for-each
         (lambda (_%block428895%_)
           (let* ((_%stx428897%_ (caddr _%block428895%_))
                  (_%table428900%_ _%rtab428891%_)
                  (_%table428904%_ _%table428900%_))
             (##fast-call
              gxc#__apply-collect-runtime-refs__%
              '#f
              _%table428904%_
              _%stx428897%_)))
         _%konts428889%_)
        (let _%lp428912%_ ((_%rest428914%_ _%blocks428888%_) (_%r428915%_ '()))
          (let* ((_%$%rest428916428924%_ _%rest428914%_)
                 (_%$%else428918428932%_ (lambda () (reverse _%r428915%_)))
                 (_%$%K428920429035%_
                  (lambda (_%rest428935%_ _%block428936%_)
                    (let* ((_%$%block428937428948%_ _%block428936%_)
                           (_%$%E428939428952%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%block428937428948%_
                                       '([name type kont . _])))
                              '#!void))
                           (_%$%K428940429013%_
                            (lambda (_%kont428955%_
                                     _%type428956%_
                                     _%name428957%_)
                              (if (let* ((_%h428973%_ _%rtab428891%_)
                                         (_%key428976%_
                                          (let ()
                                            (##fast-call
                                             gxc#identifier-symbol
                                             _%name428957%_)))
                                         (_%key428997%_
                                          (let ((_%owner428989%_ _%h428973%_)
                                                (_%candidate428991%_
                                                 _%key428976%_))
                                            _%candidate428991%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h428973%_
                                     _%key428997%_))
                                  (begin
                                    (let* ((_%stx428999%_ _%kont428955%_)
                                           (_%table429002%_ _%rtab428891%_)
                                           (_%table429006%_ _%table429002%_))
                                      (##fast-call
                                       gxc#__apply-collect-runtime-refs__%
                                       '#f
                                       _%table429006%_
                                       _%stx428999%_))
                                    (let ((__tmp439960
                                           (cons _%block428936%_ _%r428915%_)))
                                      (declare (not safe))
                                      (_%lp428912%_
                                       _%rest428935%_
                                       __tmp439960)))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp428912%_
                                     _%rest428935%_
                                     _%r428915%_))))))
                      (if (pair? _%$%block428937428948%_)
                          (let ((_%$%hd428941429016%_
                                 (##car _%$%block428937428948%_))
                                (_%$%tl428942429018%_
                                 (##cdr _%$%block428937428948%_)))
                            (let ((_%name429021%_ _%$%hd428941429016%_))
                              (if (pair? _%$%tl428942429018%_)
                                  (let ((_%$%hd428943429023%_
                                         (##car _%$%tl428942429018%_))
                                        (_%$%tl428944429025%_
                                         (##cdr _%$%tl428942429018%_)))
                                    (let ((_%type429028%_
                                           _%$%hd428943429023%_))
                                      (if (pair? _%$%tl428944429025%_)
                                          (let* ((_%$%hd428945429030%_
                                                  (##car _%$%tl428944429025%_))
                                                 (_%kont429033%_
                                                  _%$%hd428945429030%_))
                                            (declare (not safe))
                                            (_%$%K428940429013%_
                                             _%kont429033%_
                                             _%type429028%_
                                             _%name429021%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E428939428952%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E428939428952%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E428939428952%_)))))))
            (if (pair? _%$%rest428916428924%_)
                (let ((_%$%hd428921429038%_ (##car _%$%rest428916428924%_))
                      (_%$%tl428922429040%_ (##cdr _%$%rest428916428924%_)))
                  (let* ((_%block429043%_ _%$%hd428921429038%_)
                         (_%rest429045%_ _%$%tl428922429040%_))
                    (declare (not safe))
                    (_%$%K428920429035%_ _%rest429045%_ _%block429043%_)))
                (let () (declare (not safe)) (_%$%else428918428932%_))))))))
  (define gxc#optimize-match-fuse-restart-blocks
    (lambda (_%blocks428758%_ _%konts428759%_)
      (let* ((_%$%blocks428760428776%_ _%blocks428758%_)
             (_%$%else428762428784%_ (lambda () _%blocks428758%_))
             (_%$%K428764428856%_
              (lambda (_%rest428787%_ _%kont428788%_ _%name428789%_)
                (letrec* ((_%rtab428791%_
                           (let () (declare (not safe)) (make-hash-table-eq))))
                  (for-each
                   (lambda (_%block428799%_)
                     (let* ((_%stx428801%_ (caddr _%block428799%_))
                            (_%table428804%_ _%rtab428791%_)
                            (_%table428808%_ _%table428804%_))
                       (##fast-call
                        gxc#__apply-collect-runtime-refs__%
                        '#f
                        _%table428808%_
                        _%stx428801%_)))
                   _%konts428759%_)
                  (if (fx= (let* ((_%h428823%_ _%rtab428791%_)
                                  (_%key428826%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%name428789%_)))
                                  (_%key428847%_
                                   (let ((_%owner428839%_ _%h428823%_)
                                         (_%candidate428841%_ _%key428826%_))
                                     _%candidate428841%_)))
                             (##fast-call
                              __hash-ref__case0
                              _%h428823%_
                              _%key428847%_))
                           '1)
                      (let* ((_%rblock428851%_
                              (let ((__tmp439961
                                     (lambda (_%block428849%_)
                                       (let ((__tmp439963
                                              (cons _%name428789%_ '()))
                                             (__tmp439962
                                              (caddr _%block428849%_)))
                                         (##fast-call
                                          gxc#apply-find-var-refs__%
                                          '#f
                                          __tmp439963
                                          __tmp439962)))))
                                (##fast-call
                                 find
                                 __tmp439961
                                 _%konts428759%_)))
                             (_%assert428853%_
                              (gxc#optimize-match-assert-restart
                               _%rblock428851%_
                               _%name428789%_)))
                        (cons (cons _%name428789%_
                                    (cons 'restart:
                                          (cons _%kont428788%_
                                                (cons _%assert428853%_ '()))))
                              _%rest428787%_))
                      _%blocks428758%_)))))
        (if (pair? _%$%blocks428760428776%_)
            (let ((_%$%hd428765428859%_ (##car _%$%blocks428760428776%_))
                  (_%$%tl428766428861%_ (##cdr _%$%blocks428760428776%_)))
              (if (pair? _%$%hd428765428859%_)
                  (let ((_%$%hd428767428864%_ (##car _%$%hd428765428859%_))
                        (_%$%tl428768428866%_ (##cdr _%$%hd428765428859%_)))
                    (let ((_%name428869%_ _%$%hd428767428864%_))
                      (if (pair? _%$%tl428768428866%_)
                          (let ((_%$%hd428769428871%_
                                 (##car _%$%tl428768428866%_))
                                (_%$%tl428770428873%_
                                 (##cdr _%$%tl428768428866%_)))
                            (if (##eq? _%$%hd428769428871%_ 'restart:)
                                (if (pair? _%$%tl428770428873%_)
                                    (let ((_%$%hd428771428876%_
                                           (##car _%$%tl428770428873%_))
                                          (_%$%tl428772428878%_
                                           (##cdr _%$%tl428770428873%_)))
                                      (let ((_%kont428881%_
                                             _%$%hd428771428876%_))
                                        (if (pair? _%$%tl428772428878%_)
                                            (let ((_%$%tl428774428883%_
                                                   (##cdr _%$%tl428772428878%_)))
                                              (if (null? _%$%tl428774428883%_)
                                                  (let ((_%rest428886%_
                                                         _%$%tl428766428861%_))
                                                    (declare (not safe))
                                                    (_%$%K428764428856%_
                                                     _%rest428886%_
                                                     _%kont428881%_
                                                     _%name428869%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else428762428784%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else428762428784%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else428762428784%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else428762428784%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else428762428784%_)))))
                  (let () (declare (not safe)) (_%$%else428762428784%_))))
            (let () (declare (not safe)) (_%$%else428762428784%_))))))
  (define gxc#optimize-match-assert-restart
    (lambda (_%block428160%_ _%name428161%_)
      (letrec ((_%assert-restart428163%_
                (lambda (_%expr428317%_ _%assert428318%_)
                  (let* ((_%__stx438904438905%_ _%expr428317%_)
                         (_%$%g428324428421%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx438904438905%_)))))
                    (let ((_%__kont438906438907%_
                           (lambda (_%$%g428326428733%_
                                    _%$%g428327428734%_
                                    _%$%g428328428735%_)
                             (let ((_%$e428752%_
                                    (let ((__tmp439964
                                           (cons (cons _%$%g428328428735%_ '#t)
                                                 _%assert428318%_)))
                                      (declare (not safe))
                                      (_%assert-restart428163%_
                                       _%$%g428327428734%_
                                       __tmp439964))))
                               (if _%$e428752%_
                                   _%$e428752%_
                                   (let ((__tmp439965
                                          (cons (cons _%$%g428328428735%_ '#f)
                                                _%assert428318%_)))
                                     (declare (not safe))
                                     (_%assert-restart428163%_
                                      _%$%g428326428733%_
                                      __tmp439965))))))
                          (_%__kont438908438909%_
                           (lambda (_%$%g428341428681%_)
                             (if (let ()
                                   (##fast-call
                                    gxc#compile-free-identifier=?
                                    _%$%g428341428681%_
                                    _%name428161%_))
                                 _%assert428318%_
                                 '#f)))
                          (_%__kont438910438911%_
                           (lambda (_%$%g428354428631%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart428163%_
                                _%$%g428354428631%_
                                _%assert428318%_))))
                          (_%__kont438912438913%_
                           (lambda (_%$%g428364428557%_
                                    _%$%g428365428558%_
                                    _%$%g428366428559%_
                                    _%$%g428367428560%_
                                    _%$%g428368428561%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart428163%_
                                _%$%g428366428559%_
                                _%assert428318%_))))
                          (_%__kont438918438919%_ (lambda () '#f)))
                      (let* ((_%__match439073439074%_
                              (lambda (_%$%e428369428433%_
                                       _%$%hd428370428436%_
                                       _%$%tl428371428438%_
                                       _%$%e428372428441%_
                                       _%$%hd428373428444%_
                                       _%$%tl428374428446%_
                                       _%$%e428375428449%_
                                       _%$%hd428376428452%_
                                       _%$%tl428377428454%_
                                       _%$%e428378428457%_
                                       _%$%hd428379428460%_
                                       _%$%tl428380428462%_
                                       _%$%e428381428465%_
                                       _%$%hd428382428468%_
                                       _%$%tl428383428470%_
                                       _%$%e428384428473%_
                                       _%$%hd428385428476%_
                                       _%$%tl428386428478%_
                                       _%$%e428387428481%_
                                       _%$%hd428388428484%_
                                       _%$%tl428389428486%_
                                       _%$%e428390428489%_
                                       _%$%hd428391428492%_
                                       _%$%tl428392428494%_
                                       _%__splice438914438915%_
                                       _%$%target428393428497%_
                                       _%$%tl428395428499%_)
                                (letrec ((_%$%loop428396428502%_
                                          (lambda (_%$%hd428394428505%_
                                                   _%$%id428400428507%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd428394428505%_))
                                                (let ((_%$%e428397428509%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd428394428505%_))))
                                                  (let ((_%$%lp-tl428399428514%_
                                                         (##cdr _%$%e428397428509%_))
                                                        (_%$%lp-hd428398428512%_
                                                         (##car _%$%e428397428509%_)))
                                                    (let ((__tmp439966
                                                           (cons _%$%lp-hd428398428512%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id428400428507%_)))
              (declare (not safe))
              (_%$%loop428396428502%_ _%$%lp-tl428399428514%_ __tmp439966))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id428401428517%_
                                                       (reverse _%$%id428400428507%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl428392428494%_))
                                                      (let ((_%$%e428402428519%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl428392428494%_))))
                                                        (let ((_%$%tl428404428524%_
                                                               (##cdr _%$%e428402428519%_))
                                                              (_%$%hd428403428522%_
                                                               (##car _%$%e428402428519%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl428404428524%_))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl428386428478%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair/null?
                                 _%$%tl428377428454%_))
                              (let ((_%__splice438916438917%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-split-splice->vector
                                        _%$%tl428377428454%_
                                        '0))))
                                (let ((_%$%tl428407428529%_
                                       (##vector-ref
                                        _%__splice438916438917%_
                                        '1))
                                      (_%$%target428405428527%_
                                       (##vector-ref
                                        _%__splice438916438917%_
                                        '0)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl428407428529%_))
                                      (letrec ((_%$%loop428408428532%_
                                                (lambda (_%$%hd428406428535%_
                                                         _%$%bind428412428537%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd428406428535%_))
                                                      (let ((_%$%e428409428539%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd428406428535%_))))
                                                        (let ((_%$%lp-tl428411428544%_
                                                               (##cdr _%$%e428409428539%_))
                                                              (_%$%lp-hd428410428542%_
                                                               (##car _%$%e428409428539%_)))
                                                          (let ((__tmp439967
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd428410428542%_
                               _%$%bind428412428537%_)))
                    (declare (not safe))
                    (_%$%loop428408428532%_
                     _%$%lp-tl428411428544%_
                     __tmp439967))))
              (let ((_%$%bind428413428547%_ (reverse _%$%bind428412428537%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl428374428446%_))
                    (let ((_%$%e428414428549%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl428374428446%_))))
                      (let ((_%$%tl428416428554%_ (##cdr _%$%e428414428549%_))
                            (_%$%hd428415428552%_ (##car _%$%e428414428549%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl428416428554%_))
                            (_%__kont438912438913%_
                             _%$%hd428415428552%_
                             _%$%bind428413428547%_
                             _%$%hd428403428522%_
                             _%$%id428401428517%_
                             _%$%hd428382428468%_)
                            (_%__kont438918438919%_))))
                    (_%__kont438918438919%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop428408428532%_
                                           _%$%target428405428527%_
                                           '())))
                                      (_%__kont438918438919%_))))
                              (_%__kont438918438919%_))
                          (_%__kont438918438919%_))
                      (_%__kont438918438919%_))))
              (_%__kont438918438919%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop428396428502%_
                                     _%$%target428393428497%_
                                     '())))))
                             (_%__match439015439016%_
                              (lambda (_%$%e428369428433%_
                                       _%$%hd428370428436%_
                                       _%$%tl428371428438%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd428370428436%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl428371428438%_))
                                        (let ((_%$%e428372428441%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl428371428438%_))))
                                          (let ((_%$%tl428374428446%_
                                                 (##cdr _%$%e428372428441%_))
                                                (_%$%hd428373428444%_
                                                 (##car _%$%e428372428441%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd428373428444%_))
                                                (let ((_%$%e428375428449%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd428373428444%_))))
                                                  (let ((_%$%tl428377428454%_
                                                         (##cdr _%$%e428375428449%_))
                                                        (_%$%hd428376428452%_
                                                         (##car _%$%e428375428449%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd428376428452%_))
                                                        (let ((_%$%e428378428457%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd428376428452%_))))
                  (let ((_%$%tl428380428462%_ (##cdr _%$%e428378428457%_))
                        (_%$%hd428379428460%_ (##car _%$%e428378428457%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd428379428460%_))
                        (let ((_%$%e428381428465%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd428379428460%_))))
                          (let ((_%$%tl428383428470%_
                                 (##cdr _%$%e428381428465%_))
                                (_%$%hd428382428468%_
                                 (##car _%$%e428381428465%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl428383428470%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl428380428462%_))
                                    (let ((_%$%e428384428473%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl428380428462%_))))
                                      (let ((_%$%tl428386428478%_
                                             (##cdr _%$%e428384428473%_))
                                            (_%$%hd428385428476%_
                                             (##car _%$%e428384428473%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd428385428476%_))
                                            (let ((_%$%e428387428481%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd428385428476%_))))
                                              (let ((_%$%tl428389428486%_
                                                     (##cdr _%$%e428387428481%_))
                                                    (_%$%hd428388428484%_
                                                     (##car _%$%e428387428481%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd428388428484%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#lambda
                                                           _%$%hd428388428484%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl428389428486%_))
                                                            (let ((_%$%e428390428489%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl428389428486%_))))
                      (let ((_%$%tl428392428494%_ (##cdr _%$%e428390428489%_))
                            (_%$%hd428391428492%_ (##car _%$%e428390428489%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%hd428391428492%_))
                            (let ((_%__splice438914438915%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%hd428391428492%_
                                      '0))))
                              (let ((_%$%tl428395428499%_
                                     (##vector-ref
                                      _%__splice438914438915%_
                                      '1))
                                    (_%$%target428393428497%_
                                     (##vector-ref
                                      _%__splice438914438915%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl428395428499%_))
                                    (_%__match439073439074%_
                                     _%$%e428369428433%_
                                     _%$%hd428370428436%_
                                     _%$%tl428371428438%_
                                     _%$%e428372428441%_
                                     _%$%hd428373428444%_
                                     _%$%tl428374428446%_
                                     _%$%e428375428449%_
                                     _%$%hd428376428452%_
                                     _%$%tl428377428454%_
                                     _%$%e428378428457%_
                                     _%$%hd428379428460%_
                                     _%$%tl428380428462%_
                                     _%$%e428381428465%_
                                     _%$%hd428382428468%_
                                     _%$%tl428383428470%_
                                     _%$%e428384428473%_
                                     _%$%hd428385428476%_
                                     _%$%tl428386428478%_
                                     _%$%e428387428481%_
                                     _%$%hd428388428484%_
                                     _%$%tl428389428486%_
                                     _%$%e428390428489%_
                                     _%$%hd428391428492%_
                                     _%$%tl428392428494%_
                                     _%__splice438914438915%_
                                     _%$%target428393428497%_
                                     _%$%tl428395428499%_)
                                    (_%__kont438918438919%_))))
                            (_%__kont438918438919%_))))
                    (_%__kont438918438919%_))
                (_%__kont438918438919%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont438918438919%_))))
                                            (_%__kont438918438919%_))))
                                    (_%__kont438918438919%_))
                                (_%__kont438918438919%_))))
                        (_%__kont438918438919%_))))
                (_%__kont438918438919%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont438918438919%_))))
                                        (_%__kont438918438919%_))
                                    (_%__kont438918438919%_))))
                             (_%__match438991438992%_
                              (lambda (_%$%e428355428607%_
                                       _%$%hd428356428610%_
                                       _%$%tl428357428612%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd428356428610%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl428357428612%_))
                                        (let ((_%$%e428358428615%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl428357428612%_))))
                                          (let ((_%$%tl428360428620%_
                                                 (##cdr _%$%e428358428615%_))
                                                (_%$%hd428359428618%_
                                                 (##car _%$%e428358428615%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl428360428620%_))
                                                (let ((_%$%e428361428623%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl428360428620%_))))
                                                  (let ((_%$%tl428363428628%_
                                                         (##cdr _%$%e428361428623%_))
                                                        (_%$%hd428362428626%_
                                                         (##car _%$%e428361428623%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl428363428628%_))
                                                        (_%__kont438910438911%_
                                                         _%$%hd428362428626%_)
                                                        (_%__kont438918438919%_))))
                                                (_%__kont438918438919%_))))
                                        (_%__kont438918438919%_))
                                    (_%__match439015439016%_
                                     _%$%e428355428607%_
                                     _%$%hd428356428610%_
                                     _%$%tl428357428612%_))))
                             (_%__match438957438958%_
                              (lambda (_%$%e428342428649%_
                                       _%$%hd428343428652%_
                                       _%$%tl428344428654%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd428343428652%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl428344428654%_))
                                        (let ((_%$%e428345428657%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl428344428654%_))))
                                          (let ((_%$%tl428347428662%_
                                                 (##cdr _%$%e428345428657%_))
                                                (_%$%hd428346428660%_
                                                 (##car _%$%e428345428657%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd428346428660%_))
                                                (let ((_%$%e428348428665%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd428346428660%_))))
                                                  (let ((_%$%tl428350428670%_
                                                         (##cdr _%$%e428348428665%_))
                                                        (_%$%hd428349428668%_
                                                         (##car _%$%e428348428665%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd428349428668%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd428349428668%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl428350428670%_))
                        (let ((_%$%e428351428673%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl428350428670%_))))
                          (let ((_%$%tl428353428678%_
                                 (##cdr _%$%e428351428673%_))
                                (_%$%hd428352428676%_
                                 (##car _%$%e428351428673%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl428353428678%_))
                                (_%__kont438908438909%_ _%$%hd428352428676%_)
                                (_%__kont438918438919%_))))
                        (_%__kont438918438919%_))
                    (_%__kont438918438919%_))
                (_%__kont438918438919%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont438918438919%_))))
                                        (_%__kont438918438919%_))
                                    (_%__match438991438992%_
                                     _%$%e428342428649%_
                                     _%$%hd428343428652%_
                                     _%$%tl428344428654%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx438904438905%_))
                            (let ((_%$%e428329428701%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx438904438905%_))))
                              (let ((_%$%tl428331428706%_
                                     (##cdr _%$%e428329428701%_))
                                    (_%$%hd428330428704%_
                                     (##car _%$%e428329428701%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd428330428704%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd428330428704%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl428331428706%_))
                                            (let ((_%$%e428332428709%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl428331428706%_))))
                                              (let ((_%$%tl428334428714%_
                                                     (##cdr _%$%e428332428709%_))
                                                    (_%$%hd428333428712%_
                                                     (##car _%$%e428332428709%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl428334428714%_))
                                                    (let ((_%$%e428335428717%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl428334428714%_))))
                                                      (let ((_%$%tl428337428722%_
                                                             (##cdr _%$%e428335428717%_))
                                                            (_%$%hd428336428720%_
                                                             (##car _%$%e428335428717%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl428337428722%_))
                                                            (let ((_%$%e428338428725%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl428337428722%_))))
                      (let ((_%$%tl428340428730%_ (##cdr _%$%e428338428725%_))
                            (_%$%hd428339428728%_ (##car _%$%e428338428725%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl428340428730%_))
                            (_%__kont438906438907%_
                             _%$%hd428339428728%_
                             _%$%hd428336428720%_
                             _%$%hd428333428712%_)
                            (_%__kont438918438919%_))))
                    (_%__kont438918438919%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont438918438919%_))))
                                            (_%__kont438918438919%_))
                                        (_%__match438957438958%_
                                         _%$%e428329428701%_
                                         _%$%hd428330428704%_
                                         _%$%tl428331428706%_))
                                    (_%__kont438918438919%_))))
                            (_%__kont438918438919%_))))))))
        (let* ((_%$%block428164428177%_ _%block428160%_)
               (_%$%E428166428181%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%block428164428177%_
                           '([_ _ kont assert . maybe-bind])))
                  '#!void))
               (_%$%K428167428292%_
                (lambda (_%maybe-bind428184%_ _%assert428185%_ _%kont428186%_)
                  (let* ((_%$%g428188428214%_
                          (lambda (_%$%g428189428211%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g428189428211%_))))
                         (_%$%g428187428289%_
                          (lambda (_%$%g428189428217%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g428189428217%_))
                                (let ((_%$%e428192428219%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g428189428217%_))))
                                  (let ((_%$%hd428193428222%_
                                         (##car _%$%e428192428219%_))
                                        (_%$%tl428194428224%_
                                         (##cdr _%$%e428192428219%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd428193428222%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd428193428222%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl428194428224%_))
                                                (let ((_%$%e428195428227%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl428194428224%_))))
                                                  (let ((_%$%hd428196428230%_
                                                         (##car _%$%e428195428227%_))
                                                        (_%$%tl428197428232%_
                                                         (##cdr _%$%e428195428227%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd428196428230%_))
                                                        (let ((_g439968_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd428196428230%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target428198428235%_ (##values-ref _g439968_ 0))
                          (_%$%tl428200428237%_ (##values-ref _g439968_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl428200428237%_))
                          (letrec ((_%$%loop428201428240%_
                                    (lambda (_%$%hd428199428243%_
                                             _%$%id428205428245%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd428199428243%_))
                                          (let ((_%$%e428202428247%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd428199428243%_))))
                                            (let ((_%$%lp-hd428203428250%_
                                                   (##car _%$%e428202428247%_))
                                                  (_%$%lp-tl428204428252%_
                                                   (##cdr _%$%e428202428247%_)))
                                              (let ((__tmp439969
                                                     (cons _%$%lp-hd428203428250%_
                                                           _%$%id428205428245%_)))
                                                (declare (not safe))
                                                (_%$%loop428201428240%_
                                                 _%$%lp-tl428204428252%_
                                                 __tmp439969))))
                                          (let ((_%$%id428206428255%_
                                                 (reverse _%$%id428205428245%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl428197428232%_))
                                                (let ((_%$%e428207428257%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl428197428232%_))))
                                                  (let ((_%$%hd428208428260%_
                                                         (##car _%$%e428207428257%_))
                                                        (_%$%tl428209428262%_
                                                         (##cdr _%$%e428207428257%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl428209428262%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%assert-restart428163%_
                                                           _%$%hd428208428260%_
                                                           _%assert428185%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g428188428214%_
                                                           _%$%g428189428217%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g428188428214%_
                                                   _%$%g428189428217%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop428201428240%_
                               _%$%target428198428235%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g428188428214%_ _%$%g428189428217%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g428188428214%_ _%$%g428189428217%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g428188428214%_
                                                   _%$%g428189428217%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g428188428214%_
                                               _%$%g428189428217%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g428188428214%_
                                           _%$%g428189428217%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g428188428214%_
                                   _%$%g428189428217%_))))))
                    (declare (not safe))
                    (_%$%g428187428289%_ _%kont428186%_)))))
          (if (pair? _%$%block428164428177%_)
              (let ((_%$%tl428169428295%_ (##cdr _%$%block428164428177%_)))
                (if (pair? _%$%tl428169428295%_)
                    (let ((_%$%tl428171428298%_ (##cdr _%$%tl428169428295%_)))
                      (if (pair? _%$%tl428171428298%_)
                          (let ((_%$%hd428172428301%_
                                 (##car _%$%tl428171428298%_))
                                (_%$%tl428173428303%_
                                 (##cdr _%$%tl428171428298%_)))
                            (let ((_%kont428306%_ _%$%hd428172428301%_))
                              (if (pair? _%$%tl428173428303%_)
                                  (let ((_%$%hd428174428308%_
                                         (##car _%$%tl428173428303%_))
                                        (_%$%tl428175428310%_
                                         (##cdr _%$%tl428173428303%_)))
                                    (let* ((_%assert428313%_
                                            _%$%hd428174428308%_)
                                           (_%maybe-bind428315%_
                                            _%$%tl428175428310%_))
                                      (declare (not safe))
                                      (_%$%K428167428292%_
                                       _%maybe-bind428315%_
                                       _%assert428313%_
                                       _%kont428306%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E428166428181%_)))))
                          (let () (declare (not safe)) (_%$%E428166428181%_))))
                    (let () (declare (not safe)) (_%$%E428166428181%_))))
              (let () (declare (not safe)) (_%$%E428166428181%_)))))))
  (define gxc#optimize-syntax-case
    (lambda (_%stx427792%_)
      (let* ((_%$%g427794427824%_
              (lambda (_%$%g427795427821%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g427795427821%_))))
             (_%$%g427793428157%_
              (lambda (_%$%g427795427827%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g427795427827%_))
                    (let ((_%$%e427799427829%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g427795427827%_))))
                      (let ((_%$%hd427800427832%_ (##car _%$%e427799427829%_))
                            (_%$%tl427801427834%_ (##cdr _%$%e427799427829%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd427800427832%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd427800427832%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl427801427834%_))
                                    (let ((_%$%e427802427837%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl427801427834%_))))
                                      (let ((_%$%hd427803427840%_
                                             (##car _%$%e427802427837%_))
                                            (_%$%tl427804427842%_
                                             (##cdr _%$%e427802427837%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd427803427840%_))
                                            (let ((_%$%e427805427845%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd427803427840%_))))
                                              (let ((_%$%hd427806427848%_
                                                     (##car _%$%e427805427845%_))
                                                    (_%$%tl427807427850%_
                                                     (##cdr _%$%e427805427845%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd427806427848%_))
                                                    (let ((_%$%e427808427853%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd427806427848%_))))
                                                      (let ((_%$%hd427809427856%_
                                                             (##car _%$%e427808427853%_))
                                                            (_%$%tl427810427858%_
                                                             (##cdr _%$%e427808427853%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd427809427856%_))
                                                            (let ((_%$%e427811427861%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd427809427856%_))))
                      (let ((_%$%hd427812427864%_ (##car _%$%e427811427861%_))
                            (_%$%tl427813427866%_ (##cdr _%$%e427811427861%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl427813427866%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl427810427858%_))
                                (let ((_%$%e427814427869%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl427810427858%_))))
                                  (let ((_%$%hd427815427872%_
                                         (##car _%$%e427814427869%_))
                                        (_%$%tl427816427874%_
                                         (##cdr _%$%e427814427869%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl427816427874%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl427807427850%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl427804427842%_))
                                                (let ((_%$%e427817427877%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl427804427842%_))))
                                                  (let ((_%$%hd427818427880%_
                                                         (##car _%$%e427817427877%_))
                                                        (_%$%tl427819427882%_
                                                         (##cdr _%$%e427817427877%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl427819427882%_))
                                                        (let _%lp427911%_ ((_%body427913%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd427818427880%_)
                                   (_%clauses427914%_ '()))
                  (let* ((_%__stx439076439077%_ _%body427913%_)
                         (_%$%g427917427964%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx439076439077%_)))))
                    (let ((_%__kont439078439079%_
                           (lambda (_%$%g427919428129%_
                                    _%$%g427920428130%_
                                    _%$%g427921428131%_)
                             (let ((__tmp439970
                                    (cons (cons _%$%g427921428131%_
                                                (let ()
                                                  (##fast-call
                                                   gxc#compile-e__0
                                                   _%$%g427920428130%_)))
                                          _%clauses427914%_)))
                               (declare (not safe))
                               (_%lp427911%_
                                _%$%g427919428129%_
                                __tmp439970))))
                          (_%__kont439080439081%_
                           (lambda (_%$%g427943428009%_ _%$%g427944428010%_)
                             (let ((_%$e428031%_ (length _%clauses427914%_)))
                               (if (eq? '0 _%$e428031%_)
                                   (let ((__tmp439971
                                          (cons '%#let-values
                                                (cons (cons (cons (cons _%$%hd427812427864%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%$%hd427815427872%_ '()))
                    '())
              (cons (let () (##fast-call gxc#compile-e__0 _%body427913%_))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp439971
                                      _%stx427792%_))
                                   (if (eq? '1 _%$e428031%_)
                                       (let* ((_%$%clauses428033428042%_
                                               _%clauses427914%_)
                                              (_%$%E428035428045%_
                                               (lambda ()
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"No clause matching"
                                                          _%$%clauses428033428042%_
                                                          '([[clause
                                                              .
                                                              clause-lambda]])))
                                                 '#!void))
                                              (_%$%K428036428051%_
                                               (lambda (_%clause-lambda428048%_
                                                        _%clause428049%_)
                                                 (let ((__tmp439972
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd427812427864%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%hd427815427872%_ '()))
                                  '())
                            (cons (cons '%#let-values
                                        (cons (cons (cons (cons _%clause428049%_
                                                                '())
                                                          (cons _%clause-lambda428048%_
                                                                '()))
                                                    '())
                                              (cons (let ()
                                                      (##fast-call
                                                       gxc#compile-e__0
                                                       _%body427913%_))
                                                    '())))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp439972
                                                    _%stx427792%_)))))
                                         (if (pair? _%$%clauses428033428042%_)
                                             (let ((_%$%hd428037428054%_
                                                    (##car _%$%clauses428033428042%_))
                                                   (_%$%tl428038428056%_
                                                    (##cdr _%$%clauses428033428042%_)))
                                               (if (pair? _%$%hd428037428054%_)
                                                   (let ((_%$%hd428039428059%_
                                                          (##car _%$%hd428037428054%_))
                                                         (_%$%tl428040428061%_
                                                          (##cdr _%$%hd428037428054%_)))
                                                     (let* ((_%clause428064%_
                                                             _%$%hd428039428059%_)
                                                            (_%clause-lambda428066%_
                                                             _%$%tl428040428061%_))
                                                       (if (null? _%$%tl428038428056%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K428036428051%_
                                                              _%clause-lambda428066%_
                                                              _%clause428064%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%E428035428045%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E428035428045%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E428035428045%_))))
                                       (gxc#optimize-syntax-case-body
                                        _%stx427792%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-e__0
                                           _%$%g427943428009%_))
                                        (cons _%$%hd427812427864%_
                                              _%$%hd427815427872%_)
                                        _%clauses427914%_)))))))
                      (let ((_%__match439143439144%_
                             (lambda (_%$%e427945427969%_
                                      _%$%hd427946427972%_
                                      _%$%tl427947427974%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#call
                                      _%$%hd427946427972%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl427947427974%_))
                                       (let ((_%$%e427948427977%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl427947427974%_))))
                                         (let ((_%$%tl427950427982%_
                                                (##cdr _%$%e427948427977%_))
                                               (_%$%hd427949427980%_
                                                (##car _%$%e427948427977%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd427949427980%_))
                                               (let ((_%$%e427951427985%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd427949427980%_))))
                                                 (let ((_%$%tl427953427990%_
                                                        (##cdr _%$%e427951427985%_))
                                                       (_%$%hd427952427988%_
                                                        (##car _%$%e427951427985%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd427952427988%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#ref
                                                              _%$%hd427952427988%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl427953427990%_))
                       (let ((_%$%e427954427993%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl427953427990%_))))
                         (let ((_%$%tl427956427998%_
                                (##cdr _%$%e427954427993%_))
                               (_%$%hd427955427996%_
                                (##car _%$%e427954427993%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl427956427998%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl427950427982%_))
                                   (let ((_%$%e427957428001%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl427950427982%_))))
                                     (let ((_%$%tl427959428006%_
                                            (##cdr _%$%e427957428001%_))
                                           (_%$%hd427958428004%_
                                            (##car _%$%e427957428001%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl427959428006%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont439080439081%_
                                              _%$%hd427958428004%_
                                              _%$%hd427955427996%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g427917427964%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g427917427964%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g427917427964%_)))))
                       (let () (declare (not safe)) (_%$%g427917427964%_)))
                   (let () (declare (not safe)) (_%$%g427917427964%_)))
               (let () (declare (not safe)) (_%$%g427917427964%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g427917427964%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g427917427964%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g427917427964%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx439076439077%_))
                            (let ((_%$%e427922428073%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx439076439077%_))))
                              (let ((_%$%tl427924428078%_
                                     (##cdr _%$%e427922428073%_))
                                    (_%$%hd427923428076%_
                                     (##car _%$%e427922428073%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd427923428076%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#let-values
                                           _%$%hd427923428076%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl427924428078%_))
                                            (let ((_%$%e427925428081%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl427924428078%_))))
                                              (let ((_%$%tl427927428086%_
                                                     (##cdr _%$%e427925428081%_))
                                                    (_%$%hd427926428084%_
                                                     (##car _%$%e427925428081%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd427926428084%_))
                                                    (let ((_%$%e427928428089%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd427926428084%_))))
                                                      (let ((_%$%tl427930428094%_
                                                             (##cdr _%$%e427928428089%_))
                                                            (_%$%hd427929428092%_
                                                             (##car _%$%e427928428089%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd427929428092%_))
                                                            (let ((_%$%e427931428097%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd427929428092%_))))
                      (let ((_%$%tl427933428102%_ (##cdr _%$%e427931428097%_))
                            (_%$%hd427932428100%_ (##car _%$%e427931428097%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd427932428100%_))
                            (let ((_%$%e427934428105%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd427932428100%_))))
                              (let ((_%$%tl427936428110%_
                                     (##cdr _%$%e427934428105%_))
                                    (_%$%hd427935428108%_
                                     (##car _%$%e427934428105%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl427936428110%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl427933428102%_))
                                        (let ((_%$%e427937428113%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl427933428102%_))))
                                          (let ((_%$%tl427939428118%_
                                                 (##cdr _%$%e427937428113%_))
                                                (_%$%hd427938428116%_
                                                 (##car _%$%e427937428113%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl427939428118%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl427930428094%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl427927428086%_))
                                                        (let ((_%$%e427940428121%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl427927428086%_))))
                  (let ((_%$%tl427942428126%_ (##cdr _%$%e427940428121%_))
                        (_%$%hd427941428124%_ (##car _%$%e427940428121%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl427942428126%_))
                        (let ()
                          (declare (not safe))
                          (_%__kont439078439079%_
                           _%$%hd427941428124%_
                           _%$%hd427938428116%_
                           _%$%hd427935428108%_))
                        (let () (declare (not safe)) (_%$%g427917427964%_)))))
                (let () (declare (not safe)) (_%$%g427917427964%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g427917427964%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g427917427964%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g427917427964%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g427917427964%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g427917427964%_)))))
                    (let () (declare (not safe)) (_%$%g427917427964%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g427917427964%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g427917427964%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match439143439144%_
                                           _%$%e427922428073%_
                                           _%$%hd427923428076%_
                                           _%$%tl427924428078%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g427917427964%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g427917427964%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g427794427824%_ _%$%g427795427827%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g427794427824%_
                                                   _%$%g427795427827%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g427794427824%_
                                               _%$%g427795427827%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g427794427824%_
                                           _%$%g427795427827%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g427794427824%_ _%$%g427795427827%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g427794427824%_ _%$%g427795427827%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g427794427824%_ _%$%g427795427827%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g427794427824%_
                                                       _%$%g427795427827%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g427794427824%_
                                               _%$%g427795427827%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g427794427824%_
                                       _%$%g427795427827%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g427794427824%_ _%$%g427795427827%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g427794427824%_ _%$%g427795427827%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g427794427824%_ _%$%g427795427827%_))))))
        (declare (not safe))
        (_%$%g427793428157%_ _%stx427792%_))))
  (define gxc#optimize-syntax-case-body
    (lambda (_%stx427720%_ _%expr427721%_ _%negation427722%_ _%clauses427723%_)
      (letrec ((_%normalize427725%_
                (lambda (_%clauses427753%_)
                  (let* ((_%$%clauses427754427763%_ _%clauses427753%_)
                         (_%$%E427756427766%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%clauses427754427763%_
                                     '([[id . kont] . rest])))
                            '#!void))
                         (_%$%K427757427773%_
                          (lambda (_%rest427769%_ _%kont427770%_ _%id427771%_)
                            (cons (cons '#f _%kont427770%_) _%rest427769%_))))
                    (if (pair? _%$%clauses427754427763%_)
                        (let ((_%$%hd427758427776%_
                               (##car _%$%clauses427754427763%_))
                              (_%$%tl427759427778%_
                               (##cdr _%$%clauses427754427763%_)))
                          (if (pair? _%$%hd427758427776%_)
                              (let ((_%$%hd427760427781%_
                                     (##car _%$%hd427758427776%_))
                                    (_%$%tl427761427783%_
                                     (##cdr _%$%hd427758427776%_)))
                                (let* ((_%id427786%_ _%$%hd427760427781%_)
                                       (_%kont427788%_ _%$%tl427761427783%_)
                                       (_%rest427790%_ _%$%tl427759427778%_))
                                  (declare (not safe))
                                  (_%$%K427757427773%_
                                   _%rest427790%_
                                   _%kont427788%_
                                   _%id427786%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%E427756427766%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E427756427766%_)))))))
        (let ((__tmp439974
               (lambda ()
                 (let* ((_%id427728%_
                         (let ((__tmp439975 (##gensym '__stx)))
                           (##fast-call make-symbol__0 __tmp439975)))
                        (_%id427730%_
                         (let ()
                           (##fast-call gx#core-quote-syntax__0 _%id427728%_)))
                        (_%_427732%_
                         (let ()
                           (##fast-call
                            gxc#compile-bind-runtime!
                            _%id427730%_)))
                        (_g439976_
                         (gxc#optimize-syntax-case-clauses
                          _%clauses427723%_
                          (car _%negation427722%_))))
                   (begin
                     #!void
                     (let ((_%clauses427734%_ (##values-ref _g439976_ 0))
                           (_%konts427735%_ (##values-ref _g439976_ 1)))
                       (let* ((_%clauses427744%_
                               (map (lambda (_%$%g427736427739%_
                                             _%$%g427737427741%_)
                                      (gxc#optimize-syntax-case-closure
                                       _%$%g427736427739%_
                                       _%$%g427737427741%_
                                       _%id427730%_))
                                    _%clauses427734%_
                                    (append (map car (cdr _%clauses427734%_))
                                            (cons (car _%negation427722%_)
                                                  '()))))
                              (_%clauses427746%_
                               (let ()
                                 (declare (not safe))
                                 (_%normalize427725%_ _%clauses427744%_)))
                              (_%negation427748%_
                               (gxc#optimize-syntax-case-closure
                                _%negation427722%_
                                '#f
                                _%id427730%_))
                              (_%body427750%_
                               (gxc#optimize-match-body
                                _%stx427720%_
                                _%negation427748%_
                                _%clauses427746%_
                                _%konts427735%_))
                              (__tmp439977
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id427730%_ '())
                                                       (cons _%expr427721%_
                                                             '()))
                                                 '())
                                           (cons _%body427750%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp439977
                          _%stx427720%_)))))))
              (__tmp439973
               (let ((__obj439828
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj439828))
                 __obj439828)))
          (##fast-call
           call-with-parameters__1
           __tmp439974
           gx#current-expander-context
           __tmp439973)))))
  (define gxc#optimize-syntax-case-clauses
    (lambda (_%clauses426483%_ _%negation-id426484%_)
      (letrec ((_%xform-e426486%_
                (lambda (_%expr426868%_
                         _%kont-id426869%_
                         _%kont-box426870%_
                         _%negation-id426871%_)
                  (let* ((_%__stx439278439279%_ _%expr426868%_)
                         (_%$%g426877427010%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx439278439279%_)))))
                    (let ((_%__kont439280439281%_
                           (lambda (_%$%g426879427696%_
                                    _%$%g426880427697%_
                                    _%$%g426881427698%_)
                             (let ((_%K427715%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e426486%_
                                       _%$%g426880427697%_
                                       _%kont-id426869%_
                                       _%kont-box426870%_
                                       _%negation-id426871%_))))
                               (cons '%#if
                                     (cons _%$%g426881427698%_
                                           (cons _%K427715%_
                                                 (cons _%$%g426879427696%_
                                                       '())))))))
                          (_%__kont439282439283%_
                           (lambda (_%$%g426894427611%_
                                    _%$%g426895427612%_
                                    _%$%g426896427613%_
                                    _%$%g426897427614%_
                                    _%$%g426898427615%_)
                             (let* ((_%id427650%_
                                     (let ((__tmp439978 (##gensym '__splice)))
                                       (##fast-call
                                        make-symbol__0
                                        __tmp439978)))
                                    (_%id427652%_
                                     (let ()
                                       (##fast-call
                                        gx#core-quote-syntax__0
                                        _%id427650%_)))
                                    (_%_427654%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-bind-runtime!
                                        _%id427652%_)))
                                    (_%body427656%_
                                     (let ()
                                       (declare (not safe))
                                       (_%xform-e426486%_
                                        _%$%g426894427611%_
                                        _%kont-id426869%_
                                        _%kont-box426870%_
                                        _%negation-id426871%_))))
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id427652%_ '())
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#call))
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                'gx#syntax-split-splice->vector))
                                             '()))
                                 _%$%g426895427612%_))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons '%#let-values
                                                       (cons (cons (cons (cons _%$%g426898427615%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '())
                                 (cons (cons '%#call
                                             (cons '(%#ref ##vector-ref)
                                                   (cons (cons '%#ref
                                                               (cons _%id427652%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))
                 (cons '(%#quote 0) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '()))
                           (cons (cons (cons _%$%g426897427614%_ '())
                                       (cons (cons '%#call
                                                   (cons '(%#ref ##vector-ref)
                                                         (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%id427652%_ '()))
                       (cons '(%#quote 1) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))
                                 '()))
                     (cons _%body427656%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))
                          (_%__kont439284439285%_
                           (lambda (_%$%g426935427493%_ _%$%g426936427494%_)
                             (let ((_%body427508%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e426486%_
                                       _%$%g426935427493%_
                                       _%kont-id426869%_
                                       _%kont-box426870%_
                                       _%negation-id426871%_))))
                               (cons '%#let-values
                                     (cons _%$%g426936427494%_
                                           (cons _%body427508%_ '()))))))
                          (_%__kont439286439287%_
                           (lambda (_%$%g426946427437%_
                                    _%$%g426947427438%_
                                    _%$%g426948427439%_)
                             (let ((_%lambda-expr427462%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-loop-e426487%_
                                       _%$%g426947427438%_
                                       _%kont-id426869%_
                                       _%kont-box426870%_
                                       _%negation-id426871%_))))
                               (cons '%#letrec-values
                                     (cons (cons (cons (cons _%$%g426948427439%_
                                                             '())
                                                       (cons _%lambda-expr427462%_
                                                             '()))
                                                 '())
                                           (cons _%$%g426946427437%_ '()))))))
                          (_%__kont439288439289%_
                           (lambda (_%$%g426970427099%_
                                    _%$%g426971427100%_
                                    _%$%g426972427101%_)
                             (let* ((_%__stx439180439181%_ _%$%g426971427100%_)
                                    (_%$%g427130427173%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx439180439181%_)))))
                               (let ((_%__kont439182439183%_
                                      (lambda (_%$%g427132427289%_
                                               _%$%g427133427290%_
                                               _%$%g427134427291%_
                                               _%$%g427135427292%_)
                                        (let ((_%kont427333%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp439979
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g427325427328%_ _%$%g427326427330%_)
                            (cons _%$%g427325427328%_ _%$%g427326427330%_))))
                     (##fast-call
                      foldr__0
                      __tmp439979
                      '()
                      _%$%g426972427101%_))
                   (cons _%$%g427134427291%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box426870%_
                                           _%kont427333%_)
                                          (let* ((_%kont-args427344%_
                                                  (map (lambda (_%id427335%_)
                                                         (cons '%#ref
                                                               (cons _%id427335%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
               (let ((__tmp439980
                      (lambda (_%$%g427336427339%_ _%$%g427337427341%_)
                        (cons _%$%g427336427339%_ _%$%g427337427341%_))))
                 (##fast-call foldr__0 __tmp439980 '() _%$%g426972427101%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body427346%_
                                                  (cons '%#if
                                                        (cons _%$%g427135427292%_
                                                              (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons '%#ref
                                              (cons _%kont-id426869%_ '()))
                                        _%kont-args427344%_))
                            (cons (cons (let ()
                                          (##fast-call
                                           gx#datum->syntax__0
                                           '#f
                                           '%#call))
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g427133427290%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g427132427289%_
                                                                '()))
                                                    '())))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? (let ((__tmp439981
                                                              (lambda (_%$%g427348427351%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g427349427353%_)
                        (cons _%$%g427348427351%_ _%$%g427349427353%_))))
                 (##fast-call foldr__0 __tmp439981 '() _%$%g426972427101%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%body427346%_
                                                (cons '%#let-values
                                                      (cons (map (lambda (_%id427356%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%arg427357%_)
                           (cons (cons _%id427356%_ '())
                                 (cons _%arg427357%_ '())))
                         (let ((__tmp439982
                                (lambda (_%$%g427358427361%_
                                         _%$%g427359427363%_)
                                  (cons _%$%g427358427361%_
                                        _%$%g427359427363%_))))
                           (##fast-call
                            foldr__0
                            __tmp439982
                            '()
                            _%$%g426972427101%_))
                         (let ((__tmp439983
                                (lambda (_%$%g427365427368%_
                                         _%$%g427366427370%_)
                                  (cons _%$%g427365427368%_
                                        _%$%g427366427370%_))))
                           (##fast-call
                            foldr__0
                            __tmp439983
                            '()
                            _%$%g426970427099%_)))
                    (cons _%body427346%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (_%__kont439184439185%_
                                      (lambda ()
                                        (let ((_%kont427187%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp439984
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g427179427182%_ _%$%g427180427184%_)
                            (cons _%$%g427179427182%_ _%$%g427180427184%_))))
                     (##fast-call
                      foldr__0
                      __tmp439984
                      '()
                      _%$%g426972427101%_))
                   (cons _%$%g426971427100%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box426870%_
                                           _%kont427187%_)
                                          (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%kont-id426869%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (let ((__tmp439985
                     (lambda (_%$%g427188427191%_ _%$%g427189427193%_)
                       (cons _%$%g427188427191%_ _%$%g427189427193%_))))
                (##fast-call
                 foldr__0
                 __tmp439985
                 '()
                 _%$%g426970427099%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ((_%__match439275439276%_
                                        (lambda (_%$%e427136427201%_
                                                 _%$%hd427137427204%_
                                                 _%$%tl427138427206%_
                                                 _%$%e427139427209%_
                                                 _%$%hd427140427212%_
                                                 _%$%tl427141427214%_
                                                 _%$%e427142427217%_
                                                 _%$%hd427143427220%_
                                                 _%$%tl427144427222%_
                                                 _%$%e427145427225%_
                                                 _%$%hd427146427228%_
                                                 _%$%tl427147427230%_
                                                 _%$%e427148427233%_
                                                 _%$%hd427149427236%_
                                                 _%$%tl427150427238%_
                                                 _%$%e427151427241%_
                                                 _%$%hd427152427244%_
                                                 _%$%tl427153427246%_
                                                 _%$%e427154427249%_
                                                 _%$%hd427155427252%_
                                                 _%$%tl427156427254%_
                                                 _%$%e427157427257%_
                                                 _%$%hd427158427260%_
                                                 _%$%tl427159427262%_
                                                 _%$%e427160427265%_
                                                 _%$%hd427161427268%_
                                                 _%$%tl427162427270%_
                                                 _%$%e427163427273%_
                                                 _%$%hd427164427276%_
                                                 _%$%tl427165427278%_
                                                 _%$%e427166427281%_
                                                 _%$%hd427167427284%_
                                                 _%$%tl427168427286%_)
                                          (let ((_%$%g427132427289%_
                                                 _%$%hd427167427284%_)
                                                (_%$%g427133427290%_
                                                 _%$%hd427158427260%_)
                                                (_%$%g427134427291%_
                                                 _%$%hd427143427220%_)
                                                (_%$%g427135427292%_
                                                 _%$%hd427140427212%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gxc#compile-free-identifier=?
                                                   _%$%g427133427290%_
                                                   _%negation-id426871%_))
                                                (_%__kont439182439183%_
                                                 _%$%g427132427289%_
                                                 _%$%g427133427290%_
                                                 _%$%g427134427291%_
                                                 _%$%g427135427292%_)
                                                (_%__kont439184439185%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx439180439181%_))
                                       (let ((_%$%e427136427201%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx439180439181%_))))
                                         (let ((_%$%tl427138427206%_
                                                (##cdr _%$%e427136427201%_))
                                               (_%$%hd427137427204%_
                                                (##car _%$%e427136427201%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd427137427204%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#if
                                                      _%$%hd427137427204%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl427138427206%_))
                                                       (let ((_%$%e427139427209%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl427138427206%_))))
                 (let ((_%$%tl427141427214%_ (##cdr _%$%e427139427209%_))
                       (_%$%hd427140427212%_ (##car _%$%e427139427209%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%tl427141427214%_))
                       (let ((_%$%e427142427217%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl427141427214%_))))
                         (let ((_%$%tl427144427222%_
                                (##cdr _%$%e427142427217%_))
                               (_%$%hd427143427220%_
                                (##car _%$%e427142427217%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl427144427222%_))
                               (let ((_%$%e427145427225%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl427144427222%_))))
                                 (let ((_%$%tl427147427230%_
                                        (##cdr _%$%e427145427225%_))
                                       (_%$%hd427146427228%_
                                        (##car _%$%e427145427225%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd427146427228%_))
                                       (let ((_%$%e427148427233%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd427146427228%_))))
                                         (let ((_%$%tl427150427238%_
                                                (##cdr _%$%e427148427233%_))
                                               (_%$%hd427149427236%_
                                                (##car _%$%e427148427233%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd427149427236%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#call
                                                      _%$%hd427149427236%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl427150427238%_))
                                                       (let ((_%$%e427151427241%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl427150427238%_))))
                 (let ((_%$%tl427153427246%_ (##cdr _%$%e427151427241%_))
                       (_%$%hd427152427244%_ (##car _%$%e427151427241%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd427152427244%_))
                       (let ((_%$%e427154427249%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd427152427244%_))))
                         (let ((_%$%tl427156427254%_
                                (##cdr _%$%e427154427249%_))
                               (_%$%hd427155427252%_
                                (##car _%$%e427154427249%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd427155427252%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#ref
                                      _%$%hd427155427252%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl427156427254%_))
                                       (let ((_%$%e427157427257%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl427156427254%_))))
                                         (let ((_%$%tl427159427262%_
                                                (##cdr _%$%e427157427257%_))
                                               (_%$%hd427158427260%_
                                                (##car _%$%e427157427257%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl427159427262%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl427153427246%_))
                                                   (let ((_%$%e427160427265%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl427153427246%_))))
                                                     (let ((_%$%tl427162427270%_
                                                            (##cdr _%$%e427160427265%_))
                                                           (_%$%hd427161427268%_
                                                            (##car _%$%e427160427265%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd427161427268%_))
                                                           (let ((_%$%e427163427273%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd427161427268%_))))
                     (let ((_%$%tl427165427278%_ (##cdr _%$%e427163427273%_))
                           (_%$%hd427164427276%_ (##car _%$%e427163427273%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd427164427276%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#ref
                                  _%$%hd427164427276%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl427165427278%_))
                                   (let ((_%$%e427166427281%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl427165427278%_))))
                                     (let ((_%$%tl427168427286%_
                                            (##cdr _%$%e427166427281%_))
                                           (_%$%hd427167427284%_
                                            (##car _%$%e427166427281%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl427168427286%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl427162427270%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl427147427230%_))
                                                   (_%__match439275439276%_
                                                    _%$%e427136427201%_
                                                    _%$%hd427137427204%_
                                                    _%$%tl427138427206%_
                                                    _%$%e427139427209%_
                                                    _%$%hd427140427212%_
                                                    _%$%tl427141427214%_
                                                    _%$%e427142427217%_
                                                    _%$%hd427143427220%_
                                                    _%$%tl427144427222%_
                                                    _%$%e427145427225%_
                                                    _%$%hd427146427228%_
                                                    _%$%tl427147427230%_
                                                    _%$%e427148427233%_
                                                    _%$%hd427149427236%_
                                                    _%$%tl427150427238%_
                                                    _%$%e427151427241%_
                                                    _%$%hd427152427244%_
                                                    _%$%tl427153427246%_
                                                    _%$%e427154427249%_
                                                    _%$%hd427155427252%_
                                                    _%$%tl427156427254%_
                                                    _%$%e427157427257%_
                                                    _%$%hd427158427260%_
                                                    _%$%tl427159427262%_
                                                    _%$%e427160427265%_
                                                    _%$%hd427161427268%_
                                                    _%$%tl427162427270%_
                                                    _%$%e427163427273%_
                                                    _%$%hd427164427276%_
                                                    _%$%tl427165427278%_
                                                    _%$%e427166427281%_
                                                    _%$%hd427167427284%_
                                                    _%$%tl427168427286%_)
                                                   (_%__kont439184439185%_))
                                               (_%__kont439184439185%_))
                                           (_%__kont439184439185%_))))
                                   (_%__kont439184439185%_))
                               (_%__kont439184439185%_))
                           (_%__kont439184439185%_))))
                   (_%__kont439184439185%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont439184439185%_))
                                               (_%__kont439184439185%_))))
                                       (_%__kont439184439185%_))
                                   (_%__kont439184439185%_))
                               (_%__kont439184439185%_))))
                       (_%__kont439184439185%_))))
               (_%__kont439184439185%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont439184439185%_))
                                               (_%__kont439184439185%_))))
                                       (_%__kont439184439185%_))))
                               (_%__kont439184439185%_))))
                       (_%__kont439184439185%_))))
               (_%__kont439184439185%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont439184439185%_))
                                               (_%__kont439184439185%_))))
                                       (_%__kont439184439185%_))))))))
                      (let* ((_%__match439535439536%_
                              (lambda (_%$%e426973427015%_
                                       _%$%hd426974427018%_
                                       _%$%tl426975427020%_
                                       _%$%e426976427023%_
                                       _%$%hd426977427026%_
                                       _%$%tl426978427028%_
                                       _%$%e426979427031%_
                                       _%$%hd426980427034%_
                                       _%$%tl426981427036%_
                                       _%$%e426982427039%_
                                       _%$%hd426983427042%_
                                       _%$%tl426984427044%_
                                       _%__splice439290439291%_
                                       _%$%target426985427047%_
                                       _%$%tl426987427049%_)
                                (letrec ((_%$%loop426988427052%_
                                          (lambda (_%$%hd426986427055%_
                                                   _%$%id426992427057%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426986427055%_))
                                                (let ((_%$%e426989427059%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426986427055%_))))
                                                  (let ((_%$%lp-tl426991427064%_
                                                         (##cdr _%$%e426989427059%_))
                                                        (_%$%lp-hd426990427062%_
                                                         (##car _%$%e426989427059%_)))
                                                    (let ((__tmp439986
                                                           (cons _%$%lp-hd426990427062%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id426992427057%_)))
              (declare (not safe))
              (_%$%loop426988427052%_ _%$%lp-tl426991427064%_ __tmp439986))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id426993427067%_
                                                       (reverse _%$%id426992427057%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl426984427044%_))
                                                      (let ((_%$%e426994427069%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl426984427044%_))))
                                                        (let ((_%$%tl426996427074%_
                                                               (##cdr _%$%e426994427069%_))
                                                              (_%$%hd426995427072%_
                                                               (##car _%$%e426994427069%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl426996427074%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%tl426978427028%_))
                          (let ((_%__splice439292439293%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%tl426978427028%_
                                    '0))))
                            (let ((_%$%tl426999427079%_
                                   (##vector-ref _%__splice439292439293%_ '1))
                                  (_%$%target426997427077%_
                                   (##vector-ref _%__splice439292439293%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl426999427079%_))
                                  (letrec ((_%$%loop427000427082%_
                                            (lambda (_%$%hd426998427085%_
                                                     _%$%arg427004427087%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd426998427085%_))
                                                  (let ((_%$%e427001427089%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd426998427085%_))))
                                                    (let ((_%$%lp-tl427003427094%_
                                                           (##cdr _%$%e427001427089%_))
                                                          (_%$%lp-hd427002427092%_
                                                           (##car _%$%e427001427089%_)))
                                                      (let ((__tmp439987
                                                             (cons _%$%lp-hd427002427092%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg427004427087%_)))
                (declare (not safe))
                (_%$%loop427000427082%_ _%$%lp-tl427003427094%_ __tmp439987))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%arg427005427097%_
                                                         (reverse _%$%arg427004427087%_)))
                                                    (_%__kont439288439289%_
                                                     _%$%arg427005427097%_
                                                     _%$%hd426995427072%_
                                                     _%$%id426993427067%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop427000427082%_
                                       _%$%target426997427077%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g426877427010%_)))))
                          (let () (declare (not safe)) (_%$%g426877427010%_)))
                      (let () (declare (not safe)) (_%$%g426877427010%_)))))
              (let () (declare (not safe)) (_%$%g426877427010%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop426988427052%_
                                     _%$%target426985427047%_
                                     '())))))
                             (_%__match439503439504%_
                              (lambda (_%$%e426973427015%_
                                       _%$%hd426974427018%_
                                       _%$%tl426975427020%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd426974427018%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426975427020%_))
                                        (let ((_%$%e426976427023%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426975427020%_))))
                                          (let ((_%$%tl426978427028%_
                                                 (##cdr _%$%e426976427023%_))
                                                (_%$%hd426977427026%_
                                                 (##car _%$%e426976427023%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426977427026%_))
                                                (let ((_%$%e426979427031%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426977427026%_))))
                                                  (let ((_%$%tl426981427036%_
                                                         (##cdr _%$%e426979427031%_))
                                                        (_%$%hd426980427034%_
                                                         (##car _%$%e426979427031%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd426980427034%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#lambda
                                                               _%$%hd426980427034%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl426981427036%_))
                        (let ((_%$%e426982427039%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl426981427036%_))))
                          (let ((_%$%tl426984427044%_
                                 (##cdr _%$%e426982427039%_))
                                (_%$%hd426983427042%_
                                 (##car _%$%e426982427039%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair/null?
                                   _%$%hd426983427042%_))
                                (let ((_%__splice439290439291%_
                                       (let ()
                                         (##fast-call
                                          gx#syntax-split-splice->vector
                                          _%$%hd426983427042%_
                                          '0))))
                                  (let ((_%$%tl426987427049%_
                                         (##vector-ref
                                          _%__splice439290439291%_
                                          '1))
                                        (_%$%target426985427047%_
                                         (##vector-ref
                                          _%__splice439290439291%_
                                          '0)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl426987427049%_))
                                        (_%__match439535439536%_
                                         _%$%e426973427015%_
                                         _%$%hd426974427018%_
                                         _%$%tl426975427020%_
                                         _%$%e426976427023%_
                                         _%$%hd426977427026%_
                                         _%$%tl426978427028%_
                                         _%$%e426979427031%_
                                         _%$%hd426980427034%_
                                         _%$%tl426981427036%_
                                         _%$%e426982427039%_
                                         _%$%hd426983427042%_
                                         _%$%tl426984427044%_
                                         _%__splice439290439291%_
                                         _%$%target426985427047%_
                                         _%$%tl426987427049%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426877427010%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426877427010%_)))))
                        (let () (declare (not safe)) (_%$%g426877427010%_)))
                    (let () (declare (not safe)) (_%$%g426877427010%_)))
                (let () (declare (not safe)) (_%$%g426877427010%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426877427010%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426877427010%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g426877427010%_)))))
                             (_%__match439449439450%_
                              (lambda (_%$%e426949427381%_
                                       _%$%hd426950427384%_
                                       _%$%tl426951427386%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd426950427384%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426951427386%_))
                                        (let ((_%$%e426952427389%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426951427386%_))))
                                          (let ((_%$%tl426954427394%_
                                                 (##cdr _%$%e426952427389%_))
                                                (_%$%hd426953427392%_
                                                 (##car _%$%e426952427389%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426953427392%_))
                                                (let ((_%$%e426955427397%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426953427392%_))))
                                                  (let ((_%$%tl426957427402%_
                                                         (##cdr _%$%e426955427397%_))
                                                        (_%$%hd426956427400%_
                                                         (##car _%$%e426955427397%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd426956427400%_))
                                                        (let ((_%$%e426958427405%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd426956427400%_))))
                  (let ((_%$%tl426960427410%_ (##cdr _%$%e426958427405%_))
                        (_%$%hd426959427408%_ (##car _%$%e426958427405%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd426959427408%_))
                        (let ((_%$%e426961427413%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd426959427408%_))))
                          (let ((_%$%tl426963427418%_
                                 (##cdr _%$%e426961427413%_))
                                (_%$%hd426962427416%_
                                 (##car _%$%e426961427413%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl426963427418%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl426960427410%_))
                                    (let ((_%$%e426964427421%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl426960427410%_))))
                                      (let ((_%$%tl426966427426%_
                                             (##cdr _%$%e426964427421%_))
                                            (_%$%hd426965427424%_
                                             (##car _%$%e426964427421%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl426966427426%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl426957427402%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl426954427394%_))
                                                    (let ((_%$%e426967427429%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl426954427394%_))))
                                                      (let ((_%$%tl426969427434%_
                                                             (##cdr _%$%e426967427429%_))
                                                            (_%$%hd426968427432%_
                                                             (##car _%$%e426967427429%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl426969427434%_))
                                                            (_%__kont439286439287%_
                                                             _%$%hd426968427432%_
                                                             _%$%hd426965427424%_
                                                             _%$%hd426962427416%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g426877427010%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g426877427010%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426877427010%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426877427010%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g426877427010%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426877427010%_)))))
                        (let () (declare (not safe)) (_%$%g426877427010%_)))))
                (let () (declare (not safe)) (_%$%g426877427010%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426877427010%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426877427010%_)))
                                    (_%__match439503439504%_
                                     _%$%e426949427381%_
                                     _%$%hd426950427384%_
                                     _%$%tl426951427386%_))))
                             (_%__match439433439434%_
                              (lambda (_%$%e426937427469%_
                                       _%$%hd426938427472%_
                                       _%$%tl426939427474%_
                                       _%$%e426940427477%_
                                       _%$%hd426941427480%_
                                       _%$%tl426942427482%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl426942427482%_))
                                    (let ((_%$%e426943427485%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl426942427482%_))))
                                      (let ((_%$%tl426945427490%_
                                             (##cdr _%$%e426943427485%_))
                                            (_%$%hd426944427488%_
                                             (##car _%$%e426943427485%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl426945427490%_))
                                            (_%__kont439284439285%_
                                             _%$%hd426944427488%_
                                             _%$%hd426941427480%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426877427010%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g426877427010%_)))))
                             (_%__match439417439418%_
                              (lambda (_%$%e426899427515%_
                                       _%$%hd426900427518%_
                                       _%$%tl426901427520%_
                                       _%$%e426902427523%_
                                       _%$%hd426903427526%_
                                       _%$%tl426904427528%_
                                       _%$%e426905427531%_
                                       _%$%hd426906427534%_
                                       _%$%tl426907427536%_
                                       _%$%e426908427539%_
                                       _%$%hd426909427542%_
                                       _%$%tl426910427544%_
                                       _%$%e426911427547%_
                                       _%$%hd426912427550%_
                                       _%$%tl426913427552%_
                                       _%$%e426914427555%_
                                       _%$%hd426915427558%_
                                       _%$%tl426916427560%_
                                       _%$%e426917427563%_
                                       _%$%hd426918427566%_
                                       _%$%tl426919427568%_
                                       _%$%e426920427571%_
                                       _%$%hd426921427574%_
                                       _%$%tl426922427576%_
                                       _%$%e426923427579%_
                                       _%$%hd426924427582%_
                                       _%$%tl426925427584%_
                                       _%$%e426926427587%_
                                       _%$%hd426927427590%_
                                       _%$%tl426928427592%_
                                       _%$%e426929427595%_
                                       _%$%hd426930427598%_
                                       _%$%tl426931427600%_
                                       _%$%e426932427603%_
                                       _%$%hd426933427606%_
                                       _%$%tl426934427608%_)
                                (let ((_%$%g426894427611%_
                                       _%$%hd426933427606%_)
                                      (_%$%g426895427612%_
                                       _%$%tl426925427584%_)
                                      (_%$%g426896427613%_
                                       _%$%hd426930427598%_)
                                      (_%$%g426897427614%_
                                       _%$%hd426915427558%_)
                                      (_%$%g426898427615%_
                                       _%$%hd426912427550%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#runtime-identifier=?
                                         _%$%g426896427613%_
                                         'gx#syntax-split-splice))
                                      (_%__kont439282439283%_
                                       _%$%g426894427611%_
                                       _%$%g426895427612%_
                                       _%$%g426896427613%_
                                       _%$%g426897427614%_
                                       _%$%g426898427615%_)
                                      (_%__kont439284439285%_
                                       _%$%hd426933427606%_
                                       _%$%hd426903427526%_)))))
                             (_%__match439331439332%_
                              (lambda (_%$%e426899427515%_
                                       _%$%hd426900427518%_
                                       _%$%tl426901427520%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd426900427518%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426901427520%_))
                                        (let ((_%$%e426902427523%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426901427520%_))))
                                          (let ((_%$%tl426904427528%_
                                                 (##cdr _%$%e426902427523%_))
                                                (_%$%hd426903427526%_
                                                 (##car _%$%e426902427523%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426903427526%_))
                                                (let ((_%$%e426905427531%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426903427526%_))))
                                                  (let ((_%$%tl426907427536%_
                                                         (##cdr _%$%e426905427531%_))
                                                        (_%$%hd426906427534%_
                                                         (##car _%$%e426905427531%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd426906427534%_))
                                                        (let ((_%$%e426908427539%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd426906427534%_))))
                  (let ((_%$%tl426910427544%_ (##cdr _%$%e426908427539%_))
                        (_%$%hd426909427542%_ (##car _%$%e426908427539%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd426909427542%_))
                        (let ((_%$%e426911427547%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd426909427542%_))))
                          (let ((_%$%tl426913427552%_
                                 (##cdr _%$%e426911427547%_))
                                (_%$%hd426912427550%_
                                 (##car _%$%e426911427547%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl426913427552%_))
                                (let ((_%$%e426914427555%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl426913427552%_))))
                                  (let ((_%$%tl426916427560%_
                                         (##cdr _%$%e426914427555%_))
                                        (_%$%hd426915427558%_
                                         (##car _%$%e426914427555%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl426916427560%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl426910427544%_))
                                            (let ((_%$%e426917427563%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl426910427544%_))))
                                              (let ((_%$%tl426919427568%_
                                                     (##cdr _%$%e426917427563%_))
                                                    (_%$%hd426918427566%_
                                                     (##car _%$%e426917427563%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd426918427566%_))
                                                    (let ((_%$%e426920427571%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd426918427566%_))))
                                                      (let ((_%$%tl426922427576%_
                                                             (##cdr _%$%e426920427571%_))
                                                            (_%$%hd426921427574%_
                                                             (##car _%$%e426920427571%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd426921427574%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd426921427574%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl426922427576%_))
                            (let ((_%$%e426923427579%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl426922427576%_))))
                              (let ((_%$%tl426925427584%_
                                     (##cdr _%$%e426923427579%_))
                                    (_%$%hd426924427582%_
                                     (##car _%$%e426923427579%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd426924427582%_))
                                    (let ((_%$%e426926427587%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd426924427582%_))))
                                      (let ((_%$%tl426928427592%_
                                             (##cdr _%$%e426926427587%_))
                                            (_%$%hd426927427590%_
                                             (##car _%$%e426926427587%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd426927427590%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd426927427590%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl426928427592%_))
                                                    (let ((_%$%e426929427595%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl426928427592%_))))
                                                      (let ((_%$%tl426931427600%_
                                                             (##cdr _%$%e426929427595%_))
                                                            (_%$%hd426930427598%_
                                                             (##car _%$%e426929427595%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl426931427600%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl426919427568%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl426907427536%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl426904427528%_))
                                (let ((_%$%e426932427603%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl426904427528%_))))
                                  (let ((_%$%tl426934427608%_
                                         (##cdr _%$%e426932427603%_))
                                        (_%$%hd426933427606%_
                                         (##car _%$%e426932427603%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl426934427608%_))
                                        (_%__match439417439418%_
                                         _%$%e426899427515%_
                                         _%$%hd426900427518%_
                                         _%$%tl426901427520%_
                                         _%$%e426902427523%_
                                         _%$%hd426903427526%_
                                         _%$%tl426904427528%_
                                         _%$%e426905427531%_
                                         _%$%hd426906427534%_
                                         _%$%tl426907427536%_
                                         _%$%e426908427539%_
                                         _%$%hd426909427542%_
                                         _%$%tl426910427544%_
                                         _%$%e426911427547%_
                                         _%$%hd426912427550%_
                                         _%$%tl426913427552%_
                                         _%$%e426914427555%_
                                         _%$%hd426915427558%_
                                         _%$%tl426916427560%_
                                         _%$%e426917427563%_
                                         _%$%hd426918427566%_
                                         _%$%tl426919427568%_
                                         _%$%e426920427571%_
                                         _%$%hd426921427574%_
                                         _%$%tl426922427576%_
                                         _%$%e426923427579%_
                                         _%$%hd426924427582%_
                                         _%$%tl426925427584%_
                                         _%$%e426926427587%_
                                         _%$%hd426927427590%_
                                         _%$%tl426928427592%_
                                         _%$%e426929427595%_
                                         _%$%hd426930427598%_
                                         _%$%tl426931427600%_
                                         _%$%e426932427603%_
                                         _%$%hd426933427606%_
                                         _%$%tl426934427608%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426877427010%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426877427010%_)))
                            (_%__match439433439434%_
                             _%$%e426899427515%_
                             _%$%hd426900427518%_
                             _%$%tl426901427520%_
                             _%$%e426902427523%_
                             _%$%hd426903427526%_
                             _%$%tl426904427528%_))
                        (_%__match439433439434%_
                         _%$%e426899427515%_
                         _%$%hd426900427518%_
                         _%$%tl426901427520%_
                         _%$%e426902427523%_
                         _%$%hd426903427526%_
                         _%$%tl426904427528%_))
                    (_%__match439433439434%_
                     _%$%e426899427515%_
                     _%$%hd426900427518%_
                     _%$%tl426901427520%_
                     _%$%e426902427523%_
                     _%$%hd426903427526%_
                     _%$%tl426904427528%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match439433439434%_
                                                     _%$%e426899427515%_
                                                     _%$%hd426900427518%_
                                                     _%$%tl426901427520%_
                                                     _%$%e426902427523%_
                                                     _%$%hd426903427526%_
                                                     _%$%tl426904427528%_))
                                                (_%__match439433439434%_
                                                 _%$%e426899427515%_
                                                 _%$%hd426900427518%_
                                                 _%$%tl426901427520%_
                                                 _%$%e426902427523%_
                                                 _%$%hd426903427526%_
                                                 _%$%tl426904427528%_))
                                            (_%__match439433439434%_
                                             _%$%e426899427515%_
                                             _%$%hd426900427518%_
                                             _%$%tl426901427520%_
                                             _%$%e426902427523%_
                                             _%$%hd426903427526%_
                                             _%$%tl426904427528%_))))
                                    (_%__match439433439434%_
                                     _%$%e426899427515%_
                                     _%$%hd426900427518%_
                                     _%$%tl426901427520%_
                                     _%$%e426902427523%_
                                     _%$%hd426903427526%_
                                     _%$%tl426904427528%_))))
                            (_%__match439433439434%_
                             _%$%e426899427515%_
                             _%$%hd426900427518%_
                             _%$%tl426901427520%_
                             _%$%e426902427523%_
                             _%$%hd426903427526%_
                             _%$%tl426904427528%_))
                        (_%__match439433439434%_
                         _%$%e426899427515%_
                         _%$%hd426900427518%_
                         _%$%tl426901427520%_
                         _%$%e426902427523%_
                         _%$%hd426903427526%_
                         _%$%tl426904427528%_))
                    (_%__match439433439434%_
                     _%$%e426899427515%_
                     _%$%hd426900427518%_
                     _%$%tl426901427520%_
                     _%$%e426902427523%_
                     _%$%hd426903427526%_
                     _%$%tl426904427528%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match439433439434%_
                                                     _%$%e426899427515%_
                                                     _%$%hd426900427518%_
                                                     _%$%tl426901427520%_
                                                     _%$%e426902427523%_
                                                     _%$%hd426903427526%_
                                                     _%$%tl426904427528%_))))
                                            (_%__match439433439434%_
                                             _%$%e426899427515%_
                                             _%$%hd426900427518%_
                                             _%$%tl426901427520%_
                                             _%$%e426902427523%_
                                             _%$%hd426903427526%_
                                             _%$%tl426904427528%_))
                                        (_%__match439433439434%_
                                         _%$%e426899427515%_
                                         _%$%hd426900427518%_
                                         _%$%tl426901427520%_
                                         _%$%e426902427523%_
                                         _%$%hd426903427526%_
                                         _%$%tl426904427528%_))))
                                (_%__match439433439434%_
                                 _%$%e426899427515%_
                                 _%$%hd426900427518%_
                                 _%$%tl426901427520%_
                                 _%$%e426902427523%_
                                 _%$%hd426903427526%_
                                 _%$%tl426904427528%_))))
                        (_%__match439433439434%_
                         _%$%e426899427515%_
                         _%$%hd426900427518%_
                         _%$%tl426901427520%_
                         _%$%e426902427523%_
                         _%$%hd426903427526%_
                         _%$%tl426904427528%_))))
                (_%__match439433439434%_
                 _%$%e426899427515%_
                 _%$%hd426900427518%_
                 _%$%tl426901427520%_
                 _%$%e426902427523%_
                 _%$%hd426903427526%_
                 _%$%tl426904427528%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match439433439434%_
                                                 _%$%e426899427515%_
                                                 _%$%hd426900427518%_
                                                 _%$%tl426901427520%_
                                                 _%$%e426902427523%_
                                                 _%$%hd426903427526%_
                                                 _%$%tl426904427528%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426877427010%_)))
                                    (_%__match439449439450%_
                                     _%$%e426899427515%_
                                     _%$%hd426900427518%_
                                     _%$%tl426901427520%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx439278439279%_))
                            (let ((_%$%e426882427664%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx439278439279%_))))
                              (let ((_%$%tl426884427669%_
                                     (##cdr _%$%e426882427664%_))
                                    (_%$%hd426883427667%_
                                     (##car _%$%e426882427664%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd426883427667%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd426883427667%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl426884427669%_))
                                            (let ((_%$%e426885427672%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl426884427669%_))))
                                              (let ((_%$%tl426887427677%_
                                                     (##cdr _%$%e426885427672%_))
                                                    (_%$%hd426886427675%_
                                                     (##car _%$%e426885427672%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl426887427677%_))
                                                    (let ((_%$%e426888427680%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl426887427677%_))))
                                                      (let ((_%$%tl426890427685%_
                                                             (##cdr _%$%e426888427680%_))
                                                            (_%$%hd426889427683%_
                                                             (##car _%$%e426888427680%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl426890427685%_))
                                                            (let ((_%$%e426891427688%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl426890427685%_))))
                      (let ((_%$%tl426893427693%_ (##cdr _%$%e426891427688%_))
                            (_%$%hd426892427691%_ (##car _%$%e426891427688%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl426893427693%_))
                            (_%__kont439280439281%_
                             _%$%hd426892427691%_
                             _%$%hd426889427683%_
                             _%$%hd426886427675%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g426877427010%_)))))
                    (let () (declare (not safe)) (_%$%g426877427010%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g426877427010%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426877427010%_)))
                                        (_%__match439331439332%_
                                         _%$%e426882427664%_
                                         _%$%hd426883427667%_
                                         _%$%tl426884427669%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g426877427010%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g426877427010%_))))))))
               (_%xform-loop-e426487%_
                (lambda (_%expr426696%_
                         _%kont-id426697%_
                         _%kont-box426698%_
                         _%negation-id426699%_)
                  (let* ((_%$%g426701426741%_
                          (lambda (_%$%g426702426738%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g426702426738%_))))
                         (_%$%g426700426865%_
                          (lambda (_%$%g426702426744%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g426702426744%_))
                                (let ((_%$%e426707426746%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g426702426744%_))))
                                  (let ((_%$%hd426708426749%_
                                         (##car _%$%e426707426746%_))
                                        (_%$%tl426709426751%_
                                         (##cdr _%$%e426707426746%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd426708426749%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd426708426749%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl426709426751%_))
                                                (let ((_%$%e426710426754%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl426709426751%_))))
                                                  (let ((_%$%hd426711426757%_
                                                         (##car _%$%e426710426754%_))
                                                        (_%$%tl426712426759%_
                                                         (##cdr _%$%e426710426754%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd426711426757%_))
                                                        (let ((_g439988_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd426711426757%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target426713426762%_ (##values-ref _g439988_ 0))
                          (_%$%tl426715426764%_ (##values-ref _g439988_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl426715426764%_))
                          (letrec ((_%$%loop426716426767%_
                                    (lambda (_%$%hd426714426770%_
                                             _%$%id426720426772%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd426714426770%_))
                                          (let ((_%$%e426717426774%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd426714426770%_))))
                                            (let ((_%$%lp-hd426718426777%_
                                                   (##car _%$%e426717426774%_))
                                                  (_%$%lp-tl426719426779%_
                                                   (##cdr _%$%e426717426774%_)))
                                              (let ((__tmp439989
                                                     (cons _%$%lp-hd426718426777%_
                                                           _%$%id426720426772%_)))
                                                (declare (not safe))
                                                (_%$%loop426716426767%_
                                                 _%$%lp-tl426719426779%_
                                                 __tmp439989))))
                                          (let ((_%$%id426721426782%_
                                                 (reverse _%$%id426720426772%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl426712426759%_))
                                                (let ((_%$%e426722426784%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl426712426759%_))))
                                                  (let ((_%$%hd426723426787%_
                                                         (##car _%$%e426722426784%_))
                                                        (_%$%tl426724426789%_
                                                         (##cdr _%$%e426722426784%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd426723426787%_))
                                                        (let ((_%$%e426725426792%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd426723426787%_))))
                  (let ((_%$%hd426726426795%_ (##car _%$%e426725426792%_))
                        (_%$%tl426727426797%_ (##cdr _%$%e426725426792%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd426726426795%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#if
                               _%$%hd426726426795%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl426727426797%_))
                                (let ((_%$%e426728426800%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl426727426797%_))))
                                  (let ((_%$%hd426729426803%_
                                         (##car _%$%e426728426800%_))
                                        (_%$%tl426730426805%_
                                         (##cdr _%$%e426728426800%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426730426805%_))
                                        (let ((_%$%e426731426808%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426730426805%_))))
                                          (let ((_%$%hd426732426811%_
                                                 (##car _%$%e426731426808%_))
                                                (_%$%tl426733426813%_
                                                 (##cdr _%$%e426731426808%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl426733426813%_))
                                                (let ((_%$%e426734426816%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl426733426813%_))))
                                                  (let ((_%$%hd426735426819%_
                                                         (##car _%$%e426734426816%_))
                                                        (_%$%tl426736426821%_
                                                         (##cdr _%$%e426734426816%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl426736426821%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl426724426789%_))
                                                            (let ((_%E426856%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (_%xform-e426486%_
                              _%$%hd426735426819%_
                              _%kont-id426697%_
                              _%kont-box426698%_
                              _%negation-id426699%_))))
                      (cons '%#lambda
                            (cons (let ((__tmp439990
                                         (lambda (_%$%g426857426860%_
                                                  _%$%g426858426862%_)
                                           (cons _%$%g426857426860%_
                                                 _%$%g426858426862%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp439990
                                     '()
                                     _%$%id426721426782%_))
                                  (cons (cons '%#if
                                              (cons _%$%hd426729426803%_
                                                    (cons _%$%hd426732426811%_
                                                          (cons _%E426856%_
                                                                '()))))
                                        '()))))
                    (let ()
                      (declare (not safe))
                      (_%$%g426701426741%_ _%$%g426702426744%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g426701426741%_ _%$%g426702426744%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426701426741%_
                                                   _%$%g426702426744%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426701426741%_
                                           _%$%g426702426744%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426701426741%_ _%$%g426702426744%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g426701426741%_ _%$%g426702426744%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g426701426741%_ _%$%g426702426744%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g426701426741%_ _%$%g426702426744%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426701426741%_
                                                   _%$%g426702426744%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop426716426767%_
                               _%$%target426713426762%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g426701426741%_ _%$%g426702426744%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g426701426741%_ _%$%g426702426744%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426701426741%_
                                                   _%$%g426702426744%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426701426741%_
                                               _%$%g426702426744%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426701426741%_
                                           _%$%g426702426744%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426701426741%_
                                   _%$%g426702426744%_))))))
                    (declare (not safe))
                    (_%$%g426700426865%_ _%expr426696%_))))
               (_%clause-e426488%_
                (lambda (_%clause-lambda426566%_
                         _%kont-id426567%_
                         _%rest426568%_)
                  (letrec* ((_%kont-box426570%_ (box '#f)))
                    (let* ((_%negation-id426614%_
                            (let* ((_%$%rest426575426585%_ _%rest426568%_)
                                   (_%$%else426577426593%_
                                    (lambda () _%negation-id426484%_))
                                   (_%$%K426579426599%_
                                    (lambda (_%clause426596%_
                                             _%clause-id426597%_)
                                      _%clause-id426597%_)))
                              (if (pair? _%$%rest426575426585%_)
                                  (let ((_%$%hd426580426602%_
                                         (##car _%$%rest426575426585%_)))
                                    (if (pair? _%$%hd426580426602%_)
                                        (let ((_%$%hd426582426605%_
                                               (##car _%$%hd426580426602%_))
                                              (_%$%tl426583426607%_
                                               (##cdr _%$%hd426580426602%_)))
                                          (let* ((_%clause-id426610%_
                                                  _%$%hd426582426605%_)
                                                 (_%clause426612%_
                                                  _%$%tl426583426607%_))
                                            (declare (not safe))
                                            (_%$%K426579426599%_
                                             _%clause426612%_
                                             _%clause-id426610%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else426577426593%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else426577426593%_)))))
                           (_%$%g426616426636%_
                            (lambda (_%$%g426617426633%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g426617426633%_))))
                           (_%$%g426615426693%_
                            (lambda (_%$%g426617426639%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%g426617426639%_))
                                  (let ((_%$%e426620426641%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%g426617426639%_))))
                                    (let ((_%$%hd426621426644%_
                                           (##car _%$%e426620426641%_))
                                          (_%$%tl426622426646%_
                                           (##cdr _%$%e426620426641%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd426621426644%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#lambda
                                                 _%$%hd426621426644%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl426622426646%_))
                                                  (let ((_%$%e426623426649%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl426622426646%_))))
                                                    (let ((_%$%hd426624426652%_
                                                           (##car _%$%e426623426649%_))
                                                          (_%$%tl426625426654%_
                                                           (##cdr _%$%e426623426649%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd426624426652%_))
                                                          (let ((_%$%e426626426657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd426624426652%_))))
                    (let ((_%$%hd426627426660%_ (##car _%$%e426626426657%_))
                          (_%$%tl426628426662%_ (##cdr _%$%e426626426657%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl426628426662%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl426625426654%_))
                              (let ((_%$%e426629426665%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl426625426654%_))))
                                (let ((_%$%hd426630426668%_
                                       (##car _%$%e426629426665%_))
                                      (_%$%tl426631426670%_
                                       (##cdr _%$%e426629426665%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl426631426670%_))
                                      (let ((_%body426691%_
                                             (let ()
                                               (declare (not safe))
                                               (_%xform-e426486%_
                                                _%$%hd426630426668%_
                                                _%kont-id426567%_
                                                _%kont-box426570%_
                                                _%negation-id426614%_))))
                                        (values (cons '%#lambda
                                                      (cons (cons _%$%hd426627426660%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%body426691%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (unbox _%kont-box426570%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g426616426636%_
                                         _%$%g426617426639%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g426616426636%_ _%$%g426617426639%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g426616426636%_ _%$%g426617426639%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g426616426636%_ _%$%g426617426639%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g426616426636%_
                                                     _%$%g426617426639%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g426616426636%_
                                                 _%$%g426617426639%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g426616426636%_
                                             _%$%g426617426639%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g426616426636%_
                                     _%$%g426617426639%_))))))
                      (declare (not safe))
                      (_%$%g426615426693%_ _%clause-lambda426566%_))))))
        (let _%lp426490%_ ((_%rest426492%_ _%clauses426483%_)
                           (_%clauses426493%_ '())
                           (_%konts426494%_ '()))
          (let* ((_%$%rest426495426503%_ _%rest426492%_)
                 (_%$%else426497426511%_
                  (lambda ()
                    (values (reverse _%clauses426493%_)
                            (reverse _%konts426494%_))))
                 (_%$%K426499426554%_
                  (lambda (_%rest426514%_ _%clause426515%_)
                    (let* ((_%$%clause426516426523%_ _%clause426515%_)
                           (_%$%E426518426526%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause426516426523%_
                                       '([clause-id . clause-lambda])))
                              '#!void))
                           (_%$%K426519426542%_
                            (lambda (_%clause-lambda426529%_
                                     _%clause-id426530%_)
                              (let* ((_%id426532%_
                                      (let ((__tmp439991 (##gensym '__kont)))
                                        (##fast-call
                                         make-symbol__0
                                         __tmp439991)))
                                     (_%id426534%_
                                      (let ()
                                        (##fast-call
                                         gx#core-quote-syntax__0
                                         _%id426532%_)))
                                     (_%_426536%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-bind-runtime!
                                         _%id426534%_)))
                                     (_g439992_
                                      (let ()
                                        (declare (not safe))
                                        (_%clause-e426488%_
                                         _%clause-lambda426529%_
                                         _%id426534%_
                                         _%rest426514%_))))
                                (begin
                                  #!void
                                  (let ((_%clause-lambda426538%_
                                         (##values-ref _g439992_ 0))
                                        (_%kont426539%_
                                         (##values-ref _g439992_ 1)))
                                    (let ((__tmp439994
                                           (cons (cons _%clause-id426530%_
                                                       _%clause-lambda426538%_)
                                                 _%clauses426493%_))
                                          (__tmp439993
                                           (cons (cons _%id426534%_
                                                       _%kont426539%_)
                                                 _%konts426494%_)))
                                      (declare (not safe))
                                      (_%lp426490%_
                                       _%rest426514%_
                                       __tmp439994
                                       __tmp439993))))))))
                      (if (pair? _%$%clause426516426523%_)
                          (let ((_%$%hd426520426545%_
                                 (##car _%$%clause426516426523%_))
                                (_%$%tl426521426547%_
                                 (##cdr _%$%clause426516426523%_)))
                            (let* ((_%clause-id426550%_ _%$%hd426520426545%_)
                                   (_%clause-lambda426552%_
                                    _%$%tl426521426547%_))
                              (declare (not safe))
                              (_%$%K426519426542%_
                               _%clause-lambda426552%_
                               _%clause-id426550%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E426518426526%_)))))))
            (if (pair? _%$%rest426495426503%_)
                (let ((_%$%hd426500426557%_ (##car _%$%rest426495426503%_))
                      (_%$%tl426501426559%_ (##cdr _%$%rest426495426503%_)))
                  (let* ((_%clause426562%_ _%$%hd426500426557%_)
                         (_%rest426564%_ _%$%tl426501426559%_))
                    (declare (not safe))
                    (_%$%K426499426554%_ _%rest426564%_ _%clause426562%_)))
                (let () (declare (not safe)) (_%$%else426497426511%_))))))))
  (define gxc#optimize-syntax-case-closure
    (lambda (_%clause425832%_ _%negation425833%_ _%target425834%_)
      (letrec ((_%closure-e425836%_
                (lambda (_%expr425952%_)
                  (let* ((_%__stx439538439539%_ _%expr425952%_)
                         (_%$%g425959426074%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx439538439539%_)))))
                    (let ((_%__kont439540439541%_
                           (lambda (_%$%g425961426461%_
                                    _%$%g425962426462%_
                                    _%$%g425963426463%_)
                             (cons '%#if
                                   (cons _%$%g425963426463%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e425836%_
                                                  _%$%g425962426462%_))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (_%closure-e425836%_
                                                        _%$%g425961426461%_))
                                                     '()))))))
                          (_%__kont439542439543%_
                           (lambda (_%$%g425976426409%_ _%$%g425977426410%_)
                             (cons '%#let-values
                                   (cons _%$%g425977426410%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e425836%_
                                                  _%$%g425976426409%_))
                                               '())))))
                          (_%__kont439544439545%_
                           (lambda (_%$%g425987426355%_
                                    _%$%g425988426356%_
                                    _%$%g425989426357%_)
                             (cons '%#letrec-values
                                   (cons (cons (cons (cons _%$%g425989426357%_
                                                           '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%closure-e425836%_
                                                              _%$%g425988426356%_))
                                                           '()))
                                               '())
                                         (cons _%$%g425987426355%_ '())))))
                          (_%__kont439546439547%_
                           (lambda (_%$%g426011426268%_ _%$%g426012426269%_)
                             (cons '%#lambda
                                   (cons (let ((__tmp439995
                                                (lambda (_%$%g426286426289%_
                                                         _%$%g426287426291%_)
                                                  (cons _%$%g426286426289%_
                                                        _%$%g426287426291%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp439995
                                            '()
                                            _%$%g426012426269%_))
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e425836%_
                                                  _%$%g426011426268%_))
                                               '())))))
                          (_%__kont439550439551%_
                           (lambda (_%$%g426031426200%_)
                             (cons '%#call
                                   (cons (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g426031426200%_ '()))
                                         '()))))
                          (_%__kont439552439553%_
                           (lambda (_%$%g426047426133%_ _%$%g426048426134%_)
                             _%expr425952%_)))
                      (let* ((_%__match439771439772%_
                              (lambda (_%$%e426049426079%_
                                       _%$%hd426050426082%_
                                       _%$%tl426051426084%_
                                       _%$%e426052426087%_
                                       _%$%hd426053426090%_
                                       _%$%tl426054426092%_
                                       _%$%e426055426095%_
                                       _%$%hd426056426098%_
                                       _%$%tl426057426100%_
                                       _%$%e426058426103%_
                                       _%$%hd426059426106%_
                                       _%$%tl426060426108%_
                                       _%__splice439554439555%_
                                       _%$%target426061426111%_
                                       _%$%tl426063426113%_)
                                (letrec ((_%$%loop426064426116%_
                                          (lambda (_%$%hd426062426119%_
                                                   _%$%arg426068426121%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426062426119%_))
                                                (let ((_%$%e426065426123%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426062426119%_))))
                                                  (let ((_%$%lp-tl426067426128%_
                                                         (##cdr _%$%e426065426123%_))
                                                        (_%$%lp-hd426066426126%_
                                                         (##car _%$%e426065426123%_)))
                                                    (let ((__tmp439996
                                                           (cons _%$%lp-hd426066426126%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%arg426068426121%_)))
              (declare (not safe))
              (_%$%loop426064426116%_ _%$%lp-tl426067426128%_ __tmp439996))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%arg426069426131%_
                                                       (reverse _%$%arg426068426121%_)))
                                                  (_%__kont439552439553%_
                                                   _%$%arg426069426131%_
                                                   _%$%hd426059426106%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop426064426116%_
                                     _%$%target426061426111%_
                                     '())))))
                             (_%__match439763439764%_
                              (lambda (_%$%e426049426079%_
                                       _%$%hd426050426082%_
                                       _%$%tl426051426084%_
                                       _%$%e426052426087%_
                                       _%$%hd426053426090%_
                                       _%$%tl426054426092%_
                                       _%$%e426055426095%_
                                       _%$%hd426056426098%_
                                       _%$%tl426057426100%_
                                       _%$%e426058426103%_
                                       _%$%hd426059426106%_
                                       _%$%tl426060426108%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl426054426092%_))
                                    (let ((_%__splice439554439555%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl426054426092%_
                                              '0))))
                                      (let ((_%$%tl426063426113%_
                                             (##vector-ref
                                              _%__splice439554439555%_
                                              '1))
                                            (_%$%target426061426111%_
                                             (##vector-ref
                                              _%__splice439554439555%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl426063426113%_))
                                            (_%__match439771439772%_
                                             _%$%e426049426079%_
                                             _%$%hd426050426082%_
                                             _%$%tl426051426084%_
                                             _%$%e426052426087%_
                                             _%$%hd426053426090%_
                                             _%$%tl426054426092%_
                                             _%$%e426055426095%_
                                             _%$%hd426056426098%_
                                             _%$%tl426057426100%_
                                             _%$%e426058426103%_
                                             _%$%hd426059426106%_
                                             _%$%tl426060426108%_
                                             _%__splice439554439555%_
                                             _%$%target426061426111%_
                                             _%$%tl426063426113%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425959426074%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425959426074%_)))))
                             (_%__match439729439730%_
                              (lambda (_%$%e426032426160%_
                                       _%$%hd426033426163%_
                                       _%$%tl426034426165%_
                                       _%$%e426035426168%_
                                       _%$%hd426036426171%_
                                       _%$%tl426037426173%_
                                       _%$%e426038426176%_
                                       _%$%hd426039426179%_
                                       _%$%tl426040426181%_
                                       _%$%e426041426184%_
                                       _%$%hd426042426187%_
                                       _%$%tl426043426189%_
                                       _%$%e426044426192%_
                                       _%$%hd426045426195%_
                                       _%$%tl426046426197%_)
                                (let ((_%$%g426031426200%_
                                       _%$%hd426042426187%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#compile-free-identifier=?
                                         _%$%g426031426200%_
                                         _%negation425833%_))
                                      (_%__kont439550439551%_
                                       _%$%g426031426200%_)
                                      (_%__match439763439764%_
                                       _%$%e426032426160%_
                                       _%$%hd426033426163%_
                                       _%$%tl426034426165%_
                                       _%$%e426035426168%_
                                       _%$%hd426036426171%_
                                       _%$%tl426037426173%_
                                       _%$%e426038426176%_
                                       _%$%hd426039426179%_
                                       _%$%tl426040426181%_
                                       _%$%e426041426184%_
                                       _%$%hd426042426187%_
                                       _%$%tl426043426189%_)))))
                             (_%__match439695439696%_
                              (lambda (_%$%e426032426160%_
                                       _%$%hd426033426163%_
                                       _%$%tl426034426165%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd426033426163%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426034426165%_))
                                        (let ((_%$%e426035426168%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426034426165%_))))
                                          (let ((_%$%tl426037426173%_
                                                 (##cdr _%$%e426035426168%_))
                                                (_%$%hd426036426171%_
                                                 (##car _%$%e426035426168%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426036426171%_))
                                                (let ((_%$%e426038426176%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426036426171%_))))
                                                  (let ((_%$%tl426040426181%_
                                                         (##cdr _%$%e426038426176%_))
                                                        (_%$%hd426039426179%_
                                                         (##car _%$%e426038426176%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd426039426179%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd426039426179%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl426040426181%_))
                        (let ((_%$%e426041426184%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl426040426181%_))))
                          (let ((_%$%tl426043426189%_
                                 (##cdr _%$%e426041426184%_))
                                (_%$%hd426042426187%_
                                 (##car _%$%e426041426184%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl426043426189%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl426037426173%_))
                                    (let ((_%$%e426044426192%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl426037426173%_))))
                                      (let ((_%$%tl426046426197%_
                                             (##cdr _%$%e426044426192%_))
                                            (_%$%hd426045426195%_
                                             (##car _%$%e426044426192%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl426046426197%_))
                                            (_%__match439729439730%_
                                             _%$%e426032426160%_
                                             _%$%hd426033426163%_
                                             _%$%tl426034426165%_
                                             _%$%e426035426168%_
                                             _%$%hd426036426171%_
                                             _%$%tl426037426173%_
                                             _%$%e426038426176%_
                                             _%$%hd426039426179%_
                                             _%$%tl426040426181%_
                                             _%$%e426041426184%_
                                             _%$%hd426042426187%_
                                             _%$%tl426043426189%_
                                             _%$%e426044426192%_
                                             _%$%hd426045426195%_
                                             _%$%tl426046426197%_)
                                            (_%__match439763439764%_
                                             _%$%e426032426160%_
                                             _%$%hd426033426163%_
                                             _%$%tl426034426165%_
                                             _%$%e426035426168%_
                                             _%$%hd426036426171%_
                                             _%$%tl426037426173%_
                                             _%$%e426038426176%_
                                             _%$%hd426039426179%_
                                             _%$%tl426040426181%_
                                             _%$%e426041426184%_
                                             _%$%hd426042426187%_
                                             _%$%tl426043426189%_))))
                                    (_%__match439763439764%_
                                     _%$%e426032426160%_
                                     _%$%hd426033426163%_
                                     _%$%tl426034426165%_
                                     _%$%e426035426168%_
                                     _%$%hd426036426171%_
                                     _%$%tl426037426173%_
                                     _%$%e426038426176%_
                                     _%$%hd426039426179%_
                                     _%$%tl426040426181%_
                                     _%$%e426041426184%_
                                     _%$%hd426042426187%_
                                     _%$%tl426043426189%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425959426074%_)))))
                        (let () (declare (not safe)) (_%$%g425959426074%_)))
                    (let () (declare (not safe)) (_%$%g425959426074%_)))
                (let () (declare (not safe)) (_%$%g425959426074%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425959426074%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425959426074%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425959426074%_)))))
                             (_%__match439687439688%_
                              (lambda (_%$%e426013426222%_
                                       _%$%hd426014426225%_
                                       _%$%tl426015426227%_
                                       _%$%e426016426230%_
                                       _%$%hd426017426233%_
                                       _%$%tl426018426235%_
                                       _%__splice439548439549%_
                                       _%$%target426019426238%_
                                       _%$%tl426021426240%_)
                                (letrec ((_%$%loop426022426243%_
                                          (lambda (_%$%hd426020426246%_
                                                   _%$%id426026426248%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426020426246%_))
                                                (let ((_%$%e426023426250%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426020426246%_))))
                                                  (let ((_%$%lp-tl426025426255%_
                                                         (##cdr _%$%e426023426250%_))
                                                        (_%$%lp-hd426024426253%_
                                                         (##car _%$%e426023426250%_)))
                                                    (let ((__tmp439997
                                                           (cons _%$%lp-hd426024426253%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id426026426248%_)))
              (declare (not safe))
              (_%$%loop426022426243%_ _%$%lp-tl426025426255%_ __tmp439997))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id426027426258%_
                                                       (reverse _%$%id426026426248%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl426018426235%_))
                                                      (let ((_%$%e426028426260%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl426018426235%_))))
                                                        (let ((_%$%tl426030426265%_
                                                               (##cdr _%$%e426028426260%_))
                                                              (_%$%hd426029426263%_
                                                               (##car _%$%e426028426260%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl426030426265%_))
                      (_%__kont439546439547%_
                       _%$%hd426029426263%_
                       _%$%id426027426258%_)
                      (let () (declare (not safe)) (_%$%g425959426074%_)))))
              (let () (declare (not safe)) (_%$%g425959426074%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop426022426243%_
                                     _%$%target426019426238%_
                                     '())))))
                             (_%__match439671439672%_
                              (lambda (_%$%e426013426222%_
                                       _%$%hd426014426225%_
                                       _%$%tl426015426227%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#lambda
                                       _%$%hd426014426225%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426015426227%_))
                                        (let ((_%$%e426016426230%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426015426227%_))))
                                          (let ((_%$%tl426018426235%_
                                                 (##cdr _%$%e426016426230%_))
                                                (_%$%hd426017426233%_
                                                 (##car _%$%e426016426230%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd426017426233%_))
                                                (let ((_%__splice439548439549%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd426017426233%_
                                                          '0))))
                                                  (let ((_%$%tl426021426240%_
                                                         (##vector-ref
                                                          _%__splice439548439549%_
                                                          '1))
                                                        (_%$%target426019426238%_
                                                         (##vector-ref
                                                          _%__splice439548439549%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl426021426240%_))
                                                        (_%__match439687439688%_
                                                         _%$%e426013426222%_
                                                         _%$%hd426014426225%_
                                                         _%$%tl426015426227%_
                                                         _%$%e426016426230%_
                                                         _%$%hd426017426233%_
                                                         _%$%tl426018426235%_
                                                         _%__splice439548439549%_
                                                         _%$%target426019426238%_
                                                         _%$%tl426021426240%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g425959426074%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425959426074%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425959426074%_)))
                                    (_%__match439695439696%_
                                     _%$%e426013426222%_
                                     _%$%hd426014426225%_
                                     _%$%tl426015426227%_))))
                             (_%__match439617439618%_
                              (lambda (_%$%e425990426299%_
                                       _%$%hd425991426302%_
                                       _%$%tl425992426304%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd425991426302%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl425992426304%_))
                                        (let ((_%$%e425993426307%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl425992426304%_))))
                                          (let ((_%$%tl425995426312%_
                                                 (##cdr _%$%e425993426307%_))
                                                (_%$%hd425994426310%_
                                                 (##car _%$%e425993426307%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd425994426310%_))
                                                (let ((_%$%e425996426315%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd425994426310%_))))
                                                  (let ((_%$%tl425998426320%_
                                                         (##cdr _%$%e425996426315%_))
                                                        (_%$%hd425997426318%_
                                                         (##car _%$%e425996426315%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd425997426318%_))
                                                        (let ((_%$%e425999426323%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd425997426318%_))))
                  (let ((_%$%tl426001426328%_ (##cdr _%$%e425999426323%_))
                        (_%$%hd426000426326%_ (##car _%$%e425999426323%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd426000426326%_))
                        (let ((_%$%e426002426331%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd426000426326%_))))
                          (let ((_%$%tl426004426336%_
                                 (##cdr _%$%e426002426331%_))
                                (_%$%hd426003426334%_
                                 (##car _%$%e426002426331%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl426004426336%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl426001426328%_))
                                    (let ((_%$%e426005426339%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl426001426328%_))))
                                      (let ((_%$%tl426007426344%_
                                             (##cdr _%$%e426005426339%_))
                                            (_%$%hd426006426342%_
                                             (##car _%$%e426005426339%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl426007426344%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl425998426320%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl425995426312%_))
                                                    (let ((_%$%e426008426347%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl425995426312%_))))
                                                      (let ((_%$%tl426010426352%_
                                                             (##cdr _%$%e426008426347%_))
                                                            (_%$%hd426009426350%_
                                                             (##car _%$%e426008426347%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl426010426352%_))
                                                            (_%__kont439544439545%_
                                                             _%$%hd426009426350%_
                                                             _%$%hd426006426342%_
                                                             _%$%hd426003426334%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g425959426074%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425959426074%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425959426074%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425959426074%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425959426074%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425959426074%_)))))
                        (let () (declare (not safe)) (_%$%g425959426074%_)))))
                (let () (declare (not safe)) (_%$%g425959426074%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425959426074%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425959426074%_)))
                                    (_%__match439671439672%_
                                     _%$%e425990426299%_
                                     _%$%hd425991426302%_
                                     _%$%tl425992426304%_))))
                             (_%__match439593439594%_
                              (lambda (_%$%e425978426385%_
                                       _%$%hd425979426388%_
                                       _%$%tl425980426390%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd425979426388%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl425980426390%_))
                                        (let ((_%$%e425981426393%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl425980426390%_))))
                                          (let ((_%$%tl425983426398%_
                                                 (##cdr _%$%e425981426393%_))
                                                (_%$%hd425982426396%_
                                                 (##car _%$%e425981426393%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425983426398%_))
                                                (let ((_%$%e425984426401%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425983426398%_))))
                                                  (let ((_%$%tl425986426406%_
                                                         (##cdr _%$%e425984426401%_))
                                                        (_%$%hd425985426404%_
                                                         (##car _%$%e425984426401%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl425986426406%_))
                                                        (_%__kont439542439543%_
                                                         _%$%hd425985426404%_
                                                         _%$%hd425982426396%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g425959426074%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425959426074%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425959426074%_)))
                                    (_%__match439617439618%_
                                     _%$%e425978426385%_
                                     _%$%hd425979426388%_
                                     _%$%tl425980426390%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx439538439539%_))
                            (let ((_%$%e425964426429%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx439538439539%_))))
                              (let ((_%$%tl425966426434%_
                                     (##cdr _%$%e425964426429%_))
                                    (_%$%hd425965426432%_
                                     (##car _%$%e425964426429%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd425965426432%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd425965426432%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425966426434%_))
                                            (let ((_%$%e425967426437%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425966426434%_))))
                                              (let ((_%$%tl425969426442%_
                                                     (##cdr _%$%e425967426437%_))
                                                    (_%$%hd425968426440%_
                                                     (##car _%$%e425967426437%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl425969426442%_))
                                                    (let ((_%$%e425970426445%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl425969426442%_))))
                                                      (let ((_%$%tl425972426450%_
                                                             (##cdr _%$%e425970426445%_))
                                                            (_%$%hd425971426448%_
                                                             (##car _%$%e425970426445%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425972426450%_))
                                                            (let ((_%$%e425973426453%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425972426450%_))))
                      (let ((_%$%tl425975426458%_ (##cdr _%$%e425973426453%_))
                            (_%$%hd425974426456%_ (##car _%$%e425973426453%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425975426458%_))
                            (_%__kont439540439541%_
                             _%$%hd425974426456%_
                             _%$%hd425971426448%_
                             _%$%hd425968426440%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g425959426074%_)))))
                    (let () (declare (not safe)) (_%$%g425959426074%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425959426074%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425959426074%_)))
                                        (_%__match439593439594%_
                                         _%$%e425964426429%_
                                         _%$%hd425965426432%_
                                         _%$%tl425966426434%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425959426074%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425959426074%_)))))))))
        (let* ((_%$%clause425837425844%_ _%clause425832%_)
               (_%$%E425839425847%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause425837425844%_
                           '([id . kont])))
                  '#!void))
               (_%$%K425840425940%_
                (lambda (_%kont425850%_ _%id425851%_)
                  (let* ((_%$%g425853425873%_
                          (lambda (_%$%g425854425870%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g425854425870%_))))
                         (_%$%g425852425937%_
                          (lambda (_%$%g425854425876%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g425854425876%_))
                                (let ((_%$%e425857425878%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g425854425876%_))))
                                  (let ((_%$%hd425858425881%_
                                         (##car _%$%e425857425878%_))
                                        (_%$%tl425859425883%_
                                         (##cdr _%$%e425857425878%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd425858425881%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd425858425881%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425859425883%_))
                                                (let ((_%$%e425860425886%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425859425883%_))))
                                                  (let ((_%$%hd425861425889%_
                                                         (##car _%$%e425860425886%_))
                                                        (_%$%tl425862425891%_
                                                         (##cdr _%$%e425860425886%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd425861425889%_))
                                                        (let ((_%$%e425863425894%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd425861425889%_))))
                  (let ((_%$%hd425864425897%_ (##car _%$%e425863425894%_))
                        (_%$%tl425865425899%_ (##cdr _%$%e425863425894%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl425865425899%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl425862425891%_))
                            (let ((_%$%e425866425902%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl425862425891%_))))
                              (let ((_%$%hd425867425905%_
                                     (##car _%$%e425866425902%_))
                                    (_%$%tl425868425907%_
                                     (##cdr _%$%e425866425902%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl425868425907%_))
                                    (let* ((_%body425932%_
                                            (let ()
                                              (##fast-call
                                               gxc#apply-expression-subst__%
                                               '#f
                                               _%$%hd425864425897%_
                                               _%target425834%_
                                               _%$%hd425867425905%_)))
                                           (_%body425934%_
                                            (if _%negation425833%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%closure-e425836%_
                                                   _%body425932%_))
                                                _%body425932%_)))
                                      (let ((__tmp439999
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%id425851%_)))
                                            (__tmp439998
                                             (let ((__obj439829
                                                    (##structure
                                                     gxc#!lambda::t
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f)))
                                               (let ()
                                                 (##fast-call
                                                  gxc#!lambda:::init!__%
                                                  '#f
                                                  absent-value
                                                  __obj439829
                                                  '0
                                                  '#f))
                                               __obj439829)))
                                        (##fast-call
                                         gxc#optimizer-declare-type!__%
                                         __tmp439999
                                         __tmp439998
                                         '#t))
                                      (cons _%id425851%_
                                            (cons '%#lambda
                                                  (cons '()
                                                        (cons _%body425934%_
                                                              '())))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425853425873%_
                                       _%$%g425854425876%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425853425873%_ _%$%g425854425876%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g425853425873%_ _%$%g425854425876%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g425853425873%_ _%$%g425854425876%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425853425873%_
                                                   _%$%g425854425876%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425853425873%_
                                               _%$%g425854425876%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425853425873%_
                                           _%$%g425854425876%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425853425873%_
                                   _%$%g425854425876%_))))))
                    (declare (not safe))
                    (_%$%g425852425937%_ _%kont425850%_)))))
          (if (pair? _%$%clause425837425844%_)
              (let ((_%$%hd425841425943%_ (##car _%$%clause425837425844%_))
                    (_%$%tl425842425945%_ (##cdr _%$%clause425837425844%_)))
                (let* ((_%id425948%_ _%$%hd425841425943%_)
                       (_%kont425950%_ _%$%tl425842425945%_))
                  (declare (not safe))
                  (_%$%K425840425940%_ _%kont425950%_ _%id425948%_)))
              (let () (declare (not safe)) (_%$%E425839425847%_)))))))
  (define gxc#__push-match-vars-let-values%
    (lambda (_%self425595%_ _%stx425596%_)
      (let* ((_%self425605%_ _%self425595%_)
             (_%$%g425617425634%_
              (lambda (_%$%g425618425631%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g425618425631%_))))
             (_%$%g425616425829%_
              (lambda (_%$%g425618425637%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g425618425637%_))
                    (let ((_%$%e425621425639%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g425618425637%_))))
                      (let ((_%$%hd425622425642%_ (##car _%$%e425621425639%_))
                            (_%$%tl425623425644%_ (##cdr _%$%e425621425639%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl425623425644%_))
                            (let ((_%$%e425624425647%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl425623425644%_))))
                              (let ((_%$%hd425625425650%_
                                     (##car _%$%e425624425647%_))
                                    (_%$%tl425626425652%_
                                     (##cdr _%$%e425624425647%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425626425652%_))
                                    (let ((_%$%e425627425655%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425626425652%_))))
                                      (let ((_%$%hd425628425658%_
                                             (##car _%$%e425627425655%_))
                                            (_%$%tl425629425660%_
                                             (##cdr _%$%e425627425655%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl425629425660%_))
                                            (let _%lp425679%_ ((_%rest425681%_
                                                                _%$%hd425625425650%_)
                                                               (_%rebind425682%_
                                                                '())
                                                               (_%vars425683%_
                                                                (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%self425605%_
                         '1
                         '#f
                         '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%$%rest425684425692%_
                                                      _%rest425681%_)
                                                     (_%$%else425686425710%_
                                                      (lambda ()
                                                        (let ((_%sibling425700%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call __struct-copy _%self425605%_))))
                  (##unchecked-structure-set!
                   _%sibling425700%_
                   _%vars425683%_
                   '1
                   '#f
                   '#f)
                  (let ((__tmp440000
                         (lambda ()
                           (if (null? _%rebind425682%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%sibling425700%_
                                  _%$%hd425628425658%_))
                               (let ((__tmp440001
                                      (cons '%#let-values
                                            (cons (reverse _%rebind425682%_)
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#compile-e__1
                                                           _%sibling425700%_
                                                           _%$%hd425628425658%_))
                                                        '())))))
                                 (##fast-call
                                  gxc#xform-wrap-source
                                  __tmp440001
                                  _%stx425596%_))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp440000
                     gxc#current-compile-method
                     _%sibling425700%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%K425688425817%_
                                                      (lambda (_%rest425713%_
                                                               _%bind425714%_)
                                                        (let* ((_%__stx439774439775%_
                                                                _%bind425714%_)
                                                               (_%$%g425717425740%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx439774439775%_)))))
                  (let ((_%__kont439776439777%_
                         (lambda (_%$%g425719425792%_ _%$%g425720425793%_)
                           (let ((__tmp440002
                                  (cons _%bind425714%_ _%vars425683%_)))
                             (declare (not safe))
                             (_%lp425679%_
                              _%rest425713%_
                              _%rebind425682%_
                              __tmp440002))))
                        (_%__kont439778439779%_
                         (lambda ()
                           (let ((__tmp440003
                                  (cons _%bind425714%_ _%rebind425682%_)))
                             (declare (not safe))
                             (_%lp425679%_
                              _%rest425713%_
                              __tmp440003
                              _%vars425683%_)))))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx439774439775%_))
                        (let ((_%$%e425721425752%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx439774439775%_))))
                          (let ((_%$%tl425723425757%_
                                 (##cdr _%$%e425721425752%_))
                                (_%$%hd425722425755%_
                                 (##car _%$%e425721425752%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd425722425755%_))
                                (let ((_%$%e425724425760%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd425722425755%_))))
                                  (let ((_%$%tl425726425765%_
                                         (##cdr _%$%e425724425760%_))
                                        (_%$%hd425725425763%_
                                         (##car _%$%e425724425760%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl425726425765%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425723425757%_))
                                            (let ((_%$%e425727425768%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425723425757%_))))
                                              (let ((_%$%tl425729425773%_
                                                     (##cdr _%$%e425727425768%_))
                                                    (_%$%hd425728425771%_
                                                     (##car _%$%e425727425768%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd425728425771%_))
                                                    (let ((_%$%e425730425776%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd425728425771%_))))
                                                      (let ((_%$%tl425732425781%_
                                                             (##cdr _%$%e425730425776%_))
                                                            (_%$%hd425731425779%_
                                                             (##car _%$%e425730425776%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd425731425779%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd425731425779%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl425732425781%_))
                            (let ((_%$%e425733425784%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl425732425781%_))))
                              (let ((_%$%tl425735425789%_
                                     (##cdr _%$%e425733425784%_))
                                    (_%$%hd425734425787%_
                                     (##car _%$%e425733425784%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl425735425789%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl425729425773%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont439776439777%_
                                           _%$%hd425734425787%_
                                           _%$%hd425725425763%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont439778439779%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont439778439779%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont439778439779%_)))
                        (let () (declare (not safe)) (_%__kont439778439779%_)))
                    (let () (declare (not safe)) (_%__kont439778439779%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont439778439779%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont439778439779%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont439778439779%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont439778439779%_)))))
                        (let ()
                          (declare (not safe))
                          (_%__kont439778439779%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (pair? _%$%rest425684425692%_)
                                                    (let ((_%$%hd425689425820%_
                                                           (##car _%$%rest425684425692%_))
                                                          (_%$%tl425690425822%_
                                                           (##cdr _%$%rest425684425692%_)))
                                                      (let* ((_%bind425825%_
                                                              _%$%hd425689425820%_)
                                                             (_%rest425827%_
                                                              _%$%tl425690425822%_))
                                                        (declare (not safe))
                                                        (_%$%K425688425817%_
                                                         _%rest425827%_
                                                         _%bind425825%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else425686425710%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425617425634%_
                                               _%$%g425618425637%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425617425634%_
                                       _%$%g425618425637%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425617425634%_ _%$%g425618425637%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425617425634%_ _%$%g425618425637%_))))))
        (declare (not safe))
        (_%$%g425616425829%_ _%stx425596%_))))
  (define gxc#push-match-vars-let-values%
    (lambda (_%self425573%_ _%stx425574%_)
      (let ((_%self425583%_ _%self425573%_))
        (gxc#__push-match-vars-let-values% _%self425583%_ _%stx425574%_))))
  (define gxc#__push-match-vars-if%
    (lambda (_%self425455%_ _%stx425456%_)
      (let* ((_%self425465%_ _%self425455%_)
             (_%$%g425477425498%_
              (lambda (_%$%g425478425495%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g425478425495%_))))
             (_%$%g425476425570%_
              (lambda (_%$%g425478425501%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g425478425501%_))
                    (let ((_%$%e425482425503%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g425478425501%_))))
                      (let ((_%$%hd425483425506%_ (##car _%$%e425482425503%_))
                            (_%$%tl425484425508%_ (##cdr _%$%e425482425503%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl425484425508%_))
                            (let ((_%$%e425485425511%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl425484425508%_))))
                              (let ((_%$%hd425486425514%_
                                     (##car _%$%e425485425511%_))
                                    (_%$%tl425487425516%_
                                     (##cdr _%$%e425485425511%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425487425516%_))
                                    (let ((_%$%e425488425519%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425487425516%_))))
                                      (let ((_%$%hd425489425522%_
                                             (##car _%$%e425488425519%_))
                                            (_%$%tl425490425524%_
                                             (##cdr _%$%e425488425519%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425490425524%_))
                                            (let ((_%$%e425491425527%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425490425524%_))))
                                              (let ((_%$%hd425492425530%_
                                                     (##car _%$%e425491425527%_))
                                                    (_%$%tl425493425532%_
                                                     (##cdr _%$%e425491425527%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl425493425532%_))
                                                    (if (let ((__tmp440004
                                                               (map caar
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##unchecked-structure-ref
                             _%self425465%_
                             '1
                             '#f
                             '#f))))
                  (##fast-call
                   gxc#apply-find-var-refs__%
                   '#f
                   __tmp440004
                   _%$%hd425486425514%_))
                (let* ((_%self425555%_ _%self425465%_)
                       (_%stx425558%_ _%stx425456%_)
                       (_%self425562%_ _%self425555%_))
                  (gxc#__push-match-vars-stop _%self425562%_ _%stx425558%_))
                (let ((__tmp440005
                       (cons '%#if
                             (cons _%$%hd425486425514%_
                                   (cons (let ()
                                           (##fast-call
                                            gxc#compile-e__1
                                            _%self425465%_
                                            _%$%hd425489425522%_))
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#compile-e__1
                                                  _%self425465%_
                                                  _%$%hd425492425530%_))
                                               '()))))))
                  (##fast-call
                   gxc#xform-wrap-source
                   __tmp440005
                   _%stx425456%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425477425498%_
                                                       _%$%g425478425501%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425477425498%_
                                               _%$%g425478425501%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425477425498%_
                                       _%$%g425478425501%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425477425498%_ _%$%g425478425501%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425477425498%_ _%$%g425478425501%_))))))
        (declare (not safe))
        (_%$%g425476425570%_ _%stx425456%_))))
  (define gxc#push-match-vars-if%
    (lambda (_%self425433%_ _%stx425434%_)
      (let ((_%self425443%_ _%self425433%_))
        (gxc#__push-match-vars-if% _%self425443%_ _%stx425434%_))))
  (define gxc#__push-match-vars-call%
    (lambda (_%self425336%_ _%stx425337%_)
      (let* ((_%self425346%_ _%self425336%_)
             (_%$%g425358425377%_
              (lambda (_%$%g425359425374%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g425359425374%_))))
             (_%$%g425357425430%_
              (lambda (_%$%g425359425380%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g425359425380%_))
                    (let ((_%$%e425361425382%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g425359425380%_))))
                      (let ((_%$%hd425362425385%_ (##car _%$%e425361425382%_))
                            (_%$%tl425363425387%_ (##cdr _%$%e425361425382%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl425363425387%_))
                            (let ((_%$%e425364425390%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl425363425387%_))))
                              (let ((_%$%hd425365425393%_
                                     (##car _%$%e425364425390%_))
                                    (_%$%tl425366425395%_
                                     (##cdr _%$%e425364425390%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd425365425393%_))
                                    (let ((_%$%e425367425398%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd425365425393%_))))
                                      (let ((_%$%hd425368425401%_
                                             (##car _%$%e425367425398%_))
                                            (_%$%tl425369425403%_
                                             (##cdr _%$%e425367425398%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd425368425401%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd425368425401%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl425369425403%_))
                                                    (let ((_%$%e425370425406%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl425369425403%_))))
                                                      (let ((_%$%hd425371425409%_
                                                             (##car _%$%e425370425406%_))
                                                            (_%$%tl425372425411%_
                                                             (##cdr _%$%e425370425406%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl425372425411%_))
                                                            (if (and (let ((__tmp440006
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (##unchecked-structure-ref
                                     _%self425346%_
                                     '2
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#compile-free-identifier=?
                                _%$%hd425371425409%_
                                __tmp440006))
                             (pair? (##unchecked-structure-ref
                                     _%self425346%_
                                     '1
                                     '#f
                                     '#f)))
                        (let ((__tmp440007
                               (cons '%#let-values
                                     (cons (reverse (##unchecked-structure-ref
                                                     _%self425346%_
                                                     '1
                                                     '#f
                                                     '#f))
                                           (cons _%stx425337%_ '())))))
                          (##fast-call
                           gxc#xform-wrap-source
                           __tmp440007
                           _%stx425337%_))
                        _%stx425337%_)
                    (let ()
                      (declare (not safe))
                      (_%$%g425358425377%_ _%$%g425359425380%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425358425377%_
                                                       _%$%g425359425380%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425358425377%_
                                                   _%$%g425359425380%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425358425377%_
                                               _%$%g425359425380%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425358425377%_
                                       _%$%g425359425380%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425358425377%_ _%$%g425359425380%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425358425377%_ _%$%g425359425380%_))))))
        (declare (not safe))
        (_%$%g425357425430%_ _%stx425337%_))))
  (define gxc#push-match-vars-call%
    (lambda (_%self425314%_ _%stx425315%_)
      (let ((_%self425324%_ _%self425314%_))
        (gxc#__push-match-vars-call% _%self425324%_ _%stx425315%_))))
  (define gxc#__push-match-vars-stop
    (lambda (_%self425292%_ _%stx425293%_)
      (let ((_%self425302%_ _%self425292%_))
        (if (null? (##unchecked-structure-ref _%self425302%_ '1 '#f '#f))
            _%stx425293%_
            (let ((__tmp440008
                   (cons '%#let-values
                         (cons (reverse (##unchecked-structure-ref
                                         _%self425302%_
                                         '1
                                         '#f
                                         '#f))
                               (cons _%stx425293%_ '())))))
              (##fast-call
               gxc#xform-wrap-source
               __tmp440008
               _%stx425293%_))))))
  (define gxc#push-match-vars-stop
    (lambda (_%self425270%_ _%stx425271%_)
      (let ((_%self425280%_ _%self425270%_))
        (gxc#__push-match-vars-stop _%self425280%_ _%stx425271%_)))))
