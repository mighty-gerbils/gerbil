(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#identifier-wrap::t
    (##fast-call
     make-class-type
     'gx#identifier-wrap::t
     'syntax
     (list AST::t)
     '(marks)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#identifier-wrap?
    (##fast-call __make-class-predicate gx#identifier-wrap::t))
  (define gx#make-identifier-wrap
    (lambda _%$args235476%_
      (##apply make-instance gx#identifier-wrap::t _%$args235476%_)))
  (define gx#identifier-wrap-marks
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'marks))
  (define gx#identifier-wrap-e
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'e))
  (define gx#identifier-wrap-source
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'source))
  (define gx#identifier-wrap-marks-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'marks))
  (define gx#identifier-wrap-e-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'e))
  (define gx#identifier-wrap-source-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'source))
  (define gx#&identifier-wrap-marks
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'marks))
  (define gx#&identifier-wrap-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'e))
  (define gx#&identifier-wrap-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'source))
  (define gx#&identifier-wrap-marks-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#identifier-wrap::t
     'marks))
  (define gx#&identifier-wrap-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#identifier-wrap::t 'e))
  (define gx#&identifier-wrap-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#identifier-wrap::t
     'source))
  (define gx#syntax-wrap::t
    (##fast-call
     make-class-type
     'gx#syntax-wrap::t
     'syntax
     (list AST::t)
     '(mark)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#syntax-wrap?
    (##fast-call __make-class-predicate gx#syntax-wrap::t))
  (define gx#make-syntax-wrap
    (lambda _%$args235473%_
      (##apply make-instance gx#syntax-wrap::t _%$args235473%_)))
  (define gx#syntax-wrap-mark
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'mark))
  (define gx#syntax-wrap-e
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'e))
  (define gx#syntax-wrap-source
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'source))
  (define gx#syntax-wrap-mark-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'mark))
  (define gx#syntax-wrap-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'e))
  (define gx#syntax-wrap-source-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'source))
  (define gx#&syntax-wrap-mark
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-wrap::t 'mark))
  (define gx#&syntax-wrap-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-wrap::t 'e))
  (define gx#&syntax-wrap-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-wrap::t
     'source))
  (define gx#&syntax-wrap-mark-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-wrap::t 'mark))
  (define gx#&syntax-wrap-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-wrap::t 'e))
  (define gx#&syntax-wrap-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-wrap::t
     'source))
  (define gx#syntax-quote::t
    (##fast-call
     make-class-type
     'gx#syntax-quote::t
     'syntax
     (list AST::t)
     '(context marks binding)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#syntax-quote?
    (##fast-call __make-class-predicate gx#syntax-quote::t))
  (define gx#make-syntax-quote
    (lambda _%$args235470%_
      (##apply make-instance gx#syntax-quote::t _%$args235470%_)))
  (define gx#syntax-quote-context
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'context))
  (define gx#syntax-quote-marks
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'marks))
  (define gx#syntax-quote-binding
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'binding))
  (define gx#syntax-quote-e
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'e))
  (define gx#syntax-quote-source
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'source))
  (define gx#syntax-quote-context-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'context))
  (define gx#syntax-quote-marks-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'marks))
  (define gx#syntax-quote-binding-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'binding))
  (define gx#syntax-quote-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'e))
  (define gx#syntax-quote-source-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'source))
  (define gx#&syntax-quote-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'context))
  (define gx#&syntax-quote-marks
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'marks))
  (define gx#&syntax-quote-binding
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'binding))
  (define gx#&syntax-quote-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-quote::t 'e))
  (define gx#&syntax-quote-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'source))
  (define gx#&syntax-quote-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'context))
  (define gx#&syntax-quote-marks-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'marks))
  (define gx#&syntax-quote-binding-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'binding))
  (define gx#&syntax-quote-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-quote::t 'e))
  (define gx#&syntax-quote-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'source))
  (define gx#identifier?
    (lambda (_%stx235468%_) (symbol? (gx#stx-e _%stx235468%_))))
  (define gx#identifier-quote?
    (lambda (_%stx235466%_)
      (if (##structure-direct-instance-of? _%stx235466%_ 'gx#syntax-quote::t)
          (symbol? (##unchecked-structure-ref _%stx235466%_ '1 '#f '#f))
          '#f)))
  (define gx#sealed-syntax?
    (lambda (_%stx235461%_)
      (if (##structure-direct-instance-of? _%stx235461%_ 'gx#syntax-quote::t)
          '#t
          (if (##structure-direct-instance-of?
               _%stx235461%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax?
               (##unchecked-structure-ref _%stx235461%_ '1 '#f '#f))
              '#f))))
  (define gx#sealed-syntax-unwrap
    (lambda (_%stx235456%_)
      (if (##structure-direct-instance-of? _%stx235456%_ 'gx#syntax-quote::t)
          _%stx235456%_
          (if (##structure-direct-instance-of?
               _%stx235456%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax-unwrap
               (##unchecked-structure-ref _%stx235456%_ '1 '#f '#f))
              '#f))))
  (define gx#syntax-e
    (lambda (_%stx235426%_)
      (if (##structure? _%stx235426%_)
          (let ((_%$e235428%_ (##type-id (##structure-type _%stx235426%_))))
            (if (eq? 'gx#syntax-wrap::t _%$e235428%_)
                (let _%lp235431%_ ((_%e235433%_
                                    (##unchecked-structure-ref
                                     _%stx235426%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%marks235434%_
                                    (cons (##unchecked-structure-ref
                                           _%stx235426%_
                                           '3
                                           '#f
                                           '#f)
                                          '())))
                  (if (##structure? _%e235433%_)
                      (let ((_%$e235437%_
                             (##type-id (##structure-type _%e235433%_))))
                        (if (eq? 'gx#syntax-wrap::t _%$e235437%_)
                            (_%lp235431%_
                             (##unchecked-structure-ref _%e235433%_ '1 '#f '#f)
                             (gx#apply-mark
                              (##unchecked-structure-ref
                               _%e235433%_
                               '3
                               '#f
                               '#f)
                              _%marks235434%_))
                            (if (or (eq? 'gx#syntax-quote::t _%$e235437%_)
                                    (eq? 'gx#identifier-wrap::t _%$e235437%_))
                                (##unchecked-structure-ref
                                 _%e235433%_
                                 '1
                                 '#f
                                 '#f)
                                (if (eq? 'AST::t _%$e235437%_)
                                    (_%lp235431%_
                                     (##unchecked-structure-ref
                                      _%e235433%_
                                      '1
                                      '#f
                                      '#f)
                                     _%marks235434%_)
                                    _%e235433%_))))
                      (if (null? _%marks235434%_)
                          _%e235433%_
                          (if (pair? _%e235433%_)
                              (cons (gx#stx-wrap
                                     (##car _%e235433%_)
                                     _%marks235434%_)
                                    (gx#stx-wrap
                                     (##cdr _%e235433%_)
                                     _%marks235434%_))
                              (if (vector? _%e235433%_)
                                  (vector-map
                                   (lambda (_%x235446%_)
                                     (gx#stx-wrap _%x235446%_ _%marks235434%_))
                                   _%e235433%_)
                                  (if (box? _%e235433%_)
                                      (box (gx#stx-wrap
                                            (unbox _%e235433%_)
                                            _%marks235434%_))
                                      _%e235433%_))))))
                (if (or (eq? 'AST::t _%$e235428%_)
                        (eq? 'gx#identifier-wrap::t _%$e235428%_)
                        (eq? 'gx#syntax-quote::t _%$e235428%_))
                    (##unchecked-structure-ref _%stx235426%_ '1 '#f '#f)
                    (if (##structure-instance-of? _%stx235426%_ 'AST::t)
                        (##unchecked-structure-ref _%stx235426%_ '1 '#f '#f)
                        _%stx235426%_))))
          _%stx235426%_)))
  (define gx#syntax->datum
    (lambda (_%stx235407%_)
      (if (##structure? _%stx235407%_)
          (let ((_%$e235410%_ (##type-id (##structure-type _%stx235407%_))))
            (if (or (eq? 'AST::t _%$e235410%_)
                    (eq? 'gx#syntax-wrap::t _%$e235410%_)
                    (eq? 'gx#identifier-wrap::t _%$e235410%_)
                    (eq? 'gx#syntax-quote::t _%$e235410%_))
                (gx#syntax->datum
                 (##unchecked-structure-ref _%stx235407%_ '1 '#f '#f))
                (if (##structure-instance-of? _%stx235407%_ 'AST::t)
                    (gx#syntax->datum
                     (##unchecked-structure-ref _%stx235407%_ '1 '#f '#f))
                    _%stx235407%_)))
          (if (pair? _%stx235407%_)
              (cons (gx#syntax->datum (##car _%stx235407%_))
                    (gx#syntax->datum (##cdr _%stx235407%_)))
              (if (vector? _%stx235407%_)
                  (vector-map gx#syntax->datum _%stx235407%_)
                  (if (box? _%stx235407%_)
                      (box (gx#syntax->datum (unbox _%stx235407%_)))
                      _%stx235407%_))))))
  (define gx#datum->syntax__%
    (lambda (_%stx235341%_ _%datum235342%_ _%src235343%_ _%quote?235344%_)
      (letrec ((_%wrap-datum235346%_
                (lambda (_%e235379%_ _%marks235380%_)
                  (_%wrap-inner235348%_
                   _%e235379%_
                   (lambda (_%$%g235381235383%_)
                     (##structure
                      gx#identifier-wrap::t
                      _%$%g235381235383%_
                      _%src235343%_
                      _%marks235380%_)))))
               (_%wrap-quote235347%_
                (lambda (_%e235371%_ _%ctx235372%_ _%marks235373%_)
                  (_%wrap-inner235348%_
                   _%e235371%_
                   (lambda (_%$%g235374235376%_)
                     (##structure
                      gx#syntax-quote::t
                      _%$%g235374235376%_
                      _%src235343%_
                      _%ctx235372%_
                      _%marks235373%_
                      '#f)))))
               (_%wrap-inner235348%_
                (lambda (_%e235359%_ _%wrap-e235360%_)
                  (let _%recur235362%_ ((_%e235364%_ _%e235359%_))
                    (if (symbol? _%e235364%_)
                        (_%wrap-e235360%_ _%e235364%_)
                        (if (pair? _%e235364%_)
                            (cons (_%recur235362%_ (##car _%e235364%_))
                                  (_%recur235362%_ (##cdr _%e235364%_)))
                            (if (vector? _%e235364%_)
                                (vector-map _%recur235362%_ _%e235364%_)
                                (if (box? _%e235364%_)
                                    (box (_%recur235362%_ (unbox _%e235364%_)))
                                    _%e235364%_)))))))
               (_%wrap-outer235349%_
                (lambda (_%e235357%_)
                  (if (##structure-instance-of? _%e235357%_ 'AST::t)
                      _%e235357%_
                      (##structure AST::t _%e235357%_ _%src235343%_)))))
        (if (##structure-instance-of? _%datum235342%_ 'AST::t)
            _%datum235342%_
            (if _%stx235341%_
                (if (gx#identifier? _%stx235341%_)
                    (let ((_%stx235354%_ (gx#stx-unwrap__0 _%stx235341%_)))
                      (_%wrap-outer235349%_
                       (if (##structure-direct-instance-of?
                            _%stx235354%_
                            'gx#syntax-quote::t)
                           (if _%quote?235344%_
                               (_%wrap-quote235347%_
                                _%datum235342%_
                                (##unchecked-structure-ref
                                 _%stx235354%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-ref
                                 _%stx235354%_
                                 '4
                                 '#f
                                 '#f))
                               (_%wrap-datum235346%_
                                _%datum235342%_
                                (##unchecked-structure-ref
                                 _%stx235354%_
                                 '4
                                 '#f
                                 '#f)))
                           (_%wrap-datum235346%_
                            _%datum235342%_
                            (##unchecked-structure-ref
                             _%stx235354%_
                             '3
                             '#f
                             '#f)))))
                    (error '"Bad template syntax; expected identifier"
                           _%stx235341%_))
                (##structure AST::t _%datum235342%_ _%src235343%_))))))
  (define gx#datum->syntax__0
    (lambda (_%stx235389%_ _%datum235390%_)
      (let* ((_%src235392%_ '#f) (_%quote?235394%_ '#t))
        (gx#datum->syntax__%
         _%stx235389%_
         _%datum235390%_
         _%src235392%_
         _%quote?235394%_))))
  (define gx#datum->syntax__1
    (lambda (_%stx235396%_ _%datum235397%_ _%src235398%_)
      (let ((_%quote?235400%_ '#t))
        (gx#datum->syntax__%
         _%stx235396%_
         _%datum235397%_
         _%src235398%_
         _%quote?235400%_))))
  (define gx#datum->syntax
    (lambda (_g235558_
             _g235559_
             #!optional
             (_g235560_ '#!missing-argument)
             (_g235561_ '#!missing-argument))
      (cond ((##eq? _g235560_ '#!missing-argument)
             (gx#datum->syntax__0 _g235558_ _g235559_))
            ((##eq? _g235561_ '#!missing-argument)
             (gx#datum->syntax__1 _g235558_ _g235559_ _g235560_))
            (else
             (gx#datum->syntax__% _g235558_ _g235559_ _g235560_ _g235561_)))))
  (define gx#stx-unwrap__%
    (lambda (_%stx235306%_ _%marks235307%_)
      (let _%lp235309%_ ((_%e235311%_ _%stx235306%_)
                         (_%marks235312%_ _%marks235307%_)
                         (_%src235313%_ (gx#stx-source _%stx235306%_)))
        (if (##structure? _%e235311%_)
            (let ((_%$e235316%_ (##type-id (##structure-type _%e235311%_))))
              (if (eq? 'gx#syntax-wrap::t _%$e235316%_)
                  (_%lp235309%_
                   (##unchecked-structure-ref _%e235311%_ '1 '#f '#f)
                   (gx#apply-mark
                    (##unchecked-structure-ref _%e235311%_ '3 '#f '#f)
                    _%marks235312%_)
                   (##unchecked-structure-ref _%e235311%_ '2 '#f '#f))
                  (if (eq? 'gx#identifier-wrap::t _%$e235316%_)
                      (if (null? _%marks235312%_)
                          _%e235311%_
                          (##structure
                           gx#identifier-wrap::t
                           (##unchecked-structure-ref _%e235311%_ '1 '#f '#f)
                           (##unchecked-structure-ref _%e235311%_ '2 '#f '#f)
                           (##fast-call
                            foldl__0
                            gx#apply-mark
                            (##unchecked-structure-ref _%e235311%_ '3 '#f '#f)
                            _%marks235312%_)))
                      (if (eq? 'gx#syntax-quote::t _%$e235316%_)
                          _%e235311%_
                          (if (eq? 'AST::t _%$e235316%_)
                              (_%lp235309%_
                               (##unchecked-structure-ref
                                _%e235311%_
                                '1
                                '#f
                                '#f)
                               _%marks235312%_
                               (##unchecked-structure-ref
                                _%e235311%_
                                '2
                                '#f
                                '#f))
                              (if (##structure-instance-of?
                                   _%e235311%_
                                   'AST::t)
                                  (_%lp235309%_
                                   (##unchecked-structure-ref
                                    _%e235311%_
                                    '1
                                    '#f
                                    '#f)
                                   _%marks235312%_
                                   (##unchecked-structure-ref
                                    _%e235311%_
                                    '2
                                    '#f
                                    '#f))
                                  _%e235311%_))))))
            (if (symbol? _%e235311%_)
                (##structure
                 gx#identifier-wrap::t
                 _%e235311%_
                 _%src235313%_
                 (if (or (null? _%marks235312%_) (null? (cdr _%marks235312%_)))
                     _%marks235312%_
                     (reverse _%marks235312%_)))
                (if (null? _%marks235312%_)
                    _%e235311%_
                    (if (pair? _%e235311%_)
                        (cons (gx#stx-wrap (##car _%e235311%_) _%marks235312%_)
                              (gx#stx-wrap
                               (##cdr _%e235311%_)
                               _%marks235312%_))
                        (if (vector? _%e235311%_)
                            (vector-map
                             (lambda (_%x235326%_)
                               (gx#stx-wrap _%x235326%_ _%marks235312%_))
                             _%e235311%_)
                            (if (box? _%e235311%_)
                                (box (gx#stx-wrap
                                      (unbox _%e235311%_)
                                      _%marks235312%_))
                                _%e235311%_)))))))))
  (define gx#stx-unwrap__0
    (lambda (_%stx235333%_)
      (let ((_%marks235335%_ '()))
        (gx#stx-unwrap__% _%stx235333%_ _%marks235335%_))))
  (define gx#stx-unwrap
    (lambda (_g235562_ #!optional (_g235563_ '#!missing-argument))
      (cond ((##eq? _g235563_ '#!missing-argument)
             (gx#stx-unwrap__0 _g235562_))
            (else (gx#stx-unwrap__% _g235562_ _g235563_)))))
  (define gx#stx-wrap
    (lambda (_%stx235297%_ _%marks235298%_)
      (let _%lp235300%_ ((_%rest235302%_ _%marks235298%_)
                         (_%stx235303%_ _%stx235297%_))
        (if (null? _%rest235302%_)
            _%stx235303%_
            (_%lp235300%_
             (cdr _%rest235302%_)
             (gx#stx-apply-mark _%stx235303%_ (car _%rest235302%_)))))))
  (define gx#stx-rewrap
    (lambda (_%stx235290%_ _%marks235291%_)
      (let _%recur235293%_ ((_%rest235295%_ _%marks235291%_))
        (if (null? _%rest235295%_)
            _%stx235290%_
            (gx#stx-apply-mark
             (_%recur235293%_ (cdr _%rest235295%_))
             (car _%rest235295%_))))))
  (define gx#stx-apply-mark
    (lambda (_%stx235281%_ _%mark235282%_)
      (if (##structure? _%stx235281%_)
          (let ((_%$e235284%_ (##type-id (##structure-type _%stx235281%_))))
            (if (eq? 'gx#syntax-quote::t _%$e235284%_)
                _%stx235281%_
                (if (eq? 'gx#syntax-wrap::t _%$e235284%_)
                    (if (eq? _%mark235282%_
                             (##unchecked-structure-ref
                              _%stx235281%_
                              '3
                              '#f
                              '#f))
                        (##unchecked-structure-ref _%stx235281%_ '1 '#f '#f)
                        (##structure
                         gx#syntax-wrap::t
                         _%stx235281%_
                         (##unchecked-structure-ref _%stx235281%_ '2 '#f '#f)
                         _%mark235282%_))
                    (if (or (eq? 'AST::t _%$e235284%_)
                            (eq? 'gx#identifier-wrap::t _%$e235284%_))
                        (##structure
                         gx#syntax-wrap::t
                         _%stx235281%_
                         (##unchecked-structure-ref _%stx235281%_ '2 '#f '#f)
                         _%mark235282%_)
                        (##structure
                         gx#syntax-wrap::t
                         _%stx235281%_
                         (if (##structure-instance-of? _%stx235281%_ 'AST::t)
                             (##unchecked-structure-ref
                              _%stx235281%_
                              '2
                              '#f
                              '#f)
                             '#f)
                         _%mark235282%_)))))
          (##structure gx#syntax-wrap::t _%stx235281%_ '#f _%mark235282%_))))
  (define gx#apply-mark
    (lambda (_%mark235278%_ _%marks235279%_)
      (if (and (pair? _%marks235279%_)
               (eq? _%mark235278%_ (##car _%marks235279%_)))
          (##cdr _%marks235279%_)
          (cons _%mark235278%_ _%marks235279%_))))
  (define gx#stx-e
    (lambda (_%stx235263%_)
      (let _%lp235265%_ ((_%e235267%_ _%stx235263%_))
        (if (##structure? _%e235267%_)
            (let ((_%$e235269%_ (##type-id (##structure-type _%e235267%_))))
              (if (eq? 'gx#syntax-wrap::t _%$e235269%_)
                  (_%lp235265%_
                   (##unchecked-structure-ref _%e235267%_ '1 '#f '#f))
                  (if (or (eq? 'AST::t _%$e235269%_)
                          (eq? 'gx#identifier-wrap::t _%$e235269%_)
                          (eq? 'gx#syntax-quote::t _%$e235269%_))
                      (##unchecked-structure-ref _%e235267%_ '1 '#f '#f)
                      (if (##structure-instance-of? _%e235267%_ 'AST::t)
                          (##unchecked-structure-ref _%e235267%_ '1 '#f '#f)
                          _%e235267%_))))
            _%e235267%_))))
  (define gx#stx-source
    (lambda (_%stx235249%_)
      (if (##structure? _%stx235249%_)
          (let ((_%$e235251%_ (##type-id (##structure-type _%stx235249%_))))
            (if (or (eq? 'AST::t _%$e235251%_)
                    (eq? 'gx#syntax-wrap::t _%$e235251%_)
                    (eq? 'gx#identifier-wrap::t _%$e235251%_)
                    (eq? 'gx#syntax-quote::t _%$e235251%_))
                (##unchecked-structure-ref _%stx235249%_ '2 '#f '#f)
                (if (##structure-instance-of? _%stx235249%_ 'AST::t)
                    (##unchecked-structure-ref _%stx235249%_ '2 '#f '#f)
                    '#f)))
          '#f)))
  (define gx#stx-wrap-source
    (lambda (_%stx235243%_ _%src235244%_)
      (if (or (##structure-instance-of? _%stx235243%_ 'AST::t)
              (not _%src235244%_))
          _%stx235243%_
          (##structure AST::t _%stx235243%_ _%src235244%_))))
  (define gx#stx-datum?
    (lambda (_%stx235241%_) (gx#self-quoting? (gx#stx-e _%stx235241%_))))
  (define gx#self-quoting?
    (lambda (_%x235224%_)
      (let ((_%$e235226%_ (##fast-call immediate? _%x235224%_)))
        (if _%$e235226%_
            _%$e235226%_
            (let ((_%$e235229%_ (number? _%x235224%_)))
              (if _%$e235229%_
                  _%$e235229%_
                  (let ((_%$e235232%_ (keyword? _%x235224%_)))
                    (if _%$e235232%_
                        _%$e235232%_
                        (let ((_%$e235235%_ (string? _%x235224%_)))
                          (if _%$e235235%_
                              _%$e235235%_
                              (let ((_%$e235238%_ (vector? _%x235224%_)))
                                (if _%$e235238%_
                                    _%$e235238%_
                                    (u8vector? _%x235224%_)))))))))))))
  (define gx#stx-boolean?
    (lambda (_%e235222%_) (boolean? (gx#stx-e _%e235222%_))))
  (define gx#stx-keyword?
    (lambda (_%e235220%_) (keyword? (gx#stx-e _%e235220%_))))
  (define gx#stx-char? (lambda (_%e235218%_) (char? (gx#stx-e _%e235218%_))))
  (define gx#stx-number?
    (lambda (_%e235216%_) (number? (gx#stx-e _%e235216%_))))
  (define gx#stx-fixnum?
    (lambda (_%e235214%_) (fixnum? (gx#stx-e _%e235214%_))))
  (define gx#stx-string?
    (lambda (_%e235212%_) (string? (gx#stx-e _%e235212%_))))
  (define gx#stx-null? (lambda (_%e235210%_) (null? (gx#stx-e _%e235210%_))))
  (define gx#stx-pair? (lambda (_%e235208%_) (pair? (gx#stx-e _%e235208%_))))
  (define gx#stx-list?
    (lambda (_%e235170%_)
      (let* ((_%$%g235171235180%_ (gx#stx-e _%e235170%_))
             (_%$%E235174235184%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g235171235180%_
                       '([_ . rest])
                       '(tail))
                '#!void)))
        (let ((_%$%K235176235200%_
               (lambda (_%rest235198%_) (gx#stx-list? _%rest235198%_)))
              (_%$%K235175235190%_
               (lambda (_%tail235188%_) (null? _%tail235188%_))))
          (if (pair? _%$%g235171235180%_)
              (let* ((_%$%tl235178235203%_ (##cdr _%$%g235171235180%_))
                     (_%rest235206%_ _%$%tl235178235203%_))
                (gx#stx-list? _%rest235206%_))
              (let ((_%tail235193%_ _%$%g235171235180%_))
                (null? _%tail235193%_)))))))
  (define gx#stx-pair/null?
    (lambda (_%e235163%_)
      (let* ((_%e235165%_ (gx#stx-e _%e235163%_))
             (_%$e235167%_ (pair? _%e235165%_)))
        (if _%$e235167%_ _%$e235167%_ (null? _%e235165%_)))))
  (define gx#stx-vector?
    (lambda (_%e235161%_) (vector? (gx#stx-e _%e235161%_))))
  (define gx#stx-box? (lambda (_%e235159%_) (box? (gx#stx-e _%e235159%_))))
  (define gx#stx-eq?
    (lambda (_%x235156%_ _%y235157%_)
      (eq? (gx#stx-e _%x235156%_) (gx#stx-e _%y235157%_))))
  (define gx#stx-eqv?
    (lambda (_%x235153%_ _%y235154%_)
      (eqv? (gx#stx-e _%x235153%_) (gx#stx-e _%y235154%_))))
  (define gx#stx-equal?
    (lambda (_%x235150%_ _%y235151%_)
      (equal? (gx#stx-e _%x235150%_) (gx#stx-e _%y235151%_))))
  (define gx#stx-false? (lambda (_%x235148%_) (not (gx#stx-e _%x235148%_))))
  (define gx#generated-names (make-hash-table-eq 'weak-keys: '#t))
  (define gx#generated-name?
    (lambda (_%name235146%_)
      (##fast-call hash-get gx#generated-names _%name235146%_)))
  (define gx#make-generated-name
    (lambda (_%hint235142%_)
      (let ((_%name235144%_ (make-symbol__1 '"$%" (gensym _%hint235142%_))))
        (##fast-call hash-put! gx#generated-names _%name235144%_ '#t)
        _%name235144%_)))
  (define gx#stx-identifier
    (lambda (_%template235134%_ . _%args235135%_)
      (let* ((_%parts235137%_ (gx#syntax->datum _%args235135%_))
             (_%name235139%_
              (let ((_g235556_ make-symbol) (_g235557_ _%parts235137%_))
                (if (list? _g235557_)
                    (##apply _g235556_ _g235557_)
                    (apply _g235556_ _g235557_)))))
        (if (gx#generated-part? _%parts235137%_)
            (##fast-call hash-put! gx#generated-names _%name235139%_ '#t)
            '#!void)
        (gx#datum->syntax__1
         _%template235134%_
         _%name235139%_
         (gx#stx-source _%template235134%_)))))
  (define gx#generated-part?
    (lambda (_%part235126%_)
      (if (symbol? _%part235126%_)
          (gx#generated-name? _%part235126%_)
          (if (pair? _%part235126%_)
              (let ((_%$e235130%_ (gx#generated-part? (##car _%part235126%_))))
                (if _%$e235130%_
                    _%$e235130%_
                    (gx#generated-part? (##cdr _%part235126%_))))
              '#f))))
  (define gx#stx-identifier-marks
    (lambda (_%stx235124%_)
      (gx#stx-identifier-marks* (gx#stx-unwrap__0 _%stx235124%_))))
  (define gx#stx-identifier-marks*
    (lambda (_%stx235119%_)
      (if (##structure-direct-instance-of?
           _%stx235119%_
           'gx#identifier-wrap::t)
          (##unchecked-structure-ref _%stx235119%_ '3 '#f '#f)
          (if (##structure-direct-instance-of?
               _%stx235119%_
               'gx#syntax-quote::t)
              (##unchecked-structure-ref _%stx235119%_ '4 '#f '#f)
              (error '"Bad wrap; expected unwrapped identifier"
                     _%stx235119%_)))))
  (define gx#stx-identifier-context
    (lambda (_%stx235115%_)
      (let ((_%stx235117%_ (gx#stx-unwrap__0 _%stx235115%_)))
        (if (gx#identifier-quote? _%stx235117%_)
            (##unchecked-structure-ref _%stx235117%_ '3 '#f '#f)
            '#f))))
  (define gx#identifier-list?
    (lambda (_%stx235070%_)
      (let* ((_%$%g235071235081%_ (gx#stx-e _%stx235070%_))
             (_%$%else235074235089%_ (lambda () '#f)))
        (let ((_%$%K235077235103%_
               (lambda (_%rest235100%_ _%hd235101%_)
                 (if (gx#identifier? _%hd235101%_)
                     (gx#identifier-list? _%rest235100%_)
                     '#f)))
              (_%$%K235076235094%_ (lambda () '#t)))
          (let ((_%$%try-match235073235097%_
                 (lambda ()
                   (if (null? _%$%g235071235081%_)
                       (_%$%K235076235094%_)
                       (_%$%else235074235089%_)))))
            (if (pair? _%$%g235071235081%_)
                (let ((_%$%tl235079235108%_ (##cdr _%$%g235071235081%_))
                      (_%$%hd235078235106%_ (##car _%$%g235071235081%_)))
                  (let ((_%hd235111%_ _%$%hd235078235106%_)
                        (_%rest235113%_ _%$%tl235079235108%_))
                    (_%$%K235077235103%_ _%rest235113%_ _%hd235111%_)))
                (_%$%try-match235073235097%_)))))))
  (define gx#genident__%
    (lambda (_%e235050%_ _%src235051%_)
      (gx#datum->syntax__1
       (if (gx#identifier? _%src235051%_) _%src235051%_ '#f)
       (gx#make-generated-name
        (let ((_%e235053%_ (gx#stx-e _%e235050%_)))
          (if (symbol? _%e235053%_) _%e235053%_ 'g)))
       _%src235051%_)))
  (define gx#genident__0
    (lambda ()
      (let* ((_%e235059%_ 'g) (_%src235061%_ '#f))
        (gx#genident__% _%e235059%_ _%src235061%_))))
  (define gx#genident__1
    (lambda (_%e235063%_)
      (let ((_%src235065%_ '#f)) (gx#genident__% _%e235063%_ _%src235065%_))))
  (define gx#genident
    (lambda (#!optional
             (_g235564_ '#!missing-argument)
             (_g235565_ '#!missing-argument))
      (cond ((##eq? _g235564_ '#!missing-argument) (gx#genident__0))
            ((##eq? _g235565_ '#!missing-argument) (gx#genident__1 _g235564_))
            (else (gx#genident__% _g235564_ _g235565_)))))
  (define gx#gentemps
    (lambda (_%stx-lst235045%_)
      (gx#stx-map1
       (lambda (_%x235047%_) (gx#genident__% _%x235047%_ _%x235047%_))
       _%stx-lst235045%_)))
  (define gx#syntax->list
    (lambda (_%stx235043%_) (gx#stx-map1 values _%stx235043%_)))
  (define gx#stx-car
    (lambda (_%stx235040%_)
      (declare (safe))
      (car (gx#syntax-e _%stx235040%_))))
  (define gx#stx-cdr
    (lambda (_%stx235037%_)
      (declare (safe))
      (cdr (gx#syntax-e _%stx235037%_))))
  (define gx#stx-length
    (lambda (_%stx235002%_)
      (let _%lp235004%_ ((_%rest235006%_ _%stx235002%_) (_%n235007%_ '0))
        (let* ((_%$%g235008235016%_ (gx#stx-e _%rest235006%_))
               (_%$%else235010235024%_ (lambda () _%n235007%_))
               (_%$%K235012235029%_
                (lambda (_%rest235027%_)
                  (_%lp235004%_ _%rest235027%_ (fx+ _%n235007%_ '1)))))
          (if (pair? _%$%g235008235016%_)
              (let* ((_%$%tl235014235032%_ (##cdr _%$%g235008235016%_))
                     (_%rest235035%_ _%$%tl235014235032%_))
                (_%$%K235012235029%_ _%rest235035%_))
              (_%$%else235010235024%_))))))
  (define gx#stx-for-each
    (lambda (_g235566_ _g235567_ #!optional (_g235568_ '#!missing-argument))
      (cond ((##eq? _g235568_ '#!missing-argument)
             (gx#stx-for-each1 _g235566_ _g235567_))
            (else (gx#stx-for-each2 _g235566_ _g235567_ _g235568_)))))
  (define gx#stx-for-each1
    (lambda (_%f234945%_ _%stx234946%_)
      (if (procedure? _%f234945%_)
          '#!void
          (error '"expected procedure" _%f234945%_))
      (let _%lp234948%_ ((_%rest234950%_ _%stx234946%_))
        (let* ((_%$%g234951234961%_ (gx#syntax-e _%rest234950%_))
               (_%$%else234954234969%_
                (lambda () (_%f234945%_ _%rest234950%_))))
          (let ((_%$%K234957234983%_
                 (lambda (_%rest234980%_ _%hd234981%_)
                   (_%f234945%_ _%hd234981%_)
                   (_%lp234948%_ _%rest234980%_)))
                (_%$%K234956234974%_ (lambda () '#!void)))
            (let ((_%$%try-match234953234977%_
                   (lambda ()
                     (if (null? _%$%g234951234961%_)
                         (_%$%K234956234974%_)
                         (_%$%else234954234969%_)))))
              (if (pair? _%$%g234951234961%_)
                  (let ((_%$%tl234959234988%_ (##cdr _%$%g234951234961%_))
                        (_%$%hd234958234986%_ (##car _%$%g234951234961%_)))
                    (let ((_%hd234991%_ _%$%hd234958234986%_)
                          (_%rest234993%_ _%$%tl234959234988%_))
                      (_%$%K234957234983%_ _%rest234993%_ _%hd234991%_)))
                  (_%$%try-match234953234977%_))))))))
  (define gx#stx-for-each2
    (lambda (_%f234850%_ _%xstx234851%_ _%ystx234852%_)
      (if (procedure? _%f234850%_)
          '#!void
          (error '"expected procedure" _%f234850%_))
      (let _%lp234854%_ ((_%xrest234856%_ _%xstx234851%_)
                         (_%yrest234857%_ _%ystx234852%_))
        (let* ((_%$%g234858234868%_ (gx#syntax-e _%xrest234856%_))
               (_%$%else234861234876%_ (lambda () '#!void)))
          (let ((_%$%K234864234933%_
                 (lambda (_%xrest234902%_ _%xhd234903%_)
                   (let* ((_%$%g234904234911%_ (gx#syntax-e _%yrest234857%_))
                          (_%$%E234906234915%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g234904234911%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K234907234921%_
                           (lambda (_%yrest234918%_ _%yhd234919%_)
                             (_%f234850%_ _%xhd234903%_ _%yhd234919%_)
                             (_%lp234854%_ _%xrest234902%_ _%yrest234918%_))))
                     (if (pair? _%$%g234904234911%_)
                         (let ((_%$%hd234908234924%_
                                (##car _%$%g234904234911%_))
                               (_%$%tl234909234926%_
                                (##cdr _%$%g234904234911%_)))
                           (let* ((_%yhd234929%_ _%$%hd234908234924%_)
                                  (_%yrest234931%_ _%$%tl234909234926%_))
                             (_%$%K234907234921%_
                              _%yrest234931%_
                              _%yhd234929%_)))
                         (_%$%E234906234915%_)))))
                (_%$%K234863234896%_
                 (lambda ()
                   (let* ((_%$%yrest234880234885%_ _%yrest234857%_)
                          (_%$%E234882234889%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest234880234885%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K234883234893%_
                           (lambda ()
                             (_%f234850%_ _%xrest234856%_ _%yrest234857%_))))
                     (if (gx#stx-null? _%$%yrest234880234885%_)
                         (_%$%E234882234889%_)
                         (_%$%K234883234893%_))))))
            (let ((_%$%try-match234860234899%_
                   (lambda ()
                     (if (null? _%$%g234858234868%_)
                         (_%$%else234861234876%_)
                         (_%$%K234863234896%_)))))
              (if (pair? _%$%g234858234868%_)
                  (let ((_%$%tl234866234938%_ (##cdr _%$%g234858234868%_))
                        (_%$%hd234865234936%_ (##car _%$%g234858234868%_)))
                    (let ((_%xhd234941%_ _%$%hd234865234936%_)
                          (_%xrest234943%_ _%$%tl234866234938%_))
                      (_%$%K234864234933%_ _%xrest234943%_ _%xhd234941%_)))
                  (_%$%try-match234860234899%_))))))))
  (define gx#stx-map
    (lambda (_g235569_ _g235570_ #!optional (_g235571_ '#!missing-argument))
      (cond ((##eq? _g235571_ '#!missing-argument)
             (gx#stx-map1 _g235569_ _g235570_))
            (else (gx#stx-map2 _g235569_ _g235570_ _g235571_)))))
  (define gx#stx-map1
    (lambda (_%f234793%_ _%stx234794%_)
      (if (procedure? _%f234793%_)
          '#!void
          (error '"expected procedure" _%f234793%_))
      (let _%recur234796%_ ((_%rest234798%_ _%stx234794%_))
        (let* ((_%$%g234799234809%_ (gx#syntax-e _%rest234798%_))
               (_%$%else234802234817%_
                (lambda () (_%f234793%_ _%rest234798%_))))
          (let ((_%$%K234805234831%_
                 (lambda (_%rest234828%_ _%hd234829%_)
                   (cons (_%f234793%_ _%hd234829%_)
                         (_%recur234796%_ _%rest234828%_))))
                (_%$%K234804234822%_ (lambda () '())))
            (let ((_%$%try-match234801234825%_
                   (lambda ()
                     (if (null? _%$%g234799234809%_)
                         (_%$%K234804234822%_)
                         (_%$%else234802234817%_)))))
              (if (pair? _%$%g234799234809%_)
                  (let ((_%$%tl234807234836%_ (##cdr _%$%g234799234809%_))
                        (_%$%hd234806234834%_ (##car _%$%g234799234809%_)))
                    (let ((_%hd234839%_ _%$%hd234806234834%_)
                          (_%rest234841%_ _%$%tl234807234836%_))
                      (_%$%K234805234831%_ _%rest234841%_ _%hd234839%_)))
                  (_%$%try-match234801234825%_))))))))
  (define gx#stx-map2
    (lambda (_%f234698%_ _%xstx234699%_ _%ystx234700%_)
      (if (procedure? _%f234698%_)
          '#!void
          (error '"expected procedure" _%f234698%_))
      (let _%recur234702%_ ((_%xrest234704%_ _%xstx234699%_)
                            (_%yrest234705%_ _%ystx234700%_))
        (let* ((_%$%g234706234716%_ (gx#syntax-e _%xrest234704%_))
               (_%$%else234709234724%_ (lambda () '())))
          (let ((_%$%K234712234781%_
                 (lambda (_%xrest234750%_ _%xhd234751%_)
                   (let* ((_%$%g234752234759%_ (gx#syntax-e _%yrest234705%_))
                          (_%$%E234754234763%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g234752234759%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K234755234769%_
                           (lambda (_%yrest234766%_ _%yhd234767%_)
                             (cons (_%f234698%_ _%xhd234751%_ _%yhd234767%_)
                                   (_%recur234702%_
                                    _%xrest234750%_
                                    _%yrest234766%_)))))
                     (if (pair? _%$%g234752234759%_)
                         (let ((_%$%hd234756234772%_
                                (##car _%$%g234752234759%_))
                               (_%$%tl234757234774%_
                                (##cdr _%$%g234752234759%_)))
                           (let* ((_%yhd234777%_ _%$%hd234756234772%_)
                                  (_%yrest234779%_ _%$%tl234757234774%_))
                             (_%$%K234755234769%_
                              _%yrest234779%_
                              _%yhd234777%_)))
                         (_%$%E234754234763%_)))))
                (_%$%K234711234744%_
                 (lambda ()
                   (let* ((_%$%yrest234728234733%_ _%yrest234705%_)
                          (_%$%E234730234737%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest234728234733%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K234731234741%_
                           (lambda ()
                             (_%f234698%_ _%xrest234704%_ _%yrest234705%_))))
                     (if (gx#stx-null? _%$%yrest234728234733%_)
                         (_%$%E234730234737%_)
                         (_%$%K234731234741%_))))))
            (let ((_%$%try-match234708234747%_
                   (lambda ()
                     (if (null? _%$%g234706234716%_)
                         (_%$%else234709234724%_)
                         (_%$%K234711234744%_)))))
              (if (pair? _%$%g234706234716%_)
                  (let ((_%$%tl234714234786%_ (##cdr _%$%g234706234716%_))
                        (_%$%hd234713234784%_ (##car _%$%g234706234716%_)))
                    (let ((_%xhd234789%_ _%$%hd234713234784%_)
                          (_%xrest234791%_ _%$%tl234714234786%_))
                      (_%$%K234712234781%_ _%xrest234791%_ _%xhd234789%_)))
                  (_%$%try-match234708234747%_))))))))
  (define gx#stx-andmap
    (lambda (_%f234648%_ _%stx234649%_)
      (if (procedure? _%f234648%_)
          '#!void
          (error '"expected procedure" _%f234648%_))
      (let _%lp234651%_ ((_%rest234653%_ _%stx234649%_))
        (let* ((_%$%g234654234664%_ (gx#syntax-e _%rest234653%_))
               (_%$%else234657234672%_
                (lambda () (_%f234648%_ _%rest234653%_))))
          (let ((_%$%K234660234686%_
                 (lambda (_%rest234683%_ _%hd234684%_)
                   (if (_%f234648%_ _%hd234684%_)
                       (_%lp234651%_ _%rest234683%_)
                       '#f)))
                (_%$%K234659234677%_ (lambda () '#t)))
            (let ((_%$%try-match234656234680%_
                   (lambda ()
                     (if (null? _%$%g234654234664%_)
                         (_%$%K234659234677%_)
                         (_%$%else234657234672%_)))))
              (if (pair? _%$%g234654234664%_)
                  (let ((_%$%tl234662234691%_ (##cdr _%$%g234654234664%_))
                        (_%$%hd234661234689%_ (##car _%$%g234654234664%_)))
                    (let ((_%hd234694%_ _%$%hd234661234689%_)
                          (_%rest234696%_ _%$%tl234662234691%_))
                      (_%$%K234660234686%_ _%rest234696%_ _%hd234694%_)))
                  (_%$%try-match234656234680%_))))))))
  (define gx#stx-ormap
    (lambda (_%f234595%_ _%stx234596%_)
      (if (procedure? _%f234595%_)
          '#!void
          (error '"expected procedure" _%f234595%_))
      (let _%lp234598%_ ((_%rest234600%_ _%stx234596%_))
        (let* ((_%$%g234601234611%_ (gx#syntax-e _%rest234600%_))
               (_%$%else234604234619%_
                (lambda () (_%f234595%_ _%rest234600%_))))
          (let ((_%$%K234607234636%_
                 (lambda (_%rest234630%_ _%hd234631%_)
                   (let ((_%$e234633%_ (_%f234595%_ _%hd234631%_)))
                     (if _%$e234633%_
                         _%$e234633%_
                         (_%lp234598%_ _%rest234630%_)))))
                (_%$%K234606234624%_ (lambda () '#f)))
            (let ((_%$%try-match234603234627%_
                   (lambda ()
                     (if (null? _%$%g234601234611%_)
                         (_%$%K234606234624%_)
                         (_%$%else234604234619%_)))))
              (if (pair? _%$%g234601234611%_)
                  (let ((_%$%tl234609234641%_ (##cdr _%$%g234601234611%_))
                        (_%$%hd234608234639%_ (##car _%$%g234601234611%_)))
                    (let ((_%hd234644%_ _%$%hd234608234639%_)
                          (_%rest234646%_ _%$%tl234609234641%_))
                      (_%$%K234607234636%_ _%rest234646%_ _%hd234644%_)))
                  (_%$%try-match234603234627%_))))))))
  (define gx#stx-foldl
    (lambda (_%f234543%_ _%iv234544%_ _%stx234545%_)
      (if (procedure? _%f234543%_)
          '#!void
          (error '"expected procedure" _%f234543%_))
      (let _%lp234547%_ ((_%r234549%_ _%iv234544%_)
                         (_%rest234550%_ _%stx234545%_))
        (let* ((_%$%g234551234561%_ (gx#syntax-e _%rest234550%_))
               (_%$%else234554234569%_
                (lambda () (_%f234543%_ _%rest234550%_ _%r234549%_))))
          (let ((_%$%K234557234583%_
                 (lambda (_%rest234580%_ _%hd234581%_)
                   (_%lp234547%_
                    (_%f234543%_ _%hd234581%_ _%r234549%_)
                    _%rest234580%_)))
                (_%$%K234556234574%_ (lambda () _%r234549%_)))
            (let ((_%$%try-match234553234577%_
                   (lambda ()
                     (if (null? _%$%g234551234561%_)
                         (_%$%K234556234574%_)
                         (_%$%else234554234569%_)))))
              (if (pair? _%$%g234551234561%_)
                  (let ((_%$%tl234559234588%_ (##cdr _%$%g234551234561%_))
                        (_%$%hd234558234586%_ (##car _%$%g234551234561%_)))
                    (let ((_%hd234591%_ _%$%hd234558234586%_)
                          (_%rest234593%_ _%$%tl234559234588%_))
                      (_%$%K234557234583%_ _%rest234593%_ _%hd234591%_)))
                  (_%$%try-match234553234577%_))))))))
  (define gx#stx-foldr
    (lambda (_%f234492%_ _%iv234493%_ _%stx234494%_)
      (if (procedure? _%f234492%_)
          '#!void
          (error '"expected procedure" _%f234492%_))
      (let _%recur234496%_ ((_%rest234498%_ _%stx234494%_))
        (let* ((_%$%g234499234509%_ (gx#syntax-e _%rest234498%_))
               (_%$%else234502234517%_
                (lambda () (_%f234492%_ _%rest234498%_ _%iv234493%_))))
          (let ((_%$%K234505234531%_
                 (lambda (_%rest234528%_ _%hd234529%_)
                   (_%f234492%_
                    _%hd234529%_
                    (_%recur234496%_ _%rest234528%_))))
                (_%$%K234504234522%_ (lambda () _%iv234493%_)))
            (let ((_%$%try-match234501234525%_
                   (lambda ()
                     (if (null? _%$%g234499234509%_)
                         (_%$%K234504234522%_)
                         (_%$%else234502234517%_)))))
              (if (pair? _%$%g234499234509%_)
                  (let ((_%$%tl234507234536%_ (##cdr _%$%g234499234509%_))
                        (_%$%hd234506234534%_ (##car _%$%g234499234509%_)))
                    (let ((_%hd234539%_ _%$%hd234506234534%_)
                          (_%rest234541%_ _%$%tl234507234536%_))
                      (_%$%K234505234531%_ _%rest234541%_ _%hd234539%_)))
                  (_%$%try-match234501234525%_))))))))
  (define gx#stx-reverse
    (lambda (_%stx234490%_) (gx#stx-foldl cons '() _%stx234490%_)))
  (define gx#stx-last
    (lambda (_%stx234451%_)
      (let _%lp234453%_ ((_%rest234455%_ _%stx234451%_))
        (let* ((_%$%g234456234464%_ (gx#syntax-e _%rest234455%_))
               (_%$%else234458234472%_ (lambda () _%rest234455%_))
               (_%$%K234460234478%_
                (lambda (_%rest234475%_ _%hd234476%_)
                  (if (gx#stx-null? _%rest234475%_)
                      _%hd234476%_
                      (_%lp234453%_ _%rest234475%_)))))
          (if (pair? _%$%g234456234464%_)
              (let ((_%$%hd234461234481%_ (##car _%$%g234456234464%_))
                    (_%$%tl234462234483%_ (##cdr _%$%g234456234464%_)))
                (let* ((_%hd234486%_ _%$%hd234461234481%_)
                       (_%rest234488%_ _%$%tl234462234483%_))
                  (_%$%K234460234478%_ _%rest234488%_ _%hd234486%_)))
              (_%$%else234458234472%_))))))
  (define gx#stx-last-pair
    (lambda (_%stx234422%_)
      (let _%lp234424%_ ((_%hd234426%_ _%stx234422%_))
        (let* ((_%$%g234427234434%_ (gx#syntax-e _%hd234426%_))
               (_%$%E234429234438%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%g234427234434%_
                         '([_ . rest]))
                  '#!void))
               (_%$%K234430234443%_
                (lambda (_%rest234441%_)
                  (if (gx#stx-pair? _%rest234441%_)
                      (_%lp234424%_ _%rest234441%_)
                      _%hd234426%_))))
          (if (pair? _%$%g234427234434%_)
              (let* ((_%$%tl234432234446%_ (##cdr _%$%g234427234434%_))
                     (_%rest234449%_ _%$%tl234432234446%_))
                (_%$%K234430234443%_ _%rest234449%_))
              (_%$%E234429234438%_))))))
  (define gx#stx-list-tail
    (lambda (_%stx234391%_ _%k234392%_)
      (let _%lp234394%_ ((_%rest234396%_ _%stx234391%_)
                         (_%k234397%_ _%k234392%_))
        (if (fxpositive? _%k234397%_)
            (let* ((_%$%g234398234405%_ (gx#syntax-e _%rest234396%_))
                   (_%$%E234400234409%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%g234398234405%_
                             '([_ . rest]))
                      '#!void))
                   (_%$%K234401234414%_
                    (lambda (_%rest234412%_)
                      (_%lp234394%_ _%rest234412%_ (fx- _%k234397%_ '1)))))
              (if (pair? _%$%g234398234405%_)
                  (let* ((_%$%tl234403234417%_ (##cdr _%$%g234398234405%_))
                         (_%rest234420%_ _%$%tl234403234417%_))
                    (_%$%K234401234414%_ _%rest234420%_))
                  (_%$%E234400234409%_)))
            _%rest234396%_))))
  (define gx#stx-list-ref
    (lambda (_%stx234388%_ _%k234389%_)
      (gx#stx-car (gx#stx-list-tail _%stx234388%_ _%k234389%_))))
  (define gx#stx-plist?__%
    (lambda (_%stx234300%_ _%key?234301%_)
      (if (procedure? _%key?234301%_)
          '#!void
          (error '"expected procedure" _%key?234301%_))
      (let _%lp234303%_ ((_%rest234305%_ _%stx234300%_))
        (let* ((_%$%g234306234316%_ (gx#stx-e _%rest234305%_))
               (_%$%else234309234324%_ (lambda () '#f)))
          (let ((_%$%K234312234366%_
                 (lambda (_%rest234335%_ _%hd234336%_)
                   (if (_%key?234301%_ _%hd234336%_)
                       (let* ((_%$%g234337234345%_ (gx#stx-e _%rest234335%_))
                              (_%$%else234339234353%_ (lambda () '#f))
                              (_%$%K234341234358%_
                               (lambda (_%rest234356%_)
                                 (_%lp234303%_ _%rest234356%_))))
                         (if (pair? _%$%g234337234345%_)
                             (let* ((_%$%tl234343234361%_
                                     (##cdr _%$%g234337234345%_))
                                    (_%rest234364%_ _%$%tl234343234361%_))
                               (_%lp234303%_ _%rest234364%_))
                             (_%$%else234339234353%_)))
                       '#f)))
                (_%$%K234311234329%_ (lambda () '#t)))
            (let ((_%$%try-match234308234332%_
                   (lambda ()
                     (if (null? _%$%g234306234316%_)
                         (_%$%K234311234329%_)
                         (_%$%else234309234324%_)))))
              (if (pair? _%$%g234306234316%_)
                  (let ((_%$%tl234314234371%_ (##cdr _%$%g234306234316%_))
                        (_%$%hd234313234369%_ (##car _%$%g234306234316%_)))
                    (let ((_%hd234374%_ _%$%hd234313234369%_)
                          (_%rest234376%_ _%$%tl234314234371%_))
                      (_%$%K234312234366%_ _%rest234376%_ _%hd234374%_)))
                  (_%$%try-match234308234332%_))))))))
  (define gx#stx-plist?__0
    (lambda (_%stx234381%_)
      (let ((_%key?234383%_ gx#stx-keyword?))
        (gx#stx-plist?__% _%stx234381%_ _%key?234383%_))))
  (define gx#stx-plist?
    (lambda (_g235572_ #!optional (_g235573_ '#!missing-argument))
      (cond ((##eq? _g235573_ '#!missing-argument)
             (gx#stx-plist?__0 _g235572_))
            (else (gx#stx-plist?__% _g235572_ _g235573_)))))
  (define gx#stx-getq__%
    (lambda (_%key234218%_ _%stx234219%_ _%key=?234220%_)
      (if (procedure? _%key=?234220%_)
          '#!void
          (error '"expected procedure" _%key=?234220%_))
      (let _%lp234222%_ ((_%rest234224%_ _%stx234219%_))
        (let* ((_%$%g234225234233%_ (gx#syntax-e _%rest234224%_))
               (_%$%else234227234241%_ (lambda () '#f))
               (_%$%K234229234275%_
                (lambda (_%rest234244%_ _%hd234245%_)
                  (let* ((_%$%g234246234253%_ (gx#syntax-e _%rest234244%_))
                         (_%$%E234248234257%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g234246234253%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K234249234263%_
                          (lambda (_%rest234260%_ _%val234261%_)
                            (if (_%key=?234220%_ _%hd234245%_ _%key234218%_)
                                _%val234261%_
                                (_%lp234222%_ _%rest234260%_)))))
                    (if (pair? _%$%g234246234253%_)
                        (let ((_%$%hd234250234266%_
                               (##car _%$%g234246234253%_))
                              (_%$%tl234251234268%_
                               (##cdr _%$%g234246234253%_)))
                          (let* ((_%val234271%_ _%$%hd234250234266%_)
                                 (_%rest234273%_ _%$%tl234251234268%_))
                            (_%$%K234249234263%_
                             _%rest234273%_
                             _%val234271%_)))
                        (_%$%E234248234257%_))))))
          (if (pair? _%$%g234225234233%_)
              (let ((_%$%hd234230234278%_ (##car _%$%g234225234233%_))
                    (_%$%tl234231234280%_ (##cdr _%$%g234225234233%_)))
                (let* ((_%hd234283%_ _%$%hd234230234278%_)
                       (_%rest234285%_ _%$%tl234231234280%_))
                  (_%$%K234229234275%_ _%rest234285%_ _%hd234283%_)))
              (_%$%else234227234241%_))))))
  (define gx#stx-getq__0
    (lambda (_%key234290%_ _%stx234291%_)
      (let ((_%key=?234293%_ gx#stx-eq?))
        (gx#stx-getq__% _%key234290%_ _%stx234291%_ _%key=?234293%_))))
  (define gx#stx-getq
    (lambda (_g235574_ _g235575_ #!optional (_g235576_ '#!missing-argument))
      (cond ((##eq? _g235576_ '#!missing-argument)
             (gx#stx-getq__0 _g235574_ _g235575_))
            (else (gx#stx-getq__% _g235574_ _g235575_ _g235576_)))))
  (define gx#stx-plist-assq__%
    (lambda (_%key234136%_ _%stx234137%_ _%key=?234138%_)
      (if (procedure? _%key=?234138%_)
          '#!void
          (error '"expected procedure" _%key=?234138%_))
      (let _%lp234140%_ ((_%rest234142%_ _%stx234137%_))
        (let* ((_%$%g234143234151%_ (gx#syntax-e _%rest234142%_))
               (_%$%else234145234159%_ (lambda () '#f))
               (_%$%K234147234193%_
                (lambda (_%rest234162%_ _%hd234163%_)
                  (let* ((_%$%g234164234171%_ (gx#syntax-e _%rest234162%_))
                         (_%$%E234166234175%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g234164234171%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K234167234181%_
                          (lambda (_%rest234178%_ _%val234179%_)
                            (if (_%key=?234138%_ _%hd234163%_ _%key234136%_)
                                (cons _%hd234163%_ _%val234179%_)
                                (_%lp234140%_ _%rest234178%_)))))
                    (if (pair? _%$%g234164234171%_)
                        (let ((_%$%hd234168234184%_
                               (##car _%$%g234164234171%_))
                              (_%$%tl234169234186%_
                               (##cdr _%$%g234164234171%_)))
                          (let* ((_%val234189%_ _%$%hd234168234184%_)
                                 (_%rest234191%_ _%$%tl234169234186%_))
                            (_%$%K234167234181%_
                             _%rest234191%_
                             _%val234189%_)))
                        (_%$%E234166234175%_))))))
          (if (pair? _%$%g234143234151%_)
              (let ((_%$%hd234148234196%_ (##car _%$%g234143234151%_))
                    (_%$%tl234149234198%_ (##cdr _%$%g234143234151%_)))
                (let* ((_%hd234201%_ _%$%hd234148234196%_)
                       (_%rest234203%_ _%$%tl234149234198%_))
                  (_%$%K234147234193%_ _%rest234203%_ _%hd234201%_)))
              (_%$%else234145234159%_))))))
  (define gx#stx-plist-assq__0
    (lambda (_%key234208%_ _%stx234209%_)
      (let ((_%key=?234211%_ gx#stx-eq?))
        (gx#stx-plist-assq__% _%key234208%_ _%stx234209%_ _%key=?234211%_))))
  (define gx#stx-plist-assq
    (lambda (_g235577_ _g235578_ #!optional (_g235579_ '#!missing-argument))
      (cond ((##eq? _g235579_ '#!missing-argument)
             (gx#stx-plist-assq__0 _g235577_ _g235578_))
            (else (gx#stx-plist-assq__% _g235577_ _g235578_ _g235579_))))))
