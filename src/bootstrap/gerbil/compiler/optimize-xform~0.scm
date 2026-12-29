(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::expression-subst::t
    (let ((__tmp302303 (list gxc#::basic-xform-expression::t))
          (__tmp302302 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst::t
       '::expression-subst
       __tmp302303
       '(id new-id)
       __tmp302302
       '#f)))
  (define gxc#::expression-subst?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst::t)))
  (define gxc#make-::expression-subst
    (lambda _%$args302276%_
      (##apply make-instance gxc#::expression-subst::t _%$args302276%_)))
  (define gxc#::expression-subst-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::expression-subst::t 'id)))
  (define gxc#::expression-subst-new-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#::expression-subst-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::expression-subst::t 'id)))
  (define gxc#::expression-subst-new-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#&::expression-subst-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst::t
       'id)))
  (define gxc#&::expression-subst-new-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#&::expression-subst-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst::t
       'id)))
  (define gxc#&::expression-subst-new-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#::expression-subst-bind-methods!
    (let ((__tmp302304
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#ref
                gxc#expression-subst-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#set!
                gxc#expression-subst-setq%))
             (let () (##fast-call __seal-class! gxc#::expression-subst::t)))))
      (##fast-call make-atomic-promise __tmp302304)))
  (define gxc#apply-expression-subst__%
    (lambda (_%@@keywords302244%_
             _%$%id302240302245%_
             _%$%new-id302241302246%_
             _%stx302247%_)
      (let* ((_%id302250%_
              (if (eq? _%$%id302240302245%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id302240302245%_))
             (_%new-id302252%_
              (if (eq? _%$%new-id302241302246%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'new-id:))
                  _%$%new-id302241302246%_)))
        (force gxc#::expression-subst-bind-methods!)
        (let* ((_%self302254%_
                (let ((__obj302286
                       (##structure gxc#::expression-subst::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj302286
                   _%id302250%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj302286
                   _%new-id302252%_
                   '2
                   '#f
                   '#f)
                  __obj302286))
               (__tmp302305
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self302254%_
                     _%stx302247%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp302305
           gxc#current-compile-method
           _%self302254%_)))))
  (define gxc#apply-expression-subst__@
    (letrec ((_g302308_
              (lambda (_g302309_
                       #!optional
                       (_g302311_ '#!missing-argument)
                       #!rest
                       _g302310_)
                (if (##vector? _g302309_)
                    (let _g302312_ ((_g302314_ _g302311_) (_g302315_ #f))
                      (cond ((##not (##pair? _g302314_))
                             (##apply gxc#apply-expression-subst__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g302311_))
                            ((##keyword? (##car _g302314_))
                             (let _g302313_ ((_g302314_ _g302314_)
                                             (_g302306_ absent-value)
                                             (_g302307_ absent-value))
                               (if (##pair? _g302314_)
                                   (let ((_g302316_ (##car _g302314_))
                                         (_g302317_ (##cdr _g302314_)))
                                     (cond ((##not (##pair? _g302317_))
                                            (##apply keyword-dispatch
                                                     _g302309_
                                                     _g302308_
                                                     _g302311_))
                                           ((and (##eq? _g302316_ 'id:)
                                                 (##eq? _g302306_
                                                        absent-value))
                                            (_g302313_
                                             (##cdr _g302317_)
                                             (##car _g302317_)
                                             _g302307_))
                                           ((and (##eq? _g302316_ 'new-id:)
                                                 (##eq? _g302307_
                                                        absent-value))
                                            (_g302313_
                                             (##cdr _g302317_)
                                             _g302306_
                                             (##car _g302317_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302309_
                                                     _g302308_
                                                     _g302311_))))
                                   (if _g302315_
                                       (begin
                                         (##set-cdr! _g302315_ '())
                                         (##apply gxc#apply-expression-subst__%
                                                  #f
                                                  _g302306_
                                                  _g302307_
                                                  _g302311_))
                                       (gxc#apply-expression-subst__%
                                        #f
                                        _g302306_
                                        _g302307_)))))
                            ((or (##eq? (##car _g302314_) '#!key)
                                 (##eq? (##car _g302314_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302309_
                                      _g302308_
                                      _g302311_))
                            (else (_g302312_ (##cdr _g302314_) _g302314_))))
                    (##apply gxc#apply-expression-subst__%
                             _g302309_
                             (symbolic-table-ref _g302309_ 'id: absent-value)
                             (symbolic-table-ref
                              _g302309_
                              'new-id:
                              absent-value)
                             (if (##eq? _g302311_ '#!missing-argument)
                                 _g302310_
                                 (##cons _g302311_ _g302310_)))))))
      _g302308_))
  (define gxc#apply-expression-subst
    (lambda _%$%args302242302272%_
      (gxc#apply-expression-subst__@ '#(id: new-id:) _%$%args302242302272%_)))
  (define gxc#::expression-subst*::t
    (let ((__tmp302319 (list gxc#::basic-xform-expression::t))
          (__tmp302318 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst*::t
       '::expression-subst*
       __tmp302319
       '(subst)
       __tmp302318
       '#f)))
  (define gxc#::expression-subst*?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst*::t)))
  (define gxc#make-::expression-subst*
    (lambda _%$args302236%_
      (##apply make-instance gxc#::expression-subst*::t _%$args302236%_)))
  (define gxc#::expression-subst*-subst
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#::expression-subst*-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#&::expression-subst*-subst
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#&::expression-subst*-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#::expression-subst*-bind-methods!
    (let ((__tmp302320
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#ref
                gxc#expression-subst*-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#set!
                gxc#expression-subst*-setq%))
             (let () (##fast-call __seal-class! gxc#::expression-subst*::t)))))
      (##fast-call make-atomic-promise __tmp302320)))
  (define gxc#apply-expression-subst*__%
    (lambda (_%@@keywords302208%_ _%$%subst302205302209%_ _%stx302210%_)
      (let ((_%subst302213%_
             (if (eq? _%$%subst302205302209%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst302205302209%_)))
        (force gxc#::expression-subst*-bind-methods!)
        (let* ((_%self302215%_
                (let ((__obj302288
                       (##structure gxc#::expression-subst*::t '#f)))
                  (##unchecked-structure-set!
                   __obj302288
                   _%subst302213%_
                   '1
                   '#f
                   '#f)
                  __obj302288))
               (__tmp302321
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self302215%_
                     _%stx302210%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp302321
           gxc#current-compile-method
           _%self302215%_)))))
  (define gxc#apply-expression-subst*__@
    (letrec ((_g302323_
              (lambda (_g302324_
                       #!optional
                       (_g302326_ '#!missing-argument)
                       #!rest
                       _g302325_)
                (if (##vector? _g302324_)
                    (let _g302327_ ((_g302329_ _g302326_) (_g302330_ #f))
                      (cond ((##not (##pair? _g302329_))
                             (##apply gxc#apply-expression-subst*__%
                                      #f
                                      absent-value
                                      _g302326_))
                            ((##keyword? (##car _g302329_))
                             (let _g302328_ ((_g302329_ _g302329_)
                                             (_g302322_ absent-value))
                               (if (##pair? _g302329_)
                                   (let ((_g302331_ (##car _g302329_))
                                         (_g302332_ (##cdr _g302329_)))
                                     (cond ((##not (##pair? _g302332_))
                                            (##apply keyword-dispatch
                                                     _g302324_
                                                     _g302323_
                                                     _g302326_))
                                           ((and (##eq? _g302331_ 'subst:)
                                                 (##eq? _g302322_
                                                        absent-value))
                                            (_g302328_
                                             (##cdr _g302332_)
                                             (##car _g302332_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302324_
                                                     _g302323_
                                                     _g302326_))))
                                   (if _g302330_
                                       (begin
                                         (##set-cdr! _g302330_ '())
                                         (##apply gxc#apply-expression-subst*__%
                                                  #f
                                                  _g302322_
                                                  _g302326_))
                                       (gxc#apply-expression-subst*__%
                                        #f
                                        _g302322_)))))
                            ((or (##eq? (##car _g302329_) '#!key)
                                 (##eq? (##car _g302329_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302324_
                                      _g302323_
                                      _g302326_))
                            (else (_g302327_ (##cdr _g302329_) _g302329_))))
                    (##apply gxc#apply-expression-subst*__%
                             _g302324_
                             (symbolic-table-ref
                              _g302324_
                              'subst:
                              absent-value)
                             (if (##eq? _g302326_ '#!missing-argument)
                                 _g302325_
                                 (##cons _g302326_ _g302325_)))))))
      _g302323_))
  (define gxc#apply-expression-subst*
    (lambda _%$%args302206302232%_
      (gxc#apply-expression-subst*__@ '#(subst:) _%$%args302206302232%_)))
  (define gxc#::inline-subst::t
    (let ((__tmp302334 (list gxc#::basic-xform-expression::t))
          (__tmp302333 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::inline-subst::t
       '::inline-subst
       __tmp302334
       '(subst)
       __tmp302333
       '#f)))
  (define gxc#::inline-subst?
    (let () (##fast-call __make-class-predicate gxc#::inline-subst::t)))
  (define gxc#make-::inline-subst
    (lambda _%$args302201%_
      (##apply make-instance gxc#::inline-subst::t _%$args302201%_)))
  (define gxc#::inline-subst-subst
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::inline-subst::t 'subst)))
  (define gxc#::inline-subst-subst-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::inline-subst::t 'subst)))
  (define gxc#&::inline-subst-subst
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::inline-subst::t
       'subst)))
  (define gxc#&::inline-subst-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::inline-subst::t
       'subst)))
  (define gxc#::inline-subst-bind-methods!
    (let ((__tmp302335
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#ref
                gxc#inline-subst-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#set!
                gxc#inline-subst-setq%))
             (let () (##fast-call __seal-class! gxc#::inline-subst::t)))))
      (##fast-call make-atomic-promise __tmp302335)))
  (define gxc#apply-inline-subst__%
    (lambda (_%@@keywords302173%_ _%$%subst302170302174%_ _%stx302175%_)
      (let ((_%subst302178%_
             (if (eq? _%$%subst302170302174%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst302170302174%_)))
        (force gxc#::inline-subst-bind-methods!)
        (let* ((_%self302180%_
                (let ((__obj302290 (##structure gxc#::inline-subst::t '#f)))
                  (##unchecked-structure-set!
                   __obj302290
                   _%subst302178%_
                   '1
                   '#f
                   '#f)
                  __obj302290))
               (__tmp302336
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self302180%_
                     _%stx302175%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp302336
           gxc#current-compile-method
           _%self302180%_)))))
  (define gxc#apply-inline-subst__@
    (letrec ((_g302338_
              (lambda (_g302339_
                       #!optional
                       (_g302341_ '#!missing-argument)
                       #!rest
                       _g302340_)
                (if (##vector? _g302339_)
                    (let _g302342_ ((_g302344_ _g302341_) (_g302345_ #f))
                      (cond ((##not (##pair? _g302344_))
                             (##apply gxc#apply-inline-subst__%
                                      #f
                                      absent-value
                                      _g302341_))
                            ((##keyword? (##car _g302344_))
                             (let _g302343_ ((_g302344_ _g302344_)
                                             (_g302337_ absent-value))
                               (if (##pair? _g302344_)
                                   (let ((_g302346_ (##car _g302344_))
                                         (_g302347_ (##cdr _g302344_)))
                                     (cond ((##not (##pair? _g302347_))
                                            (##apply keyword-dispatch
                                                     _g302339_
                                                     _g302338_
                                                     _g302341_))
                                           ((and (##eq? _g302346_ 'subst:)
                                                 (##eq? _g302337_
                                                        absent-value))
                                            (_g302343_
                                             (##cdr _g302347_)
                                             (##car _g302347_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302339_
                                                     _g302338_
                                                     _g302341_))))
                                   (if _g302345_
                                       (begin
                                         (##set-cdr! _g302345_ '())
                                         (##apply gxc#apply-inline-subst__%
                                                  #f
                                                  _g302337_
                                                  _g302341_))
                                       (gxc#apply-inline-subst__%
                                        #f
                                        _g302337_)))))
                            ((or (##eq? (##car _g302344_) '#!key)
                                 (##eq? (##car _g302344_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302339_
                                      _g302338_
                                      _g302341_))
                            (else (_g302342_ (##cdr _g302344_) _g302344_))))
                    (##apply gxc#apply-inline-subst__%
                             _g302339_
                             (symbolic-table-ref
                              _g302339_
                              'subst:
                              absent-value)
                             (if (##eq? _g302341_ '#!missing-argument)
                                 _g302340_
                                 (##cons _g302341_ _g302340_)))))))
      _g302338_))
  (define gxc#apply-inline-subst
    (lambda _%$%args302171302197%_
      (gxc#apply-inline-subst__@ '#(subst:) _%$%args302171302197%_)))
  (define gxc#::find-expression::t
    (let ((__tmp302348 (list gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::find-expression::t
       '::find-expression
       __tmp302348
       '()
       '()
       '#f)))
  (define gxc#::find-expression?
    (let () (##fast-call __make-class-predicate gxc#::find-expression::t)))
  (define gxc#make-::find-expression
    (lambda _%$args302166%_
      (##apply make-instance gxc#::find-expression::t _%$args302166%_)))
  (define gxc#::find-expression-bind-methods!
    (let ((__tmp302349
           (lambda ()
             (force gxc#::false-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#begin
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#case-lambda
                gxc#find-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#let-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#letrec-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#letrec*-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#call
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#call-unchecked
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#if
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-instance?
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-instance?
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-set!
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-set!
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-unchecked-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-unchecked-set!
                gxc#find-body%))
             (let () (##fast-call __seal-class! gxc#::find-expression::t)))))
      (##fast-call make-atomic-promise __tmp302349)))
  (define gxc#::find-code::t
    (let ((__tmp302350
           (list gxc#::find-expression::t gxc#::false-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::find-code::t
       '::find-code
       __tmp302350
       '()
       '()
       '#f)))
  (define gxc#::find-code?
    (let () (##fast-call __make-class-predicate gxc#::find-code::t)))
  (define gxc#make-::find-code
    (lambda _%$args302162%_
      (##apply make-instance gxc#::find-code::t _%$args302162%_)))
  (define gxc#::find-code-bind-methods!
    (let ((__tmp302351
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (force gxc#::false-special-form-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#begin-syntax
                gxc#find-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#define-syntax
                gxc#apply-define-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#define-values
                gxc#apply-define-values%))
             (let () (##fast-call __seal-class! gxc#::find-code::t)))))
      (##fast-call make-atomic-promise __tmp302351)))
  (define gxc#::find-var-refs::t
    (let ((__tmp302353 (list gxc#::find-code::t))
          (__tmp302352 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-var-refs::t
       '::find-var-refs
       __tmp302353
       '(ids)
       __tmp302352
       '#f)))
  (define gxc#::find-var-refs?
    (let () (##fast-call __make-class-predicate gxc#::find-var-refs::t)))
  (define gxc#make-::find-var-refs
    (lambda _%$args302158%_
      (##apply make-instance gxc#::find-var-refs::t _%$args302158%_)))
  (define gxc#::find-var-refs-ids
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::find-var-refs::t 'ids)))
  (define gxc#::find-var-refs-ids-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::find-var-refs::t 'ids)))
  (define gxc#&::find-var-refs-ids
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::find-var-refs::t
       'ids)))
  (define gxc#&::find-var-refs-ids-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::find-var-refs::t
       'ids)))
  (define gxc#::find-var-refs-bind-methods!
    (let ((__tmp302354
           (lambda ()
             (force gxc#::find-code-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-var-refs::t
                '%#ref
                gxc#find-var-refs-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-var-refs::t
                '%#set!
                gxc#find-var-refs-setq%))
             (let () (##fast-call __seal-class! gxc#::find-var-refs::t)))))
      (##fast-call make-atomic-promise __tmp302354)))
  (define gxc#apply-find-var-refs__%
    (lambda (_%@@keywords302130%_ _%$%ids302127302131%_ _%stx302132%_)
      (let ((_%ids302135%_
             (if (eq? _%$%ids302127302131%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'ids:))
                 _%$%ids302127302131%_)))
        (force gxc#::find-var-refs-bind-methods!)
        (let* ((_%self302137%_
                (let ((__obj302294 (##structure gxc#::find-var-refs::t '#f)))
                  (##unchecked-structure-set!
                   __obj302294
                   _%ids302135%_
                   '1
                   '#f
                   '#f)
                  __obj302294))
               (__tmp302355
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self302137%_
                     _%stx302132%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp302355
           gxc#current-compile-method
           _%self302137%_)))))
  (define gxc#apply-find-var-refs__@
    (letrec ((_g302357_
              (lambda (_g302358_
                       #!optional
                       (_g302360_ '#!missing-argument)
                       #!rest
                       _g302359_)
                (if (##vector? _g302358_)
                    (let _g302361_ ((_g302363_ _g302360_) (_g302364_ #f))
                      (cond ((##not (##pair? _g302363_))
                             (##apply gxc#apply-find-var-refs__%
                                      #f
                                      absent-value
                                      _g302360_))
                            ((##keyword? (##car _g302363_))
                             (let _g302362_ ((_g302363_ _g302363_)
                                             (_g302356_ absent-value))
                               (if (##pair? _g302363_)
                                   (let ((_g302365_ (##car _g302363_))
                                         (_g302366_ (##cdr _g302363_)))
                                     (cond ((##not (##pair? _g302366_))
                                            (##apply keyword-dispatch
                                                     _g302358_
                                                     _g302357_
                                                     _g302360_))
                                           ((and (##eq? _g302365_ 'ids:)
                                                 (##eq? _g302356_
                                                        absent-value))
                                            (_g302362_
                                             (##cdr _g302366_)
                                             (##car _g302366_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302358_
                                                     _g302357_
                                                     _g302360_))))
                                   (if _g302364_
                                       (begin
                                         (##set-cdr! _g302364_ '())
                                         (##apply gxc#apply-find-var-refs__%
                                                  #f
                                                  _g302356_
                                                  _g302360_))
                                       (gxc#apply-find-var-refs__%
                                        #f
                                        _g302356_)))))
                            ((or (##eq? (##car _g302363_) '#!key)
                                 (##eq? (##car _g302363_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302358_
                                      _g302357_
                                      _g302360_))
                            (else (_g302361_ (##cdr _g302363_) _g302363_))))
                    (##apply gxc#apply-find-var-refs__%
                             _g302358_
                             (symbolic-table-ref _g302358_ 'ids: absent-value)
                             (if (##eq? _g302360_ '#!missing-argument)
                                 _g302359_
                                 (##cons _g302360_ _g302359_)))))))
      _g302357_))
  (define gxc#apply-find-var-refs
    (lambda _%$%args302128302154%_
      (gxc#apply-find-var-refs__@ '#(ids:) _%$%args302128302154%_)))
  (define gxc#::collect-runtime-refs::t
    (let ((__tmp302368 (list gxc#::collect-expression-refs::t))
          (__tmp302367 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-runtime-refs::t
       '::collect-runtime-refs
       __tmp302368
       '()
       __tmp302367
       '#f)))
  (define gxc#::collect-runtime-refs?
    (let ()
      (##fast-call __make-class-predicate gxc#::collect-runtime-refs::t)))
  (define gxc#::collect-runtime-refs-table
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#::collect-runtime-refs-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#&::collect-runtime-refs-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#&::collect-runtime-refs-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#__make-::collect-runtime-refs__%
    (lambda (_%@@keywords302087%_ _%$%table302084302088%_)
      (let* ((_%table302091%_
              (if (eq? _%$%table302084302088%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table302084302088%_))
             (_%table302101%_ _%table302091%_))
        (##structure gxc#::collect-runtime-refs::t _%table302101%_))))
  (define gxc#__make-::collect-runtime-refs__@
    (letrec ((_g302370_
              (lambda (_g302371_
                       #!optional
                       (_g302373_ '#!missing-argument)
                       #!rest
                       _g302372_)
                (if (##vector? _g302371_)
                    (let _g302374_ ((_g302376_ _g302373_) (_g302377_ #f))
                      (cond ((##not (##pair? _g302376_))
                             (##apply gxc#__make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g302373_))
                            ((##keyword? (##car _g302376_))
                             (let _g302375_ ((_g302376_ _g302376_)
                                             (_g302369_ absent-value))
                               (if (##pair? _g302376_)
                                   (let ((_g302378_ (##car _g302376_))
                                         (_g302379_ (##cdr _g302376_)))
                                     (cond ((##not (##pair? _g302379_))
                                            (##apply keyword-dispatch
                                                     _g302371_
                                                     _g302370_
                                                     _g302373_))
                                           ((and (##eq? _g302378_ 'table:)
                                                 (##eq? _g302369_
                                                        absent-value))
                                            (_g302375_
                                             (##cdr _g302379_)
                                             (##car _g302379_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302371_
                                                     _g302370_
                                                     _g302373_))))
                                   (if _g302377_
                                       (begin
                                         (##set-cdr! _g302377_ '())
                                         (##apply gxc#__make-::collect-runtime-refs__%
                                                  #f
                                                  _g302369_
                                                  _g302373_))
                                       (gxc#__make-::collect-runtime-refs__%
                                        #f
                                        _g302369_)))))
                            ((or (##eq? (##car _g302376_) '#!key)
                                 (##eq? (##car _g302376_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302371_
                                      _g302370_
                                      _g302373_))
                            (else (_g302374_ (##cdr _g302376_) _g302376_))))
                    (##apply gxc#__make-::collect-runtime-refs__%
                             _g302371_
                             (symbolic-table-ref
                              _g302371_
                              'table:
                              absent-value)
                             (if (##eq? _g302373_ '#!missing-argument)
                                 _g302372_
                                 (##cons _g302373_ _g302372_)))))))
      _g302370_))
  (define gxc#__make-::collect-runtime-refs
    (lambda _%$%args302085302123%_
      (gxc#__make-::collect-runtime-refs__@
       '#(table:)
       _%$%args302085302123%_)))
  (define gxc#make-::collect-runtime-refs__%
    (lambda (_%@@keywords302044%_ _%$%table302041302045%_)
      (let* ((_%table302048%_
              (if (eq? _%$%table302041302045%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table302041302045%_))
             (_%table302058%_
              (let ((_g302296_ _%table302048%_))
                (if (##structure-direct-instance-of? _g302296_ 'HashTable::t)
                    _g302296_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g302296_))))))
        (gxc#__make-::collect-runtime-refs__% '#f _%table302058%_))))
  (define gxc#make-::collect-runtime-refs__@
    (letrec ((_g302381_
              (lambda (_g302382_
                       #!optional
                       (_g302384_ '#!missing-argument)
                       #!rest
                       _g302383_)
                (if (##vector? _g302382_)
                    (let _g302385_ ((_g302387_ _g302384_) (_g302388_ #f))
                      (cond ((##not (##pair? _g302387_))
                             (##apply gxc#make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g302384_))
                            ((##keyword? (##car _g302387_))
                             (let _g302386_ ((_g302387_ _g302387_)
                                             (_g302380_ absent-value))
                               (if (##pair? _g302387_)
                                   (let ((_g302389_ (##car _g302387_))
                                         (_g302390_ (##cdr _g302387_)))
                                     (cond ((##not (##pair? _g302390_))
                                            (##apply keyword-dispatch
                                                     _g302382_
                                                     _g302381_
                                                     _g302384_))
                                           ((and (##eq? _g302389_ 'table:)
                                                 (##eq? _g302380_
                                                        absent-value))
                                            (_g302386_
                                             (##cdr _g302390_)
                                             (##car _g302390_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302382_
                                                     _g302381_
                                                     _g302384_))))
                                   (if _g302388_
                                       (begin
                                         (##set-cdr! _g302388_ '())
                                         (##apply gxc#make-::collect-runtime-refs__%
                                                  #f
                                                  _g302380_
                                                  _g302384_))
                                       (gxc#make-::collect-runtime-refs__%
                                        #f
                                        _g302380_)))))
                            ((or (##eq? (##car _g302387_) '#!key)
                                 (##eq? (##car _g302387_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302382_
                                      _g302381_
                                      _g302384_))
                            (else (_g302385_ (##cdr _g302387_) _g302387_))))
                    (##apply gxc#make-::collect-runtime-refs__%
                             _g302382_
                             (symbolic-table-ref
                              _g302382_
                              'table:
                              absent-value)
                             (if (##eq? _g302384_ '#!missing-argument)
                                 _g302383_
                                 (##cons _g302384_ _g302383_)))))))
      _g302381_))
  (define gxc#make-::collect-runtime-refs
    (lambda _%$%args302042302080%_
      (gxc#make-::collect-runtime-refs__@ '#(table:) _%$%args302042302080%_)))
  (define gxc#__::collect-runtime-refs-table-set!
    (lambda (_%$obj302015%_ _%table302016%_)
      (let* ((_%$obj302025%_ _%$obj302015%_) (_%table302030%_ _%table302016%_))
        (##unchecked-structure-set!
         _%$obj302025%_
         _%table302030%_
         '1
         '#f
         '#f))))
  (define gxc#::collect-runtime-refs-table-set!
    (lambda (_%$obj301985%_ _%table301987%_)
      (let* ((_%$obj302000%_
              (let ((_%val301997%_ _%$obj301985%_))
                (if (##structure-direct-instance-of?
                     _%val301997%_
                     'gxc#::collect-runtime-refs::t)
                    _%val301997%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-xform
                         '(::collect-runtime-refs? val)
                         _%val301997%_))
                      '#!void))))
             (_%table302005%_
              (let ((_g302297_ _%table301987%_))
                (if (##structure-direct-instance-of? _g302297_ 'HashTable::t)
                    _g302297_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g302297_))))))
        (gxc#__::collect-runtime-refs-table-set!
         _%$obj302000%_
         _%table302005%_))))
  (define gxc#::collect-runtime-refs-bind-methods!
    (let ((__tmp302391
           (lambda ()
             (force gxc#::collect-expression-refs-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-runtime-refs::t
                '%#ref
                gxc#collect-runtime-refs-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-runtime-refs::t
                '%#set!
                gxc#collect-runtime-refs-setq%))
             (let ()
               (##fast-call __seal-class! gxc#::collect-runtime-refs::t)))))
      (##fast-call make-atomic-promise __tmp302391)))
  (define gxc#__apply-collect-runtime-refs__%
    (lambda (_%@@keywords301929%_ _%$%table301926301930%_ _%stx301931%_)
      (let* ((_%table301933%_
              (if (eq? _%$%table301926301930%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table301926301930%_))
             (_%table301943%_ _%table301933%_))
        (force gxc#::collect-runtime-refs-bind-methods!)
        (let* ((_%self301966%_
                (let* ((_%table301955%_ _%table301943%_)
                       (_%table301959%_ _%table301955%_))
                  (gxc#__make-::collect-runtime-refs__% '#f _%table301959%_)))
               (__tmp302392
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self301966%_
                     _%stx301931%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp302392
           gxc#current-compile-method
           _%self301966%_)))))
  (define gxc#__apply-collect-runtime-refs__@
    (letrec ((_g302394_
              (lambda (_g302395_
                       #!optional
                       (_g302397_ '#!missing-argument)
                       #!rest
                       _g302396_)
                (if (##vector? _g302395_)
                    (let _g302398_ ((_g302400_ _g302397_) (_g302401_ #f))
                      (cond ((##not (##pair? _g302400_))
                             (##apply gxc#__apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g302397_))
                            ((##keyword? (##car _g302400_))
                             (let _g302399_ ((_g302400_ _g302400_)
                                             (_g302393_ absent-value))
                               (if (##pair? _g302400_)
                                   (let ((_g302402_ (##car _g302400_))
                                         (_g302403_ (##cdr _g302400_)))
                                     (cond ((##not (##pair? _g302403_))
                                            (##apply keyword-dispatch
                                                     _g302395_
                                                     _g302394_
                                                     _g302397_))
                                           ((and (##eq? _g302402_ 'table:)
                                                 (##eq? _g302393_
                                                        absent-value))
                                            (_g302399_
                                             (##cdr _g302403_)
                                             (##car _g302403_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302395_
                                                     _g302394_
                                                     _g302397_))))
                                   (if _g302401_
                                       (begin
                                         (##set-cdr! _g302401_ '())
                                         (##apply gxc#__apply-collect-runtime-refs__%
                                                  #f
                                                  _g302393_
                                                  _g302397_))
                                       (gxc#__apply-collect-runtime-refs__%
                                        #f
                                        _g302393_)))))
                            ((or (##eq? (##car _g302400_) '#!key)
                                 (##eq? (##car _g302400_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302395_
                                      _g302394_
                                      _g302397_))
                            (else (_g302398_ (##cdr _g302400_) _g302400_))))
                    (##apply gxc#__apply-collect-runtime-refs__%
                             _g302395_
                             (symbolic-table-ref
                              _g302395_
                              'table:
                              absent-value)
                             (if (##eq? _g302397_ '#!missing-argument)
                                 _g302396_
                                 (##cons _g302397_ _g302396_)))))))
      _g302394_))
  (define gxc#__apply-collect-runtime-refs
    (lambda _%$%args301927301981%_
      (gxc#__apply-collect-runtime-refs__@ '#(table:) _%$%args301927301981%_)))
  (define gxc#apply-collect-runtime-refs__%
    (lambda (_%@@keywords301885%_ _%$%table301882301886%_ _%stx301887%_)
      (let* ((_%table301890%_
              (if (eq? _%$%table301882301886%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table301882301886%_))
             (_%table301900%_
              (let ((_g302298_ _%table301890%_))
                (if (##structure-direct-instance-of? _g302298_ 'HashTable::t)
                    _g302298_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g302298_))))))
        (gxc#__apply-collect-runtime-refs__%
         '#f
         _%table301900%_
         _%stx301887%_))))
  (define gxc#apply-collect-runtime-refs__@
    (letrec ((_g302405_
              (lambda (_g302406_
                       #!optional
                       (_g302408_ '#!missing-argument)
                       #!rest
                       _g302407_)
                (if (##vector? _g302406_)
                    (let _g302409_ ((_g302411_ _g302408_) (_g302412_ #f))
                      (cond ((##not (##pair? _g302411_))
                             (##apply gxc#apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g302408_))
                            ((##keyword? (##car _g302411_))
                             (let _g302410_ ((_g302411_ _g302411_)
                                             (_g302404_ absent-value))
                               (if (##pair? _g302411_)
                                   (let ((_g302413_ (##car _g302411_))
                                         (_g302414_ (##cdr _g302411_)))
                                     (cond ((##not (##pair? _g302414_))
                                            (##apply keyword-dispatch
                                                     _g302406_
                                                     _g302405_
                                                     _g302408_))
                                           ((and (##eq? _g302413_ 'table:)
                                                 (##eq? _g302404_
                                                        absent-value))
                                            (_g302410_
                                             (##cdr _g302414_)
                                             (##car _g302414_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g302406_
                                                     _g302405_
                                                     _g302408_))))
                                   (if _g302412_
                                       (begin
                                         (##set-cdr! _g302412_ '())
                                         (##apply gxc#apply-collect-runtime-refs__%
                                                  #f
                                                  _g302404_
                                                  _g302408_))
                                       (gxc#apply-collect-runtime-refs__%
                                        #f
                                        _g302404_)))))
                            ((or (##eq? (##car _g302411_) '#!key)
                                 (##eq? (##car _g302411_) '#!rest))
                             (##apply keyword-dispatch
                                      _g302406_
                                      _g302405_
                                      _g302408_))
                            (else (_g302409_ (##cdr _g302411_) _g302411_))))
                    (##apply gxc#apply-collect-runtime-refs__%
                             _g302406_
                             (symbolic-table-ref
                              _g302406_
                              'table:
                              absent-value)
                             (if (##eq? _g302408_ '#!missing-argument)
                                 _g302407_
                                 (##cons _g302408_ _g302407_)))))))
      _g302405_))
  (define gxc#apply-collect-runtime-refs
    (lambda _%$%args301883301922%_
      (gxc#apply-collect-runtime-refs__@ '#(table:) _%$%args301883301922%_)))
  (define gxc#collect-declared-type!
    (lambda (_%id301763%_ _%bind301764%_)
      (let ((_%$%_301765301767%_
             (##structure-instance-of? _%bind301764%_ 'gx#runtime-binding::t)))
        (if _%$%_301765301767%_
            (let* ((_%_301769%_ _%$%_301765301767%_)
                   (_%$%_301770301772%_
                    (not (if (##structure-ref
                              _%bind301764%_
                              '4
                              gx#binding::t
                              '#f)
                             (let ((__tmp302415
                                    (##structure-ref
                                     _%bind301764%_
                                     '4
                                     gx#binding::t
                                     '#f)))
                               (##fast-call pgetq__0 'formal: __tmp302415))
                             '#f))))
              (if _%$%_301770301772%_
                  (let* ((_%_301774%_ _%$%_301770301772%_)
                         (_%$%meta301775301777%_
                          (##structure-ref
                           _%bind301764%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%meta301775301777%_
                        (let* ((_%meta301779%_ _%$%meta301775301777%_)
                               (_%$%_301780301782%_
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%meta301779%_
                                   ':type))))
                          (if _%$%_301780301782%_
                              (let* ((_%_301784%_ _%$%_301780301782%_)
                                     (_%key301787%_
                                      (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id301763%_)))
                                     (_%table301789%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#current-compile-local-type))))
                                (if (let* ((_%h301810%_ _%table301789%_)
                                           (_%key301813%_ _%key301787%_))
                                      (if (##structure-instance-of?
                                           _%h301810%_
                                           'Table::template::t)
                                          (let ((_%key301834%_
                                                 (let ((_%owner301826%_
                                                        _%h301810%_)
                                                       (_%candidate301828%_
                                                        _%key301813%_))
                                                   ((let* ((_%obj301831%_
                                                            _%owner301826%_)
                                                           (__method302299
                                                            (let ()
                                                              (##fast-call
                                                               method-ref
                                                               _%obj301831%_
                                                               '|[:0:]#Table::check-argument-0|))))
                                                      (if __method302299
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (__method302299
                                                             _%obj301831%_))
                                                          (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%obj301831%_
                             '|[:0:]#Table::check-argument-0|))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%candidate301828%_))))
                                            (##fast-call
                                             __hash-get
                                             _%h301810%_
                                             _%key301834%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (__raise-contract-violation
                                               'gerbil/compiler/optimize-xform
                                               '(Table::template? h)
                                               _%h301810%_))
                                            '#!void)))
                                    '#!void
                                    (let* ((_%h301841%_ _%table301789%_)
                                           (_%key301844%_ _%key301787%_)
                                           (_%value301847%_
                                            (let ()
                                              (##fast-call
                                               gxc#optimizer-admit-type
                                               _%id301763%_
                                               _%meta301779%_))))
                                      (if (##structure-instance-of?
                                           _%h301841%_
                                           'Table::template::t)
                                          (let* ((_%key301869%_
                                                  (let ((_%owner301861%_
                                                         _%h301841%_)
                                                        (_%candidate301863%_
                                                         _%key301844%_))
                                                    ((let* ((_%obj301866%_
                                                             _%owner301861%_)
                                                            (__method302300
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj301866%_
                                                                '|[:0:]#Table::check-argument-0|))))
                                                       (if __method302300
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method302300
                                                              _%obj301866%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj301866%_
                              '|[:0:]#Table::check-argument-0|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate301863%_)))
                                                 (_%value301879%_
                                                  (let ((_%owner301871%_
                                                         _%h301841%_)
                                                        (_%candidate301873%_
                                                         _%value301847%_))
                                                    ((let* ((_%obj301876%_
                                                             _%owner301871%_)
                                                            (__method302301
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj301876%_
                                                                '|[:0:]#Table::check-argument-1|))))
                                                       (if __method302301
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method302301
                                                              _%obj301876%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj301876%_
                              '|[:0:]#Table::check-argument-1|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate301873%_))))
                                            (##fast-call
                                             __hash-put!
                                             _%h301841%_
                                             _%key301869%_
                                             _%value301879%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (__raise-contract-violation
                                               'gerbil/compiler/optimize-xform
                                               '(Table::template? h)
                                               _%h301841%_))
                                            '#!void)))))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#collect-declared-reference%
    (lambda (_%self301711%_ _%stx301712%_)
      (let* ((_%$%g301714301727%_
              (lambda (_%$%g301715301724%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g301715301724%_))))
             (_%$%g301713301760%_
              (lambda (_%$%g301715301730%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g301715301730%_))
                    (let ((_%$%e301717301732%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g301715301730%_))))
                      (let ((_%$%hd301718301735%_ (##car _%$%e301717301732%_))
                            (_%$%tl301719301737%_ (##cdr _%$%e301717301732%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl301719301737%_))
                            (let ((_%$%e301720301740%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl301719301737%_))))
                              (let ((_%$%hd301721301743%_
                                     (##car _%$%e301720301740%_))
                                    (_%$%tl301722301745%_
                                     (##cdr _%$%e301720301740%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl301722301745%_))
                                    (gxc#collect-declared-type!
                                     _%$%hd301721301743%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-resolve-identifier
                                        _%$%hd301721301743%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g301714301727%_
                                       _%$%g301715301730%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g301714301727%_ _%$%g301715301730%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g301714301727%_ _%$%g301715301730%_))))))
        (declare (not safe))
        (_%$%g301713301760%_ _%stx301712%_))))
  (define gxc#__expression-subst-ref%
    (lambda (_%self301640%_ _%stx301641%_)
      (let* ((_%self301650%_ _%self301640%_)
             (_%$%g301662301675%_
              (lambda (_%$%g301663301672%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g301663301672%_))))
             (_%$%g301661301708%_
              (lambda (_%$%g301663301678%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g301663301678%_))
                    (let ((_%$%e301665301680%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g301663301678%_))))
                      (let ((_%$%hd301666301683%_ (##car _%$%e301665301680%_))
                            (_%$%tl301667301685%_ (##cdr _%$%e301665301680%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl301667301685%_))
                            (let ((_%$%e301668301688%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl301667301685%_))))
                              (let ((_%$%hd301669301691%_
                                     (##car _%$%e301668301688%_))
                                    (_%$%tl301670301693%_
                                     (##cdr _%$%e301668301688%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl301670301693%_))
                                    (if (let ((__tmp302416
                                               (##unchecked-structure-ref
                                                _%self301650%_
                                                '1
                                                '#f
                                                '#f)))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%hd301669301691%_
                                           __tmp302416))
                                        (let ((__tmp302417
                                               (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self301650%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))))
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp302417
                                           _%stx301641%_))
                                        _%stx301641%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g301662301675%_
                                       _%$%g301663301678%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g301662301675%_ _%$%g301663301678%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g301662301675%_ _%$%g301663301678%_))))))
        (declare (not safe))
        (_%$%g301661301708%_ _%stx301641%_))))
  (define gxc#expression-subst-ref%
    (lambda (_%self301618%_ _%stx301619%_)
      (let ((_%self301628%_ _%self301618%_))
        (gxc#__expression-subst-ref% _%self301628%_ _%stx301619%_))))
  (define gxc#__expression-subst*-ref%
    (lambda (_%self301539%_ _%stx301540%_)
      (let* ((_%self301549%_ _%self301539%_)
             (_%$%g301561301574%_
              (lambda (_%$%g301562301571%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g301562301571%_))))
             (_%$%g301560301615%_
              (lambda (_%$%g301562301577%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g301562301577%_))
                    (let ((_%$%e301564301579%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g301562301577%_))))
                      (let ((_%$%hd301565301582%_ (##car _%$%e301564301579%_))
                            (_%$%tl301566301584%_ (##cdr _%$%e301564301579%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl301566301584%_))
                            (let ((_%$%e301567301587%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl301566301584%_))))
                              (let ((_%$%hd301568301590%_
                                     (##car _%$%e301567301587%_))
                                    (_%$%tl301569301592%_
                                     (##cdr _%$%e301567301587%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl301569301592%_))
                                    (let ((_%$e301609%_
                                           (let ((__tmp302419
                                                  (lambda (_%sub301607%_)
                                                    (let ((__tmp302420
                                                           (car _%sub301607%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd301568301590%_
                                                       __tmp302420))))
                                                 (__tmp302418
                                                  (##unchecked-structure-ref
                                                   _%self301549%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp302419
                                              __tmp302418))))
                                      (if _%$e301609%_
                                          (let* ((_%sub301612%_ _%$e301609%_)
                                                 (__tmp302421
                                                  (cons '%#ref
                                                        (cons (cdr _%sub301612%_)
                                                              '()))))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp302421
                                             _%stx301540%_))
                                          _%stx301540%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g301561301574%_
                                       _%$%g301562301577%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g301561301574%_ _%$%g301562301577%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g301561301574%_ _%$%g301562301577%_))))))
        (declare (not safe))
        (_%$%g301560301615%_ _%stx301540%_))))
  (define gxc#expression-subst*-ref%
    (lambda (_%self301517%_ _%stx301518%_)
      (let ((_%self301527%_ _%self301517%_))
        (gxc#__expression-subst*-ref% _%self301527%_ _%stx301518%_))))
  (define gxc#__expression-subst-setq%
    (lambda (_%self301427%_ _%stx301428%_)
      (let* ((_%self301437%_ _%self301427%_)
             (_%$%g301449301466%_
              (lambda (_%$%g301450301463%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g301450301463%_))))
             (_%$%g301448301514%_
              (lambda (_%$%g301450301469%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g301450301469%_))
                    (let ((_%$%e301453301471%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g301450301469%_))))
                      (let ((_%$%hd301454301474%_ (##car _%$%e301453301471%_))
                            (_%$%tl301455301476%_ (##cdr _%$%e301453301471%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl301455301476%_))
                            (let ((_%$%e301456301479%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl301455301476%_))))
                              (let ((_%$%hd301457301482%_
                                     (##car _%$%e301456301479%_))
                                    (_%$%tl301458301484%_
                                     (##cdr _%$%e301456301479%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl301458301484%_))
                                    (let ((_%$%e301459301487%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl301458301484%_))))
                                      (let ((_%$%hd301460301490%_
                                             (##car _%$%e301459301487%_))
                                            (_%$%tl301461301492%_
                                             (##cdr _%$%e301459301487%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl301461301492%_))
                                            (let ((_%new-expr301511%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self301437%_
                                                      _%$%hd301460301490%_)))
                                                  (_%new-xid301512%_
                                                   (if (let ((__tmp302422
                                                              (##unchecked-structure-ref
                                                               _%self301437%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (##fast-call
                                                          gxc#compile-free-identifier=?
                                                          _%$%hd301457301482%_
                                                          __tmp302422))
                                                       (##unchecked-structure-ref
                                                        _%self301437%_
                                                        '2
                                                        '#f
                                                        '#f)
                                                       _%$%hd301457301482%_)))
                                              (let ((__tmp302423
                                                     (cons '%#set!
                                                           (cons _%new-xid301512%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr301511%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp302423
                                                 _%stx301428%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g301449301466%_
                                               _%$%g301450301469%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g301449301466%_
                                       _%$%g301450301469%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g301449301466%_ _%$%g301450301469%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g301449301466%_ _%$%g301450301469%_))))))
        (declare (not safe))
        (_%$%g301448301514%_ _%stx301428%_))))
  (define gxc#expression-subst-setq%
    (lambda (_%self301405%_ _%stx301406%_)
      (let ((_%self301415%_ _%self301405%_))
        (gxc#__expression-subst-setq% _%self301415%_ _%stx301406%_))))
  (define gxc#__expression-subst*-setq%
    (lambda (_%self301309%_ _%stx301310%_)
      (let* ((_%self301319%_ _%self301309%_)
             (_%$%g301331301348%_
              (lambda (_%$%g301332301345%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g301332301345%_))))
             (_%$%g301330301402%_
              (lambda (_%$%g301332301351%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g301332301351%_))
                    (let ((_%$%e301335301353%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g301332301351%_))))
                      (let ((_%$%hd301336301356%_ (##car _%$%e301335301353%_))
                            (_%$%tl301337301358%_ (##cdr _%$%e301335301353%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl301337301358%_))
                            (let ((_%$%e301338301361%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl301337301358%_))))
                              (let ((_%$%hd301339301364%_
                                     (##car _%$%e301338301361%_))
                                    (_%$%tl301340301366%_
                                     (##cdr _%$%e301338301361%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl301340301366%_))
                                    (let ((_%$%e301341301369%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl301340301366%_))))
                                      (let ((_%$%hd301342301372%_
                                             (##car _%$%e301341301369%_))
                                            (_%$%tl301343301374%_
                                             (##cdr _%$%e301341301369%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl301343301374%_))
                                            (let ((_%new-expr301399%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self301319%_
                                                      _%$%hd301342301372%_)))
                                                  (_%new-xid301400%_
                                                   (let ((_%$e301395%_
                                                          (let ((__tmp302425
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%sub301393%_)
                           (let ((__tmp302426 (car _%sub301393%_)))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%hd301339301364%_
                              __tmp302426))))
                        (__tmp302424
                         (##unchecked-structure-ref
                          _%self301319%_
                          '1
                          '#f
                          '#f)))
                    (##fast-call find __tmp302425 __tmp302424))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e301395%_
                                                         (cdr _%$e301395%_)
                                                         _%$%hd301339301364%_))))
                                              (let ((__tmp302427
                                                     (cons '%#set!
                                                           (cons _%new-xid301400%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr301399%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp302427
                                                 _%stx301310%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g301331301348%_
                                               _%$%g301332301351%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g301331301348%_
                                       _%$%g301332301351%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g301331301348%_ _%$%g301332301351%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g301331301348%_ _%$%g301332301351%_))))))
        (declare (not safe))
        (_%$%g301330301402%_ _%stx301310%_))))
  (define gxc#expression-subst*-setq%
    (lambda (_%self301287%_ _%stx301288%_)
      (let ((_%self301297%_ _%self301287%_))
        (gxc#__expression-subst*-setq% _%self301297%_ _%stx301288%_))))
  (define gxc#__inline-subst-ref%
    (lambda (_%self301208%_ _%stx301209%_)
      (let* ((_%self301218%_ _%self301208%_)
             (_%$%g301230301243%_
              (lambda (_%$%g301231301240%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g301231301240%_))))
             (_%$%g301229301284%_
              (lambda (_%$%g301231301246%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g301231301246%_))
                    (let ((_%$%e301233301248%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g301231301246%_))))
                      (let ((_%$%hd301234301251%_ (##car _%$%e301233301248%_))
                            (_%$%tl301235301253%_ (##cdr _%$%e301233301248%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl301235301253%_))
                            (let ((_%$%e301236301256%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl301235301253%_))))
                              (let ((_%$%hd301237301259%_
                                     (##car _%$%e301236301256%_))
                                    (_%$%tl301238301261%_
                                     (##cdr _%$%e301236301256%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl301238301261%_))
                                    (let ((_%$e301278%_
                                           (let ((__tmp302429
                                                  (lambda (_%sub301276%_)
                                                    (let ((__tmp302430
                                                           (car _%sub301276%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd301237301259%_
                                                       __tmp302430))))
                                                 (__tmp302428
                                                  (##unchecked-structure-ref
                                                   _%self301218%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp302429
                                              __tmp302428))))
                                      (if _%$e301278%_
                                          (let* ((_%sub301281%_ _%$e301278%_)
                                                 (__tmp302431
                                                  (cdr _%sub301281%_)))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp302431
                                             _%stx301209%_))
                                          _%stx301209%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g301230301243%_
                                       _%$%g301231301246%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g301230301243%_ _%$%g301231301246%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g301230301243%_ _%$%g301231301246%_))))))
        (declare (not safe))
        (_%$%g301229301284%_ _%stx301209%_))))
  (define gxc#inline-subst-ref%
    (lambda (_%self301186%_ _%stx301187%_)
      (let ((_%self301196%_ _%self301186%_))
        (gxc#__inline-subst-ref% _%self301196%_ _%stx301187%_))))
  (define gxc#__inline-subst-setq%
    (lambda (_%self301097%_ _%stx301098%_)
      (let* ((_%self301107%_ _%self301097%_)
             (_%$%g301119301136%_
              (lambda (_%$%g301120301133%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g301120301133%_))))
             (_%$%g301118301183%_
              (lambda (_%$%g301120301139%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g301120301139%_))
                    (let ((_%$%e301123301141%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g301120301139%_))))
                      (let ((_%$%hd301124301144%_ (##car _%$%e301123301141%_))
                            (_%$%tl301125301146%_ (##cdr _%$%e301123301141%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl301125301146%_))
                            (let ((_%$%e301126301149%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl301125301146%_))))
                              (let ((_%$%hd301127301152%_
                                     (##car _%$%e301126301149%_))
                                    (_%$%tl301128301154%_
                                     (##cdr _%$%e301126301149%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl301128301154%_))
                                    (let ((_%$%e301129301157%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl301128301154%_))))
                                      (let ((_%$%hd301130301160%_
                                             (##car _%$%e301129301157%_))
                                            (_%$%tl301131301162%_
                                             (##cdr _%$%e301129301157%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl301131301162%_))
                                            (if (let ((__tmp302433
                                                       (lambda (_%sub301181%_)
                                                         (let ((__tmp302434
                                                                (car _%sub301181%_)))
                                                           (##fast-call
                                                            gxc#compile-free-identifier=?
                                                            _%$%hd301127301152%_
                                                            __tmp302434))))
                                                      (__tmp302432
                                                       (##unchecked-structure-ref
                                                        _%self301107%_
                                                        '1
                                                        '#f
                                                        '#f)))
                                                  (##fast-call
                                                   find
                                                   __tmp302433
                                                   __tmp302432))
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#raise-compile-error
                                                   '"mutating inline substitution"
                                                   _%stx301098%_
                                                   _%$%hd301127301152%_))
                                                (let ((__tmp302435
                                                       (cons '%#set!
                                                             (cons _%$%hd301127301152%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self301107%_
                                    _%$%hd301130301160%_))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#xform-wrap-source
                                                   __tmp302435
                                                   _%stx301098%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g301119301136%_
                                               _%$%g301120301139%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g301119301136%_
                                       _%$%g301120301139%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g301119301136%_ _%$%g301120301139%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g301119301136%_ _%$%g301120301139%_))))))
        (declare (not safe))
        (_%$%g301118301183%_ _%stx301098%_))))
  (define gxc#inline-subst-setq%
    (lambda (_%self301075%_ _%stx301076%_)
      (let ((_%self301085%_ _%self301075%_))
        (gxc#__inline-subst-setq% _%self301085%_ _%stx301076%_))))
  (define gxc#__collect-runtime-refs-ref%
    (lambda (_%self300941%_ _%stx300942%_)
      (let* ((_%self300951%_ _%self300941%_)
             (_%$%g300963300976%_
              (lambda (_%$%g300964300973%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g300964300973%_))))
             (_%$%g300962301072%_
              (lambda (_%$%g300964300979%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g300964300979%_))
                    (let ((_%$%e300966300981%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g300964300979%_))))
                      (let ((_%$%hd300967300984%_ (##car _%$%e300966300981%_))
                            (_%$%tl300968300986%_ (##cdr _%$%e300966300981%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl300968300986%_))
                            (let ((_%$%e300969300989%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl300968300986%_))))
                              (let ((_%$%hd300970300992%_
                                     (##car _%$%e300969300989%_))
                                    (_%$%tl300971300994%_
                                     (##cdr _%$%e300969300989%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl300971300994%_))
                                    (let* ((_%eid301009%_
                                            (let ()
                                              (##fast-call
                                               gxc#identifier-symbol
                                               _%$%hd300970300992%_)))
                                           (_%h301020%_
                                            (##unchecked-structure-ref
                                             _%self300951%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%key301023%_ _%eid301009%_)
                                           (_%update301026%_ 1+)
                                           (_%default301029%_ '0)
                                           (_%key301054%_
                                            (let ((_%owner301046%_ _%h301020%_)
                                                  (_%candidate301048%_
                                                   _%key301023%_))
                                              _%candidate301048%_))
                                           (_%update301070%_
                                            (let ((_%owner301056%_ _%h301020%_)
                                                  (_%candidate301058%_
                                                   _%update301026%_))
                                              _%candidate301058%_)))
                                      (##fast-call
                                       __hash-update!__case1
                                       _%h301020%_
                                       _%key301054%_
                                       _%update301070%_
                                       _%default301029%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g300963300976%_
                                       _%$%g300964300979%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300963300976%_ _%$%g300964300979%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g300963300976%_ _%$%g300964300979%_))))))
        (declare (not safe))
        (_%$%g300962301072%_ _%stx300942%_))))
  (define gxc#collect-runtime-refs-ref%
    (lambda (_%self300919%_ _%stx300920%_)
      (let ((_%self300929%_ _%self300919%_))
        (gxc#__collect-runtime-refs-ref% _%self300929%_ _%stx300920%_))))
  (define gxc#__collect-runtime-refs-setq%
    (lambda (_%self300769%_ _%stx300770%_)
      (let* ((_%self300779%_ _%self300769%_)
             (_%$%g300791300808%_
              (lambda (_%$%g300792300805%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g300792300805%_))))
             (_%$%g300790300916%_
              (lambda (_%$%g300792300811%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g300792300811%_))
                    (let ((_%$%e300795300813%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g300792300811%_))))
                      (let ((_%$%hd300796300816%_ (##car _%$%e300795300813%_))
                            (_%$%tl300797300818%_ (##cdr _%$%e300795300813%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl300797300818%_))
                            (let ((_%$%e300798300821%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl300797300818%_))))
                              (let ((_%$%hd300799300824%_
                                     (##car _%$%e300798300821%_))
                                    (_%$%tl300800300826%_
                                     (##cdr _%$%e300798300821%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl300800300826%_))
                                    (let ((_%$%e300801300829%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl300800300826%_))))
                                      (let ((_%$%hd300802300832%_
                                             (##car _%$%e300801300829%_))
                                            (_%$%tl300803300834%_
                                             (##cdr _%$%e300801300829%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl300803300834%_))
                                            (let ((_%eid300853%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#identifier-symbol
                                                      _%$%hd300799300824%_))))
                                              (let* ((_%h300864%_
                                                      (##unchecked-structure-ref
                                                       _%self300779%_
                                                       '1
                                                       '#f
                                                       '#f))
                                                     (_%key300867%_
                                                      _%eid300853%_)
                                                     (_%update300870%_ 1+)
                                                     (_%default300873%_ '0)
                                                     (_%key300898%_
                                                      (let ((_%owner300890%_
                                                             _%h300864%_)
                                                            (_%candidate300892%_
                                                             _%key300867%_))
                                                        _%candidate300892%_))
                                                     (_%update300914%_
                                                      (let ((_%owner300900%_
                                                             _%h300864%_)
                                                            (_%candidate300902%_
                                                             _%update300870%_))
                                                        _%candidate300902%_)))
                                                (##fast-call
                                                 __hash-update!__case1
                                                 _%h300864%_
                                                 _%key300898%_
                                                 _%update300914%_
                                                 _%default300873%_))
                                              (let ()
                                                (##fast-call
                                                 gxc#compile-e__1
                                                 _%self300779%_
                                                 _%$%hd300802300832%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g300791300808%_
                                               _%$%g300792300811%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g300791300808%_
                                       _%$%g300792300811%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300791300808%_ _%$%g300792300811%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g300791300808%_ _%$%g300792300811%_))))))
        (declare (not safe))
        (_%$%g300790300916%_ _%stx300770%_))))
  (define gxc#collect-runtime-refs-setq%
    (lambda (_%self300747%_ _%stx300748%_)
      (let ((_%self300757%_ _%self300747%_))
        (gxc#__collect-runtime-refs-setq% _%self300757%_ _%stx300748%_))))
  (define gxc#find-body%
    (lambda (_%self300662%_ _%stx300663%_)
      (let* ((_%$%g300665300684%_
              (lambda (_%$%g300666300681%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g300666300681%_))))
             (_%$%g300664300744%_
              (lambda (_%$%g300666300687%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g300666300687%_))
                    (let ((_%$%e300668300689%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g300666300687%_))))
                      (let ((_%$%hd300669300692%_ (##car _%$%e300668300689%_))
                            (_%$%tl300670300694%_ (##cdr _%$%e300668300689%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl300670300694%_))
                            (let ((_g302436_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl300670300694%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target300671300697%_
                                       (##values-ref _g302436_ 0))
                                      (_%$%tl300673300699%_
                                       (##values-ref _g302436_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl300673300699%_))
                                      (letrec ((_%$%loop300674300702%_
                                                (lambda (_%$%hd300672300705%_
                                                         _%$%expr300678300707%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd300672300705%_))
                                                      (let ((_%$%e300675300709%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd300672300705%_))))
                                                        (let ((_%$%lp-hd300676300712%_
                                                               (##car _%$%e300675300709%_))
                                                              (_%$%lp-tl300677300714%_
                                                               (##cdr _%$%e300675300709%_)))
                                                          (let ((__tmp302437
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd300676300712%_
                               _%$%expr300678300707%_)))
                    (declare (not safe))
                    (_%$%loop300674300702%_
                     _%$%lp-tl300677300714%_
                     __tmp302437))))
              (let ((_%$%expr300679300717%_ (reverse _%$%expr300678300707%_)))
                (let ((__tmp302440
                       (lambda (_%$%g300732300734%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self300662%_
                            _%$%g300732300734%_))))
                      (__tmp302438
                       (let ((__tmp302439
                              (lambda (_%$%g300736300739%_ _%$%g300737300741%_)
                                (cons _%$%g300736300739%_
                                      _%$%g300737300741%_))))
                         (##fast-call
                          foldr__0
                          __tmp302439
                          '()
                          _%$%expr300679300717%_))))
                  (##fast-call ormap__0 __tmp302440 __tmp302438)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop300674300702%_
                                           _%$%target300671300697%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g300665300684%_
                                         _%$%g300666300687%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300665300684%_ _%$%g300666300687%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g300665300684%_ _%$%g300666300687%_))))))
        (declare (not safe))
        (_%$%g300664300744%_ _%stx300663%_))))
  (define gxc#find-begin-syntax%
    (lambda (_%self300658%_ _%stx300659%_)
      (let ((__tmp302442
             (lambda () (gxc#find-body% _%self300658%_ _%stx300659%_)))
            (__tmp302441
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp302442
         gx#current-expander-phi
         __tmp302441))))
  (define gxc#find-case-lambda%
    (lambda (_%self300551%_ _%stx300552%_)
      (let* ((_%$%g300554300579%_
              (lambda (_%$%g300555300576%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g300555300576%_))))
             (_%$%g300553300655%_
              (lambda (_%$%g300555300582%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g300555300582%_))
                    (let ((_%$%e300557300584%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g300555300582%_))))
                      (let ((_%$%hd300558300587%_ (##car _%$%e300557300584%_))
                            (_%$%tl300559300589%_ (##cdr _%$%e300557300584%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl300559300589%_))
                            (let ((_g302443_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl300559300589%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target300560300592%_
                                       (##values-ref _g302443_ 0))
                                      (_%$%tl300562300594%_
                                       (##values-ref _g302443_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl300562300594%_))
                                      (letrec ((_%$%loop300563300597%_
                                                (lambda (_%$%hd300561300600%_
                                                         _%$%body300567300602%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd300561300600%_))
                                                      (let ((_%$%e300564300604%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd300561300600%_))))
                                                        (let ((_%$%lp-hd300565300607%_
                                                               (##car _%$%e300564300604%_))
                                                              (_%$%lp-tl300566300609%_
                                                               (##cdr _%$%e300564300604%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd300565300607%_))
                      (let ((_%$%e300569300612%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd300565300607%_))))
                        (let ((_%$%hd300570300615%_
                               (##car _%$%e300569300612%_))
                              (_%$%tl300571300617%_
                               (##cdr _%$%e300569300612%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl300571300617%_))
                              (let ((_%$%e300572300620%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl300571300617%_))))
                                (let ((_%$%hd300573300623%_
                                       (##car _%$%e300572300620%_))
                                      (_%$%tl300574300625%_
                                       (##cdr _%$%e300572300620%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl300574300625%_))
                                      (let ((__tmp302444
                                             (cons _%$%hd300573300623%_
                                                   _%$%body300567300602%_)))
                                        (declare (not safe))
                                        (_%$%loop300563300597%_
                                         _%$%lp-tl300566300609%_
                                         __tmp302444))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g300554300579%_
                                         _%$%g300555300582%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g300554300579%_ _%$%g300555300582%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g300554300579%_ _%$%g300555300582%_)))))
              (let ((_%$%body300568300628%_ (reverse _%$%body300567300602%_)))
                (let ((__tmp302447
                       (lambda (_%$%g300643300645%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self300551%_
                            _%$%g300643300645%_))))
                      (__tmp302445
                       (let ((__tmp302446
                              (lambda (_%$%g300647300650%_ _%$%g300648300652%_)
                                (cons _%$%g300647300650%_
                                      _%$%g300648300652%_))))
                         (##fast-call
                          foldr__0
                          __tmp302446
                          '()
                          _%$%body300568300628%_))))
                  (##fast-call ormap__0 __tmp302447 __tmp302445)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop300563300597%_
                                           _%$%target300560300592%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g300554300579%_
                                         _%$%g300555300582%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300554300579%_ _%$%g300555300582%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g300554300579%_ _%$%g300555300582%_))))))
        (declare (not safe))
        (_%$%g300553300655%_ _%stx300552%_))))
  (define gxc#find-let-values%
    (lambda (_%self300405%_ _%stx300406%_)
      (let* ((_%$%g300408300443%_
              (lambda (_%$%g300409300440%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g300409300440%_))))
             (_%$%g300407300548%_
              (lambda (_%$%g300409300446%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g300409300446%_))
                    (let ((_%$%e300413300448%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g300409300446%_))))
                      (let ((_%$%hd300414300451%_ (##car _%$%e300413300448%_))
                            (_%$%tl300415300453%_ (##cdr _%$%e300413300448%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl300415300453%_))
                            (let ((_%$%e300416300456%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl300415300453%_))))
                              (let ((_%$%hd300417300459%_
                                     (##car _%$%e300416300456%_))
                                    (_%$%tl300418300461%_
                                     (##cdr _%$%e300416300456%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd300417300459%_))
                                    (let ((_g302448_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd300417300459%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target300419300464%_
                                               (##values-ref _g302448_ 0))
                                              (_%$%tl300421300466%_
                                               (##values-ref _g302448_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl300421300466%_))
                                              (letrec ((_%$%loop300422300469%_
                                                        (lambda (_%$%hd300420300472%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr300426300474%_
                         _%$%bind300427300475%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd300420300472%_))
                      (let ((_%$%e300423300477%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd300420300472%_))))
                        (let ((_%$%lp-hd300424300480%_
                               (##car _%$%e300423300477%_))
                              (_%$%lp-tl300425300482%_
                               (##cdr _%$%e300423300477%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd300424300480%_))
                              (let ((_%$%e300430300485%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd300424300480%_))))
                                (let ((_%$%hd300431300488%_
                                       (##car _%$%e300430300485%_))
                                      (_%$%tl300432300490%_
                                       (##cdr _%$%e300430300485%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl300432300490%_))
                                      (let ((_%$%e300433300493%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl300432300490%_))))
                                        (let ((_%$%hd300434300496%_
                                               (##car _%$%e300433300493%_))
                                              (_%$%tl300435300498%_
                                               (##cdr _%$%e300433300493%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl300435300498%_))
                                              (let ((__tmp302450
                                                     (cons _%$%hd300434300496%_
                                                           _%$%expr300426300474%_))
                                                    (__tmp302449
                                                     (cons _%$%hd300431300488%_
                                                           _%$%bind300427300475%_)))
                                                (declare (not safe))
                                                (_%$%loop300422300469%_
                                                 _%$%lp-tl300425300482%_
                                                 __tmp302450
                                                 __tmp302449))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g300408300443%_
                                                 _%$%g300409300446%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g300408300443%_
                                         _%$%g300409300446%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g300408300443%_ _%$%g300409300446%_)))))
                      (let ((_%$%expr300428300501%_
                             (reverse _%$%expr300426300474%_))
                            (_%$%bind300429300502%_
                             (reverse _%$%bind300427300475%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl300418300461%_))
                            (let ((_%$%e300436300504%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl300418300461%_))))
                              (let ((_%$%hd300437300507%_
                                     (##car _%$%e300436300504%_))
                                    (_%$%tl300438300509%_
                                     (##cdr _%$%e300436300504%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl300438300509%_))
                                    (let ((_%$e300545%_
                                           (let ((__tmp302453
                                                  (lambda (_%$%g300533300535%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self300405%_
                                                       _%$%g300533300535%_))))
                                                 (__tmp302451
                                                  (let ((__tmp302452
                                                         (lambda (_%$%g300537300540%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g300538300542%_)
                   (cons _%$%g300537300540%_ _%$%g300538300542%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp302452
                                                     '()
                                                     _%$%expr300428300501%_))))
                                             (##fast-call
                                              ormap__0
                                              __tmp302453
                                              __tmp302451))))
                                      (if _%$e300545%_
                                          _%$e300545%_
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self300405%_
                                             _%$%hd300437300507%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g300408300443%_
                                       _%$%g300409300446%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300408300443%_ _%$%g300409300446%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop300422300469%_
                                                   _%$%target300419300464%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g300408300443%_
                                                 _%$%g300409300446%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g300408300443%_
                                       _%$%g300409300446%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300408300443%_ _%$%g300409300446%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g300408300443%_ _%$%g300409300446%_))))))
        (declare (not safe))
        (_%$%g300407300548%_ _%stx300406%_))))
  (define gxc#__find-var-refs-ref%
    (lambda (_%self300330%_ _%stx300331%_)
      (let* ((_%self300340%_ _%self300330%_)
             (_%$%g300352300365%_
              (lambda (_%$%g300353300362%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g300353300362%_))))
             (_%$%g300351300402%_
              (lambda (_%$%g300353300368%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g300353300368%_))
                    (let ((_%$%e300355300370%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g300353300368%_))))
                      (let ((_%$%hd300356300373%_ (##car _%$%e300355300370%_))
                            (_%$%tl300357300375%_ (##cdr _%$%e300355300370%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl300357300375%_))
                            (let ((_%$%e300358300378%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl300357300375%_))))
                              (let ((_%$%hd300359300381%_
                                     (##car _%$%e300358300378%_))
                                    (_%$%tl300360300383%_
                                     (##cdr _%$%e300358300378%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl300360300383%_))
                                    (let ((__tmp302455
                                           (lambda (_%$%g300397300399%_)
                                             (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%$%hd300359300381%_
                                                _%$%g300397300399%_))))
                                          (__tmp302454
                                           (##unchecked-structure-ref
                                            _%self300340%_
                                            '1
                                            '#f
                                            '#f)))
                                      (##fast-call
                                       find
                                       __tmp302455
                                       __tmp302454))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g300352300365%_
                                       _%$%g300353300368%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300352300365%_ _%$%g300353300368%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g300352300365%_ _%$%g300353300368%_))))))
        (declare (not safe))
        (_%$%g300351300402%_ _%stx300331%_))))
  (define gxc#find-var-refs-ref%
    (lambda (_%self300308%_ _%stx300309%_)
      (let ((_%self300318%_ _%self300308%_))
        (gxc#__find-var-refs-ref% _%self300318%_ _%stx300309%_))))
  (define gxc#__find-var-refs-setq%
    (lambda (_%self300214%_ _%stx300215%_)
      (let* ((_%self300224%_ _%self300214%_)
             (_%$%g300236300253%_
              (lambda (_%$%g300237300250%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g300237300250%_))))
             (_%$%g300235300305%_
              (lambda (_%$%g300237300256%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g300237300256%_))
                    (let ((_%$%e300240300258%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g300237300256%_))))
                      (let ((_%$%hd300241300261%_ (##car _%$%e300240300258%_))
                            (_%$%tl300242300263%_ (##cdr _%$%e300240300258%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl300242300263%_))
                            (let ((_%$%e300243300266%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl300242300263%_))))
                              (let ((_%$%hd300244300269%_
                                     (##car _%$%e300243300266%_))
                                    (_%$%tl300245300271%_
                                     (##cdr _%$%e300243300266%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl300245300271%_))
                                    (let ((_%$%e300246300274%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl300245300271%_))))
                                      (let ((_%$%hd300247300277%_
                                             (##car _%$%e300246300274%_))
                                            (_%$%tl300248300279%_
                                             (##cdr _%$%e300246300274%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl300248300279%_))
                                            (let ((_%$e300302%_
                                                   (let ((__tmp302457
                                                          (lambda (_%$%g300297300299%_)
                                                            (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%hd300244300269%_
                                                               _%$%g300297300299%_))))
                                                         (__tmp302456
                                                          (##unchecked-structure-ref
                                                           _%self300224%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      find
                                                      __tmp302457
                                                      __tmp302456))))
                                              (if _%$e300302%_
                                                  _%$e300302%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self300224%_
                                                     _%$%hd300247300277%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g300236300253%_
                                               _%$%g300237300256%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g300236300253%_
                                       _%$%g300237300256%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g300236300253%_ _%$%g300237300256%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g300236300253%_ _%$%g300237300256%_))))))
        (declare (not safe))
        (_%$%g300235300305%_ _%stx300215%_))))
  (define gxc#find-var-refs-setq%
    (lambda (_%self300192%_ _%stx300193%_)
      (let ((_%self300202%_ _%self300192%_))
        (gxc#__find-var-refs-setq% _%self300202%_ _%stx300193%_)))))
