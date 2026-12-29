(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::loop-uses::t
    (let ((__tmp362504 (list gxc#::find-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::loop-uses::t
       '::loop-uses
       __tmp362504
       '(id record tests)
       '()
       '#f)))
  (define gxc#::loop-uses?
    (let () (##fast-call __make-class-predicate gxc#::loop-uses::t)))
  (define gxc#::loop-uses-id
    (let () (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'id)))
  (define gxc#::loop-uses-record
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'record)))
  (define gxc#::loop-uses-tests
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'tests)))
  (define gxc#::loop-uses-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'id)))
  (define gxc#::loop-uses-unchecked-record-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'record)))
  (define gxc#::loop-uses-tests-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'tests)))
  (define gxc#&::loop-uses-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'id)))
  (define gxc#&::loop-uses-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'record)))
  (define gxc#&::loop-uses-tests
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'tests)))
  (define gxc#&::loop-uses-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'id)))
  (define gxc#&::loop-uses-unchecked-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'record)))
  (define gxc#&::loop-uses-tests-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'tests)))
  (define gxc#__make-::loop-uses__%
    (lambda (_%@@keywords361262%_
             _%$%id361257361263%_
             _%$%record361258361265%_
             _%$%tests361259361267%_)
      (let* ((_%id361270%_
              (if (eq? _%$%id361257361263%_ absent-value)
                  '#f
                  _%$%id361257361263%_))
             (_%record361272%_
              (if (eq? _%$%record361258361265%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record361258361265%_))
             (_%tests361274%_
              (if (eq? _%$%tests361259361267%_ absent-value)
                  '()
                  _%$%tests361259361267%_))
             (_%record361286%_ _%record361272%_))
        (##structure
         gxc#::loop-uses::t
         _%id361270%_
         _%record361286%_
         _%tests361274%_))))
  (define gxc#__make-::loop-uses__@
    (letrec ((_g362508_
              (lambda (_g362509_
                       #!optional
                       (_g362511_ '#!missing-argument)
                       #!rest
                       _g362510_)
                (if (##vector? _g362509_)
                    (let _g362512_ ((_g362514_ _g362511_) (_g362515_ #f))
                      (cond ((##not (##pair? _g362514_))
                             (##apply gxc#__make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362511_))
                            ((##keyword? (##car _g362514_))
                             (let _g362513_ ((_g362514_ _g362514_)
                                             (_g362505_ absent-value)
                                             (_g362506_ absent-value)
                                             (_g362507_ absent-value))
                               (if (##pair? _g362514_)
                                   (let ((_g362516_ (##car _g362514_))
                                         (_g362517_ (##cdr _g362514_)))
                                     (cond ((##not (##pair? _g362517_))
                                            (##apply keyword-dispatch
                                                     _g362509_
                                                     _g362508_
                                                     _g362511_))
                                           ((and (##eq? _g362516_ 'id:)
                                                 (##eq? _g362505_
                                                        absent-value))
                                            (_g362513_
                                             (##cdr _g362517_)
                                             (##car _g362517_)
                                             _g362506_
                                             _g362507_))
                                           ((and (##eq? _g362516_ 'record:)
                                                 (##eq? _g362506_
                                                        absent-value))
                                            (_g362513_
                                             (##cdr _g362517_)
                                             _g362505_
                                             (##car _g362517_)
                                             _g362507_))
                                           ((and (##eq? _g362516_ 'tests:)
                                                 (##eq? _g362507_
                                                        absent-value))
                                            (_g362513_
                                             (##cdr _g362517_)
                                             _g362505_
                                             _g362506_
                                             (##car _g362517_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362509_
                                                     _g362508_
                                                     _g362511_))))
                                   (if _g362515_
                                       (begin
                                         (##set-cdr! _g362515_ '())
                                         (##apply gxc#__make-::loop-uses__%
                                                  #f
                                                  _g362505_
                                                  _g362506_
                                                  _g362507_
                                                  _g362511_))
                                       (gxc#__make-::loop-uses__%
                                        #f
                                        _g362505_
                                        _g362506_
                                        _g362507_)))))
                            ((or (##eq? (##car _g362514_) '#!key)
                                 (##eq? (##car _g362514_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362509_
                                      _g362508_
                                      _g362511_))
                            (else (_g362512_ (##cdr _g362514_) _g362514_))))
                    (##apply gxc#__make-::loop-uses__%
                             _g362509_
                             (symbolic-table-ref _g362509_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362509_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g362509_
                              'tests:
                              absent-value)
                             (if (##eq? _g362511_ '#!missing-argument)
                                 _g362510_
                                 (##cons _g362511_ _g362510_)))))))
      _g362508_))
  (define gxc#__make-::loop-uses
    (lambda _%$%args361260361308%_
      (gxc#__make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args361260361308%_)))
  (define gxc#make-::loop-uses__%
    (lambda (_%@@keywords361202%_
             _%$%id361197361203%_
             _%$%record361198361205%_
             _%$%tests361199361207%_)
      (let* ((_%id361210%_
              (if (eq? _%$%id361197361203%_ absent-value)
                  '#f
                  _%$%id361197361203%_))
             (_%record361213%_
              (if (eq? _%$%record361198361205%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record361198361205%_))
             (_%tests361215%_
              (if (eq? _%$%tests361199361207%_ absent-value)
                  '()
                  _%$%tests361199361207%_))
             (_%record361231%_
              (let ((_%val361228%_ _%record361213%_))
                (if (procedure? _%val361228%_)
                    _%val361228%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(procedure? val)
                         _%val361228%_))
                      '#!void)))))
        (gxc#__make-::loop-uses__%
         '#f
         _%id361210%_
         _%record361231%_
         _%tests361215%_))))
  (define gxc#make-::loop-uses__@
    (letrec ((_g362521_
              (lambda (_g362522_
                       #!optional
                       (_g362524_ '#!missing-argument)
                       #!rest
                       _g362523_)
                (if (##vector? _g362522_)
                    (let _g362525_ ((_g362527_ _g362524_) (_g362528_ #f))
                      (cond ((##not (##pair? _g362527_))
                             (##apply gxc#make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362524_))
                            ((##keyword? (##car _g362527_))
                             (let _g362526_ ((_g362527_ _g362527_)
                                             (_g362518_ absent-value)
                                             (_g362519_ absent-value)
                                             (_g362520_ absent-value))
                               (if (##pair? _g362527_)
                                   (let ((_g362529_ (##car _g362527_))
                                         (_g362530_ (##cdr _g362527_)))
                                     (cond ((##not (##pair? _g362530_))
                                            (##apply keyword-dispatch
                                                     _g362522_
                                                     _g362521_
                                                     _g362524_))
                                           ((and (##eq? _g362529_ 'id:)
                                                 (##eq? _g362518_
                                                        absent-value))
                                            (_g362526_
                                             (##cdr _g362530_)
                                             (##car _g362530_)
                                             _g362519_
                                             _g362520_))
                                           ((and (##eq? _g362529_ 'record:)
                                                 (##eq? _g362519_
                                                        absent-value))
                                            (_g362526_
                                             (##cdr _g362530_)
                                             _g362518_
                                             (##car _g362530_)
                                             _g362520_))
                                           ((and (##eq? _g362529_ 'tests:)
                                                 (##eq? _g362520_
                                                        absent-value))
                                            (_g362526_
                                             (##cdr _g362530_)
                                             _g362518_
                                             _g362519_
                                             (##car _g362530_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362522_
                                                     _g362521_
                                                     _g362524_))))
                                   (if _g362528_
                                       (begin
                                         (##set-cdr! _g362528_ '())
                                         (##apply gxc#make-::loop-uses__%
                                                  #f
                                                  _g362518_
                                                  _g362519_
                                                  _g362520_
                                                  _g362524_))
                                       (gxc#make-::loop-uses__%
                                        #f
                                        _g362518_
                                        _g362519_
                                        _g362520_)))))
                            ((or (##eq? (##car _g362527_) '#!key)
                                 (##eq? (##car _g362527_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362522_
                                      _g362521_
                                      _g362524_))
                            (else (_g362525_ (##cdr _g362527_) _g362527_))))
                    (##apply gxc#make-::loop-uses__%
                             _g362522_
                             (symbolic-table-ref _g362522_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362522_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g362522_
                              'tests:
                              absent-value)
                             (if (##eq? _g362524_ '#!missing-argument)
                                 _g362523_
                                 (##cons _g362524_ _g362523_)))))))
      _g362521_))
  (define gxc#make-::loop-uses
    (lambda _%$%args361200361253%_
      (gxc#make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args361200361253%_)))
  (define gxc#__::loop-uses-record-set!
    (lambda (_%$obj361171%_ _%record361172%_)
      (let* ((_%$obj361181%_ _%$obj361171%_)
             (_%record361186%_ _%record361172%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj361181%_
         'record
         _%record361186%_))))
  (define gxc#::loop-uses-record-set!
    (lambda (_%$obj361138%_ _%record361140%_)
      (let* ((_%$obj361153%_
              (let ((_%val361150%_ _%$obj361138%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::loop-uses::t
                       _%val361150%_))
                    _%val361150%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(::loop-uses? val)
                         _%val361150%_))
                      '#!void))))
             (_%record361161%_
              (let ((_%val361158%_ _%record361140%_))
                (if (procedure? _%val361158%_)
                    _%val361158%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(procedure? val)
                         _%val361158%_))
                      '#!void)))))
        (gxc#__::loop-uses-record-set! _%$obj361153%_ _%record361161%_))))
  (define gxc#::loop-uses-bind-methods!
    (let ((__tmp362531
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#ref
                gxc#loop-use-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#call
                gxc#loop-use-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#if
                gxc#loop-use-if%))
             (let () (##fast-call __seal-class! gxc#::loop-uses::t)))))
      (##fast-call make-atomic-promise __tmp362531)))
  (define gxc#__find-loop-uses__%
    (lambda (_%@@keywords361067%_
             _%$%id361063361068%_
             _%$%record361064361069%_
             _%stx361070%_)
      (let* ((_%id361072%_
              (if (eq? _%$%id361063361068%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id361063361068%_))
             (_%record361074%_
              (if (eq? _%$%record361064361069%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record361064361069%_))
             (_%record361085%_ _%record361074%_))
        (force gxc#::loop-uses-bind-methods!)
        (let* ((_%self361119%_
                (let* ((_%id361097%_ _%id361072%_)
                       (_%record361100%_ _%record361085%_)
                       (_%tests361103%_ '())
                       (_%record361110%_
                        (let ((_%val361107%_ _%record361100%_))
                          _%val361107%_)))
                  (gxc#__make-::loop-uses__%
                   '#f
                   _%id361097%_
                   _%record361110%_
                   _%tests361103%_)))
               (__tmp362532
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self361119%_
                     _%stx361070%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp362532
           gxc#current-compile-method
           _%self361119%_)))))
  (define gxc#__find-loop-uses__@
    (letrec ((_g362535_
              (lambda (_g362536_
                       #!optional
                       (_g362538_ '#!missing-argument)
                       #!rest
                       _g362537_)
                (if (##vector? _g362536_)
                    (let _g362539_ ((_g362541_ _g362538_) (_g362542_ #f))
                      (cond ((##not (##pair? _g362541_))
                             (##apply gxc#__find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g362538_))
                            ((##keyword? (##car _g362541_))
                             (let _g362540_ ((_g362541_ _g362541_)
                                             (_g362533_ absent-value)
                                             (_g362534_ absent-value))
                               (if (##pair? _g362541_)
                                   (let ((_g362543_ (##car _g362541_))
                                         (_g362544_ (##cdr _g362541_)))
                                     (cond ((##not (##pair? _g362544_))
                                            (##apply keyword-dispatch
                                                     _g362536_
                                                     _g362535_
                                                     _g362538_))
                                           ((and (##eq? _g362543_ 'id:)
                                                 (##eq? _g362533_
                                                        absent-value))
                                            (_g362540_
                                             (##cdr _g362544_)
                                             (##car _g362544_)
                                             _g362534_))
                                           ((and (##eq? _g362543_ 'record:)
                                                 (##eq? _g362534_
                                                        absent-value))
                                            (_g362540_
                                             (##cdr _g362544_)
                                             _g362533_
                                             (##car _g362544_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362536_
                                                     _g362535_
                                                     _g362538_))))
                                   (if _g362542_
                                       (begin
                                         (##set-cdr! _g362542_ '())
                                         (##apply gxc#__find-loop-uses__%
                                                  #f
                                                  _g362533_
                                                  _g362534_
                                                  _g362538_))
                                       (gxc#__find-loop-uses__%
                                        #f
                                        _g362533_
                                        _g362534_)))))
                            ((or (##eq? (##car _g362541_) '#!key)
                                 (##eq? (##car _g362541_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362536_
                                      _g362535_
                                      _g362538_))
                            (else (_g362539_ (##cdr _g362541_) _g362541_))))
                    (##apply gxc#__find-loop-uses__%
                             _g362536_
                             (symbolic-table-ref _g362536_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362536_
                              'record:
                              absent-value)
                             (if (##eq? _g362538_ '#!missing-argument)
                                 _g362537_
                                 (##cons _g362538_ _g362537_)))))))
      _g362535_))
  (define gxc#__find-loop-uses
    (lambda _%$%args361065361134%_
      (gxc#__find-loop-uses__@ '#(#f id: record:) _%$%args361065361134%_)))
  (define gxc#find-loop-uses__%
    (lambda (_%@@keywords361015%_
             _%$%id361011361016%_
             _%$%record361012361017%_
             _%stx361018%_)
      (let* ((_%id361021%_
              (if (eq? _%$%id361011361016%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id361011361016%_))
             (_%record361023%_
              (if (eq? _%$%record361012361017%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record361012361017%_))
             (_%record361037%_
              (let ((_%val361034%_ _%record361023%_))
                (if (procedure? _%val361034%_)
                    _%val361034%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-loop.ss\"@13.51-13.57"
                         '(procedure? val)
                         _%val361034%_))
                      '#!void)))))
        (gxc#__find-loop-uses__%
         '#f
         _%id361021%_
         _%record361037%_
         _%stx361018%_))))
  (define gxc#find-loop-uses__@
    (letrec ((_g362547_
              (lambda (_g362548_
                       #!optional
                       (_g362550_ '#!missing-argument)
                       #!rest
                       _g362549_)
                (if (##vector? _g362548_)
                    (let _g362551_ ((_g362553_ _g362550_) (_g362554_ #f))
                      (cond ((##not (##pair? _g362553_))
                             (##apply gxc#find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g362550_))
                            ((##keyword? (##car _g362553_))
                             (let _g362552_ ((_g362553_ _g362553_)
                                             (_g362545_ absent-value)
                                             (_g362546_ absent-value))
                               (if (##pair? _g362553_)
                                   (let ((_g362555_ (##car _g362553_))
                                         (_g362556_ (##cdr _g362553_)))
                                     (cond ((##not (##pair? _g362556_))
                                            (##apply keyword-dispatch
                                                     _g362548_
                                                     _g362547_
                                                     _g362550_))
                                           ((and (##eq? _g362555_ 'id:)
                                                 (##eq? _g362545_
                                                        absent-value))
                                            (_g362552_
                                             (##cdr _g362556_)
                                             (##car _g362556_)
                                             _g362546_))
                                           ((and (##eq? _g362555_ 'record:)
                                                 (##eq? _g362546_
                                                        absent-value))
                                            (_g362552_
                                             (##cdr _g362556_)
                                             _g362545_
                                             (##car _g362556_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362548_
                                                     _g362547_
                                                     _g362550_))))
                                   (if _g362554_
                                       (begin
                                         (##set-cdr! _g362554_ '())
                                         (##apply gxc#find-loop-uses__%
                                                  #f
                                                  _g362545_
                                                  _g362546_
                                                  _g362550_))
                                       (gxc#find-loop-uses__%
                                        #f
                                        _g362545_
                                        _g362546_)))))
                            ((or (##eq? (##car _g362553_) '#!key)
                                 (##eq? (##car _g362553_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362548_
                                      _g362547_
                                      _g362550_))
                            (else (_g362551_ (##cdr _g362553_) _g362553_))))
                    (##apply gxc#find-loop-uses__%
                             _g362548_
                             (symbolic-table-ref _g362548_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362548_
                              'record:
                              absent-value)
                             (if (##eq? _g362550_ '#!missing-argument)
                                 _g362549_
                                 (##cons _g362550_ _g362549_)))))))
      _g362547_))
  (define gxc#find-loop-uses
    (lambda _%$%args361013361059%_
      (gxc#find-loop-uses__@ '#(#f id: record:) _%$%args361013361059%_)))
  (define gxc#__loop-use-ref%
    (lambda (_%self360939%_ _%stx360940%_)
      (let* ((_%self360949%_ _%self360939%_)
             (_%$%g360961360974%_
              (lambda (_%$%g360962360971%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g360962360971%_))))
             (_%$%g360960361007%_
              (lambda (_%$%g360962360977%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g360962360977%_))
                    (let ((_%$%e360964360979%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g360962360977%_))))
                      (let ((_%$%hd360965360982%_ (##car _%$%e360964360979%_))
                            (_%$%tl360966360984%_ (##cdr _%$%e360964360979%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl360966360984%_))
                            (let ((_%$%e360967360987%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl360966360984%_))))
                              (let ((_%$%hd360968360990%_
                                     (##car _%$%e360967360987%_))
                                    (_%$%tl360969360992%_
                                     (##cdr _%$%e360967360987%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl360969360992%_))
                                    (let ((__tmp362557
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self360949%_
                                              'id))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       __tmp362557
                                       _%$%hd360968360990%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g360961360974%_
                                       _%$%g360962360977%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g360961360974%_ _%$%g360962360977%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g360961360974%_ _%$%g360962360977%_))))))
        (declare (not safe))
        (_%$%g360960361007%_ _%stx360940%_))))
  (define gxc#loop-use-ref%
    (lambda (_%self360917%_ _%stx360918%_)
      (let ((_%self360927%_ _%self360917%_))
        (gxc#__loop-use-ref% _%self360927%_ _%stx360918%_))))
  (define gxc#__loop-use-call%
    (lambda (_%self360804%_ _%stx360805%_)
      (let* ((_%self360814%_ _%self360804%_)
             (_%__stx361330361331%_ _%stx360805%_)
             (_%$%g360827360847%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx361330361331%_)))))
        (let ((_%__kont361332361333%_
               (lambda (_%$%g360829360891%_ _%$%g360830360892%_)
                 (let ((__tmp362559
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self360814%_
                           'record)))
                       (__tmp362558
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self360814%_
                           'tests))))
                   (declare (not safe))
                   (__tmp362559 _%$%g360829360891%_ __tmp362558))
                 (let ((__tmp362560
                        (lambda (_%$%g360909360911%_)
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self360814%_
                             _%$%g360909360911%_)))))
                   (##fast-call ormap__0 __tmp362560 _%$%g360829360891%_))))
              (_%__kont361334361335%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#find-body%
                    _%self360814%_
                    _%stx360805%_)))))
          (let ((_%__match361365361366%_
                 (lambda (_%$%e360831360859%_
                          _%$%hd360832360862%_
                          _%$%tl360833360864%_
                          _%$%e360834360867%_
                          _%$%hd360835360870%_
                          _%$%tl360836360872%_
                          _%$%e360837360875%_
                          _%$%hd360838360878%_
                          _%$%tl360839360880%_
                          _%$%e360840360883%_
                          _%$%hd360841360886%_
                          _%$%tl360842360888%_)
                   (let ((_%$%g360829360891%_ _%$%tl360836360872%_)
                         (_%$%g360830360892%_ _%$%hd360841360886%_))
                     (if (let ((__tmp362561
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self360814%_
                                   'id))))
                           (##fast-call
                            gxc#compile-free-identifier=?
                            __tmp362561
                            _%$%g360830360892%_))
                         (_%__kont361332361333%_
                          _%$%g360829360891%_
                          _%$%g360830360892%_)
                         (_%__kont361334361335%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx361330361331%_))
                (let ((_%$%e360831360859%_
                       (let () (##fast-call gx#stx-e _%__stx361330361331%_))))
                  (let ((_%$%tl360833360864%_ (##cdr _%$%e360831360859%_))
                        (_%$%hd360832360862%_ (##car _%$%e360831360859%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl360833360864%_))
                        (let ((_%$%e360834360867%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl360833360864%_))))
                          (let ((_%$%tl360836360872%_
                                 (##cdr _%$%e360834360867%_))
                                (_%$%hd360835360870%_
                                 (##car _%$%e360834360867%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd360835360870%_))
                                (let ((_%$%e360837360875%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd360835360870%_))))
                                  (let ((_%$%tl360839360880%_
                                         (##cdr _%$%e360837360875%_))
                                        (_%$%hd360838360878%_
                                         (##car _%$%e360837360875%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd360838360878%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd360838360878%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl360839360880%_))
                                                (let ((_%$%e360840360883%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl360839360880%_))))
                                                  (let ((_%$%tl360842360888%_
                                                         (##cdr _%$%e360840360883%_))
                                                        (_%$%hd360841360886%_
                                                         (##car _%$%e360840360883%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl360842360888%_))
                                                        (_%__match361365361366%_
                                                         _%$%e360831360859%_
                                                         _%$%hd360832360862%_
                                                         _%$%tl360833360864%_
                                                         _%$%e360834360867%_
                                                         _%$%hd360835360870%_
                                                         _%$%tl360836360872%_
                                                         _%$%e360837360875%_
                                                         _%$%hd360838360878%_
                                                         _%$%tl360839360880%_
                                                         _%$%e360840360883%_
                                                         _%$%hd360841360886%_
                                                         _%$%tl360842360888%_)
                                                        (_%__kont361334361335%_))))
                                                (_%__kont361334361335%_))
                                            (_%__kont361334361335%_))
                                        (_%__kont361334361335%_))))
                                (_%__kont361334361335%_))))
                        (_%__kont361334361335%_))))
                (_%__kont361334361335%_)))))))
  (define gxc#loop-use-call%
    (lambda (_%self360782%_ _%stx360783%_)
      (let ((_%self360792%_ _%self360782%_))
        (gxc#__loop-use-call% _%self360792%_ _%stx360783%_))))
  (define gxc#__loop-use-if%
    (lambda (_%self360667%_ _%stx360668%_)
      (let* ((_%self360677%_ _%self360667%_)
             (_%$%g360689360710%_
              (lambda (_%$%g360690360707%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g360690360707%_))))
             (_%$%g360688360779%_
              (lambda (_%$%g360690360713%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g360690360713%_))
                    (let ((_%$%e360694360715%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g360690360713%_))))
                      (let ((_%$%hd360695360718%_ (##car _%$%e360694360715%_))
                            (_%$%tl360696360720%_ (##cdr _%$%e360694360715%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl360696360720%_))
                            (let ((_%$%e360697360723%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl360696360720%_))))
                              (let ((_%$%hd360698360726%_
                                     (##car _%$%e360697360723%_))
                                    (_%$%tl360699360728%_
                                     (##cdr _%$%e360697360723%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl360699360728%_))
                                    (let ((_%$%e360700360731%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl360699360728%_))))
                                      (let ((_%$%hd360701360734%_
                                             (##car _%$%e360700360731%_))
                                            (_%$%tl360702360736%_
                                             (##cdr _%$%e360700360731%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl360702360736%_))
                                            (let ((_%$%e360703360739%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl360702360736%_))))
                                              (let ((_%$%hd360704360742%_
                                                     (##car _%$%e360703360739%_))
                                                    (_%$%tl360705360744%_
                                                     (##cdr _%$%e360703360739%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl360705360744%_))
                                                    (let ((_%$e360767%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self360677%_
                                                              _%$%hd360698360726%_))))
                                                      (if _%$e360767%_
                                                          _%$e360767%_
                                                          (let ((_%then360770%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call __struct-copy _%self360677%_)))
                        (_%else360774%_
                         (let () (##fast-call __struct-copy _%self360677%_))))
                    (let ((__tmp362562
                           (cons (cons '#t _%$%hd360698360726%_)
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self360677%_
                                    'tests)))))
                      (##fast-call
                       unchecked-slot-set!
                       _%then360770%_
                       'tests
                       __tmp362562))
                    (let ((__tmp362563
                           (cons (cons '#f _%$%hd360698360726%_)
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self360677%_
                                    'tests)))))
                      (##fast-call
                       unchecked-slot-set!
                       _%else360774%_
                       'tests
                       __tmp362563))
                    (let ((_%$e360776%_
                           (let ()
                             (##fast-call
                              gxc#compile-e__1
                              _%then360770%_
                              _%$%hd360701360734%_))))
                      (if _%$e360776%_
                          _%$e360776%_
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%else360774%_
                             _%$%hd360704360742%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g360689360710%_
                                                       _%$%g360690360713%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g360689360710%_
                                               _%$%g360690360713%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g360689360710%_
                                       _%$%g360690360713%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g360689360710%_ _%$%g360690360713%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g360689360710%_ _%$%g360690360713%_))))))
        (declare (not safe))
        (_%$%g360688360779%_ _%stx360668%_))))
  (define gxc#loop-use-if%
    (lambda (_%self360645%_ _%stx360646%_)
      (let ((_%self360655%_ _%self360645%_))
        (gxc#__loop-use-if% _%self360655%_ _%stx360646%_))))
  (define gxc#::spine-uses::t
    (let ((__tmp362565 (list gxc#::loop-uses::t))
          (__tmp362564 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::spine-uses::t
       '::spine-uses
       __tmp362565
       '(locals links)
       __tmp362564
       '#f)))
  (define gxc#::spine-uses?
    (let () (##fast-call __make-class-predicate gxc#::spine-uses::t)))
  (define gxc#::spine-uses-locals
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'locals)))
  (define gxc#::spine-uses-links
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'links)))
  (define gxc#::spine-uses-id
    (let () (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'id)))
  (define gxc#::spine-uses-record
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'record)))
  (define gxc#::spine-uses-tests
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'tests)))
  (define gxc#::spine-uses-unchecked-locals-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'locals)))
  (define gxc#::spine-uses-unchecked-links-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'links)))
  (define gxc#::spine-uses-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'id)))
  (define gxc#::spine-uses-unchecked-record-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'record)))
  (define gxc#::spine-uses-tests-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'tests)))
  (define gxc#&::spine-uses-locals
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'locals)))
  (define gxc#&::spine-uses-links
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'links)))
  (define gxc#&::spine-uses-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'id)))
  (define gxc#&::spine-uses-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'record)))
  (define gxc#&::spine-uses-tests
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'tests)))
  (define gxc#&::spine-uses-unchecked-locals-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'locals)))
  (define gxc#&::spine-uses-unchecked-links-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'links)))
  (define gxc#&::spine-uses-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'id)))
  (define gxc#&::spine-uses-unchecked-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'record)))
  (define gxc#&::spine-uses-tests-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'tests)))
  (define gxc#__make-::spine-uses__%
    (lambda (_%@@keywords360580%_
             _%$%id360573360581%_
             _%$%record360574360583%_
             _%$%tests360575360585%_
             _%$%locals360576360587%_
             _%$%links360577360589%_)
      (let* ((_%id360592%_
              (if (eq? _%$%id360573360581%_ absent-value)
                  '#f
                  _%$%id360573360581%_))
             (_%record360594%_
              (if (eq? _%$%record360574360583%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record360574360583%_))
             (_%tests360596%_
              (if (eq? _%$%tests360575360585%_ absent-value)
                  '()
                  _%$%tests360575360585%_))
             (_%locals360598%_
              (if (eq? _%$%locals360576360587%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals360576360587%_))
             (_%links360600%_
              (if (eq? _%$%links360577360589%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links360577360589%_))
             (_%record360614%_ _%record360594%_)
             (_%locals360619%_ _%locals360598%_)
             (_%links360622%_ _%links360600%_))
        (##structure
         gxc#::spine-uses::t
         _%id360592%_
         _%record360614%_
         _%tests360596%_
         _%locals360619%_
         _%links360622%_))))
  (define gxc#__make-::spine-uses__@
    (letrec ((_g362571_
              (lambda (_g362572_
                       #!optional
                       (_g362574_ '#!missing-argument)
                       #!rest
                       _g362573_)
                (if (##vector? _g362572_)
                    (let _g362575_ ((_g362577_ _g362574_) (_g362578_ #f))
                      (cond ((##not (##pair? _g362577_))
                             (##apply gxc#__make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362574_))
                            ((##keyword? (##car _g362577_))
                             (let _g362576_ ((_g362577_ _g362577_)
                                             (_g362566_ absent-value)
                                             (_g362567_ absent-value)
                                             (_g362568_ absent-value)
                                             (_g362569_ absent-value)
                                             (_g362570_ absent-value))
                               (if (##pair? _g362577_)
                                   (let ((_g362579_ (##car _g362577_))
                                         (_g362580_ (##cdr _g362577_)))
                                     (cond ((##not (##pair? _g362580_))
                                            (##apply keyword-dispatch
                                                     _g362572_
                                                     _g362571_
                                                     _g362574_))
                                           ((and (##eq? _g362579_ 'id:)
                                                 (##eq? _g362566_
                                                        absent-value))
                                            (_g362576_
                                             (##cdr _g362580_)
                                             (##car _g362580_)
                                             _g362567_
                                             _g362568_
                                             _g362569_
                                             _g362570_))
                                           ((and (##eq? _g362579_ 'record:)
                                                 (##eq? _g362567_
                                                        absent-value))
                                            (_g362576_
                                             (##cdr _g362580_)
                                             _g362566_
                                             (##car _g362580_)
                                             _g362568_
                                             _g362569_
                                             _g362570_))
                                           ((and (##eq? _g362579_ 'tests:)
                                                 (##eq? _g362568_
                                                        absent-value))
                                            (_g362576_
                                             (##cdr _g362580_)
                                             _g362566_
                                             _g362567_
                                             (##car _g362580_)
                                             _g362569_
                                             _g362570_))
                                           ((and (##eq? _g362579_ 'locals:)
                                                 (##eq? _g362569_
                                                        absent-value))
                                            (_g362576_
                                             (##cdr _g362580_)
                                             _g362566_
                                             _g362567_
                                             _g362568_
                                             (##car _g362580_)
                                             _g362570_))
                                           ((and (##eq? _g362579_ 'links:)
                                                 (##eq? _g362570_
                                                        absent-value))
                                            (_g362576_
                                             (##cdr _g362580_)
                                             _g362566_
                                             _g362567_
                                             _g362568_
                                             _g362569_
                                             (##car _g362580_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362572_
                                                     _g362571_
                                                     _g362574_))))
                                   (if _g362578_
                                       (begin
                                         (##set-cdr! _g362578_ '())
                                         (##apply gxc#__make-::spine-uses__%
                                                  #f
                                                  _g362566_
                                                  _g362567_
                                                  _g362568_
                                                  _g362569_
                                                  _g362570_
                                                  _g362574_))
                                       (gxc#__make-::spine-uses__%
                                        #f
                                        _g362566_
                                        _g362567_
                                        _g362568_
                                        _g362569_
                                        _g362570_)))))
                            ((or (##eq? (##car _g362577_) '#!key)
                                 (##eq? (##car _g362577_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362572_
                                      _g362571_
                                      _g362574_))
                            (else (_g362575_ (##cdr _g362577_) _g362577_))))
                    (##apply gxc#__make-::spine-uses__%
                             _g362572_
                             (symbolic-table-ref _g362572_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362572_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g362572_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g362572_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g362572_
                              'links:
                              absent-value)
                             (if (##eq? _g362574_ '#!missing-argument)
                                 _g362573_
                                 (##cons _g362574_ _g362573_)))))))
      _g362571_))
  (define gxc#__make-::spine-uses
    (lambda _%$%args360578360642%_
      (gxc#__make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args360578360642%_)))
  (define gxc#make-::spine-uses__%
    (lambda (_%@@keywords360502%_
             _%$%id360495360503%_
             _%$%record360496360505%_
             _%$%tests360497360507%_
             _%$%locals360498360509%_
             _%$%links360499360511%_)
      (let* ((_%id360514%_
              (if (eq? _%$%id360495360503%_ absent-value)
                  '#f
                  _%$%id360495360503%_))
             (_%record360517%_
              (if (eq? _%$%record360496360505%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record360496360505%_))
             (_%tests360519%_
              (if (eq? _%$%tests360497360507%_ absent-value)
                  '()
                  _%$%tests360497360507%_))
             (_%locals360522%_
              (if (eq? _%$%locals360498360509%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals360498360509%_))
             (_%links360524%_
              (if (eq? _%$%links360499360511%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links360499360511%_))
             (_%record360541%_
              (let ((_%val360538%_ _%record360517%_))
                (if (procedure? _%val360538%_)
                    _%val360538%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(procedure? val)
                         _%val360538%_))
                      '#!void))))
             (_%locals360546%_
              (let ((_g362487_ _%locals360522%_))
                (if (##structure-direct-instance-of? _g362487_ 'HashTable::t)
                    _g362487_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g362487_)))))
             (_%links360549%_
              (let ((_g362488_ _%links360524%_))
                (if (##structure-direct-instance-of? _g362488_ 'HashTable::t)
                    _g362488_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g362488_))))))
        (gxc#__make-::spine-uses__%
         '#f
         _%id360514%_
         _%record360541%_
         _%tests360519%_
         _%locals360546%_
         _%links360549%_))))
  (define gxc#make-::spine-uses__@
    (letrec ((_g362586_
              (lambda (_g362587_
                       #!optional
                       (_g362589_ '#!missing-argument)
                       #!rest
                       _g362588_)
                (if (##vector? _g362587_)
                    (let _g362590_ ((_g362592_ _g362589_) (_g362593_ #f))
                      (cond ((##not (##pair? _g362592_))
                             (##apply gxc#make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362589_))
                            ((##keyword? (##car _g362592_))
                             (let _g362591_ ((_g362592_ _g362592_)
                                             (_g362581_ absent-value)
                                             (_g362582_ absent-value)
                                             (_g362583_ absent-value)
                                             (_g362584_ absent-value)
                                             (_g362585_ absent-value))
                               (if (##pair? _g362592_)
                                   (let ((_g362594_ (##car _g362592_))
                                         (_g362595_ (##cdr _g362592_)))
                                     (cond ((##not (##pair? _g362595_))
                                            (##apply keyword-dispatch
                                                     _g362587_
                                                     _g362586_
                                                     _g362589_))
                                           ((and (##eq? _g362594_ 'id:)
                                                 (##eq? _g362581_
                                                        absent-value))
                                            (_g362591_
                                             (##cdr _g362595_)
                                             (##car _g362595_)
                                             _g362582_
                                             _g362583_
                                             _g362584_
                                             _g362585_))
                                           ((and (##eq? _g362594_ 'record:)
                                                 (##eq? _g362582_
                                                        absent-value))
                                            (_g362591_
                                             (##cdr _g362595_)
                                             _g362581_
                                             (##car _g362595_)
                                             _g362583_
                                             _g362584_
                                             _g362585_))
                                           ((and (##eq? _g362594_ 'tests:)
                                                 (##eq? _g362583_
                                                        absent-value))
                                            (_g362591_
                                             (##cdr _g362595_)
                                             _g362581_
                                             _g362582_
                                             (##car _g362595_)
                                             _g362584_
                                             _g362585_))
                                           ((and (##eq? _g362594_ 'locals:)
                                                 (##eq? _g362584_
                                                        absent-value))
                                            (_g362591_
                                             (##cdr _g362595_)
                                             _g362581_
                                             _g362582_
                                             _g362583_
                                             (##car _g362595_)
                                             _g362585_))
                                           ((and (##eq? _g362594_ 'links:)
                                                 (##eq? _g362585_
                                                        absent-value))
                                            (_g362591_
                                             (##cdr _g362595_)
                                             _g362581_
                                             _g362582_
                                             _g362583_
                                             _g362584_
                                             (##car _g362595_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362587_
                                                     _g362586_
                                                     _g362589_))))
                                   (if _g362593_
                                       (begin
                                         (##set-cdr! _g362593_ '())
                                         (##apply gxc#make-::spine-uses__%
                                                  #f
                                                  _g362581_
                                                  _g362582_
                                                  _g362583_
                                                  _g362584_
                                                  _g362585_
                                                  _g362589_))
                                       (gxc#make-::spine-uses__%
                                        #f
                                        _g362581_
                                        _g362582_
                                        _g362583_
                                        _g362584_
                                        _g362585_)))))
                            ((or (##eq? (##car _g362592_) '#!key)
                                 (##eq? (##car _g362592_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362587_
                                      _g362586_
                                      _g362589_))
                            (else (_g362590_ (##cdr _g362592_) _g362592_))))
                    (##apply gxc#make-::spine-uses__%
                             _g362587_
                             (symbolic-table-ref _g362587_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362587_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g362587_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g362587_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g362587_
                              'links:
                              absent-value)
                             (if (##eq? _g362589_ '#!missing-argument)
                                 _g362588_
                                 (##cons _g362589_ _g362588_)))))))
      _g362586_))
  (define gxc#make-::spine-uses
    (lambda _%$%args360500360569%_
      (gxc#make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args360500360569%_)))
  (define gxc#__::spine-uses-locals-set!
    (lambda (_%$obj360469%_ _%locals360470%_)
      (let* ((_%$obj360479%_ _%$obj360469%_)
             (_%locals360484%_ _%locals360470%_))
        (##unchecked-structure-set!
         _%$obj360479%_
         _%locals360484%_
         '4
         '#f
         '#f))))
  (define gxc#::spine-uses-locals-set!
    (lambda (_%$obj360440%_ _%locals360441%_)
      (let* ((_%$obj360454%_
              (let ((_%val360451%_ _%$obj360440%_))
                (if (##structure-direct-instance-of?
                     _%val360451%_
                     'gxc#::spine-uses::t)
                    _%val360451%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(::spine-uses? val)
                         _%val360451%_))
                      '#!void))))
             (_%locals360459%_
              (let ((_g362489_ _%locals360441%_))
                (if (##structure-direct-instance-of? _g362489_ 'HashTable::t)
                    _g362489_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g362489_))))))
        (gxc#__::spine-uses-locals-set! _%$obj360454%_ _%locals360459%_))))
  (define gxc#__::spine-uses-links-set!
    (lambda (_%$obj360415%_ _%links360416%_)
      (let* ((_%$obj360425%_ _%$obj360415%_) (_%links360430%_ _%links360416%_))
        (##unchecked-structure-set!
         _%$obj360425%_
         _%links360430%_
         '5
         '#f
         '#f))))
  (define gxc#::spine-uses-links-set!
    (lambda (_%$obj360386%_ _%links360387%_)
      (let* ((_%$obj360400%_
              (let ((_%val360397%_ _%$obj360386%_))
                (if (##structure-direct-instance-of?
                     _%val360397%_
                     'gxc#::spine-uses::t)
                    _%val360397%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(::spine-uses? val)
                         _%val360397%_))
                      '#!void))))
             (_%links360405%_
              (let ((_g362490_ _%links360387%_))
                (if (##structure-direct-instance-of? _g362490_ 'HashTable::t)
                    _g362490_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g362490_))))))
        (gxc#__::spine-uses-links-set! _%$obj360400%_ _%links360405%_))))
  (define gxc#__::spine-uses-record-set!
    (lambda (_%$obj360361%_ _%record360362%_)
      (let* ((_%$obj360371%_ _%$obj360361%_)
             (_%record360376%_ _%record360362%_))
        (##unchecked-structure-set!
         _%$obj360371%_
         _%record360376%_
         '2
         '#f
         '#f))))
  (define gxc#::spine-uses-record-set!
    (lambda (_%$obj360328%_ _%record360330%_)
      (let* ((_%$obj360343%_
              (let ((_%val360340%_ _%$obj360328%_))
                (if (##structure-direct-instance-of?
                     _%val360340%_
                     'gxc#::spine-uses::t)
                    _%val360340%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(::spine-uses? val)
                         _%val360340%_))
                      '#!void))))
             (_%record360351%_
              (let ((_%val360348%_ _%record360330%_))
                (if (procedure? _%val360348%_)
                    _%val360348%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(procedure? val)
                         _%val360348%_))
                      '#!void)))))
        (gxc#__::spine-uses-record-set! _%$obj360343%_ _%record360351%_))))
  (define gxc#::spine-uses-bind-methods!
    (let ((__tmp362596
           (lambda ()
             (force gxc#::loop-uses-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#let-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#letrec-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#letrec*-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#ref
                gxc#spine-use-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#call
                gxc#spine-use-call%))
             (let () (##fast-call __seal-class! gxc#::spine-uses::t)))))
      (##fast-call make-atomic-promise __tmp362596)))
  (define gxc#__find-spine-uses__%
    (lambda (_%@@keywords360236%_
             _%$%id360231360237%_
             _%$%record360232360238%_
             _%$%links360233360239%_
             _%stx360240%_)
      (let* ((_%id360242%_
              (if (eq? _%$%id360231360237%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id360231360237%_))
             (_%record360244%_
              (if (eq? _%$%record360232360238%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record360232360238%_))
             (_%links360246%_
              (if (eq? _%$%links360233360239%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links360233360239%_))
             (_%record360258%_ _%record360244%_)
             (_%links360263%_ _%links360246%_))
        (force gxc#::spine-uses-bind-methods!)
        (let* ((_%self360309%_
                (let* ((_%id360273%_ _%id360242%_)
                       (_%record360276%_ _%record360258%_)
                       (_%links360279%_ _%links360263%_)
                       (_%tests360282%_ '())
                       (_%locals360285%_
                        (let () (declare (not safe)) (make-hash-table-eq)))
                       (_%record360292%_
                        (let ((_%val360289%_ _%record360276%_)) _%val360289%_))
                       (_%locals360302%_ _%locals360285%_)
                       (_%links360305%_ _%links360279%_))
                  (gxc#__make-::spine-uses__%
                   '#f
                   _%id360273%_
                   _%record360292%_
                   _%tests360282%_
                   _%locals360302%_
                   _%links360305%_)))
               (__tmp362597
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self360309%_
                     _%stx360240%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp362597
           gxc#current-compile-method
           _%self360309%_)))))
  (define gxc#__find-spine-uses__@
    (letrec ((_g362601_
              (lambda (_g362602_
                       #!optional
                       (_g362604_ '#!missing-argument)
                       #!rest
                       _g362603_)
                (if (##vector? _g362602_)
                    (let _g362605_ ((_g362607_ _g362604_) (_g362608_ #f))
                      (cond ((##not (##pair? _g362607_))
                             (##apply gxc#__find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362604_))
                            ((##keyword? (##car _g362607_))
                             (let _g362606_ ((_g362607_ _g362607_)
                                             (_g362598_ absent-value)
                                             (_g362599_ absent-value)
                                             (_g362600_ absent-value))
                               (if (##pair? _g362607_)
                                   (let ((_g362609_ (##car _g362607_))
                                         (_g362610_ (##cdr _g362607_)))
                                     (cond ((##not (##pair? _g362610_))
                                            (##apply keyword-dispatch
                                                     _g362602_
                                                     _g362601_
                                                     _g362604_))
                                           ((and (##eq? _g362609_ 'id:)
                                                 (##eq? _g362598_
                                                        absent-value))
                                            (_g362606_
                                             (##cdr _g362610_)
                                             (##car _g362610_)
                                             _g362599_
                                             _g362600_))
                                           ((and (##eq? _g362609_ 'record:)
                                                 (##eq? _g362599_
                                                        absent-value))
                                            (_g362606_
                                             (##cdr _g362610_)
                                             _g362598_
                                             (##car _g362610_)
                                             _g362600_))
                                           ((and (##eq? _g362609_ 'links:)
                                                 (##eq? _g362600_
                                                        absent-value))
                                            (_g362606_
                                             (##cdr _g362610_)
                                             _g362598_
                                             _g362599_
                                             (##car _g362610_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362602_
                                                     _g362601_
                                                     _g362604_))))
                                   (if _g362608_
                                       (begin
                                         (##set-cdr! _g362608_ '())
                                         (##apply gxc#__find-spine-uses__%
                                                  #f
                                                  _g362598_
                                                  _g362599_
                                                  _g362600_
                                                  _g362604_))
                                       (gxc#__find-spine-uses__%
                                        #f
                                        _g362598_
                                        _g362599_
                                        _g362600_)))))
                            ((or (##eq? (##car _g362607_) '#!key)
                                 (##eq? (##car _g362607_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362602_
                                      _g362601_
                                      _g362604_))
                            (else (_g362605_ (##cdr _g362607_) _g362607_))))
                    (##apply gxc#__find-spine-uses__%
                             _g362602_
                             (symbolic-table-ref _g362602_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362602_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g362602_
                              'links:
                              absent-value)
                             (if (##eq? _g362604_ '#!missing-argument)
                                 _g362603_
                                 (##cons _g362604_ _g362603_)))))))
      _g362601_))
  (define gxc#__find-spine-uses
    (lambda _%$%args360234360324%_
      (gxc#__find-spine-uses__@
       '#(links: id: record:)
       _%$%args360234360324%_)))
  (define gxc#find-spine-uses__%
    (lambda (_%@@keywords360176%_
             _%$%id360171360177%_
             _%$%record360172360178%_
             _%$%links360173360179%_
             _%stx360180%_)
      (let* ((_%id360183%_
              (if (eq? _%$%id360171360177%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id360171360177%_))
             (_%record360185%_
              (if (eq? _%$%record360172360178%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record360172360178%_))
             (_%links360187%_
              (if (eq? _%$%links360173360179%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links360173360179%_))
             (_%record360202%_
              (let ((_%val360199%_ _%record360185%_))
                (if (procedure? _%val360199%_)
                    _%val360199%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-loop.ss\"@52.52-52.58"
                         '(procedure? val)
                         _%val360199%_))
                      '#!void))))
             (_%links360207%_
              (let ((_g362491_ _%links360187%_))
                (if (##structure-direct-instance-of? _g362491_ 'HashTable::t)
                    _g362491_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g362491_))))))
        (gxc#__find-spine-uses__%
         '#f
         _%id360183%_
         _%record360202%_
         _%links360207%_
         _%stx360180%_))))
  (define gxc#find-spine-uses__@
    (letrec ((_g362614_
              (lambda (_g362615_
                       #!optional
                       (_g362617_ '#!missing-argument)
                       #!rest
                       _g362616_)
                (if (##vector? _g362615_)
                    (let _g362618_ ((_g362620_ _g362617_) (_g362621_ #f))
                      (cond ((##not (##pair? _g362620_))
                             (##apply gxc#find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362617_))
                            ((##keyword? (##car _g362620_))
                             (let _g362619_ ((_g362620_ _g362620_)
                                             (_g362611_ absent-value)
                                             (_g362612_ absent-value)
                                             (_g362613_ absent-value))
                               (if (##pair? _g362620_)
                                   (let ((_g362622_ (##car _g362620_))
                                         (_g362623_ (##cdr _g362620_)))
                                     (cond ((##not (##pair? _g362623_))
                                            (##apply keyword-dispatch
                                                     _g362615_
                                                     _g362614_
                                                     _g362617_))
                                           ((and (##eq? _g362622_ 'id:)
                                                 (##eq? _g362611_
                                                        absent-value))
                                            (_g362619_
                                             (##cdr _g362623_)
                                             (##car _g362623_)
                                             _g362612_
                                             _g362613_))
                                           ((and (##eq? _g362622_ 'record:)
                                                 (##eq? _g362612_
                                                        absent-value))
                                            (_g362619_
                                             (##cdr _g362623_)
                                             _g362611_
                                             (##car _g362623_)
                                             _g362613_))
                                           ((and (##eq? _g362622_ 'links:)
                                                 (##eq? _g362613_
                                                        absent-value))
                                            (_g362619_
                                             (##cdr _g362623_)
                                             _g362611_
                                             _g362612_
                                             (##car _g362623_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362615_
                                                     _g362614_
                                                     _g362617_))))
                                   (if _g362621_
                                       (begin
                                         (##set-cdr! _g362621_ '())
                                         (##apply gxc#find-spine-uses__%
                                                  #f
                                                  _g362611_
                                                  _g362612_
                                                  _g362613_
                                                  _g362617_))
                                       (gxc#find-spine-uses__%
                                        #f
                                        _g362611_
                                        _g362612_
                                        _g362613_)))))
                            ((or (##eq? (##car _g362620_) '#!key)
                                 (##eq? (##car _g362620_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362615_
                                      _g362614_
                                      _g362617_))
                            (else (_g362618_ (##cdr _g362620_) _g362620_))))
                    (##apply gxc#find-spine-uses__%
                             _g362615_
                             (symbolic-table-ref _g362615_ 'id: absent-value)
                             (symbolic-table-ref
                              _g362615_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g362615_
                              'links:
                              absent-value)
                             (if (##eq? _g362617_ '#!missing-argument)
                                 _g362616_
                                 (##cons _g362617_ _g362616_)))))))
      _g362614_))
  (define gxc#find-spine-uses
    (lambda _%$%args360174360227%_
      (gxc#find-spine-uses__@ '#(links: id: record:) _%$%args360174360227%_)))
  (define gxc#__spine-use-let%
    (lambda (_%self359603%_ _%expr359604%_)
      (let ((_%self359613%_ _%self359603%_))
        (let* ((_%$%g359625359659%_
                (lambda (_%$%g359626359656%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g359626359656%_))))
               (_%$%g359624360167%_
                (lambda (_%$%g359626359662%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g359626359662%_))
                      (let ((_%$%e359629359664%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g359626359662%_))))
                        (let ((_%$%hd359630359667%_
                               (##car _%$%e359629359664%_))
                              (_%$%tl359631359669%_
                               (##cdr _%$%e359629359664%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl359631359669%_))
                              (let ((_%$%e359632359672%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl359631359669%_))))
                                (let ((_%$%hd359633359675%_
                                       (##car _%$%e359632359672%_))
                                      (_%$%tl359634359677%_
                                       (##cdr _%$%e359632359672%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd359633359675%_))
                                      (let ((_g362624_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%hd359633359675%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target359635359680%_
                                                 (##values-ref _g362624_ 0))
                                                (_%$%tl359637359682%_
                                                 (##values-ref _g362624_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl359637359682%_))
                                                (letrec ((_%$%loop359638359685%_
                                                          (lambda (_%$%hd359636359688%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rhs359642359690%_
                           _%$%hd359643359691%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd359636359688%_))
                        (let ((_%$%e359639359693%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd359636359688%_))))
                          (let ((_%$%lp-hd359640359696%_
                                 (##car _%$%e359639359693%_))
                                (_%$%lp-tl359641359698%_
                                 (##cdr _%$%e359639359693%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%lp-hd359640359696%_))
                                (let ((_%$%e359646359701%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%lp-hd359640359696%_))))
                                  (let ((_%$%hd359647359704%_
                                         (##car _%$%e359646359701%_))
                                        (_%$%tl359648359706%_
                                         (##cdr _%$%e359646359701%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl359648359706%_))
                                        (let ((_%$%e359649359709%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl359648359706%_))))
                                          (let ((_%$%hd359650359712%_
                                                 (##car _%$%e359649359709%_))
                                                (_%$%tl359651359714%_
                                                 (##cdr _%$%e359649359709%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl359651359714%_))
                                                (let ((__tmp362626
                                                       (cons _%$%hd359650359712%_
                                                             _%$%rhs359642359690%_))
                                                      (__tmp362625
                                                       (cons _%$%hd359647359704%_
                                                             _%$%hd359643359691%_)))
                                                  (declare (not safe))
                                                  (_%$%loop359638359685%_
                                                   _%$%lp-tl359641359698%_
                                                   __tmp362626
                                                   __tmp362625))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g359625359659%_
                                                   _%$%g359626359662%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g359625359659%_
                                           _%$%g359626359662%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g359625359659%_ _%$%g359626359662%_)))))
                        (let ((_%$%rhs359644359717%_
                               (reverse _%$%rhs359642359690%_))
                              (_%$%hd359645359718%_
                               (reverse _%$%hd359643359691%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl359634359677%_))
                              (let ((_%$%e359652359720%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl359634359677%_))))
                                (let ((_%$%hd359653359723%_
                                       (##car _%$%e359652359720%_))
                                      (_%$%tl359654359725%_
                                       (##cdr _%$%e359652359720%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl359654359725%_))
                                      (for-each
                                       (lambda (_%hd359748%_ _%rhs359749%_)
                                         (let* ((_%__stx361402361403%_
                                                 _%hd359748%_)
                                                (_%$%g359753359771%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%__stx361402361403%_)))))
                                           (let ((_%__kont361404361405%_
                                                  (lambda (_%$%g359755359927%_)
                                                    (if (and (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%g359755359927%_))
                                                             (not (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call
                             gxc#mutable-binding?
                             _%$%g359755359927%_))))
                (let* ((_%__stx361368361369%_ _%rhs359749%_)
                       (_%$%g359937359962%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx361368361369%_)))))
                  (let ((_%__kont361370361371%_
                         (lambda (_%$%g359939360070%_)
                           (let* ((_%h360100%_
                                   (##unchecked-structure-ref
                                    _%self359613%_
                                    '4
                                    '#f
                                    '#f))
                                  (_%key360103%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g359755359927%_)))
                                  (_%value360113%_
                                   (map gxc#compile-resolve-identifier
                                        (let ((__tmp362627
                                               (lambda (_%$%g360105360108%_
                                                        _%$%g360106360110%_)
                                                 (cons _%$%g360105360108%_
                                                       _%$%g360106360110%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp362627
                                           '()
                                           _%$%g359939360070%_))))
                                  (_%key360135%_
                                   (let ((_%owner360127%_ _%h360100%_)
                                         (_%candidate360129%_ _%key360103%_))
                                     _%candidate360129%_))
                                  (_%value360145%_
                                   (let ((_%owner360137%_ _%h360100%_)
                                         (_%candidate360139%_ _%value360113%_))
                                     _%candidate360139%_)))
                             (##fast-call
                              __hash-put!
                              _%h360100%_
                              _%key360135%_
                              _%value360145%_))))
                        (_%__kont361374361375%_
                         (lambda ()
                           (let* ((_%h359979%_
                                   (##unchecked-structure-ref
                                    _%self359613%_
                                    '5
                                    '#f
                                    '#f))
                                  (_%key359982%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g359755359927%_)))
                                  (_%value359985%_ (cons _%rhs359749%_ '()))
                                  (_%key360007%_
                                   (let ((_%owner359999%_ _%h359979%_)
                                         (_%candidate360001%_ _%key359982%_))
                                     _%candidate360001%_))
                                  (_%value360017%_
                                   (let ((_%owner360009%_ _%h359979%_)
                                         (_%candidate360011%_ _%value359985%_))
                                     _%candidate360011%_)))
                             (##fast-call
                              __hash-put!
                              _%h359979%_
                              _%key360007%_
                              _%value360017%_)))))
                    (let ((_%__match361399361400%_
                           (lambda (_%$%e359940360024%_
                                    _%$%hd359941360027%_
                                    _%$%tl359942360029%_
                                    _%$%e359943360032%_
                                    _%$%hd359944360035%_
                                    _%$%tl359945360037%_
                                    _%__splice361372361373%_
                                    _%$%target359946360040%_
                                    _%$%tl359948360042%_)
                             (letrec ((_%$%loop359949360045%_
                                       (lambda (_%$%hd359947360048%_
                                                _%$%formal359953360050%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd359947360048%_))
                                             (let ((_%$%e359950360052%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd359947360048%_))))
                                               (let ((_%$%lp-tl359952360057%_
                                                      (##cdr _%$%e359950360052%_))
                                                     (_%$%lp-hd359951360055%_
                                                      (##car _%$%e359950360052%_)))
                                                 (let ((__tmp362628
                                                        (cons _%$%lp-hd359951360055%_
                                                              _%$%formal359953360050%_)))
                                                   (declare (not safe))
                                                   (_%$%loop359949360045%_
                                                    _%$%lp-tl359952360057%_
                                                    __tmp362628))))
                                             (let ((_%$%formal359954360060%_
                                                    (reverse _%$%formal359953360050%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl359945360037%_))
                                                   (let ((_%$%e359955360062%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl359945360037%_))))
                                                     (let ((_%$%tl359957360067%_
                                                            (##cdr _%$%e359955360062%_))
                                                           (_%$%hd359956360065%_
                                                            (##car _%$%e359955360062%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl359957360067%_))
                                                           (let ((_%$%g359939360070%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%formal359954360060%_))
                     (if (let ((__tmp362629
                                (let ((__tmp362630
                                       (lambda (_%$%g360086360089%_
                                                _%$%g360087360091%_)
                                         (cons _%$%g360086360089%_
                                               _%$%g360087360091%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp362630
                                   '()
                                   _%$%g359939360070%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp362629))
                         (let ()
                           (declare (not safe))
                           (_%__kont361370361371%_ _%$%g359939360070%_))
                         (let ()
                           (declare (not safe))
                           (_%__kont361374361375%_))))
                   (let () (declare (not safe)) (_%__kont361374361375%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont361374361375%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop359949360045%_
                                  _%$%target359946360040%_
                                  '()))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx361368361369%_))
                          (let ((_%$%e359940360024%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx361368361369%_))))
                            (let ((_%$%tl359942360029%_
                                   (##cdr _%$%e359940360024%_))
                                  (_%$%hd359941360027%_
                                   (##car _%$%e359940360024%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd359941360027%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#lambda
                                         _%$%hd359941360027%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl359942360029%_))
                                          (let ((_%$%e359943360032%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl359942360029%_))))
                                            (let ((_%$%tl359945360037%_
                                                   (##cdr _%$%e359943360032%_))
                                                  (_%$%hd359944360035%_
                                                   (##car _%$%e359943360032%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd359944360035%_))
                                                  (let ((_%__splice361372361373%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd359944360035%_
                                                            '0))))
                                                    (let ((_%$%tl359948360042%_
                                                           (##vector-ref
                                                            _%__splice361372361373%_
                                                            '1))
                                                          (_%$%target359946360040%_
                                                           (##vector-ref
                                                            _%__splice361372361373%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl359948360042%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match361399361400%_
                                                             _%$%e359940360024%_
                                                             _%$%hd359941360027%_
                                                             _%$%tl359942360029%_
                                                             _%$%e359943360032%_
                                                             _%$%hd359944360035%_
                                                             _%$%tl359945360037%_
                                                             _%__splice361372361373%_
                                                             _%$%target359946360040%_
                                                             _%$%tl359948360042%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont361374361375%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont361374361375%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont361374361375%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont361374361375%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont361374361375%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont361374361375%_))))))
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont361406361407%_
                                                  (lambda (_%$%g359759359799%_
                                                           _%$%g359760359800%_)
                                                    (let ((__tmp362632
                                                           (lambda (_%id359815%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg359816%_)
                     (let* ((_%h359825%_
                             (##unchecked-structure-ref
                              _%self359613%_
                              '5
                              '#f
                              '#f))
                            (_%key359828%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id359815%_)))
                            (_%value359831%_ (cons _%arg359816%_ '()))
                            (_%key359853%_
                             (let ((_%owner359845%_ _%h359825%_)
                                   (_%candidate359847%_ _%key359828%_))
                               _%candidate359847%_))
                            (_%value359863%_
                             (let ((_%owner359855%_ _%h359825%_)
                                   (_%candidate359857%_ _%value359831%_))
                               _%candidate359857%_)))
                       (##fast-call
                        __hash-put!
                        _%h359825%_
                        _%key359853%_
                        _%value359863%_))))
                  (__tmp362631
                   (lambda (_%id359865%_ _%type359866%_)
                     (let* ((_%h359874%_
                             (##unchecked-structure-ref
                              _%self359613%_
                              '5
                              '#f
                              '#f))
                            (_%key359877%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id359865%_)))
                            (_%value359880%_ _%type359866%_)
                            (_%key359902%_
                             (let ((_%owner359894%_ _%h359874%_)
                                   (_%candidate359896%_ _%key359877%_))
                               _%candidate359896%_))
                            (_%value359912%_
                             (let ((_%owner359904%_ _%h359874%_)
                                   (_%candidate359906%_ _%value359880%_))
                               _%candidate359906%_)))
                       (##fast-call
                        __hash-put!
                        _%h359874%_
                        _%key359902%_
                        _%value359912%_)))))
              (##fast-call
               gxc#for-each-values-input
               _%hd359748%_
               _%rhs359749%_
               __tmp362632
               __tmp362631))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont361408361409%_
                                                  (lambda () '#!void)))
                                             (let ((_%__match361423361424%_
                                                    (lambda (_%$%e359761359783%_
                                                             _%$%hd359762359786%_
                                                             _%$%tl359763359788%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl359763359788%_))
                                                          (let ((_%$%e359764359791%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl359763359788%_))))
                    (let ((_%$%tl359766359796%_ (##cdr _%$%e359764359791%_))
                          (_%$%hd359765359794%_ (##car _%$%e359764359791%_)))
                      (let ()
                        (declare (not safe))
                        (_%__kont361406361407%_
                         _%$%hd359765359794%_
                         _%$%hd359762359786%_))))
                  '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%__stx361402361403%_))
                                                   (let ((_%$%e359756359919%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%__stx361402361403%_))))
                                                     (let ((_%$%tl359758359924%_
                                                            (##cdr _%$%e359756359919%_))
                                                           (_%$%hd359757359922%_
                                                            (##car _%$%e359756359919%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl359758359924%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont361404361405%_
                                                              _%$%hd359757359922%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__match361423361424%_
                                                              _%$%e359756359919%_
                                                              _%$%hd359757359922%_
                                                              _%$%tl359758359924%_)))))
                                                   '#!void)))))
                                       (let ((__tmp362633
                                              (lambda (_%$%g360152360155%_
                                                       _%$%g360153360157%_)
                                                (cons _%$%g360152360155%_
                                                      _%$%g360153360157%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp362633
                                          '()
                                          _%$%hd359645359718%_))
                                       (let ((__tmp362634
                                              (lambda (_%$%g360159360162%_
                                                       _%$%g360160360164%_)
                                                (cons _%$%g360159360162%_
                                                      _%$%g360160360164%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp362634
                                          '()
                                          _%$%rhs359644359717%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g359625359659%_
                                         _%$%g359626359662%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g359625359659%_
                                 _%$%g359626359662%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop359638359685%_
                                                     _%$%target359635359680%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g359625359659%_
                                                   _%$%g359626359662%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g359625359659%_
                                         _%$%g359626359662%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g359625359659%_ _%$%g359626359662%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g359625359659%_ _%$%g359626359662%_))))))
          (declare (not safe))
          (_%$%g359624360167%_ _%expr359604%_))
        (let ()
          (##fast-call gxc#find-let-values% _%self359613%_ _%expr359604%_)))))
  (define gxc#spine-use-let%
    (lambda (_%self359581%_ _%expr359582%_)
      (let ((_%self359591%_ _%self359581%_))
        (gxc#__spine-use-let% _%self359591%_ _%expr359582%_))))
  (define gxc#__spine-use-ref%
    (lambda (_%self359407%_ _%expr359408%_)
      (let ((_%self359417%_ _%self359407%_))
        (let* ((_%$%g359429359442%_
                (lambda (_%$%g359430359439%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g359430359439%_))))
               (_%$%g359428359564%_
                (lambda (_%$%g359430359445%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g359430359445%_))
                      (let ((_%$%e359432359447%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g359430359445%_))))
                        (let ((_%$%hd359433359450%_
                               (##car _%$%e359432359447%_))
                              (_%$%tl359434359452%_
                               (##cdr _%$%e359432359447%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl359434359452%_))
                              (let ((_%$%e359435359455%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl359434359452%_))))
                                (let ((_%$%hd359436359458%_
                                       (##car _%$%e359435359455%_))
                                      (_%$%tl359437359460%_
                                       (##cdr _%$%e359435359455%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl359437359460%_))
                                      (let ((_%$%formals359474359508%_
                                             (let* ((_%h359482%_
                                                     (##unchecked-structure-ref
                                                      _%self359417%_
                                                      '4
                                                      '#f
                                                      '#f))
                                                    (_%key359485%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-resolve-identifier
                                                        _%$%hd359436359458%_)))
                                                    (_%key359506%_
                                                     (let ((_%owner359498%_
                                                            _%h359482%_)
                                                           (_%candidate359500%_
                                                            _%key359485%_))
                                                       _%candidate359500%_)))
                                               (##fast-call
                                                __hash-get
                                                _%h359482%_
                                                _%key359506%_))))
                                        (if _%$%formals359474359508%_
                                            (let ((_%formals359511%_
                                                   _%$%formals359474359508%_))
                                              (for-each
                                               (lambda (_%$%g359513359515%_)
                                                 (let* ((_%h359524%_
                                                         (##unchecked-structure-ref
                                                          _%self359417%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%key359527%_
                                                         _%$%g359513359515%_)
                                                        (_%value359530%_
                                                         (cons '#f '()))
                                                        (_%key359552%_
                                                         (let ((_%owner359544%_
                                                                _%h359524%_)
                                                               (_%candidate359546%_
                                                                _%key359527%_))
                                                           _%candidate359546%_))
                                                        (_%value359562%_
                                                         (let ((_%owner359554%_
                                                                _%h359524%_)
                                                               (_%candidate359556%_
                                                                _%value359530%_))
                                                           _%candidate359556%_)))
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h359524%_
                                                    _%key359552%_
                                                    _%value359562%_)))
                                               _%formals359511%_))
                                            '#f))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g359429359442%_
                                         _%$%g359430359445%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g359429359442%_ _%$%g359430359445%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g359429359442%_ _%$%g359430359445%_))))))
          (declare (not safe))
          (_%$%g359428359564%_ _%expr359408%_))
        (let* ((_%self359567%_ _%self359417%_)
               (_%stx359570%_ _%expr359408%_)
               (_%self359574%_ _%self359567%_))
          (gxc#__loop-use-ref% _%self359574%_ _%stx359570%_)))))
  (define gxc#spine-use-ref%
    (lambda (_%self359385%_ _%expr359386%_)
      (let ((_%self359395%_ _%self359385%_))
        (gxc#__spine-use-ref% _%self359395%_ _%expr359386%_))))
  (define gxc#__spine-use-call%
    (lambda (_%self359139%_ _%expr359140%_)
      (let* ((_%self359149%_ _%self359139%_)
             (_%__stx361432361433%_ _%expr359140%_)
             (_%$%g359162359182%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx361432361433%_)))))
        (let ((_%__kont361434361435%_
               (lambda (_%$%g359164359245%_ _%$%g359165359246%_)
                 (let ((_%formals359294%_
                        (let* ((_%h359268%_
                                (##unchecked-structure-ref
                                 _%self359149%_
                                 '4
                                 '#f
                                 '#f))
                               (_%key359271%_
                                (let ()
                                  (##fast-call
                                   gxc#compile-resolve-identifier
                                   _%$%g359165359246%_)))
                               (_%key359292%_
                                (let ((_%owner359284%_ _%h359268%_)
                                      (_%candidate359286%_ _%key359271%_))
                                  _%candidate359286%_)))
                          (##fast-call __hash-get _%h359268%_ _%key359292%_))))
                   (if (and _%formals359294%_
                            (##fx= (length _%formals359294%_)
                                   (length _%$%g359164359245%_)))
                       (begin
                         (for-each
                          (lambda (_%formal359297%_ _%arg359298%_)
                            (let* ((_%h359308%_
                                    (##unchecked-structure-ref
                                     _%self359149%_
                                     '5
                                     '#f
                                     '#f))
                                   (_%key359311%_ _%formal359297%_)
                                   (_%update359318%_
                                    (lambda (_%$%g359313359315%_)
                                      (cons _%arg359298%_
                                            _%$%g359313359315%_)))
                                   (_%default359321%_ '())
                                   (_%key359346%_
                                    (let ((_%owner359338%_ _%h359308%_)
                                          (_%candidate359340%_ _%key359311%_))
                                      _%candidate359340%_))
                                   (_%update359362%_
                                    (let ((_%owner359348%_ _%h359308%_)
                                          (_%candidate359350%_
                                           _%update359318%_))
                                      _%candidate359350%_)))
                              (##fast-call
                               __hash-update!__case1
                               _%h359308%_
                               _%key359346%_
                               _%update359362%_
                               _%default359321%_)))
                          _%formals359294%_
                          _%$%g359164359245%_)
                         (let ((__tmp362635
                                (lambda (_%$%g359363359365%_)
                                  (let ()
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self359149%_
                                     _%$%g359363359365%_)))))
                           (##fast-call
                            ormap__0
                            __tmp362635
                            _%$%g359164359245%_)))
                       (let* ((_%self359368%_ _%self359149%_)
                              (_%stx359371%_ _%expr359140%_)
                              (_%self359375%_ _%self359368%_))
                         (gxc#__loop-use-call%
                          _%self359375%_
                          _%stx359371%_))))))
              (_%__kont361436361437%_
               (lambda ()
                 (let* ((_%self359189%_ _%self359149%_)
                        (_%stx359192%_ _%expr359140%_)
                        (_%self359196%_ _%self359189%_))
                   (gxc#__loop-use-call% _%self359196%_ _%stx359192%_)))))
          (if (let () (##fast-call gx#stx-pair? _%__stx361432361433%_))
              (let ((_%$%e359166359213%_
                     (let () (##fast-call gx#stx-e _%__stx361432361433%_))))
                (let ((_%$%tl359168359218%_ (##cdr _%$%e359166359213%_))
                      (_%$%hd359167359216%_ (##car _%$%e359166359213%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl359168359218%_))
                      (let ((_%$%e359169359221%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl359168359218%_))))
                        (let ((_%$%tl359171359226%_
                               (##cdr _%$%e359169359221%_))
                              (_%$%hd359170359224%_
                               (##car _%$%e359169359221%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd359170359224%_))
                              (let ((_%$%e359172359229%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd359170359224%_))))
                                (let ((_%$%tl359174359234%_
                                       (##cdr _%$%e359172359229%_))
                                      (_%$%hd359173359232%_
                                       (##car _%$%e359172359229%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd359173359232%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd359173359232%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl359174359234%_))
                                              (let ((_%$%e359175359237%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl359174359234%_))))
                                                (let ((_%$%tl359177359242%_
                                                       (##cdr _%$%e359175359237%_))
                                                      (_%$%hd359176359240%_
                                                       (##car _%$%e359175359237%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl359177359242%_))
                                                      (_%__kont361434361435%_
                                                       _%$%tl359171359226%_
                                                       _%$%hd359176359240%_)
                                                      (_%__kont361436361437%_))))
                                              (_%__kont361436361437%_))
                                          (_%__kont361436361437%_))
                                      (_%__kont361436361437%_))))
                              (_%__kont361436361437%_))))
                      (_%__kont361436361437%_))))
              (_%__kont361436361437%_))))))
  (define gxc#spine-use-call%
    (lambda (_%self359117%_ _%expr359118%_)
      (let ((_%self359127%_ _%self359117%_))
        (gxc#__spine-use-call% _%self359127%_ _%expr359118%_))))
  (define gxc#loop-spine-inputs
    (lambda (_%expr358201%_
             _%seed-type358202%_
             _%operator358203%_
             _%matches?358204%_)
      (letrec* ((_%edges358206%_ '())
                (_%record358209%_
                 (lambda (_%args359114%_ _%_359115%_)
                   (set! _%edges358206%_
                         (cons _%args359114%_ _%edges358206%_))))
                (_%operand-type358210%_
                 (lambda (_%arg359112%_)
                   (let ((__tmp362636
                          (let ()
                            (##fast-call
                             gxc#apply-basic-expression-type
                             _%arg359112%_))))
                     (##fast-call gxc#without-structure __tmp362636))))
                (_%producer-result358211%_
                 (lambda (_%expr358970%_)
                   (let* ((_%__stx361470361471%_ _%expr358970%_)
                          (_%$%g358974359004%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx361470361471%_)))))
                     (let ((_%__kont361472361473%_
                            (lambda (_%$%g358976359096%_)
                              (let ()
                                (declare (not safe))
                                (_%producer-result358211%_
                                 _%$%g358976359096%_))))
                           (_%__kont361474361475%_
                            (lambda (_%$%g358986359048%_ _%$%g358987359049%_)
                              (if (_%operator358203%_ _%$%g358987359049%_)
                                  (let ()
                                    (##fast-call
                                     gxc#declared-call-result__%
                                     _%$%g358987359049%_
                                     _%$%g358986359048%_
                                     _%operand-type358210%_))
                                  '#f)))
                           (_%__kont361476361477%_ (lambda () '#f)))
                       (let ((_%__match361509361510%_
                              (lambda (_%$%e358988359016%_
                                       _%$%hd358989359019%_
                                       _%$%tl358990359021%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd358989359019%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl358990359021%_))
                                        (let ((_%$%e358991359024%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl358990359021%_))))
                                          (let ((_%$%tl358993359029%_
                                                 (##cdr _%$%e358991359024%_))
                                                (_%$%hd358992359027%_
                                                 (##car _%$%e358991359024%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd358992359027%_))
                                                (let ((_%$%e358994359032%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd358992359027%_))))
                                                  (let ((_%$%tl358996359037%_
                                                         (##cdr _%$%e358994359032%_))
                                                        (_%$%hd358995359035%_
                                                         (##car _%$%e358994359032%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd358995359035%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd358995359035%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl358996359037%_))
                        (let ((_%$%e358997359040%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl358996359037%_))))
                          (let ((_%$%tl358999359045%_
                                 (##cdr _%$%e358997359040%_))
                                (_%$%hd358998359043%_
                                 (##car _%$%e358997359040%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl358999359045%_))
                                (_%__kont361474361475%_
                                 _%$%tl358993359029%_
                                 _%$%hd358998359043%_)
                                (_%__kont361476361477%_))))
                        (_%__kont361476361477%_))
                    (_%__kont361476361477%_))
                (_%__kont361476361477%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont361476361477%_))))
                                        (_%__kont361476361477%_))
                                    (_%__kont361476361477%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx361470361471%_))
                             (let ((_%$%e358977359072%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx361470361471%_))))
                               (let ((_%$%tl358979359077%_
                                      (##cdr _%$%e358977359072%_))
                                     (_%$%hd358978359075%_
                                      (##car _%$%e358977359072%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd358978359075%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#let-values
                                            _%$%hd358978359075%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl358979359077%_))
                                             (let ((_%$%e358980359080%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl358979359077%_))))
                                               (let ((_%$%tl358982359085%_
                                                      (##cdr _%$%e358980359080%_))
                                                     (_%$%hd358981359083%_
                                                      (##car _%$%e358980359080%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl358982359085%_))
                                                     (let ((_%$%e358983359088%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl358982359085%_))))
                                                       (let ((_%$%tl358985359093%_
                                                              (##cdr _%$%e358983359088%_))
                                                             (_%$%hd358984359091%_
                                                              (##car _%$%e358983359088%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl358985359093%_))
                                                             (_%__kont361472361473%_
                                                              _%$%hd358984359091%_)
                                                             (_%__kont361476361477%_))))
                                                     (_%__kont361476361477%_))))
                                             (_%__kont361476361477%_))
                                         (_%__match361509361510%_
                                          _%$%e358977359072%_
                                          _%$%hd358978359075%_
                                          _%$%tl358979359077%_))
                                     (_%__kont361476361477%_))))
                             (_%__kont361476361477%_)))))))
                (_%origin358212%_
                 (lambda (_%links358619%_
                          _%expr358620%_
                          _%binding358621%_
                          _%type358622%_
                          _%seen358623%_)
                   (let* ((_%__stx361538361539%_ _%expr358620%_)
                          (_%$%g358629358683%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx361538361539%_)))))
                     (let ((_%__kont361540361541%_
                            (lambda (_%$%g358631358954%_)
                              (let ()
                                (declare (not safe))
                                (_%producer-result358211%_
                                 _%$%g358631358954%_))))
                           (_%__kont361542361543%_
                            (lambda (_%$%g358641358861%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g358641358861%_))
                                  '#f
                                  (let ((_%source358872%_
                                         (let ()
                                           (##fast-call
                                            gxc#compile-resolve-identifier
                                            _%$%g358641358861%_))))
                                    (if (eq? _%source358872%_
                                             _%binding358621%_)
                                        _%type358622%_
                                        (if (memq _%source358872%_
                                                  _%seen358623%_)
                                            '#f
                                            (if (and _%source358872%_
                                                     (let ((__tmp362637
                                                            (or (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%source358872%_
                         '4
                         '#f
                         '#f)
                        '())))
               (##fast-call pgetq__0 'volatile: __tmp362637)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f
                                                (let ((_%$e358913%_
                                                       (let* ((_%h358887%_
                                                               _%links358619%_)
                                                              (_%key358890%_
                                                               _%source358872%_))
                                                         (if (##structure-instance-of?
                                                              _%h358887%_
                                                              'Table::template::t)
                                                             (let ((_%key358911%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((_%owner358903%_ _%h358887%_)
                                  (_%candidate358905%_ _%key358890%_))
                              ((let* ((_%obj358908%_ _%owner358903%_)
                                      (__method362492
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%obj358908%_
                                          '|[:0:]#Table::check-argument-0|))))
                                 (if __method362492
                                     (let ()
                                       (declare (not safe))
                                       (__method362492 _%obj358908%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (error '"Missing method"
                                                _%obj358908%_
                                                '|[:0:]#Table::check-argument-0|))
                                       '#!void)))
                               _%candidate358905%_))))
                       (##fast-call __hash-get _%h358887%_ _%key358911%_))
                     (begin
                       (let ()
                         (declare (not safe))
                         (__raise-contract-violation
                          'gerbil/compiler/optimize-loop
                          '(Table::template? h)
                          _%h358887%_))
                       '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if _%$e358913%_
                                                      (let ((_%inputs358916%_
                                                             _%$e358913%_))
                                                        (if (##structure-instance-of?
                                                             _%inputs358916%_
                                                             'gxc#!application::t)
                                                            _%inputs358916%_
                                                            (if (null? (cdr _%inputs358916%_))
                                                                (if (car _%inputs358916%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((__tmp362639 (car _%inputs358916%_))
                                  (__tmp362638
                                   (cons _%source358872%_ _%seen358623%_)))
                              (declare (not safe))
                              (_%origin358212%_
                               _%links358619%_
                               __tmp362639
                               _%binding358621%_
                               _%type358622%_
                               __tmp362638))
                            '#f)
                        (if (let ((__tmp362640
                                   (lambda (_%arg358920%_)
                                     (and _%arg358920%_
                                          (_%matches?358204%_
                                           _%arg358920%_
                                           (let ((__tmp362641
                                                  (cons _%source358872%_
                                                        _%seen358623%_)))
                                             (declare (not safe))
                                             (_%origin358212%_
                                              _%links358619%_
                                              _%arg358920%_
                                              _%binding358621%_
                                              _%type358622%_
                                              __tmp362641))
                                           _%type358622%_)))))
                              (##fast-call
                               andmap__0
                               __tmp362640
                               _%inputs358916%_))
                            _%type358622%_
                            '#f))))
              '#f)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont361544361545%_
                            (lambda (_%$%g358648358799%_ _%$%g358649358800%_)
                              (let ((_%$e358837%_
                                     (let ((_%$%name358817358819%_
                                            (_%operator358203%_
                                             _%$%g358649358800%_)))
                                       (if _%$%name358817358819%_
                                           (let* ((_%name358821%_
                                                   _%$%name358817358819%_)
                                                  (_%$%decl358822358824%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-rule
                                                      _%name358821%_
                                                      'project-path))))
                                             (if _%$%decl358822358824%_
                                                 (let* ((_%decl358826%_
                                                         _%$%decl358822358824%_)
                                                        (_%$%source358827358829%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%origin358212%_
                                                            _%links358619%_
                                                            _%$%g358648358799%_
                                                            _%binding358621%_
                                                            _%type358622%_
                                                            _%seen358623%_))))
                                                   (if _%$%source358827358829%_
                                                       (let* ((_%source358831%_
                                                               _%$%source358827358829%_)
                                                              (__tmp362642
                                                               (lambda (_%result358834%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%_358835%_)
                         _%result358834%_)))
                 (##fast-call
                  gxc#project-path
                  _%$%g358649358800%_
                  _%decl358826%_
                  _%source358831%_
                  __tmp362642))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))))
                                (if _%$e358837%_
                                    _%$e358837%_
                                    (let ()
                                      (declare (not safe))
                                      (_%producer-result358211%_
                                       _%expr358620%_))))))
                           (_%__kont361546361547%_
                            (lambda (_%$%g358665358727%_ _%$%g358666358728%_)
                              (let ((_%$e358751%_
                                     (let ((__tmp362643
                                            (lambda (_%field358746%_)
                                              (let ((_%$e358748%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%origin358212%_
                                                        _%links358619%_
                                                        _%field358746%_
                                                        _%binding358621%_
                                                        _%type358622%_
                                                        _%seen358623%_))))
                                                (if _%$e358748%_
                                                    _%$e358748%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%operand-type358210%_
                                                       _%field358746%_)))))))
                                       (##fast-call
                                        gxc#fresh-product-type__%
                                        _%$%g358666358728%_
                                        _%$%g358665358727%_
                                        __tmp362643))))
                                (if _%$e358751%_
                                    _%$e358751%_
                                    (let ()
                                      (declare (not safe))
                                      (_%producer-result358211%_
                                       _%expr358620%_))))))
                           (_%__kont361548361549%_ (lambda () '#f)))
                       (let* ((_%__match361599361600%_
                               (lambda (_%$%e358650358759%_
                                        _%$%hd358651358762%_
                                        _%$%tl358652358764%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd358651358762%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl358652358764%_))
                                         (let ((_%$%e358653358767%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl358652358764%_))))
                                           (let ((_%$%tl358655358772%_
                                                  (##cdr _%$%e358653358767%_))
                                                 (_%$%hd358654358770%_
                                                  (##car _%$%e358653358767%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd358654358770%_))
                                                 (let ((_%$%e358656358775%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd358654358770%_))))
                                                   (let ((_%$%tl358658358780%_
                                                          (##cdr _%$%e358656358775%_))
                                                         (_%$%hd358657358778%_
                                                          (##car _%$%e358656358775%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd358657358778%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd358657358778%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl358658358780%_))
                         (let ((_%$%e358659358783%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl358658358780%_))))
                           (let ((_%$%tl358661358788%_
                                  (##cdr _%$%e358659358783%_))
                                 (_%$%hd358660358786%_
                                  (##car _%$%e358659358783%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl358661358788%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl358655358772%_))
                                     (let ((_%$%e358662358791%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl358655358772%_))))
                                       (let ((_%$%tl358664358796%_
                                              (##cdr _%$%e358662358791%_))
                                             (_%$%hd358663358794%_
                                              (##car _%$%e358662358791%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl358664358796%_))
                                             (_%__kont361544361545%_
                                              _%$%hd358663358794%_
                                              _%$%hd358660358786%_)
                                             (_%__kont361546361547%_
                                              _%$%tl358655358772%_
                                              _%$%hd358660358786%_))))
                                     (_%__kont361546361547%_
                                      _%$%tl358655358772%_
                                      _%$%hd358660358786%_))
                                 (_%__kont361548361549%_))))
                         (_%__kont361548361549%_))
                     (_%__kont361548361549%_))
                 (_%__kont361548361549%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont361548361549%_))))
                                         (_%__kont361548361549%_))
                                     (_%__kont361548361549%_))))
                              (_%__match361581361582%_
                               (lambda (_%$%e358642358845%_
                                        _%$%hd358643358848%_
                                        _%$%tl358644358850%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd358643358848%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl358644358850%_))
                                         (let ((_%$%e358645358853%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl358644358850%_))))
                                           (let ((_%$%tl358647358858%_
                                                  (##cdr _%$%e358645358853%_))
                                                 (_%$%hd358646358856%_
                                                  (##car _%$%e358645358853%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl358647358858%_))
                                                 (_%__kont361542361543%_
                                                  _%$%hd358646358856%_)
                                                 (_%__kont361548361549%_))))
                                         (_%__kont361548361549%_))
                                     (_%__match361599361600%_
                                      _%$%e358642358845%_
                                      _%$%hd358643358848%_
                                      _%$%tl358644358850%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx361538361539%_))
                             (let ((_%$%e358632358930%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx361538361539%_))))
                               (let ((_%$%tl358634358935%_
                                      (##cdr _%$%e358632358930%_))
                                     (_%$%hd358633358933%_
                                      (##car _%$%e358632358930%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd358633358933%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#let-values
                                            _%$%hd358633358933%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl358634358935%_))
                                             (let ((_%$%e358635358938%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl358634358935%_))))
                                               (let ((_%$%tl358637358943%_
                                                      (##cdr _%$%e358635358938%_))
                                                     (_%$%hd358636358941%_
                                                      (##car _%$%e358635358938%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl358637358943%_))
                                                     (let ((_%$%e358638358946%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl358637358943%_))))
                                                       (let ((_%$%tl358640358951%_
                                                              (##cdr _%$%e358638358946%_))
                                                             (_%$%hd358639358949%_
                                                              (##car _%$%e358638358946%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl358640358951%_))
                                                             (_%__kont361540361541%_
                                                              _%$%hd358639358949%_)
                                                             (_%__kont361548361549%_))))
                                                     (_%__kont361548361549%_))))
                                             (_%__kont361548361549%_))
                                         (_%__match361581361582%_
                                          _%$%e358632358930%_
                                          _%$%hd358633358933%_
                                          _%$%tl358634358935%_))
                                     (_%__kont361548361549%_))))
                             (_%__kont361548361549%_))))))))
        (let* ((_%__stx361670361671%_ _%expr358201%_)
               (_%$%g358215358286%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx361670361671%_)))))
          (let ((_%__kont361672361673%_
                 (lambda (_%$%g358217358454%_
                          _%$%g358218358455%_
                          _%$%g358219358456%_
                          _%$%g358220358457%_
                          _%$%g358221358458%_)
                   (let ((_%arity358534%_
                          (length (let ((__tmp362644
                                         (lambda (_%$%g358519358522%_
                                                  _%$%g358520358524%_)
                                           (cons _%$%g358519358522%_
                                                 _%$%g358520358524%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp362644
                                     '()
                                     _%$%g358220358457%_))))
                         (_%types358535%_
                          (map _%seed-type358202%_
                               (let ((__tmp362645
                                      (lambda (_%$%g358526358529%_
                                               _%$%g358527358531%_)
                                        (cons _%$%g358526358529%_
                                              _%$%g358527358531%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp362645
                                  '()
                                  _%$%g358217358454%_)))))
                     (let ((_%$%_358536358538%_
                            (let ()
                              (##fast-call
                               ormap__0
                               identity
                               _%types358535%_))))
                       (if _%$%_358536358538%_
                           (let* ((_%_358540%_ _%$%_358536358538%_)
                                  (_%$%links358541358543%_
                                   (let ()
                                     (declare (not safe))
                                     (make-hash-table-eq))))
                             (if _%$%links358541358543%_
                                 (let* ((_%links358545%_
                                         _%$%links358541358543%_)
                                        (_%$%_358546358582%_
                                         (not (let* ((_%stx358548%_
                                                      _%$%g358219358456%_)
                                                     (_%id358551%_
                                                      _%$%g358221358458%_)
                                                     (_%record358554%_
                                                      _%record358209%_)
                                                     (_%links358557%_
                                                      _%links358545%_)
                                                     (_%record358564%_
                                                      (let ((_%val358561%_
                                                             _%record358554%_))
                                                        _%val358561%_))
                                                     (_%links358578%_
                                                      _%links358557%_))
                                                (gxc#__find-spine-uses__%
                                                 '#f
                                                 _%id358551%_
                                                 _%record358564%_
                                                 _%links358578%_
                                                 _%stx358548%_)))))
                                   (if _%$%_358546358582%_
                                       (let* ((_%_358584%_ _%$%_358546358582%_)
                                              (_%$%_358585358589%_
                                               (let ((__tmp362646
                                                      (lambda (_%args358587%_)
                                                        (##fx= _%arity358534%_
                                                               (length _%args358587%_)))))
                                                 (##fast-call
                                                  andmap__0
                                                  __tmp362646
                                                  _%edges358206%_))))
                                         (if _%$%_358585358589%_
                                             (let ((_%_358591%_
                                                    _%$%_358585358589%_))
                                               (let ((__tmp362650
                                                      (lambda (_%formal358594%_
                                                               _%type358595%_
                                                               _%i358596%_)
                                                        (if _%type358595%_
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#identifier? _%formal358594%_))
                        (if (let ()
                              (##fast-call
                               gxc#mutable-binding?
                               _%formal358594%_))
                            '#f
                            (let ((_%binding358598%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%formal358594%_))))
                              (if (let ((__tmp362651
                                         (lambda (_%args358607%_)
                                           (_%matches?358204%_
                                            _%expr358201%_
                                            (let ((__tmp362652
                                                   (list-ref
                                                    _%args358607%_
                                                    _%i358596%_)))
                                              (declare (not safe))
                                              (_%origin358212%_
                                               _%links358545%_
                                               __tmp362652
                                               _%binding358598%_
                                               _%type358595%_
                                               '()))
                                            _%type358595%_))))
                                    (##fast-call
                                     andmap__0
                                     __tmp362651
                                     _%edges358206%_))
                                  (##structure
                                   gxc#inference-proof::t
                                   (cons 'product-shape
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal358594%_))
                                               (cons _%type358595%_ '())))
                                   _%expr358201%_
                                   '())
                                  '#f)))
                        '#f)
                    '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp362648
                                                      (let ((__tmp362649
                                                             (lambda (_%$%g358608358611%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g358609358613%_)
                       (cons _%$%g358608358611%_ _%$%g358609358613%_))))
                (##fast-call foldr__0 __tmp362649 '() _%$%g358220358457%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp362647
                                                      (##iota _%arity358534%_)))
                                                 (declare (not safe))
                                                 (filter-map__2
                                                  __tmp362650
                                                  __tmp362648
                                                  _%types358535%_
                                                  __tmp362647)))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
                (_%__kont361678361679%_ (lambda () '#f)))
            (let ((_%__match361761361762%_
                   (lambda (_%$%e358222358298%_
                            _%$%hd358223358301%_
                            _%$%tl358224358303%_
                            _%$%e358225358306%_
                            _%$%hd358226358309%_
                            _%$%tl358227358311%_
                            _%$%e358228358314%_
                            _%$%hd358229358317%_
                            _%$%tl358230358319%_
                            _%$%e358231358322%_
                            _%$%hd358232358325%_
                            _%$%tl358233358327%_
                            _%$%e358234358330%_
                            _%$%hd358235358333%_
                            _%$%tl358236358335%_
                            _%$%e358237358338%_
                            _%$%hd358238358341%_
                            _%$%tl358239358343%_
                            _%$%e358240358346%_
                            _%$%hd358241358349%_
                            _%$%tl358242358351%_
                            _%$%e358243358354%_
                            _%$%hd358244358357%_
                            _%$%tl358245358359%_
                            _%$%e358246358362%_
                            _%$%hd358247358365%_
                            _%$%tl358248358367%_
                            _%$%e358249358370%_
                            _%$%hd358250358373%_
                            _%$%tl358251358375%_
                            _%__splice361674361675%_
                            _%$%target358252358378%_
                            _%$%tl358254358380%_)
                     (letrec ((_%$%loop358255358383%_
                               (lambda (_%$%hd358253358386%_
                                        _%$%formal358259358388%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd358253358386%_))
                                     (let ((_%$%e358256358390%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd358253358386%_))))
                                       (let ((_%$%lp-tl358258358395%_
                                              (##cdr _%$%e358256358390%_))
                                             (_%$%lp-hd358257358393%_
                                              (##car _%$%e358256358390%_)))
                                         (let ((__tmp362653
                                                (cons _%$%lp-hd358257358393%_
                                                      _%$%formal358259358388%_)))
                                           (declare (not safe))
                                           (_%$%loop358255358383%_
                                            _%$%lp-tl358258358395%_
                                            __tmp362653))))
                                     (let ((_%$%formal358260358398%_
                                            (reverse _%$%formal358259358388%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl358251358375%_))
                                           (let ((_%$%e358261358400%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl358251358375%_))))
                                             (let ((_%$%tl358263358405%_
                                                    (##cdr _%$%e358261358400%_))
                                                   (_%$%hd358262358403%_
                                                    (##car _%$%e358261358400%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl358263358405%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl358245358359%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl358236358335%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl358233358327%_))
                       (let ((_%$%e358264358408%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl358233358327%_))))
                         (let ((_%$%tl358266358413%_
                                (##cdr _%$%e358264358408%_))
                               (_%$%hd358265358411%_
                                (##car _%$%e358264358408%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd358265358411%_))
                               (let ((_%$%e358267358416%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd358265358411%_))))
                                 (let ((_%$%tl358269358421%_
                                        (##cdr _%$%e358267358416%_))
                                       (_%$%hd358268358419%_
                                        (##car _%$%e358267358416%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd358268358419%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd358268358419%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl358269358421%_))
                                               (let ((_%$%e358270358424%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl358269358421%_))))
                                                 (let ((_%$%tl358272358429%_
                                                        (##cdr _%$%e358270358424%_))
                                                       (_%$%hd358271358427%_
                                                        (##car _%$%e358270358424%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl358272358429%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl358266358413%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair/null? _%$%tl358227358311%_))
                       (let ((_%__splice361676361677%_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice->vector
                                 _%$%tl358227358311%_
                                 '0))))
                         (let ((_%$%tl358275358434%_
                                (##vector-ref _%__splice361676361677%_ '1))
                               (_%$%target358273358432%_
                                (##vector-ref _%__splice361676361677%_ '0)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl358275358434%_))
                               (letrec ((_%$%loop358276358437%_
                                         (lambda (_%$%hd358274358440%_
                                                  _%$%init358280358442%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd358274358440%_))
                                               (let ((_%$%e358277358444%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd358274358440%_))))
                                                 (let ((_%$%lp-tl358279358449%_
                                                        (##cdr _%$%e358277358444%_))
                                                       (_%$%lp-hd358278358447%_
                                                        (##car _%$%e358277358444%_)))
                                                   (let ((__tmp362654
                                                          (cons _%$%lp-hd358278358447%_
                                                                _%$%init358280358442%_)))
                                                     (declare (not safe))
                                                     (_%$%loop358276358437%_
                                                      _%$%lp-tl358279358449%_
                                                      __tmp362654))))
                                               (let ((_%$%init358281358452%_
                                                      (reverse _%$%init358280358442%_)))
                                                 (let ((_%$%g358217358454%_
                                                        _%$%init358281358452%_)
                                                       (_%$%g358218358455%_
                                                        _%$%hd358271358427%_)
                                                       (_%$%g358219358456%_
                                                        _%$%hd358262358403%_)
                                                       (_%$%g358220358457%_
                                                        _%$%formal358260358398%_)
                                                       (_%$%g358221358458%_
                                                        _%$%hd358241358349%_))
                                                   (if (and (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%g358221358458%_
                                                               _%$%g358218358455%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gxc#mutable-binding?
                           _%$%g358221358458%_))
                        '#f
                        (##fx= (length (let ((__tmp362655
                                              (lambda (_%$%g358505358508%_
                                                       _%$%g358506358510%_)
                                                (cons _%$%g358505358508%_
                                                      _%$%g358506358510%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp362655
                                          '()
                                          _%$%g358220358457%_)))
                               (length (let ((__tmp362656
                                              (lambda (_%$%g358512358515%_
                                                       _%$%g358513358517%_)
                                                (cons _%$%g358512358515%_
                                                      _%$%g358513358517%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp362656
                                          '()
                                          _%$%g358217358454%_))))))
               (_%__kont361672361673%_
                _%$%g358217358454%_
                _%$%g358218358455%_
                _%$%g358219358456%_
                _%$%g358220358457%_
                _%$%g358221358458%_)
               (_%__kont361678361679%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop358276358437%_
                                    _%$%target358273358432%_
                                    '())))
                               (_%__kont361678361679%_))))
                       (_%__kont361678361679%_))
                   (_%__kont361678361679%_))
               (_%__kont361678361679%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont361678361679%_))
                                           (_%__kont361678361679%_))
                                       (_%__kont361678361679%_))))
                               (_%__kont361678361679%_))))
                       (_%__kont361678361679%_))
                   (_%__kont361678361679%_))
               (_%__kont361678361679%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont361678361679%_))))
                                           (_%__kont361678361679%_)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop358255358383%_
                          _%$%target358252358378%_
                          '()))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx361670361671%_))
                  (let ((_%$%e358222358298%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx361670361671%_))))
                    (let ((_%$%tl358224358303%_ (##cdr _%$%e358222358298%_))
                          (_%$%hd358223358301%_ (##car _%$%e358222358298%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd358223358301%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd358223358301%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl358224358303%_))
                                  (let ((_%$%e358225358306%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl358224358303%_))))
                                    (let ((_%$%tl358227358311%_
                                           (##cdr _%$%e358225358306%_))
                                          (_%$%hd358226358309%_
                                           (##car _%$%e358225358306%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd358226358309%_))
                                          (let ((_%$%e358228358314%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd358226358309%_))))
                                            (let ((_%$%tl358230358319%_
                                                   (##cdr _%$%e358228358314%_))
                                                  (_%$%hd358229358317%_
                                                   (##car _%$%e358228358314%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd358229358317%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#letrec-values
                                                         _%$%hd358229358317%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl358230358319%_))
                                                          (let ((_%$%e358231358322%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl358230358319%_))))
                    (let ((_%$%tl358233358327%_ (##cdr _%$%e358231358322%_))
                          (_%$%hd358232358325%_ (##car _%$%e358231358322%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd358232358325%_))
                          (let ((_%$%e358234358330%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd358232358325%_))))
                            (let ((_%$%tl358236358335%_
                                   (##cdr _%$%e358234358330%_))
                                  (_%$%hd358235358333%_
                                   (##car _%$%e358234358330%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd358235358333%_))
                                  (let ((_%$%e358237358338%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd358235358333%_))))
                                    (let ((_%$%tl358239358343%_
                                           (##cdr _%$%e358237358338%_))
                                          (_%$%hd358238358341%_
                                           (##car _%$%e358237358338%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd358238358341%_))
                                          (let ((_%$%e358240358346%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd358238358341%_))))
                                            (let ((_%$%tl358242358351%_
                                                   (##cdr _%$%e358240358346%_))
                                                  (_%$%hd358241358349%_
                                                   (##car _%$%e358240358346%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl358242358351%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl358239358343%_))
                                                      (let ((_%$%e358243358354%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl358239358343%_))))
                                                        (let ((_%$%tl358245358359%_
                                                               (##cdr _%$%e358243358354%_))
                                                              (_%$%hd358244358357%_
                                                               (##car _%$%e358243358354%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd358244358357%_))
                      (let ((_%$%e358246358362%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd358244358357%_))))
                        (let ((_%$%tl358248358367%_
                               (##cdr _%$%e358246358362%_))
                              (_%$%hd358247358365%_
                               (##car _%$%e358246358362%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd358247358365%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd358247358365%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl358248358367%_))
                                      (let ((_%$%e358249358370%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl358248358367%_))))
                                        (let ((_%$%tl358251358375%_
                                               (##cdr _%$%e358249358370%_))
                                              (_%$%hd358250358373%_
                                               (##car _%$%e358249358370%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd358250358373%_))
                                              (let ((_%__splice361674361675%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd358250358373%_
                                                        '0))))
                                                (let ((_%$%tl358254358380%_
                                                       (##vector-ref
                                                        _%__splice361674361675%_
                                                        '1))
                                                      (_%$%target358252358378%_
                                                       (##vector-ref
                                                        _%__splice361674361675%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl358254358380%_))
                                                      (_%__match361761361762%_
                                                       _%$%e358222358298%_
                                                       _%$%hd358223358301%_
                                                       _%$%tl358224358303%_
                                                       _%$%e358225358306%_
                                                       _%$%hd358226358309%_
                                                       _%$%tl358227358311%_
                                                       _%$%e358228358314%_
                                                       _%$%hd358229358317%_
                                                       _%$%tl358230358319%_
                                                       _%$%e358231358322%_
                                                       _%$%hd358232358325%_
                                                       _%$%tl358233358327%_
                                                       _%$%e358234358330%_
                                                       _%$%hd358235358333%_
                                                       _%$%tl358236358335%_
                                                       _%$%e358237358338%_
                                                       _%$%hd358238358341%_
                                                       _%$%tl358239358343%_
                                                       _%$%e358240358346%_
                                                       _%$%hd358241358349%_
                                                       _%$%tl358242358351%_
                                                       _%$%e358243358354%_
                                                       _%$%hd358244358357%_
                                                       _%$%tl358245358359%_
                                                       _%$%e358246358362%_
                                                       _%$%hd358247358365%_
                                                       _%$%tl358248358367%_
                                                       _%$%e358249358370%_
                                                       _%$%hd358250358373%_
                                                       _%$%tl358251358375%_
                                                       _%__splice361674361675%_
                                                       _%$%target358252358378%_
                                                       _%$%tl358254358380%_)
                                                      (_%__kont361678361679%_))))
                                              (_%__kont361678361679%_))))
                                      (_%__kont361678361679%_))
                                  (_%__kont361678361679%_))
                              (_%__kont361678361679%_))))
                      (_%__kont361678361679%_))))
              (_%__kont361678361679%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont361678361679%_))))
                                          (_%__kont361678361679%_))))
                                  (_%__kont361678361679%_))))
                          (_%__kont361678361679%_))))
                  (_%__kont361678361679%_))
              (_%__kont361678361679%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont361678361679%_))))
                                          (_%__kont361678361679%_))))
                                  (_%__kont361678361679%_))
                              (_%__kont361678361679%_))
                          (_%__kont361678361679%_))))
                  (_%__kont361678361679%_))))))))
  (define gxc#__loop-index-sums
    (lambda (_%rules358077%_)
      (let ((_%rules358086%_ _%rules358077%_))
        (let ((__tmp362658
               (lambda (_%rule358098%_)
                 (let* ((_%$%rule358099358117%_ _%rule358098%_)
                        (_%$%else358101358125%_ (lambda () '#f))
                        (_%$%K358103358130%_
                         (lambda (_%op358128%_) _%op358128%_)))
                   (if (pair? _%$%rule358099358117%_)
                       (let ((_%$%tl358105358133%_
                              (##cdr _%$%rule358099358117%_)))
                         (if (pair? _%$%tl358105358133%_)
                             (let ((_%$%hd358106358136%_
                                    (##car _%$%tl358105358133%_))
                                   (_%$%tl358107358138%_
                                    (##cdr _%$%tl358105358133%_)))
                               (if (pair? _%$%hd358106358136%_)
                                   (let ((_%$%hd358110358141%_
                                          (##car _%$%hd358106358136%_))
                                         (_%$%tl358111358143%_
                                          (##cdr _%$%hd358106358136%_)))
                                     (if (##eq? _%$%hd358110358141%_
                                                'result-operation)
                                         (if (pair? _%$%tl358111358143%_)
                                             (let ((_%$%hd358112358146%_
                                                    (##car _%$%tl358111358143%_))
                                                   (_%$%tl358113358148%_
                                                    (##cdr _%$%tl358111358143%_)))
                                               (let ((_%op358151%_
                                                      _%$%hd358112358146%_))
                                                 (if (pair? _%$%tl358113358148%_)
                                                     (let ((_%$%hd358114358153%_
                                                            (##car _%$%tl358113358148%_))
                                                           (_%$%tl358115358155%_
                                                            (##cdr _%$%tl358113358148%_)))
                                                       (if (##eq? _%$%hd358114358153%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          'index-sum)
                   (if (null? _%$%tl358115358155%_)
                       (if (pair? _%$%tl358107358138%_)
                           (let ((_%$%hd358108358158%_
                                  (##car _%$%tl358107358138%_))
                                 (_%$%tl358109358160%_
                                  (##cdr _%$%tl358107358138%_)))
                             (if (null? _%$%hd358108358158%_)
                                 (if (null? _%$%tl358109358160%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K358103358130%_ _%op358151%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else358101358125%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else358101358125%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%else358101358125%_)))
                       (let () (declare (not safe)) (_%$%else358101358125%_)))
                   (let () (declare (not safe)) (_%$%else358101358125%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else358101358125%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else358101358125%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else358101358125%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else358101358125%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else358101358125%_))))
                       (let ()
                         (declare (not safe))
                         (_%$%else358101358125%_))))))
              (__tmp362657
               (let* ((_%h358171%_ _%rules358086%_)
                      (_%key358174%_ 'result-operation)
                      (_%default358177%_ '())
                      (_%key358199%_
                       (let ((_%owner358191%_ _%h358171%_)
                             (_%candidate358193%_ _%key358174%_))
                         _%candidate358193%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h358171%_
                  _%key358199%_
                  _%default358177%_))))
          (##fast-call filter-map__0 __tmp362658 __tmp362657)))))
  (define gxc#loop-index-sums
    (lambda (_%rules358056%_)
      (let ((_%rules358065%_
             (let ((_g362493_ _%rules358056%_))
               (if (##structure-direct-instance-of? _g362493_ 'HashTable::t)
                   _g362493_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g362493_))))))
        (gxc#__loop-index-sums _%rules358065%_))))
  (define gxc#loop-index-relations
    (lambda (_%formals357939%_
             _%init357940%_
             _%edges357941%_
             _%additions357942%_
             _%operand357943%_
             _%call357944%_)
      (letrec ((_%stride357946%_
                (lambda (_%i358003%_ _%arg358004%_)
                  (if (eq? (_%operand357943%_ _%arg358004%_) _%i358003%_)
                      '0
                      (let* ((_%$%g358005358017%_
                              (_%call357944%_ _%arg358004%_))
                             (_%$%else358007358025%_ (lambda () '#f))
                             (_%$%K358009358032%_
                              (lambda (_%d358028%_ _%x358029%_ _%op358030%_)
                                (if (eq? _%x358029%_ _%i358003%_)
                                    (if (>= _%d358028%_ '0)
                                        (if (memq _%op358030%_
                                                  _%additions357942%_)
                                            _%d358028%_
                                            '#f)
                                        '#f)
                                    '#f))))
                        (if (pair? _%$%g358005358017%_)
                            (let ((_%$%hd358010358035%_
                                   (##car _%$%g358005358017%_))
                                  (_%$%tl358011358037%_
                                   (##cdr _%$%g358005358017%_)))
                              (let ((_%op358040%_ _%$%hd358010358035%_))
                                (if (pair? _%$%tl358011358037%_)
                                    (let ((_%$%hd358012358042%_
                                           (##car _%$%tl358011358037%_))
                                          (_%$%tl358013358044%_
                                           (##cdr _%$%tl358011358037%_)))
                                      (let ((_%x358047%_ _%$%hd358012358042%_))
                                        (if (pair? _%$%tl358013358044%_)
                                            (let ((_%$%hd358014358049%_
                                                   (##car _%$%tl358013358044%_))
                                                  (_%$%tl358015358051%_
                                                   (##cdr _%$%tl358013358044%_)))
                                              (if (exact-integer?
                                                   _%$%hd358014358049%_)
                                                  (let ((_%d358054%_
                                                         _%$%hd358014358049%_))
                                                    (if (null? _%$%tl358015358051%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K358009358032%_
                                                           _%d358054%_
                                                           _%x358047%_
                                                           _%op358040%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else358007358025%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else358007358025%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else358007358025%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else358007358025%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else358007358025%_)))))))
               (_%progression357947%_
                (lambda (_%formal357964%_ _%seed357965%_ . _%args357966%_)
                  (let ((_%$%start357967357969%_
                         (_%operand357943%_ _%seed357965%_)))
                    (if _%$%start357967357969%_
                        (let* ((_%start357971%_ _%$%start357967357969%_)
                               (_%$%_357972357974%_
                                (exact-integer? _%start357971%_)))
                          (if _%$%_357972357974%_
                              (let* ((_%_357976%_ _%$%_357972357974%_)
                                     (_%$%_357977357979%_
                                      (>= _%start357971%_ '0)))
                                (if _%$%_357977357979%_
                                    (let* ((_%_357981%_ _%$%_357977357979%_)
                                           (_%$%i357982357984%_
                                            (let ()
                                              (##fast-call
                                               gxc#identifier-symbol
                                               _%formal357964%_))))
                                      (if _%$%i357982357984%_
                                          (let* ((_%i357986%_
                                                  _%$%i357982357984%_)
                                                 (_%$%steps357987357993%_
                                                  (map (lambda (_%$%g357988357990%_)
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%stride357946%_
                                                            _%i357986%_
                                                            _%$%g357988357990%_)))
                                                       _%args357966%_)))
                                            (if _%$%steps357987357993%_
                                                (let* ((_%steps357995%_
                                                        _%$%steps357987357993%_)
                                                       (_%$%_357996357998%_
                                                        (let ()
                                                          (##fast-call
                                                           andmap__0
                                                           identity
                                                           _%steps357995%_))))
                                                  (if _%$%_357996357998%_
                                                      (let ((_%_358000%_
                                                             _%$%_357996357998%_))
                                                        (cons _%i357986%_
                                                              (cons _%start357971%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%steps357995%_)))
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f)))))
        (if (pair? _%additions357942%_)
            (if (pair? _%edges357941%_)
                (if (let ((__tmp362659
                           (lambda (_%args357951%_)
                             (##fx= (length _%args357951%_)
                                    (length _%formals357939%_)))))
                      (##fast-call andmap__0 __tmp362659 _%edges357941%_))
                    (let ((_%indices357953%_
                           (let ((_g362494_ filter-map)
                                 (_g362495_ _%progression357947%_)
                                 (_g362496_ _%formals357939%_)
                                 (_g362497_ _%init357940%_)
                                 (_g362498_ _%edges357941%_))
                             (if (list? _g362498_)
                                 (##apply _g362494_
                                          _g362495_
                                          _g362496_
                                          _g362497_
                                          _g362498_)
                                 (apply _g362494_
                                        _g362495_
                                        _g362496_
                                        _g362497_
                                        _g362498_))))
                          (_%facts357954%_ '()))
                      (letrec ((_%record!357956%_
                                (lambda (_%goal357962%_)
                                  (set! _%facts357954%_
                                        (cons (##structure
                                               gxc#inference-proof::t
                                               _%goal357962%_
                                               'induction
                                               '())
                                              _%facts357954%_)))))
                        (if (and (pair? _%indices357953%_)
                                 (pair? (##cdr _%indices357953%_)))
                            (for-each
                             (lambda (_%a357958%_)
                               (let ((__tmp362660
                                      (cons 'index-natural
                                            (cons (car _%a357958%_) '()))))
                                 (declare (not safe))
                                 (_%record!357956%_ __tmp362660))
                               (for-each
                                (lambda (_%b357960%_)
                                  (if (if (eq? _%a357958%_ _%b357960%_)
                                          '#f
                                          (let ((__tmp362662 (cdr _%a357958%_))
                                                (__tmp362661
                                                 (cdr _%b357960%_)))
                                            (##fast-call
                                             andmap__1
                                             <=
                                             __tmp362662
                                             __tmp362661)))
                                      (let ((__tmp362663
                                             (cons 'index-ordered
                                                   (cons (car _%a357958%_)
                                                         (cons (car _%b357960%_)
                                                               '())))))
                                        (declare (not safe))
                                        (_%record!357956%_ __tmp362663))
                                      '#!void))
                                _%indices357953%_))
                             _%indices357953%_)
                            '#!void)
                        (if (pair? _%facts357954%_) _%facts357954%_ '#f)))
                    '#f)
                '#f)
            '#f))))
  (define gxc#::loop-copy-barrier::t
    (let ((__tmp362665 (list gxc#::find-expression::t))
          (__tmp362664 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::loop-copy-barrier::t
       '::loop-copy-barrier
       __tmp362665
       '(calls)
       __tmp362664
       '#f)))
  (define gxc#::loop-copy-barrier?
    (let () (##fast-call __make-class-predicate gxc#::loop-copy-barrier::t)))
  (define gxc#::loop-copy-barrier-calls
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#::loop-copy-barrier-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#&::loop-copy-barrier-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#&::loop-copy-barrier-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#make-::loop-copy-barrier__%
    (lambda (_%@@keywords357918%_ _%$%calls357915357919%_)
      (let ((_%calls357922%_
             (if (eq? _%$%calls357915357919%_ absent-value)
                 '0
                 _%$%calls357915357919%_)))
        (##structure gxc#::loop-copy-barrier::t _%calls357922%_))))
  (define gxc#make-::loop-copy-barrier__@
    (letrec ((_g362667_
              (lambda (_g362668_
                       #!optional
                       (_g362670_ '#!missing-argument)
                       #!rest
                       _g362669_)
                (if (##vector? _g362668_)
                    (let _g362671_ ((_g362673_ _g362670_) (_g362674_ #f))
                      (cond ((##not (##pair? _g362673_))
                             (##apply gxc#make-::loop-copy-barrier__%
                                      #f
                                      absent-value
                                      _g362670_))
                            ((##keyword? (##car _g362673_))
                             (let _g362672_ ((_g362673_ _g362673_)
                                             (_g362666_ absent-value))
                               (if (##pair? _g362673_)
                                   (let ((_g362675_ (##car _g362673_))
                                         (_g362676_ (##cdr _g362673_)))
                                     (cond ((##not (##pair? _g362676_))
                                            (##apply keyword-dispatch
                                                     _g362668_
                                                     _g362667_
                                                     _g362670_))
                                           ((and (##eq? _g362675_ 'calls:)
                                                 (##eq? _g362666_
                                                        absent-value))
                                            (_g362672_
                                             (##cdr _g362676_)
                                             (##car _g362676_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362668_
                                                     _g362667_
                                                     _g362670_))))
                                   (if _g362674_
                                       (begin
                                         (##set-cdr! _g362674_ '())
                                         (##apply gxc#make-::loop-copy-barrier__%
                                                  #f
                                                  _g362666_
                                                  _g362670_))
                                       (gxc#make-::loop-copy-barrier__%
                                        #f
                                        _g362666_)))))
                            ((or (##eq? (##car _g362673_) '#!key)
                                 (##eq? (##car _g362673_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362668_
                                      _g362667_
                                      _g362670_))
                            (else (_g362671_ (##cdr _g362673_) _g362673_))))
                    (##apply gxc#make-::loop-copy-barrier__%
                             _g362668_
                             (symbolic-table-ref
                              _g362668_
                              'calls:
                              absent-value)
                             (if (##eq? _g362670_ '#!missing-argument)
                                 _g362669_
                                 (##cons _g362670_ _g362669_)))))))
      _g362667_))
  (define gxc#make-::loop-copy-barrier
    (lambda _%$%args357916357936%_
      (gxc#make-::loop-copy-barrier__@ '#(calls:) _%$%args357916357936%_)))
  (define gxc#::loop-copy-barrier-bind-methods!
    (let ((__tmp362677
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#begin-annotation
                gxc#loop-copy-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#lambda
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#case-lambda
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#let-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#letrec-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#letrec*-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#call
                gxc#loop-copy-call%))
             (let () (##fast-call __seal-class! gxc#::loop-copy-barrier::t)))))
      (##fast-call make-atomic-promise __tmp362677)))
  (define gxc#apply-loop-copy-barrier
    (lambda (_%stx357904%_)
      (force gxc#::loop-copy-barrier-bind-methods!)
      (let* ((_%self357907%_
              (gxc#make-::loop-copy-barrier__% '#f absent-value))
             (__tmp362678
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self357907%_
                   _%stx357904%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp362678
         gxc#current-compile-method
         _%self357907%_))))
  (define gxc#loop-copy-annotation%
    (lambda (_%self357751%_ _%expr357752%_)
      (let* ((_%__stx361764361765%_ _%expr357752%_)
             (_%$%g357756357788%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx361764361765%_)))))
        (let ((_%__kont361766361767%_
               (lambda (_%$%g357758357886%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self357751%_
                    _%$%g357758357886%_))))
              (_%__kont361768361769%_
               (lambda (_%$%g357771357832%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self357751%_
                    _%$%g357771357832%_))))
              (_%__kont361770361771%_ (lambda () '#t)))
          (let ((_%__match361823361824%_
                 (lambda (_%$%e357772357800%_
                          _%$%hd357773357803%_
                          _%$%tl357774357805%_
                          _%$%e357775357808%_
                          _%$%hd357776357811%_
                          _%$%tl357777357813%_
                          _%$%e357778357816%_
                          _%$%hd357779357819%_
                          _%$%tl357780357821%_)
                   (if (let ()
                         (##fast-call
                          gx#stx-eq?
                          '@effect
                          _%$%hd357779357819%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl357777357813%_))
                           (let ((_%$%e357781357824%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl357777357813%_))))
                             (let ((_%$%tl357783357829%_
                                    (##cdr _%$%e357781357824%_))
                                   (_%$%hd357782357827%_
                                    (##car _%$%e357781357824%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl357783357829%_))
                                   (_%__kont361768361769%_
                                    _%$%hd357782357827%_)
                                   (_%__kont361770361771%_))))
                           (_%__kont361770361771%_))
                       (_%__kont361770361771%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx361764361765%_))
                (let ((_%$%e357759357854%_
                       (let () (##fast-call gx#stx-e _%__stx361764361765%_))))
                  (let ((_%$%tl357761357859%_ (##cdr _%$%e357759357854%_))
                        (_%$%hd357760357857%_ (##car _%$%e357759357854%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl357761357859%_))
                        (let ((_%$%e357762357862%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl357761357859%_))))
                          (let ((_%$%tl357764357867%_
                                 (##cdr _%$%e357762357862%_))
                                (_%$%hd357763357865%_
                                 (##car _%$%e357762357862%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd357763357865%_))
                                (let ((_%$%e357765357870%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd357763357865%_))))
                                  (let ((_%$%tl357767357875%_
                                         (##cdr _%$%e357765357870%_))
                                        (_%$%hd357766357873%_
                                         (##car _%$%e357765357870%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd357766357873%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd357766357873%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl357767357875%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl357764357867%_))
                                                    (let ((_%$%e357768357878%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl357764357867%_))))
                                                      (let ((_%$%tl357770357883%_
                                                             (##cdr _%$%e357768357878%_))
                                                            (_%$%hd357769357881%_
                                                             (##car _%$%e357768357878%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl357770357883%_))
                                                            (_%__kont361766361767%_
                                                             _%$%hd357769357881%_)
                                                            (_%__kont361770361771%_))))
                                                    (_%__kont361770361771%_))
                                                (_%__kont361770361771%_))
                                            (_%__match361823361824%_
                                             _%$%e357759357854%_
                                             _%$%hd357760357857%_
                                             _%$%tl357761357859%_
                                             _%$%e357762357862%_
                                             _%$%hd357763357865%_
                                             _%$%tl357764357867%_
                                             _%$%e357765357870%_
                                             _%$%hd357766357873%_
                                             _%$%tl357767357875%_))
                                        (_%__kont361770361771%_))))
                                (_%__kont361770361771%_))))
                        (_%__kont361770361771%_))))
                (_%__kont361770361771%_)))))))
  (define gxc#__loop-copy-call%
    (lambda (_%self357726%_ _%expr357727%_)
      (let ((_%self357736%_ _%self357726%_))
        (##unchecked-structure-set!
         _%self357736%_
         (+ (##unchecked-structure-ref _%self357736%_ '1 '#f '#f) '1)
         '1
         '#f
         '#f)
        (let ((_%$e357748%_
               (> (##unchecked-structure-ref _%self357736%_ '1 '#f '#f) '24)))
          (if _%$e357748%_
              _%$e357748%_
              (let ()
                (##fast-call
                 gxc#find-body%
                 _%self357736%_
                 _%expr357727%_)))))))
  (define gxc#loop-copy-call%
    (lambda (_%self357704%_ _%expr357705%_)
      (let ((_%self357714%_ _%self357704%_))
        (gxc#__loop-copy-call% _%self357714%_ _%expr357705%_))))
  (define gxc#loop-back-edge
    (lambda (_%graph357317%_ _%id357318%_ _%formals357319%_)
      (letrec* ((_%edge357321%_ '#f)
                (_%mentions-id?357322%_
                 (lambda (_%expr357702%_)
                   (let ((__tmp362679 (cons _%id357318%_ '())))
                     (##fast-call
                      gxc#apply-find-var-refs__%
                      '#f
                      __tmp362679
                      _%expr357702%_))))
                (_%tail-call357323%_
                 (lambda (_%expr357359%_)
                   (let* ((_%__stx361836361837%_ _%expr357359%_)
                          (_%$%g357364357436%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx361836361837%_)))))
                     (let ((_%__kont361838361839%_
                            (lambda (_%$%g357366357664%_ _%$%g357367357665%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#compile-free-identifier=?
                                     _%$%g357367357665%_
                                     _%id357318%_))
                                  (if (##fx= (length (let ((__tmp362680
                                                            (lambda (_%$%g357684357687%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g357685357689%_)
                      (cons _%$%g357684357687%_ _%$%g357685357689%_))))
               (##fast-call foldr__0 __tmp362680 '() _%$%g357366357664%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (length _%formals357319%_))
                                      (if (let ((__tmp362681
                                                 (let ((__tmp362682
                                                        (lambda (_%$%g357691357694%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g357692357696%_)
                  (cons _%$%g357691357694%_ _%$%g357692357696%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp362682
                                                    '()
                                                    _%$%g357366357664%_))))
                                            (##fast-call
                                             ormap__0
                                             _%mentions-id?357322%_
                                             __tmp362681))
                                          '#f
                                          _%expr357359%_)
                                      '#f)
                                  '#f)))
                           (_%__kont361842361843%_
                            (lambda (_%$%g357389357579%_ _%$%g357390357580%_)
                              (if (let ((__tmp362683
                                         (let ((__tmp362684
                                                (lambda (_%$%g357597357600%_
                                                         _%$%g357598357602%_)
                                                  (cons _%$%g357597357600%_
                                                        _%$%g357598357602%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp362684
                                            '()
                                            _%$%g357390357580%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?357322%_
                                     __tmp362683))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call357323%_
                                     _%$%g357389357579%_)))))
                           (_%__kont361846361847%_
                            (lambda (_%$%g357415357486%_ _%$%g357416357487%_)
                              (if (let ((__tmp362685
                                         (let ((__tmp362686
                                                (lambda (_%$%g357504357507%_
                                                         _%$%g357505357509%_)
                                                  (cons _%$%g357504357507%_
                                                        _%$%g357505357509%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp362686
                                            '()
                                            _%$%g357416357487%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?357322%_
                                     __tmp362685))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call357323%_
                                     _%$%g357415357486%_)))))
                           (_%__kont361850361851%_ (lambda () '#f)))
                       (let* ((_%__match361943361944%_
                               (lambda (_%$%e357417357448%_
                                        _%$%hd357418357451%_
                                        _%$%tl357419357453%_
                                        _%__splice361848361849%_
                                        _%$%target357420357456%_
                                        _%$%tl357422357458%_
                                        _%$%e357429357461%_
                                        _%$%hd357430357464%_
                                        _%$%tl357431357466%_)
                                 (letrec ((_%$%loop357423357469%_
                                           (lambda (_%$%hd357421357472%_
                                                    _%$%item357427357474%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd357421357472%_))
                                                 (let ((_%$%e357424357476%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd357421357472%_))))
                                                   (let ((_%$%lp-tl357426357481%_
                                                          (##cdr _%$%e357424357476%_))
                                                         (_%$%lp-hd357425357479%_
                                                          (##car _%$%e357424357476%_)))
                                                     (let ((__tmp362687
                                                            (cons _%$%lp-hd357425357479%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%item357427357474%_)))
               (declare (not safe))
               (_%$%loop357423357469%_ _%$%lp-tl357426357481%_ __tmp362687))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%item357428357484%_
                                                        (reverse _%$%item357427357474%_)))
                                                   (_%__kont361846361847%_
                                                    _%$%hd357430357464%_
                                                    _%$%item357428357484%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop357423357469%_
                                      _%$%target357420357456%_
                                      '())))))
                              (_%__match361925361926%_
                               (lambda (_%$%e357417357448%_
                                        _%$%hd357418357451%_
                                        _%$%tl357419357453%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin
                                        _%$%hd357418357451%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl357419357453%_))
                                         (if (fx>= (let ()
                                                     (##fast-call
                                                      gx#stx-length
                                                      _%$%tl357419357453%_))
                                                   '1)
                                             (let ((_%__splice361848361849%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#syntax-split-splice->vector
                                                       _%$%tl357419357453%_
                                                       '1))))
                                               (let ((_%$%tl357422357458%_
                                                      (##vector-ref
                                                       _%__splice361848361849%_
                                                       '1))
                                                     (_%$%target357420357456%_
                                                      (##vector-ref
                                                       _%__splice361848361849%_
                                                       '0)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl357422357458%_))
                                                     (let ((_%$%e357429357461%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl357422357458%_))))
                                                       (let ((_%$%tl357431357466%_
                                                              (##cdr _%$%e357429357461%_))
                                                             (_%$%hd357430357464%_
                                                              (##car _%$%e357429357461%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl357431357466%_))
                                                             (_%__match361943361944%_
                                                              _%$%e357417357448%_
                                                              _%$%hd357418357451%_
                                                              _%$%tl357419357453%_
                                                              _%__splice361848361849%_
                                                              _%$%target357420357456%_
                                                              _%$%tl357422357458%_
                                                              _%$%e357429357461%_
                                                              _%$%hd357430357464%_
                                                              _%$%tl357431357466%_)
                                                             (_%__kont361850361851%_))))
                                                     (_%__kont361850361851%_))))
                                             (_%__kont361850361851%_))
                                         (_%__kont361850361851%_))
                                     (_%__kont361850361851%_))))
                              (_%__match361917361918%_
                               (lambda (_%$%e357391357517%_
                                        _%$%hd357392357520%_
                                        _%$%tl357393357522%_
                                        _%$%e357394357525%_
                                        _%$%hd357395357528%_
                                        _%$%tl357396357530%_
                                        _%__splice361844361845%_
                                        _%$%target357397357533%_
                                        _%$%tl357399357535%_)
                                 (letrec ((_%$%loop357400357538%_
                                           (lambda (_%$%hd357398357541%_
                                                    _%$%rhs357404357543%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd357398357541%_))
                                                 (let ((_%$%e357401357545%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd357398357541%_))))
                                                   (let ((_%$%lp-tl357403357550%_
                                                          (##cdr _%$%e357401357545%_))
                                                         (_%$%lp-hd357402357548%_
                                                          (##car _%$%e357401357545%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd357402357548%_))
                                                         (let ((_%$%e357406357553%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd357402357548%_))))
                   (let ((_%$%tl357408357558%_ (##cdr _%$%e357406357553%_))
                         (_%$%hd357407357556%_ (##car _%$%e357406357553%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl357408357558%_))
                         (let ((_%$%e357409357561%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl357408357558%_))))
                           (let ((_%$%tl357411357566%_
                                  (##cdr _%$%e357409357561%_))
                                 (_%$%hd357410357564%_
                                  (##car _%$%e357409357561%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl357411357566%_))
                                 (let ((__tmp362688
                                        (cons _%$%hd357410357564%_
                                              _%$%rhs357404357543%_)))
                                   (declare (not safe))
                                   (_%$%loop357400357538%_
                                    _%$%lp-tl357403357550%_
                                    __tmp362688))
                                 (_%__kont361850361851%_))))
                         (_%__kont361850361851%_))))
                 (_%__kont361850361851%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rhs357405357569%_
                                                        (reverse _%$%rhs357404357543%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl357396357530%_))
                                                       (let ((_%$%e357412357571%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl357396357530%_))))
                 (let ((_%$%tl357414357576%_ (##cdr _%$%e357412357571%_))
                       (_%$%hd357413357574%_ (##car _%$%e357412357571%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl357414357576%_))
                       (_%__kont361842361843%_
                        _%$%hd357413357574%_
                        _%$%rhs357405357569%_)
                       (_%__kont361850361851%_))))
               (_%__kont361850361851%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop357400357538%_
                                      _%$%target357397357533%_
                                      '())))))
                              (_%__match361901361902%_
                               (lambda (_%$%e357391357517%_
                                        _%$%hd357392357520%_
                                        _%$%tl357393357522%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd357392357520%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl357393357522%_))
                                         (let ((_%$%e357394357525%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl357393357522%_))))
                                           (let ((_%$%tl357396357530%_
                                                  (##cdr _%$%e357394357525%_))
                                                 (_%$%hd357395357528%_
                                                  (##car _%$%e357394357525%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd357395357528%_))
                                                 (let ((_%__splice361844361845%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd357395357528%_
                                                           '0))))
                                                   (let ((_%$%tl357399357535%_
                                                          (##vector-ref
                                                           _%__splice361844361845%_
                                                           '1))
                                                         (_%$%target357397357533%_
                                                          (##vector-ref
                                                           _%__splice361844361845%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl357399357535%_))
                                                         (_%__match361917361918%_
                                                          _%$%e357391357517%_
                                                          _%$%hd357392357520%_
                                                          _%$%tl357393357522%_
                                                          _%$%e357394357525%_
                                                          _%$%hd357395357528%_
                                                          _%$%tl357396357530%_
                                                          _%__splice361844361845%_
                                                          _%$%target357397357533%_
                                                          _%$%tl357399357535%_)
                                                         (_%__kont361850361851%_))))
                                                 (_%__kont361850361851%_))))
                                         (_%__kont361850361851%_))
                                     (_%__match361925361926%_
                                      _%$%e357391357517%_
                                      _%$%hd357392357520%_
                                      _%$%tl357393357522%_))))
                              (_%__match361893361894%_
                               (lambda (_%$%e357368357610%_
                                        _%$%hd357369357613%_
                                        _%$%tl357370357615%_
                                        _%$%e357371357618%_
                                        _%$%hd357372357621%_
                                        _%$%tl357373357623%_
                                        _%$%e357374357626%_
                                        _%$%hd357375357629%_
                                        _%$%tl357376357631%_
                                        _%$%e357377357634%_
                                        _%$%hd357378357637%_
                                        _%$%tl357379357639%_
                                        _%__splice361840361841%_
                                        _%$%target357380357642%_
                                        _%$%tl357382357644%_)
                                 (letrec ((_%$%loop357383357647%_
                                           (lambda (_%$%hd357381357650%_
                                                    _%$%arg357387357652%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd357381357650%_))
                                                 (let ((_%$%e357384357654%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd357381357650%_))))
                                                   (let ((_%$%lp-tl357386357659%_
                                                          (##cdr _%$%e357384357654%_))
                                                         (_%$%lp-hd357385357657%_
                                                          (##car _%$%e357384357654%_)))
                                                     (let ((__tmp362689
                                                            (cons _%$%lp-hd357385357657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%arg357387357652%_)))
               (declare (not safe))
               (_%$%loop357383357647%_ _%$%lp-tl357386357659%_ __tmp362689))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%arg357388357662%_
                                                        (reverse _%$%arg357387357652%_)))
                                                   (_%__kont361838361839%_
                                                    _%$%arg357388357662%_
                                                    _%$%hd357378357637%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop357383357647%_
                                      _%$%target357380357642%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx361836361837%_))
                             (let ((_%$%e357368357610%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx361836361837%_))))
                               (let ((_%$%tl357370357615%_
                                      (##cdr _%$%e357368357610%_))
                                     (_%$%hd357369357613%_
                                      (##car _%$%e357368357610%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd357369357613%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd357369357613%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl357370357615%_))
                                             (let ((_%$%e357371357618%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl357370357615%_))))
                                               (let ((_%$%tl357373357623%_
                                                      (##cdr _%$%e357371357618%_))
                                                     (_%$%hd357372357621%_
                                                      (##car _%$%e357371357618%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd357372357621%_))
                                                     (let ((_%$%e357374357626%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd357372357621%_))))
                                                       (let ((_%$%tl357376357631%_
                                                              (##cdr _%$%e357374357626%_))
                                                             (_%$%hd357375357629%_
                                                              (##car _%$%e357374357626%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd357375357629%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd357375357629%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl357376357631%_))
                             (let ((_%$%e357377357634%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl357376357631%_))))
                               (let ((_%$%tl357379357639%_
                                      (##cdr _%$%e357377357634%_))
                                     (_%$%hd357378357637%_
                                      (##car _%$%e357377357634%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl357379357639%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl357373357623%_))
                                         (let ((_%__splice361840361841%_
                                                (let ()
                                                  (##fast-call
                                                   gx#syntax-split-splice->vector
                                                   _%$%tl357373357623%_
                                                   '0))))
                                           (let ((_%$%tl357382357644%_
                                                  (##vector-ref
                                                   _%__splice361840361841%_
                                                   '1))
                                                 (_%$%target357380357642%_
                                                  (##vector-ref
                                                   _%__splice361840361841%_
                                                   '0)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl357382357644%_))
                                                 (_%__match361893361894%_
                                                  _%$%e357368357610%_
                                                  _%$%hd357369357613%_
                                                  _%$%tl357370357615%_
                                                  _%$%e357371357618%_
                                                  _%$%hd357372357621%_
                                                  _%$%tl357373357623%_
                                                  _%$%e357374357626%_
                                                  _%$%hd357375357629%_
                                                  _%$%tl357376357631%_
                                                  _%$%e357377357634%_
                                                  _%$%hd357378357637%_
                                                  _%$%tl357379357639%_
                                                  _%__splice361840361841%_
                                                  _%$%target357380357642%_
                                                  _%$%tl357382357644%_)
                                                 (_%__kont361850361851%_))))
                                         (_%__kont361850361851%_))
                                     (_%__kont361850361851%_))))
                             (_%__kont361850361851%_))
                         (_%__kont361850361851%_))
                     (_%__kont361850361851%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont361850361851%_))))
                                             (_%__kont361850361851%_))
                                         (_%__match361901361902%_
                                          _%$%e357368357610%_
                                          _%$%hd357369357613%_
                                          _%$%tl357370357615%_))
                                     (_%__kont361850361851%_))))
                             (_%__kont361850361851%_))))))))
        (if (let ((__tmp362691
                   (lambda (_%block357325%_)
                     (let* ((_%block357336%_ _%block357325%_)
                            (_%exit357348%_
                             (##unchecked-structure-ref
                              _%block357336%_
                              '3
                              '#f
                              '#f))
                            (_%expr357350%_
                             (if (##structure-direct-instance-of?
                                  _%exit357348%_
                                  'gxc#flow-branch::t)
                                 (##unchecked-structure-ref
                                  _%exit357348%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%block357336%_
                                  '2
                                  '#f
                                  '#f)))
                            (_%$e357353%_
                             (if _%edge357321%_
                                 '#f
                                 (and (##structure-direct-instance-of?
                                       _%exit357348%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (declare (not safe))
                                        (_%tail-call357323%_
                                         _%expr357350%_))))))
                       (if _%$e357353%_
                           (let ((_%call357356%_ _%$e357353%_))
                             (set! _%edge357321%_
                                   (cons _%block357336%_ _%call357356%_))
                             '#t)
                           (not (let ()
                                  (declare (not safe))
                                  (_%mentions-id?357322%_ _%expr357350%_)))))))
                  (__tmp362690
                   (##direct-structure-ref
                    _%graph357317%_
                    '2
                    gxc#flow-graph::t
                    '#f)))
              (##fast-call andmap__0 __tmp362691 __tmp362690))
            _%edge357321%_
            '#f))))
  (define gxc#loop-carried-facts
    (lambda (_%facts357240%_ _%formals357241%_ _%args357242%_)
      (letrec* ((_%varying357244%_
                 (let ((__tmp362692
                        (lambda (_%id357256%_ _%arg357257%_)
                          (if (let* ((_%__stx361946361947%_ _%arg357257%_)
                                     (_%$%g357260357273%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx361946361947%_)))))
                                (let ((_%__kont361948361949%_
                                       (lambda (_%$%g357262357301%_)
                                         (let ()
                                           (##fast-call
                                            gxc#compile-free-identifier=?
                                            _%id357256%_
                                            _%$%g357262357301%_))))
                                      (_%__kont361950361951%_ (lambda () '#f)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx361946361947%_))
                                      (let ((_%$%e357263357285%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx361946361947%_))))
                                        (let ((_%$%tl357265357290%_
                                               (##cdr _%$%e357263357285%_))
                                              (_%$%hd357264357288%_
                                               (##car _%$%e357263357285%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd357264357288%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd357264357288%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl357265357290%_))
                                                      (let ((_%$%e357266357293%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl357265357290%_))))
                                                        (let ((_%$%tl357268357298%_
                                                               (##cdr _%$%e357266357293%_))
                                                              (_%$%hd357267357296%_
                                                               (##car _%$%e357266357293%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl357268357298%_))
                      (_%__kont361948361949%_ _%$%hd357267357296%_)
                      (_%__kont361950361951%_))))
              (_%__kont361950361951%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont361950361951%_))
                                              (_%__kont361950361951%_))))
                                      (_%__kont361950361951%_))))
                              '#f
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id357256%_))))))
                   (##fast-call
                    filter-map__1
                    __tmp362692
                    _%formals357241%_
                    _%args357242%_)))
                (_%varies?357247%_
                 (lambda (_%term357251%_)
                   (if (pair? _%term357251%_)
                       (let ((_%$e357253%_
                              (let ((__tmp362693 (##car _%term357251%_)))
                                (declare (not safe))
                                (_%varies?357247%_ __tmp362693))))
                         (if _%$e357253%_
                             _%$e357253%_
                             (let ((__tmp362694 (##cdr _%term357251%_)))
                               (declare (not safe))
                               (_%varies?357247%_ __tmp362694))))
                       (memq _%term357251%_ _%varying357244%_)))))
        (filter (lambda (_%proof357249%_)
                  (not (let ((__tmp362695
                              (##direct-structure-ref
                               _%proof357249%_
                               '1
                               gxc#inference-proof::t
                               '#f)))
                         (declare (not safe))
                         (_%varies?357247%_ __tmp362695))))
                _%facts357240%_))))
  (define gxc#rewrite-loop-checks!__%
    (lambda (_%graph357061%_
             _%baseline357062%_
             _%analysis357063%_
             _%improve357064%_
             _%first357065%_)
      (letrec* ((_%changed?357067%_ '#f))
        (for-each
         (lambda (_%block357069%_)
           (let* ((_%block357080%_ _%block357069%_)
                  (_%exit357092%_
                   (##unchecked-structure-ref _%block357080%_ '3 '#f '#f))
                  (_%test?357094%_
                   (##structure-direct-instance-of?
                    _%exit357092%_
                    'gxc#flow-branch::t))
                  (_%site357099%_
                   (if _%test?357094%_
                       (##direct-structure-ref
                        _%exit357092%_
                        '1
                        gxc#flow-branch::t
                        '#f)
                       (##unchecked-structure-ref _%block357080%_ '2 '#f '#f)))
                  (_%$%before357101357136%_
                   (let* ((_%h357110%_
                           (##direct-structure-ref
                            _%baseline357062%_
                            '1
                            gxc#flow-analysis::t
                            '#f))
                          (_%key357113%_
                           (##unchecked-structure-ref
                            _%block357080%_
                            '1
                            '#f
                            '#f))
                          (_%key357134%_
                           (let ((_%owner357126%_ _%h357110%_)
                                 (_%candidate357128%_ _%key357113%_))
                             _%candidate357128%_)))
                     (##fast-call __hash-get _%h357110%_ _%key357134%_))))
             (if _%$%before357101357136%_
                 (let* ((_%before357139%_ _%$%before357101357136%_)
                        (_%$%after357141357174%_
                         (let* ((_%h357148%_
                                 (##direct-structure-ref
                                  _%analysis357063%_
                                  '1
                                  gxc#flow-analysis::t
                                  '#f))
                                (_%key357151%_
                                 (##unchecked-structure-ref
                                  _%block357080%_
                                  '1
                                  '#f
                                  '#f))
                                (_%key357172%_
                                 (let ((_%owner357164%_ _%h357148%_)
                                       (_%candidate357166%_ _%key357151%_))
                                   _%candidate357166%_)))
                           (##fast-call
                            __hash-get
                            _%h357148%_
                            _%key357172%_))))
                   (if _%$%after357141357174%_
                       (let* ((_%after357177%_ _%$%after357141357174%_)
                              (_%$%replacement357179357181%_
                               (_%improve357064%_
                                _%site357099%_
                                _%test?357094%_
                                _%before357139%_
                                _%after357177%_)))
                         (if _%$%replacement357179357181%_
                             (let ((_%replacement357183%_
                                    _%$%replacement357179357181%_))
                               (if (or (eq? _%first357065%_ _%baseline357062%_)
                                       (_%improve357064%_
                                        _%site357099%_
                                        _%test?357094%_
                                        (let* ((_%h357198%_
                                                (##direct-structure-ref
                                                 _%first357065%_
                                                 '1
                                                 gxc#flow-analysis::t
                                                 '#f))
                                               (_%key357201%_
                                                (##unchecked-structure-ref
                                                 _%block357080%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%key357222%_
                                                (let ((_%owner357214%_
                                                       _%h357198%_)
                                                      (_%candidate357216%_
                                                       _%key357201%_))
                                                  _%candidate357216%_)))
                                          (##fast-call
                                           __hash-get
                                           _%h357198%_
                                           _%key357222%_))
                                        _%after357177%_))
                                   (set! _%changed?357067%_ '#t)
                                   '#!void)
                               (if _%test?357094%_
                                   (##direct-structure-set!
                                    _%exit357092%_
                                    _%replacement357183%_
                                    '1
                                    gxc#flow-branch::t
                                    '#f)
                                   (##unchecked-structure-set!
                                    _%block357080%_
                                    _%replacement357183%_
                                    '2
                                    '#f
                                    '#f)))
                             '#f))
                       '#f))
                 '#f)))
         (##direct-structure-ref _%graph357061%_ '2 gxc#flow-graph::t '#f))
        _%changed?357067%_)))
  (define gxc#rewrite-loop-checks!__0
    (lambda (_%graph357227%_
             _%baseline357228%_
             _%analysis357229%_
             _%improve357230%_)
      (let ((_%first357232%_ _%baseline357228%_))
        (gxc#rewrite-loop-checks!__%
         _%graph357227%_
         _%baseline357228%_
         _%analysis357229%_
         _%improve357230%_
         _%first357232%_))))
  (define gxc#rewrite-loop-checks!
    (lambda (_g362696_
             _g362697_
             _g362698_
             _g362699_
             #!optional
             (_g362700_ '#!missing-argument))
      (cond ((##eq? _g362700_ '#!missing-argument)
             (gxc#rewrite-loop-checks!__0
              _g362696_
              _g362697_
              _g362698_
              _g362699_))
            (else
             (gxc#rewrite-loop-checks!__%
              _g362696_
              _g362697_
              _g362698_
              _g362699_
              _g362700_)))))
  (define gxc#improve-loop-region
    (lambda (_%expr356965%_
             _%before356966%_
             _%after356967%_
             _%transfer356968%_
             _%split356969%_
             _%join356970%_
             _%improve356971%_)
      (let ((_%graph356973%_
             (let () (##fast-call gxc#lower-flow-graph _%expr356965%_))))
        (letrec ((_%analyze356977%_
                  (lambda (_%facts356993%_)
                    (let* ((_%graph356995%_ _%graph356973%_)
                           (_%incoming356998%_ _%facts356993%_)
                           (_%transfer357001%_ _%transfer356968%_)
                           (_%split357004%_ _%split356969%_)
                           (_%join357007%_ _%join356970%_)
                           (_%visit357010%_ '#f)
                           (_%graph357017%_
                            (let ((_%val357014%_ _%graph356995%_))
                              _%val357014%_))
                           (_%incoming357038%_
                            (let ((_%val357028%_ _%incoming356998%_))
                              (if (or (not _%val357028%_)
                                      (let ()
                                        (##fast-call
                                         list-of?__1
                                         true
                                         _%val357028%_)))
                                  _%val357028%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (__raise-contract-violation
                                       'gerbil/compiler/optimize-loop
                                       '((lambda (val)
                                           (or (not val)
                                               ((lambda (val)
                                                  (and (true val)
                                                       (list-of? true val)))
                                                val)))
                                         val)
                                       _%val357028%_))
                                    '#!void))))
                           (_%transfer357044%_
                            (let ((_%val357041%_ _%transfer357001%_))
                              (if (procedure? _%val357041%_)
                                  _%val357041%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (__raise-contract-violation
                                       'gerbil/compiler/optimize-loop
                                       '(procedure? val)
                                       _%val357041%_))
                                    '#!void))))
                           (_%split357050%_
                            (let ((_%val357047%_ _%split357004%_))
                              (if (procedure? _%val357047%_)
                                  _%val357047%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (__raise-contract-violation
                                       'gerbil/compiler/optimize-loop
                                       '(procedure? val)
                                       _%val357047%_))
                                    '#!void))))
                           (_%join357056%_
                            (let ((_%val357053%_ _%join357007%_))
                              (if (procedure? _%val357053%_)
                                  _%val357053%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (__raise-contract-violation
                                       'gerbil/compiler/optimize-loop
                                       '(procedure? val)
                                       _%val357053%_))
                                    '#!void)))))
                      (##fast-call
                       gxc#__analyze-flow-graph__%
                       _%graph357017%_
                       _%incoming357038%_
                       _%transfer357044%_
                       _%split357050%_
                       _%join357056%_
                       _%visit357010%_)))))
          (if (gxc#rewrite-loop-checks!__0
               _%graph356973%_
               (let ()
                 (declare (not safe))
                 (_%analyze356977%_ _%before356966%_))
               (let ()
                 (declare (not safe))
                 (_%analyze356977%_ _%after356967%_))
               _%improve356971%_)
              (let* ((_%graph356979%_ _%graph356973%_)
                     (_%graph356986%_
                      (let ((_%val356983%_ _%graph356979%_)) _%val356983%_)))
                (##fast-call gxc#__flow-graph->syntax _%graph356986%_))
              '#f)))))
  (define gxc#loop-operator
    (lambda (_%id356961%_ _%formals356962%_ _%body356963%_)
      (cons '%#letrec-values
            (cons (cons (cons (cons _%id356961%_ '())
                              (cons (cons '%#lambda
                                          (cons _%formals356962%_
                                                (cons _%body356963%_ '())))
                                    '()))
                        '())
                  (cons (cons '%#ref (cons _%id356961%_ '())) '())))))
  (define gxc#install-peeled-worker!
    (lambda (_%edge356931%_
             _%hot356932%_
             _%id356933%_
             _%formals356934%_
             _%args356935%_)
      (let* ((_%fresh356939%_
              (map (lambda (_%_356937%_)
                     (let () (##fast-call gxc#generate-runtime-temporary__0)))
                   (cons _%id356933%_ _%formals356934%_)))
             (_%body356956%_
              (let ((__tmp362702
                     (map cons
                          (cons _%id356933%_ _%formals356934%_)
                          _%fresh356939%_))
                    (__tmp362701
                     (let* ((_%graph356941%_ _%hot356932%_)
                            (_%graph356948%_
                             (let ((_%val356945%_ _%graph356941%_))
                               (if (##structure-direct-instance-of?
                                    _%val356945%_
                                    'gxc#flow-graph::t)
                                   _%val356945%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        'gerbil/compiler/optimize-loop
                                        '(flow-graph? val)
                                        _%val356945%_))
                                     '#!void)))))
                       (##fast-call
                        gxc#__flow-graph->syntax
                        _%graph356948%_))))
                (##fast-call
                 gxc#apply-expression-subst*__%
                 '#f
                 __tmp362702
                 __tmp362701)))
             (_%worker356958%_
              (gxc#loop-operator
               (car _%fresh356939%_)
               (cdr _%fresh356939%_)
               _%body356956%_)))
        (##direct-structure-set!
         _%edge356931%_
         (let ((__tmp362704
                (cons '%#call (cons _%worker356958%_ _%args356935%_)))
               (__tmp362703
                (##direct-structure-ref
                 _%edge356931%_
                 '2
                 gxc#flow-block::t
                 '#f)))
           (##fast-call gxc#xform-wrap-source __tmp362704 __tmp362703))
         '2
         gxc#flow-block::t
         '#f))))
  (define gxc#has-loop-extent?
    (lambda (_%facts356927%_)
      (if _%facts356927%_
          (let ((__tmp362705
                 (lambda (_%p356929%_)
                   (eq? (car (##direct-structure-ref
                              _%p356929%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        'extent))))
            (##fast-call ormap__0 __tmp362705 _%facts356927%_))
          '#f)))
  (define gxc#loop-index-base
    (lambda (_%i356903%_
             _%init356904%_
             _%stable356905%_
             _%operand356906%_
             _%call356907%_)
      (letrec ((_%record356909%_
                (lambda (_%goal356924%_ _%facts356925%_)
                  (cons (##structure
                         gxc#inference-proof::t
                         _%goal356924%_
                         _%init356904%_
                         '())
                        _%facts356925%_))))
        (let ((_%$e356911%_
               (_%operand356906%_ _%init356904%_ _%stable356905%_)))
          (if _%$e356911%_
              (let* ((_%seed356914%_ _%$e356911%_)
                     (_%base356916%_
                      (let ((__tmp362706
                             (cons 'index-start
                                   (cons _%i356903%_
                                         (cons _%seed356914%_ '())))))
                        (declare (not safe))
                        (_%record356909%_ __tmp362706 _%stable356905%_))))
                (if (let ()
                      (##fast-call gxc#compile-target-fixnum? _%seed356914%_))
                    (let ((__tmp362709
                           (cons (if (< _%seed356914%_ '0)
                                     'negative
                                     'nonnegative)
                                 (cons _%seed356914%_ '())))
                          (__tmp362707
                           (let ((__tmp362708
                                  (cons 'fixnum (cons _%seed356914%_ '()))))
                             (declare (not safe))
                             (_%record356909%_ __tmp362708 _%base356916%_))))
                      (declare (not safe))
                      (_%record356909%_ __tmp362709 __tmp362707))
                    _%base356916%_))
              (let ((_%$e356918%_
                     (_%call356907%_ _%init356904%_ _%stable356905%_)))
                (if _%$e356918%_
                    (let* ((_%term356921%_ _%$e356918%_)
                           (__tmp362710
                            (cons 'index-start-call
                                  (cons _%i356903%_ _%term356921%_))))
                      (declare (not safe))
                      (_%record356909%_ __tmp362710 _%stable356905%_))
                    '())))))))
  (define gxc#__loop-index-invariants
    (lambda (_%formals356755%_
             _%init356756%_
             _%args356757%_
             _%stable356758%_
             _%edge356759%_
             _%rules356760%_
             _%operand356761%_
             _%call356762%_)
      (let ((_%rules356771%_ _%rules356760%_))
        (letrec* ((_%facts356783%_ _%stable356758%_)
                  (_%extents356786%_
                   (let ((__tmp362711
                          (lambda (_%p356859%_)
                            (let* ((_%$%g356860356872%_
                                    (##direct-structure-ref
                                     _%p356859%_
                                     '1
                                     gxc#inference-proof::t
                                     '#f))
                                   (_%$%else356862356880%_ (lambda () '#f))
                                   (_%$%K356864356885%_
                                    (lambda (_%container356883%_)
                                      _%container356883%_)))
                              (if (pair? _%$%g356860356872%_)
                                  (let ((_%$%hd356865356888%_
                                         (##car _%$%g356860356872%_))
                                        (_%$%tl356866356890%_
                                         (##cdr _%$%g356860356872%_)))
                                    (if (##eq? _%$%hd356865356888%_ 'extent)
                                        (if (pair? _%$%tl356866356890%_)
                                            (let ((_%$%hd356867356893%_
                                                   (##car _%$%tl356866356890%_))
                                                  (_%$%tl356868356895%_
                                                   (##cdr _%$%tl356866356890%_)))
                                              (let ((_%container356898%_
                                                     _%$%hd356867356893%_))
                                                (if (pair? _%$%tl356868356895%_)
                                                    (let ((_%$%tl356870356900%_
                                                           (##cdr _%$%tl356868356895%_)))
                                                      (if (null? _%$%tl356870356900%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K356864356885%_
                                                             _%container356898%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%else356862356880%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else356862356880%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else356862356880%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else356862356880%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else356862356880%_)))))))
                     (##fast-call filter-map__0 __tmp362711 _%stable356758%_)))
                  (_%proven?356787%_
                   (lambda (_%in356856%_ _%goal356857%_)
                     (eq? (##direct-structure-ref
                           (let ()
                             (##fast-call
                              gxc#inference-query__0
                              _%rules356771%_
                              _%in356856%_
                              _%goal356857%_))
                           '1
                           gxc#inference-answer::t
                           '#f)
                          'proven)))
                  (_%fact356788%_
                   (lambda (_%goal356853%_ _%site356854%_)
                     (##structure
                      gxc#inference-proof::t
                      _%goal356853%_
                      _%site356854%_
                      '()))))
          (if (gxc#has-loop-extent? _%edge356759%_)
              (for-each
               (lambda (_%formal356790%_ _%init356791%_ _%arg356792%_)
                 (let* ((_%i356794%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%formal356790%_)))
                        (_%$%g356795356807%_ (_%call356762%_ _%arg356792%_))
                        (_%$%else356797356815%_ (lambda () '#!void))
                        (_%$%K356799356829%_
                         (lambda (_%delta356818%_ _%index356819%_ _%op356820%_)
                           (if (eq? _%index356819%_ _%i356794%_)
                               (let ((_%base356822%_
                                      (gxc#loop-index-base
                                       _%i356794%_
                                       _%init356791%_
                                       _%stable356758%_
                                       _%operand356761%_
                                       _%call356762%_))
                                     (_%step356823%_
                                      (cons (let ((__tmp362712
                                                   (cons 'index-update
                                                         (cons _%i356794%_
                                                               (cons _%op356820%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%delta356818%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%fact356788%_
                                               __tmp362712
                                               _%arg356792%_))
                                            _%edge356759%_)))
                                 (if (and (let ((__tmp362713
                                                 (cons 'index-floor-base
                                                       (cons _%i356794%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?356787%_
                                             _%base356822%_
                                             __tmp362713))
                                          (let ((__tmp362714
                                                 (cons 'index-floor-step
                                                       (cons _%i356794%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?356787%_
                                             _%step356823%_
                                             __tmp362714)))
                                     (set! _%facts356783%_
                                           (cons (let ((__tmp362715
                                                        (cons 'fixnum
                                                              (cons _%i356794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%fact356788%_
                                                    __tmp362715
                                                    _%formal356790%_))
                                                 (cons (let ((__tmp362716
                                                              (cons 'index-natural
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%i356794%_ '()))))
                 (declare (not safe))
                 (_%fact356788%_ __tmp362716 _%formal356790%_))
               _%facts356783%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (let ((__tmp362717
                                                (cons 'index-ceiling-step
                                                      (cons _%i356794%_ '()))))
                                           (declare (not safe))
                                           (_%proven?356787%_
                                            _%step356823%_
                                            __tmp362717))
                                         (for-each
                                          (lambda (_%v356827%_)
                                            (if (let ((__tmp362718
                                                       (cons 'index-ceiling-base
                                                             (cons _%i356794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%v356827%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%proven?356787%_
                                                   _%base356822%_
                                                   __tmp362718))
                                                (set! _%facts356783%_
                                                      (cons (let ((__tmp362719
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'fixnum (cons _%i356794%_ '()))))
                      (declare (not safe))
                      (_%fact356788%_ __tmp362719 _%formal356790%_))
                    (cons (let ((__tmp362720
                                 (cons 'before-end
                                       (cons _%v356827%_
                                             (cons _%i356794%_ '())))))
                            (declare (not safe))
                            (_%fact356788%_ __tmp362720 _%formal356790%_))
                          _%facts356783%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void))
                                          _%extents356786%_)
                                         '#!void)))
                               '#!void))))
                   (if (pair? _%$%g356795356807%_)
                       (let ((_%$%hd356800356832%_ (##car _%$%g356795356807%_))
                             (_%$%tl356801356834%_
                              (##cdr _%$%g356795356807%_)))
                         (let ((_%op356837%_ _%$%hd356800356832%_))
                           (if (pair? _%$%tl356801356834%_)
                               (let ((_%$%hd356802356839%_
                                      (##car _%$%tl356801356834%_))
                                     (_%$%tl356803356841%_
                                      (##cdr _%$%tl356801356834%_)))
                                 (let ((_%index356844%_ _%$%hd356802356839%_))
                                   (if (pair? _%$%tl356803356841%_)
                                       (let ((_%$%hd356804356846%_
                                              (##car _%$%tl356803356841%_))
                                             (_%$%tl356805356848%_
                                              (##cdr _%$%tl356803356841%_)))
                                         (if (exact-integer?
                                              _%$%hd356804356846%_)
                                             (let ((_%delta356851%_
                                                    _%$%hd356804356846%_))
                                               (if (null? _%$%tl356805356848%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K356799356829%_
                                                      _%delta356851%_
                                                      _%index356844%_
                                                      _%op356837%_))
                                                   '#!void))
                                             '#!void))
                                       '#!void)))
                               '#!void)))
                       '#!void)))
               _%formals356755%_
               _%init356756%_
               _%args356757%_)
              '#!void)
          _%facts356783%_))))
  (define gxc#loop-index-invariants
    (lambda (_%formals356727%_
             _%init356728%_
             _%args356729%_
             _%stable356730%_
             _%edge356731%_
             _%rules356732%_
             _%operand356733%_
             _%call356734%_)
      (let ((_%rules356743%_
             (let ((_g362500_ _%rules356732%_))
               (if (##structure-direct-instance-of? _g362500_ 'HashTable::t)
                   _g362500_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g362500_))))))
        (gxc#__loop-index-invariants
         _%formals356727%_
         _%init356728%_
         _%args356729%_
         _%stable356730%_
         _%edge356731%_
         _%rules356743%_
         _%operand356733%_
         _%call356734%_))))
  (define gxc#specialize-loop-body
    (lambda (_%expr356502%_
             _%id356503%_
             _%formals356504%_
             _%body356505%_
             _%init356506%_
             _%stable356507%_
             _%transfer356508%_
             _%split356509%_
             _%join356510%_
             _%after-args356511%_
             _%improve356512%_
             _%induct356513%_
             _%copy?356514%_
             _%lower356515%_)
      (letrec* ((_%graph356517%_
                 (let () (##fast-call gxc#lower-flow-graph _%body356505%_)))
                (_%analyze356520%_
                 (lambda (_%graph356659%_ _%facts356660%_)
                   (let* ((_%graph356662%_ _%graph356659%_)
                          (_%incoming356665%_ _%facts356660%_)
                          (_%transfer356668%_ _%transfer356508%_)
                          (_%split356671%_ _%split356509%_)
                          (_%join356674%_ _%join356510%_)
                          (_%visit356677%_ '#f)
                          (_%graph356684%_
                           (let ((_%val356681%_ _%graph356662%_))
                             (if (##structure-direct-instance-of?
                                  _%val356681%_
                                  'gxc#flow-graph::t)
                                 _%val356681%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/compiler/optimize-loop
                                      '(flow-graph? val)
                                      _%val356681%_))
                                   '#!void))))
                          (_%incoming356705%_
                           (let ((_%val356695%_ _%incoming356665%_))
                             (if (or (not _%val356695%_)
                                     (let ()
                                       (##fast-call
                                        list-of?__1
                                        true
                                        _%val356695%_)))
                                 _%val356695%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/compiler/optimize-loop
                                      '((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of? true val)))
                                               val)))
                                        val)
                                      _%val356695%_))
                                   '#!void))))
                          (_%transfer356711%_
                           (let ((_%val356708%_ _%transfer356668%_))
                             (if (procedure? _%val356708%_)
                                 _%val356708%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/compiler/optimize-loop
                                      '(procedure? val)
                                      _%val356708%_))
                                   '#!void))))
                          (_%split356717%_
                           (let ((_%val356714%_ _%split356671%_))
                             (if (procedure? _%val356714%_)
                                 _%val356714%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/compiler/optimize-loop
                                      '(procedure? val)
                                      _%val356714%_))
                                   '#!void))))
                          (_%join356723%_
                           (let ((_%val356720%_ _%join356674%_))
                             (if (procedure? _%val356720%_)
                                 _%val356720%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/compiler/optimize-loop
                                      '(procedure? val)
                                      _%val356720%_))
                                   '#!void)))))
                     (##fast-call
                      gxc#__analyze-flow-graph__%
                      _%graph356684%_
                      _%incoming356705%_
                      _%transfer356711%_
                      _%split356717%_
                      _%join356723%_
                      _%visit356677%_)))))
        (let ((_%$%_356521356523%_
               (##fx<= (##length
                        (##unchecked-structure-ref _%graph356517%_ '2 '#f '#f))
                       '24)))
          (if _%$%_356521356523%_
              (let* ((_%_356525%_ _%$%_356521356523%_)
                     (_%$%back356526356528%_
                      (gxc#loop-back-edge
                       _%graph356517%_
                       _%id356503%_
                       _%formals356504%_)))
                (if _%$%back356526356528%_
                    (let* ((_%back356530%_ _%$%back356526356528%_)
                           (_%edge356533%_ (##car _%back356530%_))
                           (_%args356535%_
                            (let ((__tmp362721
                                   (let ((__tmp362722 (##cdr _%back356530%_)))
                                     (##fast-call gx#stx-cdr __tmp362722))))
                              (##fast-call gx#stx-cdr __tmp362721)))
                           (_%baseline356537%_
                            (if _%copy?356514%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze356520%_ _%graph356517%_ '()))
                                '#f))
                           (_%initial356539%_
                            (if (and _%baseline356537%_
                                     (null? _%stable356507%_))
                                _%baseline356537%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze356520%_
                                   _%graph356517%_
                                   _%stable356507%_))))
                           (_%edge-in356581%_
                            (if _%initial356539%_
                                (let* ((_%h356555%_
                                        (##unchecked-structure-ref
                                         _%initial356539%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%key356558%_
                                        (##direct-structure-ref
                                         _%edge356533%_
                                         '1
                                         gxc#flow-block::t
                                         '#f))
                                       (_%key356579%_
                                        (let ((_%owner356571%_ _%h356555%_)
                                              (_%candidate356573%_
                                               _%key356558%_))
                                          _%candidate356573%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h356555%_
                                   _%key356579%_))
                                '#f))
                           (_%edge-facts356583%_
                            (if _%edge-in356581%_
                                (_%after-args356511%_
                                 _%edge-in356581%_
                                 (if _%copy?356514%_
                                     _%args356535%_
                                     (cons (##direct-structure-ref
                                            _%edge356533%_
                                            '2
                                            gxc#flow-block::t
                                            '#f)
                                           '())))
                                '#f))
                           (_%invariants356585%_
                            (_%induct356513%_
                             _%formals356504%_
                             _%init356506%_
                             _%args356535%_
                             _%stable356507%_
                             _%edge-facts356583%_)))
                      (if _%copy?356514%_
                          (let* ((_%first356588%_
                                  (if (eq? _%stable356507%_
                                           _%invariants356585%_)
                                      _%initial356539%_
                                      (let ()
                                        (declare (not safe))
                                        (_%analyze356520%_
                                         _%graph356517%_
                                         _%invariants356585%_))))
                                 (_%in356626%_
                                  (let* ((_%h356600%_
                                          (##unchecked-structure-ref
                                           _%first356588%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%key356603%_
                                          (##direct-structure-ref
                                           _%edge356533%_
                                           '1
                                           gxc#flow-block::t
                                           '#f))
                                         (_%key356624%_
                                          (let ((_%owner356616%_ _%h356600%_)
                                                (_%candidate356618%_
                                                 _%key356603%_))
                                            _%candidate356618%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h356600%_
                                     _%key356624%_)))
                                 (_%facts356629%_
                                  (if _%in356626%_
                                      (gxc#loop-carried-facts
                                       (_%after-args356511%_
                                        _%in356626%_
                                        _%args356535%_)
                                       _%formals356504%_
                                       _%args356535%_)
                                      '#f))
                                 (_%hot356631%_
                                  (if (pair? _%facts356629%_)
                                      (let ()
                                        (##fast-call
                                         gxc#lower-flow-graph
                                         _%body356505%_))
                                      '#f))
                                 (_%peel?356633%_
                                  (if _%hot356631%_
                                      (gxc#rewrite-loop-checks!__%
                                       _%hot356631%_
                                       _%baseline356537%_
                                       (let ()
                                         (declare (not safe))
                                         (_%analyze356520%_
                                          _%hot356631%_
                                          _%facts356629%_))
                                       _%improve356512%_
                                       _%first356588%_)
                                      '#f))
                                 (_%entry-changed?356635%_
                                  (if (pair? _%invariants356585%_)
                                      (gxc#rewrite-loop-checks!__0
                                       _%graph356517%_
                                       _%baseline356537%_
                                       _%first356588%_
                                       _%improve356512%_)
                                      '#f)))
                            (if _%peel?356633%_
                                (gxc#install-peeled-worker!
                                 _%edge356533%_
                                 _%hot356631%_
                                 _%id356503%_
                                 _%formals356504%_
                                 _%args356535%_)
                                '#!void)
                            (if (or _%peel?356633%_ _%entry-changed?356635%_)
                                (_%lower356515%_
                                 (let ((__tmp362723
                                        (cons '%#call
                                              (cons (gxc#loop-operator
                                                     _%id356503%_
                                                     _%formals356504%_
                                                     (let* ((_%graph356641%_
                                                             _%graph356517%_)
                                                            (_%graph356648%_
                                                             (let ((_%val356645%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%graph356641%_))
                       _%val356645%_)))
               (##fast-call gxc#__flow-graph->syntax _%graph356648%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%init356506%_))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp362723
                                    _%expr356502%_))
                                 '#f)
                                '#f))
                          (if (eq? _%stable356507%_ _%invariants356585%_)
                              '#f
                              (_%lower356515%_
                               _%expr356502%_
                               _%invariants356585%_))))
                    '#f))
              '#f)))))
  (define gxc#__peel-proof-loop
    (lambda (_%expr356003%_
             _%entry-facts356004%_
             _%transfer356005%_
             _%split356006%_
             _%join356007%_
             _%after-args356008%_
             _%improve356009%_
             _%rules356010%_
             _%operand356011%_
             _%call356012%_
             _%lower356013%_)
      (let* ((_%rules356022%_ _%rules356010%_)
             (_%__stx361972361973%_ _%expr356003%_)
             (_%$%g356035356106%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx361972361973%_)))))
        (let ((_%__kont361974361975%_
               (lambda (_%$%g356037356274%_
                        _%$%g356038356275%_
                        _%$%g356039356276%_
                        _%$%g356040356277%_
                        _%$%g356041356278%_)
                 (let* ((_%formals356355%_
                         (let ((__tmp362724
                                (lambda (_%$%g356347356350%_
                                         _%$%g356348356352%_)
                                  (cons _%$%g356347356350%_
                                        _%$%g356348356352%_))))
                           (##fast-call
                            foldr__0
                            __tmp362724
                            '()
                            _%$%g356040356277%_)))
                        (_%init356364%_
                         (let ((__tmp362725
                                (lambda (_%$%g356356356359%_
                                         _%$%g356357356361%_)
                                  (cons _%$%g356356356359%_
                                        _%$%g356357356361%_))))
                           (##fast-call
                            foldr__0
                            __tmp362725
                            '()
                            _%$%g356037356274%_)))
                        (_%copy?356366%_
                         (not (gxc#apply-loop-copy-barrier
                               _%$%g356039356276%_)))
                        (_%indexed?356368%_
                         (gxc#has-loop-extent? _%entry-facts356004%_)))
                   (if (or _%copy?356366%_
                           _%indexed?356368%_
                           (eq? (let ()
                                  (##fast-call
                                   gxc#stx-car-e
                                   _%$%g356039356276%_))
                                '%#if))
                       (let* ((_%stable356377%_
                               (if (pair? _%entry-facts356004%_)
                                   (_%after-args356008%_
                                    _%entry-facts356004%_
                                    (cons _%$%g356039356276%_ _%init356364%_))
                                   '()))
                              (_%related356430%_
                               (if _%indexed?356368%_
                                   (if (pair? _%formals356355%_)
                                       (if (pair? (##cdr _%formals356355%_))
                                           (let ((_%edges356379%_ '()))
                                             (letrec ((_%record356381%_
                                                       (lambda (_%args356427%_
                                                                _%_356428%_)
                                                         (set! _%edges356379%_
                                                               (cons _%args356427%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%edges356379%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let* ((_%stx356383%_
                                                           _%$%g356039356276%_)
                                                          (_%id356386%_
                                                           _%$%g356041356278%_)
                                                          (_%record356389%_
                                                           _%record356381%_)
                                                          (_%record356396%_
                                                           (let ((_%val356393%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%record356389%_))
                     _%val356393%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (gxc#__find-loop-uses__%
                                                      '#f
                                                      _%id356386%_
                                                      _%record356396%_
                                                      _%stx356383%_))
                                                   '#f
                                                   (gxc#loop-index-relations
                                                    _%formals356355%_
                                                    _%init356364%_
                                                    _%edges356379%_
                                                    (let* ((_%rules356413%_
                                                            _%rules356022%_)
                                                           (_%rules356417%_
                                                            _%rules356413%_))
                                                      (gxc#__loop-index-sums
                                                       _%rules356417%_))
                                                    (lambda (_%$%g356422356424%_)
                                                      (_%operand356011%_
                                                       _%$%g356422356424%_
                                                       _%stable356377%_))
                                                    _%call356012%_))))
                                           '#f)
                                       '#f)
                                   '#f))
                              (_%facts356432%_
                               (if _%related356430%_
                                   (append _%related356430%_ _%stable356377%_)
                                   _%stable356377%_))
                              (_%$e356496%_
                               (if (or _%copy?356366%_ (not _%related356430%_))
                                   (gxc#specialize-loop-body
                                    _%expr356003%_
                                    _%$%g356041356278%_
                                    _%formals356355%_
                                    _%$%g356039356276%_
                                    _%init356364%_
                                    _%facts356432%_
                                    _%transfer356005%_
                                    _%split356006%_
                                    _%join356007%_
                                    _%after-args356008%_
                                    _%improve356009%_
                                    (lambda (_%$%g356437356443%_
                                             _%$%g356438356445%_
                                             _%$%g356439356447%_
                                             _%$%g356440356449%_
                                             _%$%g356441356451%_)
                                      (let* ((_%formals356454%_
                                              _%$%g356437356443%_)
                                             (_%init356457%_
                                              _%$%g356438356445%_)
                                             (_%args356460%_
                                              _%$%g356439356447%_)
                                             (_%stable356463%_
                                              _%$%g356440356449%_)
                                             (_%edge356466%_
                                              _%$%g356441356451%_)
                                             (_%rules356469%_ _%rules356022%_)
                                             (_%operand356472%_
                                              _%operand356011%_)
                                             (_%call356475%_ _%call356012%_)
                                             (_%rules356479%_ _%rules356469%_))
                                        (gxc#__loop-index-invariants
                                         _%formals356454%_
                                         _%init356457%_
                                         _%args356460%_
                                         _%stable356463%_
                                         _%edge356466%_
                                         _%rules356479%_
                                         _%operand356472%_
                                         _%call356475%_)))
                                    _%copy?356366%_
                                    _%lower356013%_)
                                   '#f)))
                         (if _%$e356496%_
                             _%$e356496%_
                             (if _%related356430%_
                                 (_%lower356013%_
                                  _%expr356003%_
                                  _%facts356432%_)
                                 '#f)))
                       '#f))))
              (_%__kont361980361981%_ (lambda () '#f)))
          (let ((_%__match362063362064%_
                 (lambda (_%$%e356042356118%_
                          _%$%hd356043356121%_
                          _%$%tl356044356123%_
                          _%$%e356045356126%_
                          _%$%hd356046356129%_
                          _%$%tl356047356131%_
                          _%$%e356048356134%_
                          _%$%hd356049356137%_
                          _%$%tl356050356139%_
                          _%$%e356051356142%_
                          _%$%hd356052356145%_
                          _%$%tl356053356147%_
                          _%$%e356054356150%_
                          _%$%hd356055356153%_
                          _%$%tl356056356155%_
                          _%$%e356057356158%_
                          _%$%hd356058356161%_
                          _%$%tl356059356163%_
                          _%$%e356060356166%_
                          _%$%hd356061356169%_
                          _%$%tl356062356171%_
                          _%$%e356063356174%_
                          _%$%hd356064356177%_
                          _%$%tl356065356179%_
                          _%$%e356066356182%_
                          _%$%hd356067356185%_
                          _%$%tl356068356187%_
                          _%$%e356069356190%_
                          _%$%hd356070356193%_
                          _%$%tl356071356195%_
                          _%__splice361976361977%_
                          _%$%target356072356198%_
                          _%$%tl356074356200%_)
                   (letrec ((_%$%loop356075356203%_
                             (lambda (_%$%hd356073356206%_
                                      _%$%formal356079356208%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd356073356206%_))
                                   (let ((_%$%e356076356210%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd356073356206%_))))
                                     (let ((_%$%lp-tl356078356215%_
                                            (##cdr _%$%e356076356210%_))
                                           (_%$%lp-hd356077356213%_
                                            (##car _%$%e356076356210%_)))
                                       (let ((__tmp362726
                                              (cons _%$%lp-hd356077356213%_
                                                    _%$%formal356079356208%_)))
                                         (declare (not safe))
                                         (_%$%loop356075356203%_
                                          _%$%lp-tl356078356215%_
                                          __tmp362726))))
                                   (let ((_%$%formal356080356218%_
                                          (reverse _%$%formal356079356208%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl356071356195%_))
                                         (let ((_%$%e356081356220%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl356071356195%_))))
                                           (let ((_%$%tl356083356225%_
                                                  (##cdr _%$%e356081356220%_))
                                                 (_%$%hd356082356223%_
                                                  (##car _%$%e356081356220%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl356083356225%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl356065356179%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl356056356155%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl356053356147%_))
                                                             (let ((_%$%e356084356228%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl356053356147%_))))
                       (let ((_%$%tl356086356233%_ (##cdr _%$%e356084356228%_))
                             (_%$%hd356085356231%_
                              (##car _%$%e356084356228%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd356085356231%_))
                             (let ((_%$%e356087356236%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd356085356231%_))))
                               (let ((_%$%tl356089356241%_
                                      (##cdr _%$%e356087356236%_))
                                     (_%$%hd356088356239%_
                                      (##car _%$%e356087356236%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd356088356239%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd356088356239%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl356089356241%_))
                                             (let ((_%$%e356090356244%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl356089356241%_))))
                                               (let ((_%$%tl356092356249%_
                                                      (##cdr _%$%e356090356244%_))
                                                     (_%$%hd356091356247%_
                                                      (##car _%$%e356090356244%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl356092356249%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl356086356233%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl356047356131%_))
                                                             (let ((_%__splice361978361979%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl356047356131%_
                               '0))))
                       (let ((_%$%tl356095356254%_
                              (##vector-ref _%__splice361978361979%_ '1))
                             (_%$%target356093356252%_
                              (##vector-ref _%__splice361978361979%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl356095356254%_))
                             (letrec ((_%$%loop356096356257%_
                                       (lambda (_%$%hd356094356260%_
                                                _%$%init356100356262%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd356094356260%_))
                                             (let ((_%$%e356097356264%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd356094356260%_))))
                                               (let ((_%$%lp-tl356099356269%_
                                                      (##cdr _%$%e356097356264%_))
                                                     (_%$%lp-hd356098356267%_
                                                      (##car _%$%e356097356264%_)))
                                                 (let ((__tmp362727
                                                        (cons _%$%lp-hd356098356267%_
                                                              _%$%init356100356262%_)))
                                                   (declare (not safe))
                                                   (_%$%loop356096356257%_
                                                    _%$%lp-tl356099356269%_
                                                    __tmp362727))))
                                             (let ((_%$%init356101356272%_
                                                    (reverse _%$%init356100356262%_)))
                                               (let ((_%$%g356037356274%_
                                                      _%$%init356101356272%_)
                                                     (_%$%g356038356275%_
                                                      _%$%hd356091356247%_)
                                                     (_%$%g356039356276%_
                                                      _%$%hd356082356223%_)
                                                     (_%$%g356040356277%_
                                                      _%$%formal356080356218%_)
                                                     (_%$%g356041356278%_
                                                      _%$%hd356061356169%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g356041356278%_
                                                             _%$%g356038356275%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g356041356278%_))
                      '#f
                      (and (##fx= (length (let ((__tmp362728
                                                 (lambda (_%$%g356326356329%_
                                                          _%$%g356327356331%_)
                                                   (cons _%$%g356326356329%_
                                                         _%$%g356327356331%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp362728
                                             '()
                                             _%$%g356040356277%_)))
                                  (length (let ((__tmp362729
                                                 (lambda (_%$%g356333356336%_
                                                          _%$%g356334356338%_)
                                                   (cons _%$%g356333356336%_
                                                         _%$%g356334356338%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp362729
                                             '()
                                             _%$%g356037356274%_))))
                           (not (let ((__tmp362730
                                       (let ((__tmp362731
                                              (lambda (_%$%g356340356343%_
                                                       _%$%g356341356345%_)
                                                (cons _%$%g356340356343%_
                                                      _%$%g356341356345%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp362731
                                          '()
                                          _%$%g356040356277%_))))
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   __tmp362730))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont361974361975%_
                                                      _%$%g356037356274%_
                                                      _%$%g356038356275%_
                                                      _%$%g356039356276%_
                                                      _%$%g356040356277%_
                                                      _%$%g356041356278%_)
                                                     (_%__kont361980361981%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop356096356257%_
                                  _%$%target356093356252%_
                                  '())))
                             (_%__kont361980361981%_))))
                     (_%__kont361980361981%_))
                 (_%__kont361980361981%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont361980361981%_))))
                                             (_%__kont361980361981%_))
                                         (_%__kont361980361981%_))
                                     (_%__kont361980361981%_))))
                             (_%__kont361980361981%_))))
                     (_%__kont361980361981%_))
                 (_%__kont361980361981%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont361980361981%_))
                                                 (_%__kont361980361981%_))))
                                         (_%__kont361980361981%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop356075356203%_
                        _%$%target356072356198%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx361972361973%_))
                (let ((_%$%e356042356118%_
                       (let () (##fast-call gx#stx-e _%__stx361972361973%_))))
                  (let ((_%$%tl356044356123%_ (##cdr _%$%e356042356118%_))
                        (_%$%hd356043356121%_ (##car _%$%e356042356118%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd356043356121%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd356043356121%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl356044356123%_))
                                (let ((_%$%e356045356126%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl356044356123%_))))
                                  (let ((_%$%tl356047356131%_
                                         (##cdr _%$%e356045356126%_))
                                        (_%$%hd356046356129%_
                                         (##car _%$%e356045356126%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd356046356129%_))
                                        (let ((_%$%e356048356134%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd356046356129%_))))
                                          (let ((_%$%tl356050356139%_
                                                 (##cdr _%$%e356048356134%_))
                                                (_%$%hd356049356137%_
                                                 (##car _%$%e356048356134%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd356049356137%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd356049356137%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl356050356139%_))
                                                        (let ((_%$%e356051356142%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl356050356139%_))))
                  (let ((_%$%tl356053356147%_ (##cdr _%$%e356051356142%_))
                        (_%$%hd356052356145%_ (##car _%$%e356051356142%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd356052356145%_))
                        (let ((_%$%e356054356150%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd356052356145%_))))
                          (let ((_%$%tl356056356155%_
                                 (##cdr _%$%e356054356150%_))
                                (_%$%hd356055356153%_
                                 (##car _%$%e356054356150%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd356055356153%_))
                                (let ((_%$%e356057356158%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd356055356153%_))))
                                  (let ((_%$%tl356059356163%_
                                         (##cdr _%$%e356057356158%_))
                                        (_%$%hd356058356161%_
                                         (##car _%$%e356057356158%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd356058356161%_))
                                        (let ((_%$%e356060356166%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd356058356161%_))))
                                          (let ((_%$%tl356062356171%_
                                                 (##cdr _%$%e356060356166%_))
                                                (_%$%hd356061356169%_
                                                 (##car _%$%e356060356166%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl356062356171%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl356059356163%_))
                                                    (let ((_%$%e356063356174%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl356059356163%_))))
                                                      (let ((_%$%tl356065356179%_
                                                             (##cdr _%$%e356063356174%_))
                                                            (_%$%hd356064356177%_
                                                             (##car _%$%e356063356174%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd356064356177%_))
                                                            (let ((_%$%e356066356182%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd356064356177%_))))
                      (let ((_%$%tl356068356187%_ (##cdr _%$%e356066356182%_))
                            (_%$%hd356067356185%_ (##car _%$%e356066356182%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd356067356185%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd356067356185%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl356068356187%_))
                                    (let ((_%$%e356069356190%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl356068356187%_))))
                                      (let ((_%$%tl356071356195%_
                                             (##cdr _%$%e356069356190%_))
                                            (_%$%hd356070356193%_
                                             (##car _%$%e356069356190%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd356070356193%_))
                                            (let ((_%__splice361976361977%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd356070356193%_
                                                      '0))))
                                              (let ((_%$%tl356074356200%_
                                                     (##vector-ref
                                                      _%__splice361976361977%_
                                                      '1))
                                                    (_%$%target356072356198%_
                                                     (##vector-ref
                                                      _%__splice361976361977%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl356074356200%_))
                                                    (_%__match362063362064%_
                                                     _%$%e356042356118%_
                                                     _%$%hd356043356121%_
                                                     _%$%tl356044356123%_
                                                     _%$%e356045356126%_
                                                     _%$%hd356046356129%_
                                                     _%$%tl356047356131%_
                                                     _%$%e356048356134%_
                                                     _%$%hd356049356137%_
                                                     _%$%tl356050356139%_
                                                     _%$%e356051356142%_
                                                     _%$%hd356052356145%_
                                                     _%$%tl356053356147%_
                                                     _%$%e356054356150%_
                                                     _%$%hd356055356153%_
                                                     _%$%tl356056356155%_
                                                     _%$%e356057356158%_
                                                     _%$%hd356058356161%_
                                                     _%$%tl356059356163%_
                                                     _%$%e356060356166%_
                                                     _%$%hd356061356169%_
                                                     _%$%tl356062356171%_
                                                     _%$%e356063356174%_
                                                     _%$%hd356064356177%_
                                                     _%$%tl356065356179%_
                                                     _%$%e356066356182%_
                                                     _%$%hd356067356185%_
                                                     _%$%tl356068356187%_
                                                     _%$%e356069356190%_
                                                     _%$%hd356070356193%_
                                                     _%$%tl356071356195%_
                                                     _%__splice361976361977%_
                                                     _%$%target356072356198%_
                                                     _%$%tl356074356200%_)
                                                    (_%__kont361980361981%_))))
                                            (_%__kont361980361981%_))))
                                    (_%__kont361980361981%_))
                                (_%__kont361980361981%_))
                            (_%__kont361980361981%_))))
                    (_%__kont361980361981%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont361980361981%_))
                                                (_%__kont361980361981%_))))
                                        (_%__kont361980361981%_))))
                                (_%__kont361980361981%_))))
                        (_%__kont361980361981%_))))
                (_%__kont361980361981%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont361980361981%_))
                                                (_%__kont361980361981%_))))
                                        (_%__kont361980361981%_))))
                                (_%__kont361980361981%_))
                            (_%__kont361980361981%_))
                        (_%__kont361980361981%_))))
                (_%__kont361980361981%_)))))))
  (define gxc#peel-proof-loop
    (lambda (_%expr355972%_
             _%entry-facts355973%_
             _%transfer355974%_
             _%split355975%_
             _%join355976%_
             _%after-args355977%_
             _%improve355978%_
             _%rules355979%_
             _%operand355980%_
             _%call355981%_
             _%lower355982%_)
      (let ((_%rules355991%_
             (let ((_g362501_ _%rules355979%_))
               (if (##structure-direct-instance-of? _g362501_ 'HashTable::t)
                   _g362501_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g362501_))))))
        (gxc#__peel-proof-loop
         _%expr355972%_
         _%entry-facts355973%_
         _%transfer355974%_
         _%split355975%_
         _%join355976%_
         _%after-args355977%_
         _%improve355978%_
         _%rules355991%_
         _%operand355980%_
         _%call355981%_
         _%lower355982%_))))
  (define gxc#::spine-builder::t
    (let ((__tmp362732 (list gxc#::false::t)))
      (##fast-call
       make-class-type
       'gxc#::spine-builder::t
       '::spine-builder
       __tmp362732
       '(loop acc
              position
              arity
              seed
              family
              element-type
              helpers
              protected
              result)
       '()
       '#f)))
  (define gxc#::spine-builder?
    (let () (##fast-call __make-class-predicate gxc#::spine-builder::t)))
  (define gxc#::spine-builder-loop
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'loop)))
  (define gxc#::spine-builder-acc
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'acc)))
  (define gxc#::spine-builder-position
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'position)))
  (define gxc#::spine-builder-arity
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'arity)))
  (define gxc#::spine-builder-seed
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'seed)))
  (define gxc#::spine-builder-family
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'family)))
  (define gxc#::spine-builder-element-type
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#::spine-builder-helpers
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#::spine-builder-protected
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'protected)))
  (define gxc#::spine-builder-result
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'result)))
  (define gxc#::spine-builder-loop-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'loop)))
  (define gxc#::spine-builder-acc-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'acc)))
  (define gxc#::spine-builder-position-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'position)))
  (define gxc#::spine-builder-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'arity)))
  (define gxc#::spine-builder-seed-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'seed)))
  (define gxc#::spine-builder-family-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'family)))
  (define gxc#::spine-builder-unchecked-element-type-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#::spine-builder-helpers-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'helpers)))
  (define gxc#::spine-builder-protected-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'protected)))
  (define gxc#::spine-builder-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'result)))
  (define gxc#&::spine-builder-loop
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'loop)))
  (define gxc#&::spine-builder-acc
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'acc)))
  (define gxc#&::spine-builder-position
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'position)))
  (define gxc#&::spine-builder-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'arity)))
  (define gxc#&::spine-builder-seed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'seed)))
  (define gxc#&::spine-builder-family
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'family)))
  (define gxc#&::spine-builder-element-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#&::spine-builder-helpers
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#&::spine-builder-protected
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'protected)))
  (define gxc#&::spine-builder-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'result)))
  (define gxc#&::spine-builder-loop-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'loop)))
  (define gxc#&::spine-builder-acc-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'acc)))
  (define gxc#&::spine-builder-position-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'position)))
  (define gxc#&::spine-builder-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'arity)))
  (define gxc#&::spine-builder-seed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'seed)))
  (define gxc#&::spine-builder-family-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'family)))
  (define gxc#&::spine-builder-unchecked-element-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#&::spine-builder-helpers-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#&::spine-builder-protected-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'protected)))
  (define gxc#&::spine-builder-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'result)))
  (define gxc#__make-::spine-builder__%
    (lambda (_%@@keywords355888%_
             _%$%loop355876355889%_
             _%$%acc355877355891%_
             _%$%position355878355893%_
             _%$%arity355879355895%_
             _%$%seed355880355897%_
             _%$%family355881355899%_
             _%$%element-type355882355901%_
             _%$%helpers355883355903%_
             _%$%protected355884355905%_
             _%$%result355885355907%_)
      (let* ((_%loop355910%_
              (if (eq? _%$%loop355876355889%_ absent-value)
                  '#f
                  _%$%loop355876355889%_))
             (_%acc355912%_
              (if (eq? _%$%acc355877355891%_ absent-value)
                  '#f
                  _%$%acc355877355891%_))
             (_%position355914%_
              (if (eq? _%$%position355878355893%_ absent-value)
                  '#f
                  _%$%position355878355893%_))
             (_%arity355916%_
              (if (eq? _%$%arity355879355895%_ absent-value)
                  '#f
                  _%$%arity355879355895%_))
             (_%seed355918%_
              (if (eq? _%$%seed355880355897%_ absent-value)
                  '#f
                  _%$%seed355880355897%_))
             (_%family355920%_
              (if (eq? _%$%family355881355899%_ absent-value)
                  '#f
                  _%$%family355881355899%_))
             (_%element-type355922%_
              (if (eq? _%$%element-type355882355901%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type355882355901%_))
             (_%helpers355924%_
              (if (eq? _%$%helpers355883355903%_ absent-value)
                  '()
                  _%$%helpers355883355903%_))
             (_%protected355926%_
              (if (eq? _%$%protected355884355905%_ absent-value)
                  '()
                  _%$%protected355884355905%_))
             (_%result355928%_
              (if (eq? _%$%result355885355907%_ absent-value)
                  '#f
                  _%$%result355885355907%_))
             (_%element-type355947%_ _%element-type355922%_))
        (##structure
         gxc#::spine-builder::t
         _%loop355910%_
         _%acc355912%_
         _%position355914%_
         _%arity355916%_
         _%seed355918%_
         _%family355920%_
         _%element-type355947%_
         _%helpers355924%_
         _%protected355926%_
         _%result355928%_))))
  (define gxc#__make-::spine-builder__@
    (letrec ((_g362743_
              (lambda (_g362744_
                       #!optional
                       (_g362746_ '#!missing-argument)
                       #!rest
                       _g362745_)
                (if (##vector? _g362744_)
                    (let _g362747_ ((_g362749_ _g362746_) (_g362750_ #f))
                      (cond ((##not (##pair? _g362749_))
                             (##apply gxc#__make-::spine-builder__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362746_))
                            ((##keyword? (##car _g362749_))
                             (let _g362748_ ((_g362749_ _g362749_)
                                             (_g362733_ absent-value)
                                             (_g362734_ absent-value)
                                             (_g362735_ absent-value)
                                             (_g362736_ absent-value)
                                             (_g362737_ absent-value)
                                             (_g362738_ absent-value)
                                             (_g362739_ absent-value)
                                             (_g362740_ absent-value)
                                             (_g362741_ absent-value)
                                             (_g362742_ absent-value))
                               (if (##pair? _g362749_)
                                   (let ((_g362751_ (##car _g362749_))
                                         (_g362752_ (##cdr _g362749_)))
                                     (cond ((##not (##pair? _g362752_))
                                            (##apply keyword-dispatch
                                                     _g362744_
                                                     _g362743_
                                                     _g362746_))
                                           ((and (##eq? _g362751_ 'loop:)
                                                 (##eq? _g362733_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             (##car _g362752_)
                                             _g362734_
                                             _g362735_
                                             _g362736_
                                             _g362737_
                                             _g362738_
                                             _g362739_
                                             _g362740_
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'acc:)
                                                 (##eq? _g362734_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             (##car _g362752_)
                                             _g362735_
                                             _g362736_
                                             _g362737_
                                             _g362738_
                                             _g362739_
                                             _g362740_
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'position:)
                                                 (##eq? _g362735_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             (##car _g362752_)
                                             _g362736_
                                             _g362737_
                                             _g362738_
                                             _g362739_
                                             _g362740_
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'arity:)
                                                 (##eq? _g362736_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             _g362735_
                                             (##car _g362752_)
                                             _g362737_
                                             _g362738_
                                             _g362739_
                                             _g362740_
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'seed:)
                                                 (##eq? _g362737_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             _g362735_
                                             _g362736_
                                             (##car _g362752_)
                                             _g362738_
                                             _g362739_
                                             _g362740_
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'family:)
                                                 (##eq? _g362738_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             _g362735_
                                             _g362736_
                                             _g362737_
                                             (##car _g362752_)
                                             _g362739_
                                             _g362740_
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_
                                                        'element-type:)
                                                 (##eq? _g362739_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             _g362735_
                                             _g362736_
                                             _g362737_
                                             _g362738_
                                             (##car _g362752_)
                                             _g362740_
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'helpers:)
                                                 (##eq? _g362740_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             _g362735_
                                             _g362736_
                                             _g362737_
                                             _g362738_
                                             _g362739_
                                             (##car _g362752_)
                                             _g362741_
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'protected:)
                                                 (##eq? _g362741_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             _g362735_
                                             _g362736_
                                             _g362737_
                                             _g362738_
                                             _g362739_
                                             _g362740_
                                             (##car _g362752_)
                                             _g362742_))
                                           ((and (##eq? _g362751_ 'result:)
                                                 (##eq? _g362742_
                                                        absent-value))
                                            (_g362748_
                                             (##cdr _g362752_)
                                             _g362733_
                                             _g362734_
                                             _g362735_
                                             _g362736_
                                             _g362737_
                                             _g362738_
                                             _g362739_
                                             _g362740_
                                             _g362741_
                                             (##car _g362752_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362744_
                                                     _g362743_
                                                     _g362746_))))
                                   (if _g362750_
                                       (begin
                                         (##set-cdr! _g362750_ '())
                                         (##apply gxc#__make-::spine-builder__%
                                                  #f
                                                  _g362733_
                                                  _g362734_
                                                  _g362735_
                                                  _g362736_
                                                  _g362737_
                                                  _g362738_
                                                  _g362739_
                                                  _g362740_
                                                  _g362741_
                                                  _g362742_
                                                  _g362746_))
                                       (gxc#__make-::spine-builder__%
                                        #f
                                        _g362733_
                                        _g362734_
                                        _g362735_
                                        _g362736_
                                        _g362737_
                                        _g362738_
                                        _g362739_
                                        _g362740_
                                        _g362741_
                                        _g362742_)))))
                            ((or (##eq? (##car _g362749_) '#!key)
                                 (##eq? (##car _g362749_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362744_
                                      _g362743_
                                      _g362746_))
                            (else (_g362747_ (##cdr _g362749_) _g362749_))))
                    (##apply gxc#__make-::spine-builder__%
                             _g362744_
                             (symbolic-table-ref _g362744_ 'loop: absent-value)
                             (symbolic-table-ref _g362744_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g362744_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g362744_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g362744_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g362744_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g362744_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g362744_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g362744_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g362744_
                              'result:
                              absent-value)
                             (if (##eq? _g362746_ '#!missing-argument)
                                 _g362745_
                                 (##cons _g362746_ _g362745_)))))))
      _g362743_))
  (define gxc#__make-::spine-builder
    (lambda _%$%args355886355969%_
      (gxc#__make-::spine-builder__@
       '#(#f
          #f
          #f
          #f
          #f
          #f
          protected:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          family:
          #f
          #f
          #f
          #f
          #f
          #f
          acc:
          #f
          helpers:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          loop:
          #f
          #f
          #f
          result:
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
          seed:
          #f
          #f
          #f
          #f
          #f
          #f
          element-type:
          #f
          arity:
          #f
          #f
          #f
          #f
          position:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f)
       _%$%args355886355969%_)))
  (define gxc#make-::spine-builder__%
    (lambda (_%@@keywords355779%_
             _%$%loop355767355780%_
             _%$%acc355768355782%_
             _%$%position355769355784%_
             _%$%arity355770355786%_
             _%$%seed355771355788%_
             _%$%family355772355790%_
             _%$%element-type355773355792%_
             _%$%helpers355774355794%_
             _%$%protected355775355796%_
             _%$%result355776355798%_)
      (let* ((_%loop355801%_
              (if (eq? _%$%loop355767355780%_ absent-value)
                  '#f
                  _%$%loop355767355780%_))
             (_%acc355804%_
              (if (eq? _%$%acc355768355782%_ absent-value)
                  '#f
                  _%$%acc355768355782%_))
             (_%position355807%_
              (if (eq? _%$%position355769355784%_ absent-value)
                  '#f
                  _%$%position355769355784%_))
             (_%arity355810%_
              (if (eq? _%$%arity355770355786%_ absent-value)
                  '#f
                  _%$%arity355770355786%_))
             (_%seed355813%_
              (if (eq? _%$%seed355771355788%_ absent-value)
                  '#f
                  _%$%seed355771355788%_))
             (_%family355816%_
              (if (eq? _%$%family355772355790%_ absent-value)
                  '#f
                  _%$%family355772355790%_))
             (_%element-type355819%_
              (if (eq? _%$%element-type355773355792%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type355773355792%_))
             (_%helpers355821%_
              (if (eq? _%$%helpers355774355794%_ absent-value)
                  '()
                  _%$%helpers355774355794%_))
             (_%protected355824%_
              (if (eq? _%$%protected355775355796%_ absent-value)
                  '()
                  _%$%protected355775355796%_))
             (_%result355827%_
              (if (eq? _%$%result355776355798%_ absent-value)
                  '#f
                  _%$%result355776355798%_))
             (_%element-type355850%_
              (let ((_%val355847%_ _%element-type355819%_))
                (if (procedure? _%val355847%_)
                    _%val355847%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(procedure? val)
                         _%val355847%_))
                      '#!void)))))
        (gxc#__make-::spine-builder__%
         '#f
         _%loop355801%_
         _%acc355804%_
         _%position355807%_
         _%arity355810%_
         _%seed355813%_
         _%family355816%_
         _%element-type355850%_
         _%helpers355821%_
         _%protected355824%_
         _%result355827%_))))
  (define gxc#make-::spine-builder__@
    (letrec ((_g362763_
              (lambda (_g362764_
                       #!optional
                       (_g362766_ '#!missing-argument)
                       #!rest
                       _g362765_)
                (if (##vector? _g362764_)
                    (let _g362767_ ((_g362769_ _g362766_) (_g362770_ #f))
                      (cond ((##not (##pair? _g362769_))
                             (##apply gxc#make-::spine-builder__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g362766_))
                            ((##keyword? (##car _g362769_))
                             (let _g362768_ ((_g362769_ _g362769_)
                                             (_g362753_ absent-value)
                                             (_g362754_ absent-value)
                                             (_g362755_ absent-value)
                                             (_g362756_ absent-value)
                                             (_g362757_ absent-value)
                                             (_g362758_ absent-value)
                                             (_g362759_ absent-value)
                                             (_g362760_ absent-value)
                                             (_g362761_ absent-value)
                                             (_g362762_ absent-value))
                               (if (##pair? _g362769_)
                                   (let ((_g362771_ (##car _g362769_))
                                         (_g362772_ (##cdr _g362769_)))
                                     (cond ((##not (##pair? _g362772_))
                                            (##apply keyword-dispatch
                                                     _g362764_
                                                     _g362763_
                                                     _g362766_))
                                           ((and (##eq? _g362771_ 'loop:)
                                                 (##eq? _g362753_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             (##car _g362772_)
                                             _g362754_
                                             _g362755_
                                             _g362756_
                                             _g362757_
                                             _g362758_
                                             _g362759_
                                             _g362760_
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'acc:)
                                                 (##eq? _g362754_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             (##car _g362772_)
                                             _g362755_
                                             _g362756_
                                             _g362757_
                                             _g362758_
                                             _g362759_
                                             _g362760_
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'position:)
                                                 (##eq? _g362755_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             (##car _g362772_)
                                             _g362756_
                                             _g362757_
                                             _g362758_
                                             _g362759_
                                             _g362760_
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'arity:)
                                                 (##eq? _g362756_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             _g362755_
                                             (##car _g362772_)
                                             _g362757_
                                             _g362758_
                                             _g362759_
                                             _g362760_
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'seed:)
                                                 (##eq? _g362757_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             _g362755_
                                             _g362756_
                                             (##car _g362772_)
                                             _g362758_
                                             _g362759_
                                             _g362760_
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'family:)
                                                 (##eq? _g362758_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             _g362755_
                                             _g362756_
                                             _g362757_
                                             (##car _g362772_)
                                             _g362759_
                                             _g362760_
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_
                                                        'element-type:)
                                                 (##eq? _g362759_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             _g362755_
                                             _g362756_
                                             _g362757_
                                             _g362758_
                                             (##car _g362772_)
                                             _g362760_
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'helpers:)
                                                 (##eq? _g362760_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             _g362755_
                                             _g362756_
                                             _g362757_
                                             _g362758_
                                             _g362759_
                                             (##car _g362772_)
                                             _g362761_
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'protected:)
                                                 (##eq? _g362761_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             _g362755_
                                             _g362756_
                                             _g362757_
                                             _g362758_
                                             _g362759_
                                             _g362760_
                                             (##car _g362772_)
                                             _g362762_))
                                           ((and (##eq? _g362771_ 'result:)
                                                 (##eq? _g362762_
                                                        absent-value))
                                            (_g362768_
                                             (##cdr _g362772_)
                                             _g362753_
                                             _g362754_
                                             _g362755_
                                             _g362756_
                                             _g362757_
                                             _g362758_
                                             _g362759_
                                             _g362760_
                                             _g362761_
                                             (##car _g362772_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g362764_
                                                     _g362763_
                                                     _g362766_))))
                                   (if _g362770_
                                       (begin
                                         (##set-cdr! _g362770_ '())
                                         (##apply gxc#make-::spine-builder__%
                                                  #f
                                                  _g362753_
                                                  _g362754_
                                                  _g362755_
                                                  _g362756_
                                                  _g362757_
                                                  _g362758_
                                                  _g362759_
                                                  _g362760_
                                                  _g362761_
                                                  _g362762_
                                                  _g362766_))
                                       (gxc#make-::spine-builder__%
                                        #f
                                        _g362753_
                                        _g362754_
                                        _g362755_
                                        _g362756_
                                        _g362757_
                                        _g362758_
                                        _g362759_
                                        _g362760_
                                        _g362761_
                                        _g362762_)))))
                            ((or (##eq? (##car _g362769_) '#!key)
                                 (##eq? (##car _g362769_) '#!rest))
                             (##apply keyword-dispatch
                                      _g362764_
                                      _g362763_
                                      _g362766_))
                            (else (_g362767_ (##cdr _g362769_) _g362769_))))
                    (##apply gxc#make-::spine-builder__%
                             _g362764_
                             (symbolic-table-ref _g362764_ 'loop: absent-value)
                             (symbolic-table-ref _g362764_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g362764_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g362764_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g362764_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g362764_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g362764_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g362764_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g362764_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g362764_
                              'result:
                              absent-value)
                             (if (##eq? _g362766_ '#!missing-argument)
                                 _g362765_
                                 (##cons _g362766_ _g362765_)))))))
      _g362763_))
  (define gxc#make-::spine-builder
    (lambda _%$%args355777355872%_
      (gxc#make-::spine-builder__@
       '#(#f
          #f
          #f
          #f
          #f
          #f
          protected:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          family:
          #f
          #f
          #f
          #f
          #f
          #f
          acc:
          #f
          helpers:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          loop:
          #f
          #f
          #f
          result:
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
          seed:
          #f
          #f
          #f
          #f
          #f
          #f
          element-type:
          #f
          arity:
          #f
          #f
          #f
          #f
          position:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f)
       _%$%args355777355872%_)))
  (define gxc#__::spine-builder-element-type-set!
    (lambda (_%$obj355741%_ _%element-type355742%_)
      (let* ((_%$obj355751%_ _%$obj355741%_)
             (_%element-type355756%_ _%element-type355742%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj355751%_
         'element-type
         _%element-type355756%_))))
  (define gxc#::spine-builder-element-type-set!
    (lambda (_%$obj355708%_ _%element-type355710%_)
      (let* ((_%$obj355723%_
              (let ((_%val355720%_ _%$obj355708%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::spine-builder::t
                       _%val355720%_))
                    _%val355720%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(::spine-builder? val)
                         _%val355720%_))
                      '#!void))))
             (_%element-type355731%_
              (let ((_%val355728%_ _%element-type355710%_))
                (if (procedure? _%val355728%_)
                    _%val355728%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-loop
                         '(procedure? val)
                         _%val355728%_))
                      '#!void)))))
        (gxc#__::spine-builder-element-type-set!
         _%$obj355723%_
         _%element-type355731%_))))
  (define gxc#::spine-builder-bind-methods!
    (let ((__tmp362773
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#let-values
                gxc#spine-builder-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#if
                gxc#spine-builder-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#ref
                gxc#spine-builder-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#call
                gxc#spine-builder-call%))
             (let () (##fast-call __seal-class! gxc#::spine-builder::t)))))
      (##fast-call make-atomic-promise __tmp362773)))
  (define gxc#__spine-independent?
    (lambda (_%self355685%_ _%expr355686%_)
      (let ((_%self355695%_ _%self355685%_))
        (not (let ((__tmp362774
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self355695%_
                       'protected))))
               (##fast-call
                gxc#apply-find-var-refs__%
                '#f
                __tmp362774
                _%expr355686%_))))))
  (define gxc#spine-independent?
    (lambda (_%self355663%_ _%expr355664%_)
      (let ((_%self355673%_ _%self355663%_))
        (gxc#__spine-independent? _%self355673%_ _%expr355664%_))))
  (define gxc#__spine-builder-let%
    (lambda (_%self355317%_ _%stx355318%_)
      (let ((_%self355327%_ _%self355317%_))
        (letrec ((_%register!355339%_
                  (lambda (_%id355512%_ _%expr355513%_)
                    (let* ((_%__stx362066362067%_ _%expr355513%_)
                           (_%$%g355517355543%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx362066362067%_)))))
                      (let ((_%__kont362068362069%_
                             (lambda (_%$%g355519355647%_)
                               (let ()
                                 (declare (not safe))
                                 (_%register!355339%_
                                  _%id355512%_
                                  _%$%g355519355647%_))))
                            (_%__kont362070362071%_
                             (lambda (_%$%g355529355598%_)
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%id355512%_))
                                   '#f
                                   (let* ((_%path355611%_
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-path-type)))
                                          (_%result355615%_
                                           (let ((__tmp362775
                                                  (lambda ()
                                                    (let ((__tmp362776
                                                           (lambda ()
                                                             (let ()
                                                               (##fast-call
                                                                gxc#compile-e__1
                                                                _%self355327%_
                                                                _%$%g355529355598%_)))))
                                                      (##fast-call
                                                       call-with-parameters__1
                                                       __tmp362776
                                                       gxc#current-compile-path-type
                                                       _%path355611%_)))))
                                             (##fast-call
                                              make-promise
                                              __tmp362775))))
                                     (let ((__tmp362777
                                            (cons (cons (let ()
                                                          (##fast-call
                                                           gxc#identifier-symbol
                                                           _%id355512%_))
                                                        _%result355615%_)
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self355327%_
                                                     'helpers)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self355327%_
                                        'helpers
                                        __tmp362777))
                                     (let ((__tmp362778
                                            (cons _%id355512%_
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self355327%_
                                                     'protected)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self355327%_
                                        'protected
                                        __tmp362778))
                                     '#t))))
                            (_%__kont362072362073%_
                             (lambda ()
                               (let* ((_%self355550%_ _%self355327%_)
                                      (_%expr355553%_ _%expr355513%_)
                                      (_%self355557%_ _%self355550%_))
                                 (gxc#__spine-independent?
                                  _%self355557%_
                                  _%expr355553%_)))))
                        (let ((_%__match362105362106%_
                               (lambda (_%$%e355530355574%_
                                        _%$%hd355531355577%_
                                        _%$%tl355532355579%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd355531355577%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl355532355579%_))
                                         (let ((_%$%e355533355582%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl355532355579%_))))
                                           (let ((_%$%tl355535355587%_
                                                  (##cdr _%$%e355533355582%_))
                                                 (_%$%hd355534355585%_
                                                  (##car _%$%e355533355582%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl355535355587%_))
                                                 (let ((_%$%e355536355590%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl355535355587%_))))
                                                   (let ((_%$%tl355538355595%_
                                                          (##cdr _%$%e355536355590%_))
                                                         (_%$%hd355537355593%_
                                                          (##car _%$%e355536355590%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl355538355595%_))
                                                         (_%__kont362070362071%_
                                                          _%$%hd355537355593%_)
                                                         (_%__kont362072362073%_))))
                                                 (_%__kont362072362073%_))))
                                         (_%__kont362072362073%_))
                                     (_%__kont362072362073%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx362066362067%_))
                              (let ((_%$%e355520355623%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx362066362067%_))))
                                (let ((_%$%tl355522355628%_
                                       (##cdr _%$%e355520355623%_))
                                      (_%$%hd355521355626%_
                                       (##car _%$%e355520355623%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd355521355626%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin-annotation
                                             _%$%hd355521355626%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl355522355628%_))
                                              (let ((_%$%e355523355631%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl355522355628%_))))
                                                (let ((_%$%tl355525355636%_
                                                       (##cdr _%$%e355523355631%_))
                                                      (_%$%hd355524355634%_
                                                       (##car _%$%e355523355631%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl355525355636%_))
                                                      (let ((_%$%e355526355639%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl355525355636%_))))
                                                        (let ((_%$%tl355528355644%_
                                                               (##cdr _%$%e355526355639%_))
                                                              (_%$%hd355527355642%_
                                                               (##car _%$%e355526355639%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl355528355644%_))
                      (_%__kont362068362069%_ _%$%hd355527355642%_)
                      (_%__kont362072362073%_))))
              (_%__kont362072362073%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont362072362073%_))
                                          (_%__match362105362106%_
                                           _%$%e355520355623%_
                                           _%$%hd355521355626%_
                                           _%$%tl355522355628%_))
                                      (_%__kont362072362073%_))))
                              (_%__kont362072362073%_))))))))
          (let* ((_%__stx362124362125%_ _%stx355318%_)
                 (_%$%g355342355380%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx362124362125%_)))))
            (let ((_%__kont362126362127%_
                   (lambda (_%$%g355344355464%_
                            _%$%g355345355465%_
                            _%$%g355346355466%_)
                     (if (let ((__tmp362779
                                (let ((__tmp362780
                                       (lambda (_%$%g355487355490%_
                                                _%$%g355488355492%_)
                                         (cons _%$%g355487355490%_
                                               _%$%g355488355492%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp362780
                                   '()
                                   _%$%g355346355466%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp362779))
                         (if (let ((__tmp362783
                                    (let ((__tmp362784
                                           (lambda (_%$%g355494355497%_
                                                    _%$%g355495355499%_)
                                             (cons _%$%g355494355497%_
                                                   _%$%g355495355499%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp362784
                                       '()
                                       _%$%g355346355466%_)))
                                   (__tmp362781
                                    (let ((__tmp362782
                                           (lambda (_%$%g355501355504%_
                                                    _%$%g355502355506%_)
                                             (cons _%$%g355501355504%_
                                                   _%$%g355502355506%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp362782
                                       '()
                                       _%$%g355345355465%_))))
                               (##fast-call
                                andmap__1
                                _%register!355339%_
                                __tmp362783
                                __tmp362781))
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self355327%_
                                _%$%g355344355464%_))
                             '#f)
                         '#f)))
                  (_%__kont362130362131%_ (lambda () '#f)))
              (let ((_%__match362151362152%_
                     (lambda (_%$%e355347355392%_
                              _%$%hd355348355395%_
                              _%$%tl355349355397%_
                              _%$%e355350355400%_
                              _%$%hd355351355403%_
                              _%$%tl355352355405%_
                              _%__splice362128362129%_
                              _%$%target355353355408%_
                              _%$%tl355355355410%_)
                       (letrec ((_%$%loop355356355413%_
                                 (lambda (_%$%hd355354355416%_
                                          _%$%value355360355418%_
                                          _%$%id355361355419%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd355354355416%_))
                                       (let ((_%$%e355357355421%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd355354355416%_))))
                                         (let ((_%$%lp-tl355359355426%_
                                                (##cdr _%$%e355357355421%_))
                                               (_%$%lp-hd355358355424%_
                                                (##car _%$%e355357355421%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%lp-hd355358355424%_))
                                               (let ((_%$%e355364355429%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%lp-hd355358355424%_))))
                                                 (let ((_%$%tl355366355434%_
                                                        (##cdr _%$%e355364355429%_))
                                                       (_%$%hd355365355432%_
                                                        (##car _%$%e355364355429%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd355365355432%_))
                                                       (let ((_%$%e355367355437%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd355365355432%_))))
                 (let ((_%$%tl355369355442%_ (##cdr _%$%e355367355437%_))
                       (_%$%hd355368355440%_ (##car _%$%e355367355437%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl355369355442%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl355366355434%_))
                           (let ((_%$%e355370355445%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl355366355434%_))))
                             (let ((_%$%tl355372355450%_
                                    (##cdr _%$%e355370355445%_))
                                   (_%$%hd355371355448%_
                                    (##car _%$%e355370355445%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl355372355450%_))
                                   (let ((__tmp362786
                                          (cons _%$%hd355371355448%_
                                                _%$%value355360355418%_))
                                         (__tmp362785
                                          (cons _%$%hd355368355440%_
                                                _%$%id355361355419%_)))
                                     (declare (not safe))
                                     (_%$%loop355356355413%_
                                      _%$%lp-tl355359355426%_
                                      __tmp362786
                                      __tmp362785))
                                   (_%__kont362130362131%_))))
                           (_%__kont362130362131%_))
                       (_%__kont362130362131%_))))
               (_%__kont362130362131%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont362130362131%_))))
                                       (let ((_%$%id355363355454%_
                                              (reverse _%$%id355361355419%_))
                                             (_%$%value355362355453%_
                                              (reverse _%$%value355360355418%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl355352355405%_))
                                             (let ((_%$%e355373355456%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl355352355405%_))))
                                               (let ((_%$%tl355375355461%_
                                                      (##cdr _%$%e355373355456%_))
                                                     (_%$%hd355374355459%_
                                                      (##car _%$%e355373355456%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl355375355461%_))
                                                     (_%__kont362126362127%_
                                                      _%$%hd355374355459%_
                                                      _%$%value355362355453%_
                                                      _%$%id355363355454%_)
                                                     (_%__kont362130362131%_))))
                                             (_%__kont362130362131%_)))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop355356355413%_
                            _%$%target355353355408%_
                            '()
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx362124362125%_))
                    (let ((_%$%e355347355392%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx362124362125%_))))
                      (let ((_%$%tl355349355397%_ (##cdr _%$%e355347355392%_))
                            (_%$%hd355348355395%_ (##car _%$%e355347355392%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl355349355397%_))
                            (let ((_%$%e355350355400%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl355349355397%_))))
                              (let ((_%$%tl355352355405%_
                                     (##cdr _%$%e355350355400%_))
                                    (_%$%hd355351355403%_
                                     (##car _%$%e355350355400%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd355351355403%_))
                                    (let ((_%__splice362128362129%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd355351355403%_
                                              '0))))
                                      (let ((_%$%tl355355355410%_
                                             (##vector-ref
                                              _%__splice362128362129%_
                                              '1))
                                            (_%$%target355353355408%_
                                             (##vector-ref
                                              _%__splice362128362129%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl355355355410%_))
                                            (_%__match362151362152%_
                                             _%$%e355347355392%_
                                             _%$%hd355348355395%_
                                             _%$%tl355349355397%_
                                             _%$%e355350355400%_
                                             _%$%hd355351355403%_
                                             _%$%tl355352355405%_
                                             _%__splice362128362129%_
                                             _%$%target355353355408%_
                                             _%$%tl355355355410%_)
                                            (_%__kont362130362131%_))))
                                    (_%__kont362130362131%_))))
                            (_%__kont362130362131%_))))
                    (_%__kont362130362131%_)))))))))
  (define gxc#spine-builder-let%
    (lambda (_%self355295%_ _%stx355296%_)
      (let ((_%self355305%_ _%self355295%_))
        (gxc#__spine-builder-let% _%self355305%_ _%stx355296%_))))
  (define gxc#spine-builder-if%
    (lambda (_%self355159%_ _%stx355160%_)
      (letrec ((_%check355162%_
                (lambda (_%arm355288%_ _%path355289%_)
                  (let ((_%$e355291%_ (not _%path355289%_)))
                    (if _%$e355291%_
                        _%$e355291%_
                        (let ((__tmp362787
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self355159%_
                                    _%arm355288%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp362787
                           gxc#current-compile-path-type
                           _%path355289%_)))))))
        (let* ((_%$%g355164355185%_
                (lambda (_%$%g355165355182%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g355165355182%_))))
               (_%$%g355163355285%_
                (lambda (_%$%g355165355188%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g355165355188%_))
                      (let ((_%$%e355169355190%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g355165355188%_))))
                        (let ((_%$%hd355170355193%_
                               (##car _%$%e355169355190%_))
                              (_%$%tl355171355195%_
                               (##cdr _%$%e355169355190%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl355171355195%_))
                              (let ((_%$%e355172355198%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl355171355195%_))))
                                (let ((_%$%hd355173355201%_
                                       (##car _%$%e355172355198%_))
                                      (_%$%tl355174355203%_
                                       (##cdr _%$%e355172355198%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl355174355203%_))
                                      (let ((_%$%e355175355206%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl355174355203%_))))
                                        (let ((_%$%hd355176355209%_
                                               (##car _%$%e355175355206%_))
                                              (_%$%tl355177355211%_
                                               (##cdr _%$%e355175355206%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl355177355211%_))
                                              (let ((_%$%e355178355214%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl355177355211%_))))
                                                (let ((_%$%hd355179355217%_
                                                       (##car _%$%e355178355214%_))
                                                      (_%$%tl355180355219%_
                                                       (##cdr _%$%e355178355214%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl355180355219%_))
                                                      (if (let* ((_%self355243%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self355159%_)
                         (_%expr355246%_ _%$%hd355173355201%_)
                         (_%self355250%_ _%self355243%_))
                    (gxc#__spine-independent? _%self355250%_ _%expr355246%_))
                  (let ((_g362788_
                         (let* ((_%test355258%_ _%$%hd355173355201%_)
                                (_%path355261%_
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-path-type)))
                                (_%path355275%_
                                 (let ((_%val355265%_ _%path355261%_))
                                   (if (or (not _%val355265%_)
                                           (let ()
                                             (##fast-call
                                              list-of?__1
                                              true
                                              _%val355265%_)))
                                       _%val355265%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (__raise-contract-violation
                                            'gerbil/compiler/optimize-loop
                                            '((lambda (val)
                                                (or (not val)
                                                    ((lambda (val)
                                                       (and (true val)
                                                            (list-of?
                                                             true
                                                             val)))
                                                     val)))
                                              val)
                                            _%val355265%_))
                                         '#!void)))))
                           (##fast-call
                            gxc#__expression-flow-split
                            _%test355258%_
                            _%path355275%_))))
                    (begin
                      #!void
                      (let ((_%then355282%_ (##values-ref _g362788_ 0))
                            (_%else355283%_ (##values-ref _g362788_ 1)))
                        (if (let ()
                              (declare (not safe))
                              (_%check355162%_
                               _%$%hd355176355209%_
                               _%then355282%_))
                            (let ()
                              (declare (not safe))
                              (_%check355162%_
                               _%$%hd355179355217%_
                               _%else355283%_))
                            '#f))))
                  '#f)
              (let ()
                (declare (not safe))
                (_%$%g355164355185%_ _%$%g355165355188%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g355164355185%_
                                                 _%$%g355165355188%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g355164355185%_
                                         _%$%g355165355188%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g355164355185%_ _%$%g355165355188%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g355164355185%_ _%$%g355165355188%_))))))
          (declare (not safe))
          (_%$%g355163355285%_ _%stx355160%_)))))
  (define gxc#__spine-builder-ref%
    (lambda (_%self355088%_ _%stx355089%_)
      (let* ((_%self355098%_ _%self355088%_)
             (_%$%g355110355123%_
              (lambda (_%$%g355111355120%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g355111355120%_))))
             (_%$%g355109355156%_
              (lambda (_%$%g355111355126%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g355111355126%_))
                    (let ((_%$%e355113355128%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g355111355126%_))))
                      (let ((_%$%hd355114355131%_ (##car _%$%e355113355128%_))
                            (_%$%tl355115355133%_ (##cdr _%$%e355113355128%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl355115355133%_))
                            (let ((_%$%e355116355136%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl355115355133%_))))
                              (let ((_%$%hd355117355139%_
                                     (##car _%$%e355116355136%_))
                                    (_%$%tl355118355141%_
                                     (##cdr _%$%e355116355136%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl355118355141%_))
                                    (let ((__tmp362789
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self355098%_
                                              'acc))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       _%$%hd355117355139%_
                                       __tmp362789))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g355110355123%_
                                       _%$%g355111355126%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g355110355123%_ _%$%g355111355126%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g355110355123%_ _%$%g355111355126%_))))))
        (declare (not safe))
        (_%$%g355109355156%_ _%stx355089%_))))
  (define gxc#spine-builder-ref%
    (lambda (_%self355066%_ _%stx355067%_)
      (let ((_%self355076%_ _%self355066%_))
        (gxc#__spine-builder-ref% _%self355076%_ _%stx355067%_))))
  (define gxc#__spine-include!
    (lambda (_%self355039%_ _%type355040%_)
      (let* ((_%self355049%_ _%self355039%_)
             (_%prior355061%_
              (let ()
                (##fast-call unchecked-slot-ref _%self355049%_ 'result))))
        (if (##structure-instance-of? _%type355040%_ 'gxc#!application::t)
            (if (or (not _%prior355061%_)
                    (eq? (##structure-ref
                          _%prior355061%_
                          '2
                          gxc#!application::t
                          '#f)
                         (##unchecked-structure-ref
                          _%type355040%_
                          '2
                          '#f
                          '#f)))
                (begin
                  (let ((__tmp362790
                         (if _%prior355061%_
                             (let ((__tmp362793
                                    (##unchecked-structure-ref
                                     _%type355040%_
                                     '2
                                     '#f
                                     '#f))
                                   (__tmp362792
                                    (##unchecked-structure-ref
                                     _%type355040%_
                                     '3
                                     '#f
                                     '#f))
                                   (__tmp362791
                                    (map gxc#join-element-types
                                         (##structure-ref
                                          _%prior355061%_
                                          '4
                                          gxc#!application::t
                                          '#f)
                                         (##unchecked-structure-ref
                                          _%type355040%_
                                          '4
                                          '#f
                                          '#f))))
                               (##fast-call
                                gxc#application-type
                                __tmp362793
                                __tmp362792
                                __tmp362791))
                             _%type355040%_)))
                    (##fast-call
                     unchecked-slot-set!
                     _%self355049%_
                     'result
                     __tmp362790))
                  '#t)
                '#f)
            '#f))))
  (define gxc#spine-include!
    (lambda (_%self355017%_ _%type355018%_)
      (let ((_%self355027%_ _%self355017%_))
        (gxc#__spine-include! _%self355027%_ _%type355018%_))))
  (define gxc#__spine-builder-call%
    (lambda (_%self354337%_ _%stx354338%_)
      (let ((_%self354347%_ _%self354337%_))
        (letrec ((_%extension354359%_
                  (lambda (_%expr354819%_)
                    (let* ((_%__stx362154362155%_ _%expr354819%_)
                           (_%$%g354823354857%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx362154362155%_)))))
                      (let ((_%__kont362156362157%_
                             (lambda (_%$%g354825355003%_)
                               (if (let ((__tmp362794
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self354347%_
                                             'acc))))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g354825355003%_
                                      __tmp362794))
                                   (let ((__tmp362795
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self354347%_
                                             'seed))))
                                     (##fast-call
                                      gxc#apply-basic-expression-type
                                      __tmp362795))
                                   '#f)))
                            (_%__kont362158362159%_
                             (lambda (_%$%g354832354917%_
                                      _%$%g354833354918%_
                                      _%$%g354834354919%_)
                               (let ((_%$%_354941354943%_
                                      (not (let ((__tmp362796
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self354347%_
                                                     'loop))))
                                             (##fast-call
                                              gxc#compile-free-identifier=?
                                              _%$%g354834354919%_
                                              __tmp362796)))))
                                 (if _%$%_354941354943%_
                                     (let* ((_%_354945%_ _%$%_354941354943%_)
                                            (_%$%_354946354965%_
                                             (let* ((_%self354948%_
                                                     _%self354347%_)
                                                    (_%expr354951%_
                                                     _%$%g354833354918%_)
                                                    (_%self354955%_
                                                     _%self354948%_))
                                               (gxc#__spine-independent?
                                                _%self354955%_
                                                _%expr354951%_))))
                                       (if _%$%_354946354965%_
                                           (let* ((_%_354967%_
                                                   _%$%_354946354965%_)
                                                  (_%$%tail354968354970%_
                                                   _%$%g354832354917%_))
                                             (if _%$%tail354968354970%_
                                                 (let* ((_%tail354972%_
                                                         _%$%tail354968354970%_)
                                                        (_%$%rest354973354975%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%extension354359%_
                                                            _%tail354972%_))))
                                                   (if _%$%rest354973354975%_
                                                       (let ((_%rest354977%_
                                                              _%$%rest354973354975%_))
                                                         (let ((__tmp362799
                                                                (cons _%$%g354833354918%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%tail354972%_ '())))
                       (__tmp362797
                        (lambda (_%field354980%_)
                          (if (eq? _%field354980%_ _%tail354972%_)
                              _%rest354977%_
                              (let ((__tmp362798
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self354347%_
                                        'element-type))))
                                (declare (not safe))
                                (__tmp362798 _%field354980%_))))))
                   (##fast-call
                    gxc#fresh-product-type__%
                    _%$%g354834354919%_
                    __tmp362799
                    __tmp362797)))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))
                                     '#f))))
                            (_%__kont362160362161%_ (lambda () '#f)))
                        (let ((_%__match362187362188%_
                               (lambda (_%$%e354835354869%_
                                        _%$%hd354836354872%_
                                        _%$%tl354837354874%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd354836354872%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl354837354874%_))
                                         (let ((_%$%e354838354877%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl354837354874%_))))
                                           (let ((_%$%tl354840354882%_
                                                  (##cdr _%$%e354838354877%_))
                                                 (_%$%hd354839354880%_
                                                  (##car _%$%e354838354877%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd354839354880%_))
                                                 (let ((_%$%e354841354885%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd354839354880%_))))
                                                   (let ((_%$%tl354843354890%_
                                                          (##cdr _%$%e354841354885%_))
                                                         (_%$%hd354842354888%_
                                                          (##car _%$%e354841354885%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd354842354888%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd354842354888%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl354843354890%_))
                         (let ((_%$%e354844354893%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl354843354890%_))))
                           (let ((_%$%tl354846354898%_
                                  (##cdr _%$%e354844354893%_))
                                 (_%$%hd354845354896%_
                                  (##car _%$%e354844354893%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl354846354898%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl354840354882%_))
                                     (let ((_%$%e354847354901%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl354840354882%_))))
                                       (let ((_%$%tl354849354906%_
                                              (##cdr _%$%e354847354901%_))
                                             (_%$%hd354848354904%_
                                              (##car _%$%e354847354901%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl354849354906%_))
                                             (let ((_%$%e354850354909%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl354849354906%_))))
                                               (let ((_%$%tl354852354914%_
                                                      (##cdr _%$%e354850354909%_))
                                                     (_%$%hd354851354912%_
                                                      (##car _%$%e354850354909%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl354852354914%_))
                                                     (_%__kont362158362159%_
                                                      _%$%hd354851354912%_
                                                      _%$%hd354848354904%_
                                                      _%$%hd354845354896%_)
                                                     (_%__kont362160362161%_))))
                                             (_%__kont362160362161%_))))
                                     (_%__kont362160362161%_))
                                 (_%__kont362160362161%_))))
                         (_%__kont362160362161%_))
                     (_%__kont362160362161%_))
                 (_%__kont362160362161%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont362160362161%_))))
                                         (_%__kont362160362161%_))
                                     (_%__kont362160362161%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx362154362155%_))
                              (let ((_%$%e354826354987%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx362154362155%_))))
                                (let ((_%$%tl354828354992%_
                                       (##cdr _%$%e354826354987%_))
                                      (_%$%hd354827354990%_
                                       (##car _%$%e354826354987%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd354827354990%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd354827354990%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl354828354992%_))
                                              (let ((_%$%e354829354995%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl354828354992%_))))
                                                (let ((_%$%tl354831355000%_
                                                       (##cdr _%$%e354829354995%_))
                                                      (_%$%hd354830354998%_
                                                       (##car _%$%e354829354995%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl354831355000%_))
                                                      (_%__kont362156362157%_
                                                       _%$%hd354830354998%_)
                                                      (_%__kont362160362161%_))))
                                              (_%__kont362160362161%_))
                                          (_%__match362187362188%_
                                           _%$%e354826354987%_
                                           _%$%hd354827354990%_
                                           _%$%tl354828354992%_))
                                      (_%__kont362160362161%_))))
                              (_%__kont362160362161%_)))))))
                 (_%step?354360%_
                  (lambda (_%arg354662%_)
                    (let* ((_%__stx362230362231%_ _%arg354662%_)
                           (_%$%g354666354691%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx362230362231%_)))))
                      (let ((_%__kont362232362233%_
                             (lambda ()
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self354347%_
                                  _%arg354662%_))))
                            (_%__kont362234362235%_
                             (lambda (_%$%g354674354778%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self354347%_
                                  _%arg354662%_))))
                            (_%__kont362236362237%_
                             (lambda ()
                               (let ((_%$%product354697354699%_
                                      (let ()
                                        (declare (not safe))
                                        (_%extension354359%_ _%arg354662%_))))
                                 (if _%$%product354697354699%_
                                     (let* ((_%product354701%_
                                             _%$%product354697354699%_)
                                            (_%$%family354702354712%_
                                             (let ((_%$e354704%_
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self354347%_
                                                       'family))))
                                               (if _%$e354704%_
                                                   _%$e354704%_
                                                   (let ((_%$%rule354706354708%_
                                                          (let ((__tmp362800
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##structure-ref
                          _%product354701%_
                          '2
                          gxc#!application::t
                          '#f)))
                    (##fast-call
                     gxc#structural-rule
                     __tmp362800
                     'spine-extension))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$%rule354706354708%_
                                                         (let ((_%rule354710%_
                                                                _%$%rule354706354708%_))
                                                           (car _%rule354710%_))
                                                         '#f))))))
                                       (if _%$%family354702354712%_
                                           (let* ((_%family354714%_
                                                   _%$%family354702354712%_)
                                                  (_%self354717%_
                                                   _%self354347%_)
                                                  (_%type354720%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-view
                                                      _%arg354662%_
                                                      _%product354701%_
                                                      _%family354714%_)))
                                                  (_%self354724%_
                                                   _%self354717%_))
                                             (gxc#__spine-include!
                                              _%self354724%_
                                              _%type354720%_))
                                           '#f))
                                     '#f)))))
                        (let* ((_%__match362289362290%_
                                (lambda (_%$%e354675354746%_
                                         _%$%hd354676354749%_
                                         _%$%tl354677354751%_
                                         _%$%e354678354754%_
                                         _%$%hd354679354757%_
                                         _%$%tl354680354759%_
                                         _%$%e354681354762%_
                                         _%$%hd354682354765%_
                                         _%$%tl354683354767%_
                                         _%$%e354684354770%_
                                         _%$%hd354685354773%_
                                         _%$%tl354686354775%_)
                                  (let ((_%$%g354674354778%_
                                         _%$%hd354685354773%_))
                                    (if (let ((__tmp362801
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self354347%_
                                                  'loop))))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%g354674354778%_
                                           __tmp362801))
                                        (_%__kont362234362235%_
                                         _%$%g354674354778%_)
                                        (_%__kont362236362237%_)))))
                               (_%__match362263362264%_
                                (lambda (_%$%e354675354746%_
                                         _%$%hd354676354749%_
                                         _%$%tl354677354751%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#call
                                         _%$%hd354676354749%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl354677354751%_))
                                          (let ((_%$%e354678354754%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl354677354751%_))))
                                            (let ((_%$%tl354680354759%_
                                                   (##cdr _%$%e354678354754%_))
                                                  (_%$%hd354679354757%_
                                                   (##car _%$%e354678354754%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd354679354757%_))
                                                  (let ((_%$%e354681354762%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd354679354757%_))))
                                                    (let ((_%$%tl354683354767%_
                                                           (##cdr _%$%e354681354762%_))
                                                          (_%$%hd354682354765%_
                                                           (##car _%$%e354681354762%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd354682354765%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#ref
                         _%$%hd354682354765%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl354683354767%_))
                          (let ((_%$%e354684354770%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl354683354767%_))))
                            (let ((_%$%tl354686354775%_
                                   (##cdr _%$%e354684354770%_))
                                  (_%$%hd354685354773%_
                                   (##car _%$%e354684354770%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl354686354775%_))
                                  (_%__match362289362290%_
                                   _%$%e354675354746%_
                                   _%$%hd354676354749%_
                                   _%$%tl354677354751%_
                                   _%$%e354678354754%_
                                   _%$%hd354679354757%_
                                   _%$%tl354680354759%_
                                   _%$%e354681354762%_
                                   _%$%hd354682354765%_
                                   _%$%tl354683354767%_
                                   _%$%e354684354770%_
                                   _%$%hd354685354773%_
                                   _%$%tl354686354775%_)
                                  (_%__kont362236362237%_))))
                          (_%__kont362236362237%_))
                      (_%__kont362236362237%_))
                  (_%__kont362236362237%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont362236362237%_))))
                                          (_%__kont362236362237%_))
                                      (_%__kont362236362237%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx362230362231%_))
                              (let ((_%$%e354668354798%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx362230362231%_))))
                                (let ((_%$%tl354670354803%_
                                       (##cdr _%$%e354668354798%_))
                                      (_%$%hd354669354801%_
                                       (##car _%$%e354668354798%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd354669354801%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd354669354801%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl354670354803%_))
                                              (let ((_%$%e354671354806%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl354670354803%_))))
                                                (let ((_%$%tl354673354811%_
                                                       (##cdr _%$%e354671354806%_))
                                                      (_%$%hd354672354809%_
                                                       (##car _%$%e354671354806%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl354673354811%_))
                                                      (_%__kont362232362233%_)
                                                      (_%__kont362236362237%_))))
                                              (_%__kont362236362237%_))
                                          (_%__match362263362264%_
                                           _%$%e354668354798%_
                                           _%$%hd354669354801%_
                                           _%$%tl354670354803%_))
                                      (_%__kont362236362237%_))))
                              (_%__kont362236362237%_))))))))
          (let* ((_%__stx362326362327%_ _%stx354338%_)
                 (_%$%g354363354383%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx362326362327%_)))))
            (let ((_%__kont362328362329%_
                   (lambda (_%$%g354365354427%_ _%$%g354366354428%_)
                     (let ((_%args354447%_ _%$%g354365354427%_))
                       (if (let ((__tmp362802
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self354347%_
                                     'loop))))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%g354366354428%_
                              __tmp362802))
                           (if (= (length _%args354447%_)
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self354347%_
                                     'arity)))
                               (let ((__tmp362804
                                      (lambda (_%arg354450%_ _%i354451%_)
                                        (if (= _%i354451%_
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self354347%_
                                                  'position)))
                                            (let ()
                                              (declare (not safe))
                                              (_%step?354360%_ _%arg354450%_))
                                            (let* ((_%self354453%_
                                                    _%self354347%_)
                                                   (_%expr354456%_
                                                    _%arg354450%_)
                                                   (_%self354460%_
                                                    _%self354453%_))
                                              (gxc#__spine-independent?
                                               _%self354460%_
                                               _%expr354456%_)))))
                                     (__tmp362803
                                      (iota (let ()
                                              (##fast-call
                                               unchecked-slot-ref
                                               _%self354347%_
                                               'arity)))))
                                 (##fast-call
                                  andmap__1
                                  __tmp362804
                                  _%args354447%_
                                  __tmp362803))
                               '#f)
                           (let ((_%$e354471%_
                                  (let ((__tmp362806
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g354366354428%_)))
                                        (__tmp362805
                                         (let ()
                                           (##fast-call
                                            unchecked-slot-ref
                                            _%self354347%_
                                            'helpers))))
                                    (##fast-call
                                     agetq__0
                                     __tmp362806
                                     __tmp362805))))
                             (if _%$e354471%_
                                 (let ((_%result354474%_ _%$e354471%_))
                                   (if (let ((__tmp362807
                                              (lambda (_%$%g354475354477%_)
                                                (let* ((_%self354480%_
                                                        _%self354347%_)
                                                       (_%expr354483%_
                                                        _%$%g354475354477%_)
                                                       (_%self354487%_
                                                        _%self354480%_))
                                                  (gxc#__spine-independent?
                                                   _%self354487%_
                                                   _%expr354483%_)))))
                                         (##fast-call
                                          andmap__0
                                          __tmp362807
                                          _%args354447%_))
                                       (force _%result354474%_)
                                       '#f))
                                 (if (##structure-instance-of?
                                      (let ()
                                        (##fast-call
                                         gxc#apply-basic-expression-type
                                         _%stx354338%_))
                                      'gxc#!abort::t)
                                     (let* ((_%self354498%_ _%self354347%_)
                                            (_%expr354501%_ _%stx354338%_)
                                            (_%self354505%_ _%self354498%_))
                                       (gxc#__spine-independent?
                                        _%self354505%_
                                        _%expr354501%_))
                                     (if (let ()
                                           (##fast-call
                                            gxc#mutable-binding?
                                            _%$%g354366354428%_))
                                         '#f
                                         (if (##fx= (length _%args354447%_) '1)
                                             (if (let* ((_%__stx362292362293%_
                                                         _%args354447%_)
                                                        (_%$%g354515354531%_
                                                         (lambda ()
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%__stx362292362293%_)))))
                                                   (let ((_%__kont362294362295%_
                                                          (lambda (_%$%g354517354567%_)
                                                            (let ((__tmp362808
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%self354347%_
                              'acc))))
                      (##fast-call
                       gxc#compile-free-identifier=?
                       _%$%g354517354567%_
                       __tmp362808))))
                 (_%__kont362296362297%_ (lambda () '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%__stx362292362293%_))
                                                         (let ((_%$%e354518354543%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%__stx362292362293%_))))
                   (let ((_%$%tl354520354548%_ (##cdr _%$%e354518354543%_))
                         (_%$%hd354519354546%_ (##car _%$%e354518354543%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd354519354546%_))
                         (let ((_%$%e354521354551%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd354519354546%_))))
                           (let ((_%$%tl354523354556%_
                                  (##cdr _%$%e354521354551%_))
                                 (_%$%hd354522354554%_
                                  (##car _%$%e354521354551%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#identifier?
                                    _%$%hd354522354554%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd354522354554%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl354523354556%_))
                                         (let ((_%$%e354524354559%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl354523354556%_))))
                                           (let ((_%$%tl354526354564%_
                                                  (##cdr _%$%e354524354559%_))
                                                 (_%$%hd354525354562%_
                                                  (##car _%$%e354524354559%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl354526354564%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl354520354548%_))
                                                     (_%__kont362294362295%_
                                                      _%$%hd354525354562%_)
                                                     (_%__kont362296362297%_))
                                                 (_%__kont362296362297%_))))
                                         (_%__kont362296362297%_))
                                     (_%__kont362296362297%_))
                                 (_%__kont362296362297%_))))
                         (_%__kont362296362297%_))))
                 (_%__kont362296362297%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((__tmp362809
                                                        (lambda (_%$%e354584354586%_)
                                                          (let* ((_%$%$%e354584354588354600%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%e354584354586%_)
                         (_%$%else354590354608%_ (lambda () '#f))
                         (_%$%K354592354639%_
                          (lambda (_%family354611%_)
                            (let ((_%$%shape354612354614%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%family354611%_
                                      'spine-shape))))
                              (if _%$%shape354612354614%_
                                  (let* ((_%shape354616%_
                                          _%$%shape354612354614%_)
                                         (_%self354618%_ _%self354347%_)
                                         (_%type354621%_
                                          (let ((__tmp362811
                                                 (let ((__tmp362812
                                                        (cadddr _%shape354616%_)))
                                                   (##fast-call
                                                    gxc#optimizer-resolve-class
                                                    _%stx354338%_
                                                    __tmp362812)))
                                                (__tmp362810
                                                 (cons (let ((__obj362503
                                                              (##structure
                                                               gxc#!abort::t
                                                               '#f)))
                                                         (let ()
                                                           (##fast-call
                                                            gxc#!abort:::init!
                                                            __obj362503))
                                                         __obj362503)
                                                       '())))
                                            (##fast-call
                                             gxc#application-type
                                             _%family354611%_
                                             __tmp362811
                                             __tmp362810)))
                                         (_%self354625%_ _%self354618%_))
                                    (gxc#__spine-include!
                                     _%self354625%_
                                     _%type354621%_))
                                  '#f)))))
                    (if (pair? _%$%$%e354584354588354600%_)
                        (let ((_%$%hd354593354642%_
                               (##car _%$%$%e354584354588354600%_))
                              (_%$%tl354594354644%_
                               (##cdr _%$%$%e354584354588354600%_)))
                          (if (##eq? _%$%hd354593354642%_ 'element-union)
                              (if (pair? _%$%tl354594354644%_)
                                  (let ((_%$%hd354595354647%_
                                         (##car _%$%tl354594354644%_))
                                        (_%$%tl354596354649%_
                                         (##cdr _%$%tl354594354644%_)))
                                    (let ((_%family354652%_
                                           _%$%hd354595354647%_))
                                      (if (pair? _%$%tl354596354649%_)
                                          (let ((_%$%hd354597354654%_
                                                 (##car _%$%tl354596354649%_))
                                                (_%$%tl354598354656%_
                                                 (##cdr _%$%tl354596354649%_)))
                                            (if (##eq? _%$%hd354597354654%_ '0)
                                                (if (null? _%$%tl354598354656%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K354592354639%_
                                                       _%family354652%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else354590354608%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else354590354608%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else354590354608%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else354590354608%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else354590354608%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else354590354608%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#apply-call-rule
                                                    _%$%g354366354428%_
                                                    'call-result
                                                    _%args354447%_
                                                    gxc#soft-operand-type
                                                    __tmp362809))
                                                 '#f)
                                             '#f)))))))))
                  (_%__kont362330362331%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx362326362327%_))
                  (let ((_%$%e354367354395%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx362326362327%_))))
                    (let ((_%$%tl354369354400%_ (##cdr _%$%e354367354395%_))
                          (_%$%hd354368354398%_ (##car _%$%e354367354395%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl354369354400%_))
                          (let ((_%$%e354370354403%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl354369354400%_))))
                            (let ((_%$%tl354372354408%_
                                   (##cdr _%$%e354370354403%_))
                                  (_%$%hd354371354406%_
                                   (##car _%$%e354370354403%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd354371354406%_))
                                  (let ((_%$%e354373354411%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd354371354406%_))))
                                    (let ((_%$%tl354375354416%_
                                           (##cdr _%$%e354373354411%_))
                                          (_%$%hd354374354414%_
                                           (##car _%$%e354373354411%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd354374354414%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#ref
                                                 _%$%hd354374354414%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl354375354416%_))
                                                  (let ((_%$%e354376354419%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl354375354416%_))))
                                                    (let ((_%$%tl354378354424%_
                                                           (##cdr _%$%e354376354419%_))
                                                          (_%$%hd354377354422%_
                                                           (##car _%$%e354376354419%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl354378354424%_))
                                                          (_%__kont362328362329%_
                                                           _%$%tl354372354408%_
                                                           _%$%hd354377354422%_)
                                                          (_%__kont362330362331%_))))
                                                  (_%__kont362330362331%_))
                                              (_%__kont362330362331%_))
                                          (_%__kont362330362331%_))))
                                  (_%__kont362330362331%_))))
                          (_%__kont362330362331%_))))
                  (_%__kont362330362331%_))))))))
  (define gxc#spine-builder-call%
    (lambda (_%self354315%_ _%stx354316%_)
      (let ((_%self354325%_ _%self354315%_))
        (gxc#__spine-builder-call% _%self354325%_ _%stx354316%_))))
  (define gxc#loop-spine-result
    (lambda (_%expr353864%_ _%family353865%_ _%element-type353866%_)
      (let* ((_%__stx362392362393%_ _%expr353864%_)
             (_%$%g353869353940%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx362392362393%_)))))
        (let ((_%__kont362394362395%_
               (lambda (_%$%g353871354108%_
                        _%$%g353872354109%_
                        _%$%g353873354110%_
                        _%$%g353874354111%_
                        _%$%g353875354112%_)
                 (let ((_%arity354182%_
                        (length (let ((__tmp362813
                                       (lambda (_%$%g354174354177%_
                                                _%$%g354175354179%_)
                                         (cons _%$%g354174354177%_
                                               _%$%g354175354179%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp362813
                                   '()
                                   _%$%g353874354111%_)))))
                   (let ((__tmp362819
                          (lambda (_%acc354184%_ _%seed354185%_ _%i354186%_)
                            (let* ((_%__stx362364362365%_ _%seed354185%_)
                                   (_%$%g354189354201%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx362364362365%_)))))
                              (let ((_%__kont362366362367%_
                                     (lambda ()
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%acc354184%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gxc#mutable-binding?
                                                  _%acc354184%_))
                                               '#f
                                               (begin
                                                 (force gxc#::spine-builder-bind-methods!)
                                                 (let ((_%pass354292%_
                                                        (let* ((_%loop354231%_
                                                                _%$%g353875354112%_)
                                                               (_%acc354234%_
                                                                _%acc354184%_)
                                                               (_%seed354237%_
                                                                _%seed354185%_)
                                                               (_%family354240%_
                                                                _%family353865%_)
                                                               (_%position354243%_
                                                                _%i354186%_)
                                                               (_%arity354246%_
                                                                _%arity354182%_)
                                                               (_%element-type354249%_
                                                                _%element-type353866%_)
                                                               (_%protected354252%_
                                                                (cons _%$%g353875354112%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%acc354184%_ '())))
                       (_%helpers354255%_ '())
                       (_%result354258%_ '#f)
                       (_%element-type354265%_
                        (let ((_%val354262%_ _%element-type354249%_))
                          (if (procedure? _%val354262%_)
                              _%val354262%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/compiler/optimize-loop
                                   '(procedure? val)
                                   _%val354262%_))
                                '#!void)))))
                  (gxc#__make-::spine-builder__%
                   '#f
                   _%loop354231%_
                   _%acc354234%_
                   _%position354243%_
                   _%arity354246%_
                   _%seed354237%_
                   _%family354240%_
                   _%element-type354265%_
                   _%helpers354255%_
                   _%protected354252%_
                   _%result354258%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%pass354292%_
                                                          _%$%g353873354110%_))
                                                       (let ()
                                                         (##fast-call
                                                          unchecked-slot-ref
                                                          _%pass354292%_
                                                          'result))
                                                       '#f))))
                                           '#f)))
                                    (_%__kont362368362369%_ (lambda () '#f)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%__stx362364362365%_))
                                    (let ((_%$%e354191354213%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%__stx362364362365%_))))
                                      (let ((_%$%tl354193354218%_
                                             (##cdr _%$%e354191354213%_))
                                            (_%$%hd354192354216%_
                                             (##car _%$%e354191354213%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd354192354216%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#quote
                                                   _%$%hd354192354216%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl354193354218%_))
                                                    (let ((_%$%e354194354221%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl354193354218%_))))
                                                      (let ((_%$%tl354196354226%_
                                                             (##cdr _%$%e354194354221%_))
                                                            (_%$%hd354195354224%_
                                                             (##car _%$%e354194354221%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%hd354195354224%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl354196354226%_))
                        (_%__kont362366362367%_)
                        (_%__kont362368362369%_))
                    (_%__kont362368362369%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont362368362369%_))
                                                (_%__kont362368362369%_))
                                            (_%__kont362368362369%_))))
                                    (_%__kont362368362369%_))))))
                         (__tmp362817
                          (let ((__tmp362818
                                 (lambda (_%$%g354297354300%_
                                          _%$%g354298354302%_)
                                   (cons _%$%g354297354300%_
                                         _%$%g354298354302%_))))
                            (##fast-call
                             foldr__0
                             __tmp362818
                             '()
                             _%$%g353874354111%_)))
                         (__tmp362815
                          (let ((__tmp362816
                                 (lambda (_%$%g354304354307%_
                                          _%$%g354305354309%_)
                                   (cons _%$%g354304354307%_
                                         _%$%g354305354309%_))))
                            (##fast-call
                             foldr__0
                             __tmp362816
                             '()
                             _%$%g353871354108%_)))
                         (__tmp362814 (##iota _%arity354182%_)))
                     (declare (not safe))
                     (ormap__2
                      __tmp362819
                      __tmp362817
                      __tmp362815
                      __tmp362814)))))
              (_%__kont362400362401%_ (lambda () '#f)))
          (let ((_%__match362483362484%_
                 (lambda (_%$%e353876353952%_
                          _%$%hd353877353955%_
                          _%$%tl353878353957%_
                          _%$%e353879353960%_
                          _%$%hd353880353963%_
                          _%$%tl353881353965%_
                          _%$%e353882353968%_
                          _%$%hd353883353971%_
                          _%$%tl353884353973%_
                          _%$%e353885353976%_
                          _%$%hd353886353979%_
                          _%$%tl353887353981%_
                          _%$%e353888353984%_
                          _%$%hd353889353987%_
                          _%$%tl353890353989%_
                          _%$%e353891353992%_
                          _%$%hd353892353995%_
                          _%$%tl353893353997%_
                          _%$%e353894354000%_
                          _%$%hd353895354003%_
                          _%$%tl353896354005%_
                          _%$%e353897354008%_
                          _%$%hd353898354011%_
                          _%$%tl353899354013%_
                          _%$%e353900354016%_
                          _%$%hd353901354019%_
                          _%$%tl353902354021%_
                          _%$%e353903354024%_
                          _%$%hd353904354027%_
                          _%$%tl353905354029%_
                          _%__splice362396362397%_
                          _%$%target353906354032%_
                          _%$%tl353908354034%_)
                   (letrec ((_%$%loop353909354037%_
                             (lambda (_%$%hd353907354040%_
                                      _%$%formal353913354042%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd353907354040%_))
                                   (let ((_%$%e353910354044%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd353907354040%_))))
                                     (let ((_%$%lp-tl353912354049%_
                                            (##cdr _%$%e353910354044%_))
                                           (_%$%lp-hd353911354047%_
                                            (##car _%$%e353910354044%_)))
                                       (let ((__tmp362820
                                              (cons _%$%lp-hd353911354047%_
                                                    _%$%formal353913354042%_)))
                                         (declare (not safe))
                                         (_%$%loop353909354037%_
                                          _%$%lp-tl353912354049%_
                                          __tmp362820))))
                                   (let ((_%$%formal353914354052%_
                                          (reverse _%$%formal353913354042%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl353905354029%_))
                                         (let ((_%$%e353915354054%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl353905354029%_))))
                                           (let ((_%$%tl353917354059%_
                                                  (##cdr _%$%e353915354054%_))
                                                 (_%$%hd353916354057%_
                                                  (##car _%$%e353915354054%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl353917354059%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl353899354013%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl353890353989%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl353887353981%_))
                                                             (let ((_%$%e353918354062%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl353887353981%_))))
                       (let ((_%$%tl353920354067%_ (##cdr _%$%e353918354062%_))
                             (_%$%hd353919354065%_
                              (##car _%$%e353918354062%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd353919354065%_))
                             (let ((_%$%e353921354070%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd353919354065%_))))
                               (let ((_%$%tl353923354075%_
                                      (##cdr _%$%e353921354070%_))
                                     (_%$%hd353922354073%_
                                      (##car _%$%e353921354070%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd353922354073%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd353922354073%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl353923354075%_))
                                             (let ((_%$%e353924354078%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl353923354075%_))))
                                               (let ((_%$%tl353926354083%_
                                                      (##cdr _%$%e353924354078%_))
                                                     (_%$%hd353925354081%_
                                                      (##car _%$%e353924354078%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl353926354083%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl353920354067%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl353881353965%_))
                                                             (let ((_%__splice362398362399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl353881353965%_
                               '0))))
                       (let ((_%$%tl353929354088%_
                              (##vector-ref _%__splice362398362399%_ '1))
                             (_%$%target353927354086%_
                              (##vector-ref _%__splice362398362399%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl353929354088%_))
                             (letrec ((_%$%loop353930354091%_
                                       (lambda (_%$%hd353928354094%_
                                                _%$%init353934354096%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd353928354094%_))
                                             (let ((_%$%e353931354098%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd353928354094%_))))
                                               (let ((_%$%lp-tl353933354103%_
                                                      (##cdr _%$%e353931354098%_))
                                                     (_%$%lp-hd353932354101%_
                                                      (##car _%$%e353931354098%_)))
                                                 (let ((__tmp362821
                                                        (cons _%$%lp-hd353932354101%_
                                                              _%$%init353934354096%_)))
                                                   (declare (not safe))
                                                   (_%$%loop353930354091%_
                                                    _%$%lp-tl353933354103%_
                                                    __tmp362821))))
                                             (let ((_%$%init353935354106%_
                                                    (reverse _%$%init353934354096%_)))
                                               (let ((_%$%g353871354108%_
                                                      _%$%init353935354106%_)
                                                     (_%$%g353872354109%_
                                                      _%$%hd353925354081%_)
                                                     (_%$%g353873354110%_
                                                      _%$%hd353916354057%_)
                                                     (_%$%g353874354111%_
                                                      _%$%formal353914354052%_)
                                                     (_%$%g353875354112%_
                                                      _%$%hd353895354003%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g353875354112%_
                                                             _%$%g353872354109%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g353875354112%_))
                      '#f
                      (##fx= (length (let ((__tmp362822
                                            (lambda (_%$%g354160354163%_
                                                     _%$%g354161354165%_)
                                              (cons _%$%g354160354163%_
                                                    _%$%g354161354165%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp362822
                                        '()
                                        _%$%g353874354111%_)))
                             (length (let ((__tmp362823
                                            (lambda (_%$%g354167354170%_
                                                     _%$%g354168354172%_)
                                              (cons _%$%g354167354170%_
                                                    _%$%g354168354172%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp362823
                                        '()
                                        _%$%g353871354108%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont362394362395%_
                                                      _%$%g353871354108%_
                                                      _%$%g353872354109%_
                                                      _%$%g353873354110%_
                                                      _%$%g353874354111%_
                                                      _%$%g353875354112%_)
                                                     (_%__kont362400362401%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop353930354091%_
                                  _%$%target353927354086%_
                                  '())))
                             (_%__kont362400362401%_))))
                     (_%__kont362400362401%_))
                 (_%__kont362400362401%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont362400362401%_))))
                                             (_%__kont362400362401%_))
                                         (_%__kont362400362401%_))
                                     (_%__kont362400362401%_))))
                             (_%__kont362400362401%_))))
                     (_%__kont362400362401%_))
                 (_%__kont362400362401%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont362400362401%_))
                                                 (_%__kont362400362401%_))))
                                         (_%__kont362400362401%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop353909354037%_
                        _%$%target353906354032%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx362392362393%_))
                (let ((_%$%e353876353952%_
                       (let () (##fast-call gx#stx-e _%__stx362392362393%_))))
                  (let ((_%$%tl353878353957%_ (##cdr _%$%e353876353952%_))
                        (_%$%hd353877353955%_ (##car _%$%e353876353952%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd353877353955%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd353877353955%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl353878353957%_))
                                (let ((_%$%e353879353960%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl353878353957%_))))
                                  (let ((_%$%tl353881353965%_
                                         (##cdr _%$%e353879353960%_))
                                        (_%$%hd353880353963%_
                                         (##car _%$%e353879353960%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd353880353963%_))
                                        (let ((_%$%e353882353968%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd353880353963%_))))
                                          (let ((_%$%tl353884353973%_
                                                 (##cdr _%$%e353882353968%_))
                                                (_%$%hd353883353971%_
                                                 (##car _%$%e353882353968%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd353883353971%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd353883353971%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl353884353973%_))
                                                        (let ((_%$%e353885353976%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl353884353973%_))))
                  (let ((_%$%tl353887353981%_ (##cdr _%$%e353885353976%_))
                        (_%$%hd353886353979%_ (##car _%$%e353885353976%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd353886353979%_))
                        (let ((_%$%e353888353984%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd353886353979%_))))
                          (let ((_%$%tl353890353989%_
                                 (##cdr _%$%e353888353984%_))
                                (_%$%hd353889353987%_
                                 (##car _%$%e353888353984%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd353889353987%_))
                                (let ((_%$%e353891353992%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd353889353987%_))))
                                  (let ((_%$%tl353893353997%_
                                         (##cdr _%$%e353891353992%_))
                                        (_%$%hd353892353995%_
                                         (##car _%$%e353891353992%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd353892353995%_))
                                        (let ((_%$%e353894354000%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd353892353995%_))))
                                          (let ((_%$%tl353896354005%_
                                                 (##cdr _%$%e353894354000%_))
                                                (_%$%hd353895354003%_
                                                 (##car _%$%e353894354000%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl353896354005%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl353893353997%_))
                                                    (let ((_%$%e353897354008%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl353893353997%_))))
                                                      (let ((_%$%tl353899354013%_
                                                             (##cdr _%$%e353897354008%_))
                                                            (_%$%hd353898354011%_
                                                             (##car _%$%e353897354008%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd353898354011%_))
                                                            (let ((_%$%e353900354016%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd353898354011%_))))
                      (let ((_%$%tl353902354021%_ (##cdr _%$%e353900354016%_))
                            (_%$%hd353901354019%_ (##car _%$%e353900354016%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd353901354019%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd353901354019%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl353902354021%_))
                                    (let ((_%$%e353903354024%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl353902354021%_))))
                                      (let ((_%$%tl353905354029%_
                                             (##cdr _%$%e353903354024%_))
                                            (_%$%hd353904354027%_
                                             (##car _%$%e353903354024%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd353904354027%_))
                                            (let ((_%__splice362396362397%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd353904354027%_
                                                      '0))))
                                              (let ((_%$%tl353908354034%_
                                                     (##vector-ref
                                                      _%__splice362396362397%_
                                                      '1))
                                                    (_%$%target353906354032%_
                                                     (##vector-ref
                                                      _%__splice362396362397%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl353908354034%_))
                                                    (_%__match362483362484%_
                                                     _%$%e353876353952%_
                                                     _%$%hd353877353955%_
                                                     _%$%tl353878353957%_
                                                     _%$%e353879353960%_
                                                     _%$%hd353880353963%_
                                                     _%$%tl353881353965%_
                                                     _%$%e353882353968%_
                                                     _%$%hd353883353971%_
                                                     _%$%tl353884353973%_
                                                     _%$%e353885353976%_
                                                     _%$%hd353886353979%_
                                                     _%$%tl353887353981%_
                                                     _%$%e353888353984%_
                                                     _%$%hd353889353987%_
                                                     _%$%tl353890353989%_
                                                     _%$%e353891353992%_
                                                     _%$%hd353892353995%_
                                                     _%$%tl353893353997%_
                                                     _%$%e353894354000%_
                                                     _%$%hd353895354003%_
                                                     _%$%tl353896354005%_
                                                     _%$%e353897354008%_
                                                     _%$%hd353898354011%_
                                                     _%$%tl353899354013%_
                                                     _%$%e353900354016%_
                                                     _%$%hd353901354019%_
                                                     _%$%tl353902354021%_
                                                     _%$%e353903354024%_
                                                     _%$%hd353904354027%_
                                                     _%$%tl353905354029%_
                                                     _%__splice362396362397%_
                                                     _%$%target353906354032%_
                                                     _%$%tl353908354034%_)
                                                    (_%__kont362400362401%_))))
                                            (_%__kont362400362401%_))))
                                    (_%__kont362400362401%_))
                                (_%__kont362400362401%_))
                            (_%__kont362400362401%_))))
                    (_%__kont362400362401%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont362400362401%_))
                                                (_%__kont362400362401%_))))
                                        (_%__kont362400362401%_))))
                                (_%__kont362400362401%_))))
                        (_%__kont362400362401%_))))
                (_%__kont362400362401%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont362400362401%_))
                                                (_%__kont362400362401%_))))
                                        (_%__kont362400362401%_))))
                                (_%__kont362400362401%_))
                            (_%__kont362400362401%_))
                        (_%__kont362400362401%_))))
                (_%__kont362400362401%_))))))))
