(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define bootstrap-compile
    (lambda (_%stx258000%_)
      (__compile
       (let () (##fast-call gx#core-compile-top-syntax _%stx258000%_)))))
  (define __AST-id?
    (lambda (_%stx257998%_)
      (symbol? (let () (##fast-call __AST-e _%stx257998%_)))))
  (define __raise-syntax-error
    (lambda (_%where257993%_
             _%message257994%_
             _%stx257995%_
             .
             _%details257996%_)
      (let ((__tmp258320
             (let ((__tmp258321 (cons _%stx257995%_ _%details257996%_)))
               (##fast-call
                make-syntax-error
                _%message257994%_
                __tmp258321
                _%where257993%_
                '#f
                '#f
                '#f))))
        (##fast-call raise __tmp258320))))
  (define __syntax::t
    (let ((__tmp258323 (list)) (__tmp258322 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__syntax::t
       '__syntax
       __tmp258323
       '(e id)
       __tmp258322
       '#f)))
  (define __syntax? (let () (##fast-call __make-class-predicate __syntax::t)))
  (define make-__syntax
    (lambda _%$args257990%_
      (##apply make-instance __syntax::t _%$args257990%_)))
  (define __syntax-e
    (let () (##fast-call __make-class-slot-accessor __syntax::t 'e)))
  (define __syntax-id
    (let () (##fast-call __make-class-slot-accessor __syntax::t 'id)))
  (define __syntax-e-set!
    (let () (##fast-call __make-class-slot-mutator __syntax::t 'e)))
  (define __syntax-id-set!
    (let () (##fast-call __make-class-slot-mutator __syntax::t 'id)))
  (define &__syntax-e
    (let () (##fast-call __make-class-slot-unchecked-accessor __syntax::t 'e)))
  (define &__syntax-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __syntax::t 'id)))
  (define &__syntax-e-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator __syntax::t 'e)))
  (define &__syntax-id-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator __syntax::t 'id)))
  (define __core-form::t
    (let ((__tmp258325 (list __syntax::t))
          (__tmp258324 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-form::t
       '__core-form
       __tmp258325
       '()
       __tmp258324
       '#f)))
  (define __core-form?
    (let () (##fast-call __make-class-predicate __core-form::t)))
  (define make-__core-form
    (lambda _%$args257987%_
      (##apply make-instance __core-form::t _%$args257987%_)))
  (define __core-form-e
    (let () (##fast-call __make-class-slot-accessor __core-form::t 'e)))
  (define __core-form-id
    (let () (##fast-call __make-class-slot-accessor __core-form::t 'id)))
  (define __core-form-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-form::t 'e)))
  (define __core-form-id-set!
    (let () (##fast-call __make-class-slot-mutator __core-form::t 'id)))
  (define &__core-form-e
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __core-form::t 'e)))
  (define &__core-form-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __core-form::t 'id)))
  (define &__core-form-e-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator __core-form::t 'e)))
  (define &__core-form-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator __core-form::t 'id)))
  (define __core-expression::t
    (let ((__tmp258327 (list __core-form::t))
          (__tmp258326 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-expression::t
       '__core-expression
       __tmp258327
       '()
       __tmp258326
       '#f)))
  (define __core-expression?
    (let () (##fast-call __make-class-predicate __core-expression::t)))
  (define make-__core-expression
    (lambda _%$args257984%_
      (##apply make-instance __core-expression::t _%$args257984%_)))
  (define __core-expression-e
    (let () (##fast-call __make-class-slot-accessor __core-expression::t 'e)))
  (define __core-expression-id
    (let () (##fast-call __make-class-slot-accessor __core-expression::t 'id)))
  (define __core-expression-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-expression::t 'e)))
  (define __core-expression-id-set!
    (let () (##fast-call __make-class-slot-mutator __core-expression::t 'id)))
  (define &__core-expression-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-expression::t
       'e)))
  (define &__core-expression-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-expression::t
       'id)))
  (define &__core-expression-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-expression::t
       'e)))
  (define &__core-expression-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-expression::t
       'id)))
  (define __core-special-form::t
    (let ((__tmp258329 (list __core-form::t))
          (__tmp258328 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-special-form::t
       '__core-special-form
       __tmp258329
       '()
       __tmp258328
       '#f)))
  (define __core-special-form?
    (let () (##fast-call __make-class-predicate __core-special-form::t)))
  (define make-__core-special-form
    (lambda _%$args257981%_
      (##apply make-instance __core-special-form::t _%$args257981%_)))
  (define __core-special-form-e
    (let ()
      (##fast-call __make-class-slot-accessor __core-special-form::t 'e)))
  (define __core-special-form-id
    (let ()
      (##fast-call __make-class-slot-accessor __core-special-form::t 'id)))
  (define __core-special-form-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-special-form::t 'e)))
  (define __core-special-form-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator __core-special-form::t 'id)))
  (define &__core-special-form-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-special-form::t
       'e)))
  (define &__core-special-form-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-special-form::t
       'id)))
  (define &__core-special-form-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-special-form::t
       'e)))
  (define &__core-special-form-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-special-form::t
       'id)))
  (define __core (let () (declare (not safe)) (make-hash-table-eq)))
  (define __core-resolve
    (lambda (_%id257947%_)
      (let* ((_%h257955%_ __core)
             (_%key257958%_ (let () (##fast-call __AST-e _%id257947%_)))
             (_%key257979%_
              (let ((_%owner257971%_ _%h257955%_)
                    (_%candidate257973%_ _%key257958%_))
                _%candidate257973%_)))
        (##fast-call __hash-get _%h257955%_ _%key257979%_))))
  (define __core-bound-id?__%
    (lambda (_%id257930%_ _%is?257931%_)
      (let ((_%$e257933%_ (__core-resolve _%id257930%_)))
        (if _%$e257933%_ (_%is?257931%_ _%$e257933%_) '#f))))
  (define __core-bound-id?__0
    (lambda (_%id257940%_)
      (let ((_%is?257942%_ true))
        (__core-bound-id?__% _%id257940%_ _%is?257942%_))))
  (define __core-bound-id?
    (lambda (_g258330_ #!optional (_g258331_ '#!missing-argument))
      (cond ((##eq? _g258331_ '#!missing-argument)
             (__core-bound-id?__0 _g258330_))
            (else (__core-bound-id?__% _g258330_ _g258331_)))))
  (define __core-bind-syntax!__%
    (lambda (_%id257867%_ _%e257868%_ _%make257869%_)
      (let* ((_%h257877%_ __core)
             (_%key257880%_ _%id257867%_)
             (_%value257883%_
              (if (##structure-instance-of? _%e257868%_ '__syntax::t)
                  _%e257868%_
                  (_%make257869%_ _%e257868%_ _%id257867%_)))
             (_%key257905%_
              (let ((_%owner257897%_ _%h257877%_)
                    (_%candidate257899%_ _%key257880%_))
                _%candidate257899%_))
             (_%value257915%_
              (let ((_%owner257907%_ _%h257877%_)
                    (_%candidate257909%_ _%value257883%_))
                _%candidate257909%_)))
        (##fast-call __hash-put! _%h257877%_ _%key257905%_ _%value257915%_))))
  (define __core-bind-syntax!__0
    (lambda (_%id257920%_ _%e257921%_)
      (let ((_%make257923%_ make-__syntax))
        (__core-bind-syntax!__% _%id257920%_ _%e257921%_ _%make257923%_))))
  (define __core-bind-syntax!
    (lambda (_g258332_ _g258333_ #!optional (_g258334_ '#!missing-argument))
      (cond ((##eq? _g258334_ '#!missing-argument)
             (__core-bind-syntax!__0 _g258332_ _g258333_))
            (else (__core-bind-syntax!__% _g258332_ _g258333_ _g258334_)))))
  (define __SRC__%
    (lambda (_%e257847%_ _%src-stx257848%_)
      (if (or (pair? _%e257847%_) (symbol? _%e257847%_))
          (##make-source
           _%e257847%_
           (let () (##fast-call AST-locat _%src-stx257848%_)))
          (if (##structure-instance-of? _%e257847%_ 'AST::t)
              (##make-source
               (##unchecked-structure-ref _%e257847%_ '1 '#f '#f)
               (let () (##fast-call AST-locat _%e257847%_)))
              (let ()
                (declare (not safe))
                (error '"BUG! Cannot sourcify object" _%e257847%_))))))
  (define __SRC__0
    (lambda (_%e257859%_)
      (let ((_%src-stx257861%_ '#f))
        (__SRC__% _%e257859%_ _%src-stx257861%_))))
  (define __SRC
    (lambda (_g258335_ #!optional (_g258336_ '#!missing-argument))
      (cond ((##eq? _g258336_ '#!missing-argument) (__SRC__0 _g258335_))
            (else (__SRC__% _g258335_ _g258336_)))))
  (define ____check-values
    (lambda (_%obj257820%_ _%k257821%_)
      (let* ((_%k257830%_ _%k257821%_)
             (_%count257842%_
              (if (##values? _%obj257820%_)
                  (##values-length _%obj257820%_)
                  '1)))
        (if (##fx= _%count257842%_ _%k257830%_)
            '#!void
            (let ((__tmp258338
                   (if (##fx< _%count257842%_ _%k257830%_)
                       '"Too few values for context"
                       '"Too many values for context"))
                  (__tmp258337
                   (if (##values? _%obj257820%_)
                       (##values->list _%obj257820%_)
                       _%obj257820%_)))
              (declare (not safe))
              (error __tmp258338 __tmp258337 _%k257830%_))))))
  (define __check-values
    (lambda (_%obj257795%_ _%k257796%_)
      (let ((_%k257808%_
             (let ((_%val257805%_ _%k257796%_))
               (if (fixnum? _%val257805%_)
                   _%val257805%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/expander/bootstrap.ss\"@107.23-107.24"
                        '(fixnum? val)
                        _%val257805%_))
                     '#!void)))))
        (____check-values _%obj257795%_ _%k257808%_))))
  (define ____values-rest
    (lambda (_%obj257736%_ _%k257737%_)
      (let* ((_%k257746%_ _%k257737%_)
             (_%lst257758%_
              (if (##values? _%obj257736%_)
                  (##values->list _%obj257736%_)
                  (list _%obj257736%_))))
        (if (##fx< (##length _%lst257758%_) _%k257746%_)
            (let ()
              (declare (not safe))
              (error '"Too few values for context" _%lst257758%_ _%k257746%_))
            (let _%lp257762%_ ((_%i257764%_ '0)
                               (_%rest257765%_ _%lst257758%_)
                               (_%fixed257766%_ '()))
              (if (##fx< _%i257764%_ _%k257746%_)
                  (let ((__tmp258341 (##fx+ _%i257764%_ '1))
                        (__tmp258340 (cdr _%rest257765%_))
                        (__tmp258339
                         (cons (car _%rest257765%_) _%fixed257766%_)))
                    (declare (not safe))
                    (_%lp257762%_ __tmp258341 __tmp258340 __tmp258339))
                  (##list->values
                   (let* ((_%f257783%_ cons)
                          (_%iv257786%_ (cons _%rest257765%_ '()))
                          (_%lst257789%_ _%fixed257766%_))
                     (##fast-call
                      __foldl__case0
                      _%f257783%_
                      _%iv257786%_
                      _%lst257789%_)))))))))
  (define __values-rest
    (lambda (_%obj257711%_ _%k257712%_)
      (let ((_%k257724%_
             (let ((_%val257721%_ _%k257712%_))
               (if (fixnum? _%val257721%_)
                   _%val257721%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/expander/bootstrap.ss\"@118.22-118.23"
                        '(fixnum? val)
                        _%val257721%_))
                     '#!void)))))
        (____values-rest _%obj257711%_ _%k257724%_))))
  (define __compile-values-rest
    (lambda (_%hd257667%_ _%expr257668%_ _%stx257669%_)
      (let _%lp257671%_ ((_%rest257673%_ _%hd257667%_) (_%fixed257674%_ '()))
        (if (pair? _%rest257673%_)
            (let ((__tmp258343 (##cdr _%rest257673%_))
                  (__tmp258342 (cons (##car _%rest257673%_) _%fixed257674%_)))
              (declare (not safe))
              (_%lp257671%_ __tmp258343 __tmp258342))
            (if (or (null? _%rest257673%_) (null? _%fixed257674%_))
                (values _%hd257667%_ _%expr257668%_)
                (values (let* ((_%f257699%_ cons)
                               (_%iv257702%_ (cons _%rest257673%_ '()))
                               (_%lst257705%_ _%fixed257674%_))
                          (##fast-call
                           __foldl__case0
                           _%f257699%_
                           _%iv257702%_
                           _%lst257705%_))
                        (__SRC__%
                         (list '__values-rest
                               _%expr257668%_
                               (length _%fixed257674%_))
                         _%stx257669%_)))))))
  (define __compile
    (lambda (_%stx257638%_)
      (let* ((_%$e257640%_ _%stx257638%_)
             (_%$%$E257642257648%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257640%_)))
             (_%$%$tgt257643257651%_
              (let () (##fast-call __AST-e _%$e257640%_))))
        (if (pair? _%$%$tgt257643257651%_)
            (let ((_%$%$hd257644257654%_ (##car _%$%$tgt257643257651%_))
                  (_%$%$tl257645257656%_ (##cdr _%$%$tgt257643257651%_)))
              (let* ((_%form257659%_ _%$%$hd257644257654%_)
                     (_%$e257661%_ (__core-resolve _%form257659%_)))
                (if _%$e257661%_
                    (let ((_%bind257664%_ _%$e257661%_))
                      ((##structure-ref _%bind257664%_ '1 __syntax::t '#f)
                       _%stx257638%_))
                    (__raise-syntax-error
                     '#f
                     '"Bad syntax; cannot resolve form"
                     _%stx257638%_
                     _%form257659%_))))
            (let () (declare (not safe)) (_%$%$E257642257648%_))))))
  (define __compile-error__%
    (lambda (_%stx257625%_ _%detail257626%_)
      (__raise-syntax-error
       'compile
       '"Bad syntax; cannot compile"
       _%stx257625%_
       _%detail257626%_)))
  (define __compile-error__0
    (lambda (_%stx257631%_)
      (let ((_%detail257633%_ '#f))
        (__compile-error__% _%stx257631%_ _%detail257633%_))))
  (define __compile-error
    (lambda (_g258344_ #!optional (_g258345_ '#!missing-argument))
      (cond ((##eq? _g258345_ '#!missing-argument)
             (__compile-error__0 _g258344_))
            (else (__compile-error__% _g258344_ _g258345_)))))
  (define __compile-ignore%
    (lambda (_%stx257622%_) (__SRC__% ''#!void _%stx257622%_)))
  (define __compile-begin%
    (lambda (_%stx257583%_)
      (let* ((_%$e257585%_ _%stx257583%_)
             (_%$%$E257587257611%_
              (lambda ()
                (let* ((_%$%$E257588257598%_
                        (lambda ()
                          (__raise-syntax-error
                           '#f
                           '"Bad syntax; malformed ast clause"
                           _%$e257585%_)))
                       (_%$%$tgt257589257601%_
                        (let () (##fast-call __AST-e _%$e257585%_))))
                  (if (pair? _%$%$tgt257589257601%_)
                      (let ((_%$%$hd257590257604%_
                             (##car _%$%$tgt257589257601%_))
                            (_%$%$tl257591257606%_
                             (##cdr _%$%$tgt257589257601%_)))
                        (let ((_%body257609%_ _%$%$tl257591257606%_))
                          (__SRC__%
                           (cons 'begin (map __compile _%body257609%_))
                           _%stx257583%_)))
                      (let () (declare (not safe)) (_%$%$E257588257598%_))))))
             (_%$%$tgt257592257614%_
              (let () (##fast-call __AST-e _%$e257585%_))))
        (if (pair? _%$%$tgt257592257614%_)
            (let ((_%$%$hd257593257617%_ (##car _%$%$tgt257592257614%_))
                  (_%$%$tl257594257619%_ (##cdr _%$%$tgt257592257614%_)))
              (if (equal? (let () (##fast-call __AST-e _%$%$tl257594257619%_))
                          '())
                  (__compile-ignore% _%stx257583%_)
                  (let () (declare (not safe)) (_%$%$E257587257611%_))))
            (let () (declare (not safe)) (_%$%$E257587257611%_))))))
  (define __compile-begin-foreign%
    (lambda (_%stx257560%_)
      (let* ((_%$e257562%_ _%stx257560%_)
             (_%$%$E257564257570%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257562%_)))
             (_%$%$tgt257565257573%_
              (let () (##fast-call __AST-e _%$e257562%_))))
        (if (pair? _%$%$tgt257565257573%_)
            (let ((_%$%$hd257566257576%_ (##car _%$%$tgt257565257573%_))
                  (_%$%$tl257567257578%_ (##cdr _%$%$tgt257565257573%_)))
              (let ((_%body257581%_ _%$%$tl257567257578%_))
                (__SRC__%
                 (cons 'begin
                       (let () (##fast-call __AST->datum _%body257581%_)))
                 _%stx257560%_)))
            (let () (declare (not safe)) (_%$%$E257564257570%_))))))
  (define __compile-import%
    (lambda (_%stx257537%_)
      (let* ((_%$e257539%_ _%stx257537%_)
             (_%$%$E257541257547%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257539%_)))
             (_%$%$tgt257542257550%_
              (let () (##fast-call __AST-e _%$e257539%_))))
        (if (pair? _%$%$tgt257542257550%_)
            (let ((_%$%$hd257543257553%_ (##car _%$%$tgt257542257550%_))
                  (_%$%$tl257544257555%_ (##cdr _%$%$tgt257542257550%_)))
              (let ((_%body257558%_ _%$%$tl257544257555%_))
                (__SRC__%
                 (list '__eval-import (list 'quote _%body257558%_))
                 _%stx257537%_)))
            (let () (declare (not safe)) (_%$%$E257541257547%_))))))
  (define __compile-begin-annotation%
    (lambda (_%stx257490%_)
      (let* ((_%$e257492%_ _%stx257490%_)
             (_%$%$E257494257506%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257492%_)))
             (_%$%$tgt257495257509%_
              (let () (##fast-call __AST-e _%$e257492%_))))
        (if (pair? _%$%$tgt257495257509%_)
            (let ((_%$%$hd257496257512%_ (##car _%$%$tgt257495257509%_))
                  (_%$%$tl257497257514%_ (##cdr _%$%$tgt257495257509%_)))
              (let ((_%$%$tgt257498257517%_
                     (let () (##fast-call __AST-e _%$%$tl257497257514%_))))
                (if (pair? _%$%$tgt257498257517%_)
                    (let ((_%$%$hd257499257520%_
                           (##car _%$%$tgt257498257517%_))
                          (_%$%$tl257500257522%_
                           (##cdr _%$%$tgt257498257517%_)))
                      (let* ((_%ann257525%_ _%$%$hd257499257520%_)
                             (_%$%$tgt257501257527%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl257500257522%_))))
                        (if (pair? _%$%$tgt257501257527%_)
                            (let ((_%$%$hd257502257530%_
                                   (##car _%$%$tgt257501257527%_))
                                  (_%$%$tl257503257532%_
                                   (##cdr _%$%$tgt257501257527%_)))
                              (let ((_%expr257535%_ _%$%$hd257502257530%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl257503257532%_))
                                            '())
                                    (__compile _%expr257535%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E257494257506%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E257494257506%_)))))
                    (let () (declare (not safe)) (_%$%$E257494257506%_)))))
            (let () (declare (not safe)) (_%$%$E257494257506%_))))))
  (define __compile-define-values%
    (lambda (_%stx257349%_)
      (let* ((_%$e257351%_ _%stx257349%_)
             (_%$%$E257353257365%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257351%_)))
             (_%$%$tgt257354257368%_
              (let () (##fast-call __AST-e _%$e257351%_))))
        (if (pair? _%$%$tgt257354257368%_)
            (let ((_%$%$hd257355257371%_ (##car _%$%$tgt257354257368%_))
                  (_%$%$tl257356257373%_ (##cdr _%$%$tgt257354257368%_)))
              (let ((_%$%$tgt257357257376%_
                     (let () (##fast-call __AST-e _%$%$tl257356257373%_))))
                (if (pair? _%$%$tgt257357257376%_)
                    (let ((_%$%$hd257358257379%_
                           (##car _%$%$tgt257357257376%_))
                          (_%$%$tl257359257381%_
                           (##cdr _%$%$tgt257357257376%_)))
                      (let* ((_%hd257384%_ _%$%$hd257358257379%_)
                             (_%$%$tgt257360257386%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl257359257381%_))))
                        (if (pair? _%$%$tgt257360257386%_)
                            (let ((_%$%$hd257361257389%_
                                   (##car _%$%$tgt257360257386%_))
                                  (_%$%$tl257362257391%_
                                   (##cdr _%$%$tgt257360257386%_)))
                              (let ((_%expr257394%_ _%$%$hd257361257389%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl257362257391%_))
                                            '())
                                    (let* ((_%$e257396%_ _%hd257384%_)
                                           (_%$%$E257398257479%_
                                            (lambda ()
                                              (let* ((_%$%$E257399257466%_
                                                      (lambda ()
                                                        (let* ((_%$%$E257400257411%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (__raise-syntax-error
                           '#f
                           '"Bad syntax; malformed ast clause"
                           _%$e257396%_)))
                       (_%ids257414%_ _%hd257384%_)
                       (_%len257416%_ (length _%ids257414%_))
                       (_%tmp257418%_ (__SRC__0 (##gensym))))
                  (__SRC__%
                   (cons 'begin
                         (cons (__SRC__%
                                (list 'define
                                      _%tmp257418%_
                                      (__compile _%expr257394%_))
                                _%stx257349%_)
                               (cons (__SRC__%
                                      (list '__check-values
                                            _%tmp257418%_
                                            _%len257416%_)
                                      _%stx257349%_)
                                     (let* ((_%f257454%_
                                             (lambda (_%id257451%_ _%k257452%_)
                                               (if (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%id257451%_))
                                                   (__SRC__%
                                                    (list 'define
                                                          (__SRC__0
                                                           _%id257451%_)
                                                          (list '##values-ref
                                                                _%tmp257418%_
                                                                _%k257452%_))
                                                    _%stx257349%_)
                                                   '#f)))
                                            (_%lst1257457%_ _%ids257414%_)
                                            (_%lst2257460%_
                                             (##iota _%len257416%_)))
                                       (##fast-call
                                        __filter-map__case1
                                        _%f257454%_
                                        _%lst1257457%_
                                        _%lst2257460%_)))))
                   _%stx257349%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%$tgt257401257469%_
                                                      (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$e257396%_))))
                                                (if (pair? _%$%$tgt257401257469%_)
                                                    (let ((_%$%$hd257402257472%_
                                                           (##car _%$%$tgt257401257469%_))
                                                          (_%$%$tl257403257474%_
                                                           (##cdr _%$%$tgt257401257469%_)))
                                                      (let ((_%id257477%_
                                                             _%$%$hd257402257472%_))
                                                        (if (equal? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call __AST-e _%$%$tl257403257474%_))
                            '())
                    (__SRC__%
                     (list 'define
                           (__SRC__0 _%id257477%_)
                           (__compile _%expr257394%_))
                     _%stx257349%_)
                    (let () (declare (not safe)) (_%$%$E257399257466%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E257399257466%_))))))
                                           (_%$%$tgt257404257482%_
                                            (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$e257396%_))))
                                      (if (pair? _%$%$tgt257404257482%_)
                                          (let ((_%$%$hd257405257485%_
                                                 (##car _%$%$tgt257404257482%_))
                                                (_%$%$tl257406257487%_
                                                 (##cdr _%$%$tgt257404257482%_)))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$hd257405257485%_))
                                                        '#f)
                                                (if (equal? (let ()
                                                              (##fast-call
                                                               __AST-e
                                                               _%$%$tl257406257487%_))
                                                            '())
                                                    (__compile _%expr257394%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E257398257479%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E257398257479%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E257398257479%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E257353257365%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E257353257365%_)))))
                    (let () (declare (not safe)) (_%$%$E257353257365%_)))))
            (let () (declare (not safe)) (_%$%$E257353257365%_))))))
  (define __compile-head-id
    (lambda (_%e257347%_)
      (__SRC__0
       (if (let () (##fast-call __AST-e _%e257347%_))
           _%e257347%_
           (##gensym)))))
  (define __compile-lambda-head
    (lambda (_%hd257306%_)
      (let _%recur257308%_ ((_%rest257310%_ _%hd257306%_))
        (let* ((_%$e257312%_ _%rest257310%_)
               (_%$%$E257314257332%_
                (lambda ()
                  (let ((_%$%$E257315257329%_
                         (lambda ()
                           (let* ((_%$%$E257316257324%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e257312%_)))
                                  (_%tail257327%_ _%$e257312%_))
                             (__compile-head-id _%tail257327%_)))))
                    (if (equal? (let () (##fast-call __AST-e _%$e257312%_))
                                '())
                        '()
                        (let ()
                          (declare (not safe))
                          (_%$%$E257315257329%_))))))
               (_%$%$tgt257317257335%_
                (let () (##fast-call __AST-e _%$e257312%_))))
          (if (pair? _%$%$tgt257317257335%_)
              (let ((_%$%$hd257318257338%_ (##car _%$%$tgt257317257335%_))
                    (_%$%$tl257319257340%_ (##cdr _%$%$tgt257317257335%_)))
                (let* ((_%hd257343%_ _%$%$hd257318257338%_)
                       (_%rest257345%_ _%$%$tl257319257340%_))
                  (cons (__compile-head-id _%hd257343%_)
                        (let ()
                          (declare (not safe))
                          (_%recur257308%_ _%rest257345%_)))))
              (let () (declare (not safe)) (_%$%$E257314257332%_)))))))
  (define __compile-lambda%
    (lambda (_%stx257259%_)
      (let* ((_%$e257261%_ _%stx257259%_)
             (_%$%$E257263257275%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257261%_)))
             (_%$%$tgt257264257278%_
              (let () (##fast-call __AST-e _%$e257261%_))))
        (if (pair? _%$%$tgt257264257278%_)
            (let ((_%$%$hd257265257281%_ (##car _%$%$tgt257264257278%_))
                  (_%$%$tl257266257283%_ (##cdr _%$%$tgt257264257278%_)))
              (let ((_%$%$tgt257267257286%_
                     (let () (##fast-call __AST-e _%$%$tl257266257283%_))))
                (if (pair? _%$%$tgt257267257286%_)
                    (let ((_%$%$hd257268257289%_
                           (##car _%$%$tgt257267257286%_))
                          (_%$%$tl257269257291%_
                           (##cdr _%$%$tgt257267257286%_)))
                      (let* ((_%hd257294%_ _%$%$hd257268257289%_)
                             (_%$%$tgt257270257296%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl257269257291%_))))
                        (if (pair? _%$%$tgt257270257296%_)
                            (let ((_%$%$hd257271257299%_
                                   (##car _%$%$tgt257270257296%_))
                                  (_%$%$tl257272257301%_
                                   (##cdr _%$%$tgt257270257296%_)))
                              (let ((_%body257304%_ _%$%$hd257271257299%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl257272257301%_))
                                            '())
                                    (__SRC__%
                                     (list 'lambda
                                           (__compile-lambda-head _%hd257294%_)
                                           (__compile _%body257304%_))
                                     _%stx257259%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E257263257275%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E257263257275%_)))))
                    (let () (declare (not safe)) (_%$%$E257263257275%_)))))
            (let () (declare (not safe)) (_%$%$E257263257275%_))))))
  (define __compile-case-lambda%
    (lambda (_%stx257044%_)
      (letrec ((_%variadic?257046%_
                (lambda (_%hd257226%_)
                  (let* ((_%$e257228%_ _%hd257226%_)
                         (_%$%$E257230257246%_
                          (lambda ()
                            (let ((_%$%$E257231257243%_
                                   (lambda ()
                                     (let ((_%$%$E257232257240%_
                                            (lambda ()
                                              (__raise-syntax-error
                                               '#f
                                               '"Bad syntax; malformed ast clause"
                                               _%$e257228%_))))
                                       '#t))))
                              (if (equal? (let ()
                                            (##fast-call __AST-e _%$e257228%_))
                                          '())
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E257231257243%_))))))
                         (_%$%$tgt257233257249%_
                          (let () (##fast-call __AST-e _%$e257228%_))))
                    (if (pair? _%$%$tgt257233257249%_)
                        (let ((_%$%$hd257234257252%_
                               (##car _%$%$tgt257233257249%_))
                              (_%$%$tl257235257254%_
                               (##cdr _%$%$tgt257233257249%_)))
                          (let ((_%rest257257%_ _%$%$tl257235257254%_))
                            (declare (not safe))
                            (_%variadic?257046%_ _%rest257257%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%$E257230257246%_))))))
               (_%arity257047%_
                (lambda (_%hd257170%_)
                  (let _%lp257172%_ ((_%k257174%_ '0)
                                     (_%rest257175%_ _%hd257170%_))
                    (let* ((_%k257188%_ _%k257174%_)
                           (_%$e257200%_ _%rest257175%_)
                           (_%$%$E257202257213%_
                            (lambda ()
                              (let ((_%$%$E257203257210%_
                                     (lambda ()
                                       (__raise-syntax-error
                                        '#f
                                        '"Bad syntax; malformed ast clause"
                                        _%$e257200%_))))
                                _%k257188%_)))
                           (_%$%$tgt257204257216%_
                            (let () (##fast-call __AST-e _%$e257200%_))))
                      (if (pair? _%$%$tgt257204257216%_)
                          (let ((_%$%$hd257205257219%_
                                 (##car _%$%$tgt257204257216%_))
                                (_%$%$tl257206257221%_
                                 (##cdr _%$%$tgt257204257216%_)))
                            (let* ((_%rest257224%_ _%$%$tl257206257221%_)
                                   (__tmp258346 (##fx+ _%k257188%_ '1)))
                              (declare (not safe))
                              (_%lp257172%_ __tmp258346 _%rest257224%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%$E257202257213%_)))))))
               (_%generate257048%_
                (lambda (_%rest257103%_ _%args257104%_ _%len257105%_)
                  (let* ((_%$e257107%_ _%rest257103%_)
                         (_%$%$E257109257120%_
                          (lambda ()
                            (let ((_%$%$E257110257117%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e257107%_))))
                              (__SRC__%
                               (list 'error
                                     '"No clause matching arguments"
                                     _%args257104%_)
                               _%stx257044%_))))
                         (_%$%$tgt257111257123%_
                          (let () (##fast-call __AST-e _%$e257107%_))))
                    (if (pair? _%$%$tgt257111257123%_)
                        (let ((_%$%$hd257112257126%_
                               (##car _%$%$tgt257111257123%_))
                              (_%$%$tl257113257128%_
                               (##cdr _%$%$tgt257111257123%_)))
                          (let* ((_%clause257131%_ _%$%$hd257112257126%_)
                                 (_%rest257133%_ _%$%$tl257113257128%_)
                                 (_%$e257135%_ _%clause257131%_)
                                 (_%$%$E257137257146%_
                                  (lambda ()
                                    (__raise-syntax-error
                                     '#f
                                     '"Bad syntax; malformed ast clause"
                                     _%$e257135%_)))
                                 (_%$%$tgt257138257149%_
                                  (let () (##fast-call __AST-e _%$e257135%_))))
                            (if (pair? _%$%$tgt257138257149%_)
                                (let ((_%$%$hd257139257152%_
                                       (##car _%$%$tgt257138257149%_))
                                      (_%$%$tl257140257154%_
                                       (##cdr _%$%$tgt257138257149%_)))
                                  (let* ((_%hd257157%_ _%$%$hd257139257152%_)
                                         (_%$%$tgt257141257159%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl257140257154%_))))
                                    (if (pair? _%$%$tgt257141257159%_)
                                        (let ((_%$%$hd257142257162%_
                                               (##car _%$%$tgt257141257159%_))
                                              (_%$%$tl257143257164%_
                                               (##cdr _%$%$tgt257141257159%_)))
                                          (if (equal? (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$%$tl257143257164%_))
                                                      '())
                                              (let ((_%clen257167%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%arity257047%_
                                                        _%hd257157%_)))
                                                    (_%cmp257168%_
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%variadic?257046%_
                                                            _%hd257157%_))
                                                         'fx>=
                                                         'fx=)))
                                                (__SRC__%
                                                 (list 'if
                                                       (list _%cmp257168%_
                                                             _%len257105%_
                                                             _%clen257167%_)
                                                       (__SRC__%
                                                        (list '##apply
                                                              (__compile-lambda%
                                                               (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%clause257131%_))
                      _%args257104%_)
                _%stx257044%_)
               (let ()
                 (declare (not safe))
                 (_%generate257048%_
                  _%rest257133%_
                  _%args257104%_
                  _%len257105%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%stx257044%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%$E257137257146%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E257137257146%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E257137257146%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E257109257120%_)))))))
        (let* ((_%$e257050%_ _%stx257044%_)
               (_%$%$E257052257082%_
                (lambda ()
                  (let* ((_%$%$E257053257066%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e257050%_)))
                         (_%$%$tgt257054257069%_
                          (let () (##fast-call __AST-e _%$e257050%_))))
                    (if (pair? _%$%$tgt257054257069%_)
                        (let ((_%$%$hd257055257072%_
                               (##car _%$%$tgt257054257069%_))
                              (_%$%$tl257056257074%_
                               (##cdr _%$%$tgt257054257069%_)))
                          (let ((_%clauses257077%_ _%$%$tl257056257074%_))
                            (let ((_%args257079%_
                                   (__SRC__% (##gensym) _%stx257044%_))
                                  (_%len257080%_
                                   (__SRC__% (##gensym) _%stx257044%_)))
                              (__SRC__%
                               (list 'lambda
                                     _%args257079%_
                                     (__SRC__%
                                      (list 'let
                                            (list (list _%len257080%_
                                                        (__SRC__%
                                                         (list '##length
                                                               _%args257079%_)
                                                         _%stx257044%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%generate257048%_
                                               _%clauses257077%_
                                               _%args257079%_
                                               _%len257080%_)))
                                      _%stx257044%_))
                               _%stx257044%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E257053257066%_))))))
               (_%$%$tgt257057257085%_
                (let () (##fast-call __AST-e _%$e257050%_))))
          (if (pair? _%$%$tgt257057257085%_)
              (let ((_%$%$hd257058257088%_ (##car _%$%$tgt257057257085%_))
                    (_%$%$tl257059257090%_ (##cdr _%$%$tgt257057257085%_)))
                (let ((_%$%$tgt257060257093%_
                       (let () (##fast-call __AST-e _%$%$tl257059257090%_))))
                  (if (pair? _%$%$tgt257060257093%_)
                      (let ((_%$%$hd257061257096%_
                             (##car _%$%$tgt257060257093%_))
                            (_%$%$tl257062257098%_
                             (##cdr _%$%$tgt257060257093%_)))
                        (let ((_%clause257101%_ _%$%$hd257061257096%_))
                          (if (equal? (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl257062257098%_))
                                      '())
                              (__compile-lambda%
                               (cons '%#lambda _%clause257101%_))
                              (let ()
                                (declare (not safe))
                                (_%$%$E257052257082%_)))))
                      (let () (declare (not safe)) (_%$%$E257052257082%_)))))
              (let () (declare (not safe)) (_%$%$E257052257082%_)))))))
  (define __compile-let-form
    (lambda (_%stx256765%_ _%compile-simple256766%_ _%compile-values256767%_)
      (letrec ((_%simple-bind?256769%_
                (lambda (_%hd257002%_)
                  (let* ((_%$%hd257003257013%_ _%hd257002%_)
                         (_%$%else257006257021%_ (lambda () '#f)))
                    (let ((_%$%K257009257034%_ (lambda (_%id257032%_) '#t))
                          (_%$%K257008257026%_ (lambda () '#t)))
                      (let ((_%$%try-match257005257029%_
                             (lambda ()
                               (if (##eq? _%$%hd257003257013%_ '#f)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K257008257026%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else257006257021%_))))))
                        (if (pair? _%$%hd257003257013%_)
                            (let ((_%$%tl257011257039%_
                                   (##cdr _%$%hd257003257013%_))
                                  (_%$%hd257010257037%_
                                   (##car _%$%hd257003257013%_)))
                              (if (null? _%$%tl257011257039%_)
                                  (let ((_%id257042%_ _%$%hd257010257037%_))
                                    (declare (not safe))
                                    (_%$%K257009257034%_ _%id257042%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%try-match257005257029%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match257005257029%_))))))))
               (_%car-e256770%_
                (lambda (_%hd257000%_)
                  (if (pair? _%hd257000%_)
                      (##car _%hd257000%_)
                      _%hd257000%_))))
        (let* ((_%$e256772%_ _%stx256765%_)
               (_%$%$E256774256971%_
                (lambda ()
                  (let* ((_%$%$E256775256797%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e256772%_)))
                         (_%$%$tgt256776256800%_
                          (let () (##fast-call __AST-e _%$e256772%_))))
                    (if (pair? _%$%$tgt256776256800%_)
                        (let ((_%$%$hd256777256803%_
                               (##car _%$%$tgt256776256800%_))
                              (_%$%$tl256778256805%_
                               (##cdr _%$%$tgt256776256800%_)))
                          (let ((_%$%$tgt256779256808%_
                                 (let ()
                                   (##fast-call
                                    __AST-e
                                    _%$%$tl256778256805%_))))
                            (if (pair? _%$%$tgt256779256808%_)
                                (let ((_%$%$hd256780256811%_
                                       (##car _%$%$tgt256779256808%_))
                                      (_%$%$tl256781256813%_
                                       (##cdr _%$%$tgt256779256808%_)))
                                  (let* ((_%hd256816%_ _%$%$hd256780256811%_)
                                         (_%$%$tgt256782256818%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl256781256813%_))))
                                    (if (pair? _%$%$tgt256782256818%_)
                                        (let ((_%$%$hd256783256821%_
                                               (##car _%$%$tgt256782256818%_))
                                              (_%$%$tl256784256823%_
                                               (##cdr _%$%$tgt256782256818%_)))
                                          (let ((_%body256826%_
                                                 _%$%$hd256783256821%_))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$tl256784256823%_))
                                                        '())
                                                (let* ((_%hd-ids256862%_
                                                        (map (lambda (_%bind256828%_)
                                                               (let* ((_%$e256830%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%bind256828%_)
                              (_%$%$E256832256841%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e256830%_)))
                              (_%$%$tgt256833256844%_
                               (let () (##fast-call __AST-e _%$e256830%_))))
                         (if (pair? _%$%$tgt256833256844%_)
                             (let ((_%$%$hd256834256847%_
                                    (##car _%$%$tgt256833256844%_))
                                   (_%$%$tl256835256849%_
                                    (##cdr _%$%$tgt256833256844%_)))
                               (let* ((_%ids256852%_ _%$%$hd256834256847%_)
                                      (_%$%$tgt256836256854%_
                                       (let ()
                                         (##fast-call
                                          __AST-e
                                          _%$%$tl256835256849%_))))
                                 (if (pair? _%$%$tgt256836256854%_)
                                     (let ((_%$%$hd256837256857%_
                                            (##car _%$%$tgt256836256854%_))
                                           (_%$%$tl256838256859%_
                                            (##cdr _%$%$tgt256836256854%_)))
                                       (if (equal? (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%$%$tl256838256859%_))
                                                   '())
                                           _%ids256852%_
                                           (let ()
                                             (declare (not safe))
                                             (_%$%$E256832256841%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E256832256841%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E256832256841%_)))))
                     _%hd256816%_))
               (_%exprs256898%_
                (map (lambda (_%bind256864%_)
                       (let* ((_%$e256866%_ _%bind256864%_)
                              (_%$%$E256868256877%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e256866%_)))
                              (_%$%$tgt256869256880%_
                               (let () (##fast-call __AST-e _%$e256866%_))))
                         (if (pair? _%$%$tgt256869256880%_)
                             (let ((_%$%$hd256870256883%_
                                    (##car _%$%$tgt256869256880%_))
                                   (_%$%$tl256871256885%_
                                    (##cdr _%$%$tgt256869256880%_)))
                               (let ((_%$%$tgt256872256888%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl256871256885%_))))
                                 (if (pair? _%$%$tgt256872256888%_)
                                     (let ((_%$%$hd256873256891%_
                                            (##car _%$%$tgt256872256888%_))
                                           (_%$%$tl256874256893%_
                                            (##cdr _%$%$tgt256872256888%_)))
                                       (let ((_%expr256896%_
                                              _%$%$hd256873256891%_))
                                         (if (equal? (let ()
                                                       (##fast-call
                                                        __AST-e
                                                        _%$%$tl256874256893%_))
                                                     '())
                                             (__compile _%expr256896%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%$%$E256868256877%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E256868256877%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E256868256877%_)))))
                     _%hd256816%_))
               (_%body256900%_ (__compile _%body256826%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let* ((_%f256929%_
                                                              _%simple-bind?256769%_)
                                                             (_%lst256932%_
                                                              _%hd-ids256862%_))
                                                        (##fast-call
                                                         __andmap__case0
                                                         _%f256929%_
                                                         _%lst256932%_))
                                                      (_%compile-simple256766%_
                                                       (map _%car-e256770%_
                                                            _%hd-ids256862%_)
                                                       _%exprs256898%_
                                                       _%body256900%_)
                                                      (if (let* ((_%f256952%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%ids256950%_)
                            (and (pair? _%ids256950%_)
                                 (not (list? _%ids256950%_)))))
                         (_%lst256955%_ _%hd-ids256862%_))
                    (##fast-call __ormap__case0 _%f256952%_ _%lst256955%_))
                  (let ((_%bindings256968%_
                         (map (lambda (_%ids256962%_ _%expr256963%_)
                                (let ((_g258347_
                                       (__compile-values-rest
                                        _%ids256962%_
                                        _%expr256963%_
                                        _%stx256765%_)))
                                  (begin
                                    #!void
                                    (let ((_%ids256965%_
                                           (##values-ref _g258347_ 0))
                                          (_%expr256966%_
                                           (##values-ref _g258347_ 1)))
                                      (cons _%ids256965%_ _%expr256966%_)))))
                              _%hd-ids256862%_
                              _%exprs256898%_)))
                    (_%compile-values256767%_
                     (map car _%bindings256968%_)
                     (map cdr _%bindings256968%_)
                     _%body256900%_))
                  (_%compile-values256767%_
                   _%hd-ids256862%_
                   _%exprs256898%_
                   _%body256900%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E256775256797%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E256775256797%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E256775256797%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E256775256797%_))))))
               (_%$%$tgt256785256974%_
                (let () (##fast-call __AST-e _%$e256772%_))))
          (if (pair? _%$%$tgt256785256974%_)
              (let ((_%$%$hd256786256977%_ (##car _%$%$tgt256785256974%_))
                    (_%$%$tl256787256979%_ (##cdr _%$%$tgt256785256974%_)))
                (let ((_%$%$tgt256788256982%_
                       (let () (##fast-call __AST-e _%$%$tl256787256979%_))))
                  (if (pair? _%$%$tgt256788256982%_)
                      (let ((_%$%$hd256789256985%_
                             (##car _%$%$tgt256788256982%_))
                            (_%$%$tl256790256987%_
                             (##cdr _%$%$tgt256788256982%_)))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$hd256789256985%_))
                                    '())
                            (let ((_%$%$tgt256791256990%_
                                   (let ()
                                     (##fast-call
                                      __AST-e
                                      _%$%$tl256790256987%_))))
                              (if (pair? _%$%$tgt256791256990%_)
                                  (let ((_%$%$hd256792256993%_
                                         (##car _%$%$tgt256791256990%_))
                                        (_%$%$tl256793256995%_
                                         (##cdr _%$%$tgt256791256990%_)))
                                    (let ((_%body256998%_
                                           _%$%$hd256792256993%_))
                                      (if (equal? (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%$%$tl256793256995%_))
                                                  '())
                                          (__compile _%body256998%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E256774256971%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E256774256971%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E256774256971%_))))
                      (let () (declare (not safe)) (_%$%$E256774256971%_)))))
              (let () (declare (not safe)) (_%$%$E256774256971%_)))))))
  (define __compile-let-values%
    (lambda (_%stx256508%_)
      (letrec ((_%compile-simple256510%_
                (lambda (_%hd-ids256761%_ _%exprs256762%_ _%body256763%_)
                  (__SRC__%
                   (list 'let
                         (map list
                              (map __compile-head-id _%hd-ids256761%_)
                              _%exprs256762%_)
                         _%body256763%_)
                   _%stx256508%_)))
               (_%compile-values256511%_
                (lambda (_%hd-ids256641%_ _%exprs256642%_ _%body256643%_)
                  (let _%lp256645%_ ((_%rest256647%_ _%hd-ids256641%_)
                                     (_%exprs256648%_ _%exprs256642%_)
                                     (_%bind256649%_ '())
                                     (_%post256650%_ '()))
                    (let* ((_%$%rest256651256665%_ _%rest256647%_)
                           (_%$%else256654256673%_
                            (lambda ()
                              (__SRC__%
                               (list 'let
                                     (reverse _%bind256649%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%compile-post256512%_
                                        _%post256650%_
                                        _%body256643%_)))
                               _%stx256508%_))))
                      (let ((_%$%K256659256744%_
                             (lambda (_%rest256741%_ _%id256742%_)
                               (let ((__tmp258349 (cdr _%exprs256648%_))
                                     (__tmp258348
                                      (cons (list (__compile-head-id
                                                   _%id256742%_)
                                                  (car _%exprs256648%_))
                                            _%bind256649%_)))
                                 (declare (not safe))
                                 (_%lp256645%_
                                  _%rest256741%_
                                  __tmp258349
                                  __tmp258348
                                  _%post256650%_))))
                            (_%$%K256656256726%_
                             (lambda (_%rest256677%_ _%hd256678%_)
                               (if (__AST-id? _%hd256678%_)
                                   (let ((__tmp258351 (cdr _%exprs256648%_))
                                         (__tmp258350
                                          (cons (list (__compile-head-id
                                                       _%hd256678%_)
                                                      (list 'values->list
                                                            (car _%exprs256648%_)))
                                                _%bind256649%_)))
                                     (declare (not safe))
                                     (_%lp256645%_
                                      _%rest256677%_
                                      __tmp258351
                                      __tmp258350
                                      _%post256650%_))
                                   (if (list? _%hd256678%_)
                                       (let* ((_%len256682%_
                                               (##length _%hd256678%_))
                                              (_%tmp256684%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp258354
                                                (cdr _%exprs256648%_))
                                               (__tmp258353
                                                (cons (list _%tmp256684%_
                                                            (car _%exprs256648%_))
                                                      _%bind256649%_))
                                               (__tmp258352
                                                (cons (cons _%tmp256684%_
                                                            (cons _%len256682%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f256713%_
                                  (lambda (_%id256710%_ _%k256711%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id256710%_))
                                        (cons (__SRC__0 _%id256710%_)
                                              _%k256711%_)
                                        '#f)))
                                 (_%lst1256716%_ _%hd256678%_)
                                 (_%lst2256719%_ (##iota _%len256682%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f256713%_
                             _%lst1256716%_
                             _%lst2256719%_))))
              _%post256650%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp256645%_
                                            _%rest256677%_
                                            __tmp258354
                                            __tmp258353
                                            __tmp258352)))
                                       (__compile-error__%
                                        _%stx256508%_
                                        _%hd256678%_))))))
                        (if (pair? _%$%rest256651256665%_)
                            (let ((_%$%tl256661256749%_
                                   (##cdr _%$%rest256651256665%_))
                                  (_%$%hd256660256747%_
                                   (##car _%$%rest256651256665%_)))
                              (if (pair? _%$%hd256660256747%_)
                                  (let ((_%$%tl256663256754%_
                                         (##cdr _%$%hd256660256747%_))
                                        (_%$%hd256662256752%_
                                         (##car _%$%hd256660256747%_)))
                                    (if (null? _%$%tl256663256754%_)
                                        (let ((_%id256757%_
                                               _%$%hd256662256752%_)
                                              (_%rest256759%_
                                               _%$%tl256661256749%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256659256744%_
                                             _%rest256759%_
                                             _%id256757%_)))
                                        (let ((_%hd256734%_
                                               _%$%hd256660256747%_)
                                              (_%rest256736%_
                                               _%$%tl256661256749%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256656256726%_
                                             _%rest256736%_
                                             _%hd256734%_)))))
                                  (let ((_%hd256734%_ _%$%hd256660256747%_)
                                        (_%rest256736%_ _%$%tl256661256749%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K256656256726%_
                                       _%rest256736%_
                                       _%hd256734%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else256654256673%_))))))))
               (_%compile-post256512%_
                (lambda (_%post256514%_ _%body256515%_)
                  (let _%lp256517%_ ((_%rest256519%_ _%post256514%_)
                                     (_%check256520%_ '())
                                     (_%bind256521%_ '()))
                    (let* ((_%$%rest256522256534%_ _%rest256519%_)
                           (_%$%else256524256542%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check256520%_
                                             (list (__SRC__%
                                                    (list 'let
                                                          _%bind256521%_
                                                          _%body256515%_)
                                                    _%stx256508%_))))
                               _%stx256508%_)))
                           (_%$%K256526256615%_
                            (lambda (_%rest256545%_
                                     _%init256546%_
                                     _%len256547%_
                                     _%tmp256548%_)
                              (let ((__tmp258356
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp256548%_
                                                  _%len256547%_)
                                            _%stx256508%_)
                                           _%check256520%_))
                                    (__tmp258355
                                     (let* ((_%f256603%_
                                             (lambda (_%hd256572%_ _%r256573%_)
                                               (let* ((_%$%hd256574256581%_
                                                       _%hd256572%_)
                                                      (_%$%E256576256585%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd256574256581%_
                          '([id . k])))
                 '#!void))
              (_%$%K256577256591%_
               (lambda (_%k256588%_ _%id256589%_)
                 (cons (list _%id256589%_
                             (list '##values-ref _%tmp256548%_ _%k256588%_))
                       _%r256573%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd256574256581%_)
                                                     (let ((_%$%hd256578256594%_
                                                            (##car _%$%hd256574256581%_))
                                                           (_%$%tl256579256596%_
                                                            (##cdr _%$%hd256574256581%_)))
                                                       (let* ((_%id256599%_
                                                               _%$%hd256578256594%_)
                                                              (_%k256601%_
                                                               _%$%tl256579256596%_))
                                                         (declare (not safe))
                                                         (_%$%K256577256591%_
                                                          _%k256601%_
                                                          _%id256599%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E256576256585%_))))))
                                            (_%iv256606%_ _%bind256521%_)
                                            (_%lst256609%_ _%init256546%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f256603%_
                                        _%iv256606%_
                                        _%lst256609%_))))
                                (declare (not safe))
                                (_%lp256517%_
                                 _%rest256545%_
                                 __tmp258356
                                 __tmp258355)))))
                      (if (pair? _%$%rest256522256534%_)
                          (let ((_%$%hd256527256618%_
                                 (##car _%$%rest256522256534%_))
                                (_%$%tl256528256620%_
                                 (##cdr _%$%rest256522256534%_)))
                            (if (pair? _%$%hd256527256618%_)
                                (let ((_%$%hd256529256623%_
                                       (##car _%$%hd256527256618%_))
                                      (_%$%tl256530256625%_
                                       (##cdr _%$%hd256527256618%_)))
                                  (let ((_%tmp256628%_ _%$%hd256529256623%_))
                                    (if (pair? _%$%tl256530256625%_)
                                        (let ((_%$%hd256531256630%_
                                               (##car _%$%tl256530256625%_))
                                              (_%$%tl256532256632%_
                                               (##cdr _%$%tl256530256625%_)))
                                          (let* ((_%len256635%_
                                                  _%$%hd256531256630%_)
                                                 (_%init256637%_
                                                  _%$%tl256532256632%_)
                                                 (_%rest256639%_
                                                  _%$%tl256528256620%_))
                                            (declare (not safe))
                                            (_%$%K256526256615%_
                                             _%rest256639%_
                                             _%init256637%_
                                             _%len256635%_
                                             _%tmp256628%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else256524256542%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else256524256542%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else256524256542%_))))))))
        (__compile-let-form
         _%stx256508%_
         _%compile-simple256510%_
         _%compile-values256511%_))))
  (define __compile-letrec-values%
    (lambda (_%stx256211%_)
      (letrec ((_%compile-simple256213%_
                (lambda (_%hd-ids256504%_ _%exprs256505%_ _%body256506%_)
                  (__SRC__%
                   (list 'letrec
                         (map list
                              (map __compile-head-id _%hd-ids256504%_)
                              _%exprs256505%_)
                         _%body256506%_)
                   _%stx256211%_)))
               (_%compile-values256214%_
                (lambda (_%hd-ids256355%_ _%exprs256356%_ _%body256357%_)
                  (let _%lp256359%_ ((_%rest256361%_ _%hd-ids256355%_)
                                     (_%exprs256362%_ _%exprs256356%_)
                                     (_%pre256363%_ '())
                                     (_%bind256364%_ '())
                                     (_%post256365%_ '()))
                    (let* ((_%$%rest256366256380%_ _%rest256361%_)
                           (_%$%else256369256388%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-inner256215%_
                                 _%pre256363%_
                                 _%bind256364%_
                                 _%post256365%_
                                 _%body256357%_)))))
                      (let ((_%$%K256374256487%_
                             (lambda (_%rest256484%_ _%id256485%_)
                               (let ((__tmp258358 (cdr _%exprs256362%_))
                                     (__tmp258357
                                      (cons (list (__compile-head-id
                                                   _%id256485%_)
                                                  (car _%exprs256362%_))
                                            _%bind256364%_)))
                                 (declare (not safe))
                                 (_%lp256359%_
                                  _%rest256484%_
                                  __tmp258358
                                  _%pre256363%_
                                  __tmp258357
                                  _%post256365%_))))
                            (_%$%K256371256469%_
                             (lambda (_%rest256392%_ _%hd256393%_)
                               (if (__AST-id? _%hd256393%_)
                                   (let ((__tmp258360 (cdr _%exprs256362%_))
                                         (__tmp258359
                                          (cons (list (__compile-head-id
                                                       _%hd256393%_)
                                                      (list 'values->list
                                                            (car _%exprs256362%_)))
                                                _%bind256364%_)))
                                     (declare (not safe))
                                     (_%lp256359%_
                                      _%rest256392%_
                                      __tmp258360
                                      _%pre256363%_
                                      __tmp258359
                                      _%post256365%_))
                                   (if (list? _%hd256393%_)
                                       (let* ((_%len256397%_
                                               (##length _%hd256393%_))
                                              (_%tmp256399%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp258364
                                                (cdr _%exprs256362%_))
                                               (__tmp258363
                                                (let* ((_%f256430%_
                                                        (lambda (_%id256427%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r256428%_)
                  (if (let () (##fast-call __AST-e _%id256427%_))
                      (cons (cons (__SRC__0 _%id256427%_) '('#!void))
                            _%r256428%_)
                      _%r256428%_)))
               (_%iv256433%_ _%pre256363%_)
               (_%lst256436%_ _%hd256393%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f256430%_
                                                   _%iv256433%_
                                                   _%lst256436%_)))
                                               (__tmp258362
                                                (cons (list _%tmp256399%_
                                                            (car _%exprs256362%_))
                                                      _%bind256364%_))
                                               (__tmp258361
                                                (cons (cons _%tmp256399%_
                                                            (cons _%len256397%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f256456%_
                                  (lambda (_%id256453%_ _%k256454%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id256453%_))
                                        (cons (__SRC__0 _%id256453%_)
                                              _%k256454%_)
                                        '#f)))
                                 (_%lst1256459%_ _%hd256393%_)
                                 (_%lst2256462%_ (##iota _%len256397%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f256456%_
                             _%lst1256459%_
                             _%lst2256462%_))))
              _%post256365%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp256359%_
                                            _%rest256392%_
                                            __tmp258364
                                            __tmp258363
                                            __tmp258362
                                            __tmp258361)))
                                       (__compile-error__%
                                        _%stx256211%_
                                        _%hd256393%_))))))
                        (if (pair? _%$%rest256366256380%_)
                            (let ((_%$%tl256376256492%_
                                   (##cdr _%$%rest256366256380%_))
                                  (_%$%hd256375256490%_
                                   (##car _%$%rest256366256380%_)))
                              (if (pair? _%$%hd256375256490%_)
                                  (let ((_%$%tl256378256497%_
                                         (##cdr _%$%hd256375256490%_))
                                        (_%$%hd256377256495%_
                                         (##car _%$%hd256375256490%_)))
                                    (if (null? _%$%tl256378256497%_)
                                        (let ((_%id256500%_
                                               _%$%hd256377256495%_)
                                              (_%rest256502%_
                                               _%$%tl256376256492%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256374256487%_
                                             _%rest256502%_
                                             _%id256500%_)))
                                        (let ((_%hd256477%_
                                               _%$%hd256375256490%_)
                                              (_%rest256479%_
                                               _%$%tl256376256492%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256371256469%_
                                             _%rest256479%_
                                             _%hd256477%_)))))
                                  (let ((_%hd256477%_ _%$%hd256375256490%_)
                                        (_%rest256479%_ _%$%tl256376256492%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K256371256469%_
                                       _%rest256479%_
                                       _%hd256477%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else256369256388%_))))))))
               (_%compile-inner256215%_
                (lambda (_%pre256350%_
                         _%bind256351%_
                         _%post256352%_
                         _%body256353%_)
                  (if (null? _%pre256350%_)
                      (let ()
                        (declare (not safe))
                        (_%compile-bind256216%_
                         _%bind256351%_
                         _%post256352%_
                         _%body256353%_))
                      (__SRC__%
                       (list 'let
                             (reverse _%pre256350%_)
                             (let ()
                               (declare (not safe))
                               (_%compile-bind256216%_
                                _%bind256351%_
                                _%post256352%_
                                _%body256353%_)))
                       _%stx256211%_))))
               (_%compile-bind256216%_
                (lambda (_%bind256346%_ _%post256347%_ _%body256348%_)
                  (__SRC__%
                   (list 'letrec
                         (reverse _%bind256346%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post256217%_
                            _%post256347%_
                            _%body256348%_)))
                   _%stx256211%_)))
               (_%compile-post256217%_
                (lambda (_%post256219%_ _%body256220%_)
                  (let _%lp256222%_ ((_%rest256224%_ _%post256219%_)
                                     (_%check256225%_ '())
                                     (_%bind256226%_ '()))
                    (let* ((_%$%rest256227256239%_ _%rest256224%_)
                           (_%$%else256229256247%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check256225%_
                                             _%bind256226%_
                                             (list _%body256220%_)))
                               _%stx256211%_)))
                           (_%$%K256231256320%_
                            (lambda (_%rest256250%_
                                     _%init256251%_
                                     _%len256252%_
                                     _%tmp256253%_)
                              (let ((__tmp258366
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp256253%_
                                                  _%len256252%_)
                                            _%stx256211%_)
                                           _%check256225%_))
                                    (__tmp258365
                                     (let* ((_%f256308%_
                                             (lambda (_%hd256277%_ _%r256278%_)
                                               (let* ((_%$%hd256279256286%_
                                                       _%hd256277%_)
                                                      (_%$%E256281256290%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd256279256286%_
                          '([id . k])))
                 '#!void))
              (_%$%K256282256296%_
               (lambda (_%k256293%_ _%id256294%_)
                 (cons (list 'set!
                             _%id256294%_
                             (list '##values-ref _%tmp256253%_ _%k256293%_))
                       _%r256278%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd256279256286%_)
                                                     (let ((_%$%hd256283256299%_
                                                            (##car _%$%hd256279256286%_))
                                                           (_%$%tl256284256301%_
                                                            (##cdr _%$%hd256279256286%_)))
                                                       (let* ((_%id256304%_
                                                               _%$%hd256283256299%_)
                                                              (_%k256306%_
                                                               _%$%tl256284256301%_))
                                                         (declare (not safe))
                                                         (_%$%K256282256296%_
                                                          _%k256306%_
                                                          _%id256304%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E256281256290%_))))))
                                            (_%iv256311%_ _%bind256226%_)
                                            (_%lst256314%_ _%init256251%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f256308%_
                                        _%iv256311%_
                                        _%lst256314%_))))
                                (declare (not safe))
                                (_%lp256222%_
                                 _%rest256250%_
                                 __tmp258366
                                 __tmp258365)))))
                      (if (pair? _%$%rest256227256239%_)
                          (let ((_%$%hd256232256323%_
                                 (##car _%$%rest256227256239%_))
                                (_%$%tl256233256325%_
                                 (##cdr _%$%rest256227256239%_)))
                            (if (pair? _%$%hd256232256323%_)
                                (let ((_%$%hd256234256328%_
                                       (##car _%$%hd256232256323%_))
                                      (_%$%tl256235256330%_
                                       (##cdr _%$%hd256232256323%_)))
                                  (let ((_%tmp256333%_ _%$%hd256234256328%_))
                                    (if (pair? _%$%tl256235256330%_)
                                        (let ((_%$%hd256236256335%_
                                               (##car _%$%tl256235256330%_))
                                              (_%$%tl256237256337%_
                                               (##cdr _%$%tl256235256330%_)))
                                          (let* ((_%len256340%_
                                                  _%$%hd256236256335%_)
                                                 (_%init256342%_
                                                  _%$%tl256237256337%_)
                                                 (_%rest256344%_
                                                  _%$%tl256233256325%_))
                                            (declare (not safe))
                                            (_%$%K256231256320%_
                                             _%rest256344%_
                                             _%init256342%_
                                             _%len256340%_
                                             _%tmp256333%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else256229256247%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else256229256247%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else256229256247%_))))))))
        (__compile-let-form
         _%stx256211%_
         _%compile-simple256213%_
         _%compile-values256214%_))))
  (define __compile-letrec*-values%
    (lambda (_%stx255874%_)
      (letrec ((_%compile-simple255876%_
                (lambda (_%hd-ids256207%_ _%exprs256208%_ _%body256209%_)
                  (__SRC__%
                   (list 'letrec*
                         (map list
                              (map __compile-head-id _%hd-ids256207%_)
                              _%exprs256208%_)
                         _%body256209%_)
                   _%stx255874%_)))
               (_%compile-values255877%_
                (lambda (_%hd-ids256054%_ _%exprs256055%_ _%body256056%_)
                  (let _%lp256058%_ ((_%rest256060%_ _%hd-ids256054%_)
                                     (_%exprs256061%_ _%exprs256055%_)
                                     (_%bind256062%_ '())
                                     (_%post256063%_ '()))
                    (let* ((_%$%rest256064256078%_ _%rest256060%_)
                           (_%$%else256067256086%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-bind255878%_
                                 _%bind256062%_
                                 _%post256063%_
                                 _%body256056%_)))))
                      (let ((_%$%K256072256190%_
                             (lambda (_%rest256185%_ _%hd256186%_)
                               (if (__AST-id? _%hd256186%_)
                                   (let ((_%id256188%_
                                          (__SRC__0 _%hd256186%_)))
                                     (let ((__tmp258369 (cdr _%exprs256061%_))
                                           (__tmp258368
                                            (cons (cons _%id256188%_
                                                        '('#!void))
                                                  _%bind256062%_))
                                           (__tmp258367
                                            (cons (list _%id256188%_
                                                        (car _%exprs256061%_))
                                                  _%post256063%_)))
                                       (declare (not safe))
                                       (_%lp256058%_
                                        _%rest256185%_
                                        __tmp258369
                                        __tmp258368
                                        __tmp258367)))
                                   (let ((__tmp258371 (cdr _%exprs256061%_))
                                         (__tmp258370
                                          (cons (list '#f
                                                      (car _%exprs256061%_))
                                                _%post256063%_)))
                                     (declare (not safe))
                                     (_%lp256058%_
                                      _%rest256185%_
                                      __tmp258371
                                      _%bind256062%_
                                      __tmp258370)))))
                            (_%$%K256069256170%_
                             (lambda (_%rest256090%_ _%hd256091%_)
                               (if (__AST-id? _%hd256091%_)
                                   (let ((_%id256094%_
                                          (__SRC__0 _%hd256091%_)))
                                     (let ((__tmp258374 (cdr _%exprs256061%_))
                                           (__tmp258373
                                            (cons (cons _%id256094%_
                                                        '('#!void))
                                                  _%bind256062%_))
                                           (__tmp258372
                                            (cons (list _%id256094%_
                                                        (list 'values->list
                                                              (car _%exprs256061%_)))
                                                  _%post256063%_)))
                                       (declare (not safe))
                                       (_%lp256058%_
                                        _%rest256090%_
                                        __tmp258374
                                        __tmp258373
                                        __tmp258372)))
                                   (if (let ()
                                         (##fast-call __AST-e _%hd256091%_))
                                       (if (list? _%hd256091%_)
                                           (let* ((_%len256098%_
                                                   (##length _%hd256091%_))
                                                  (_%tmp256100%_
                                                   (__SRC__0 (##gensym))))
                                             (let ((__tmp258377
                                                    (cdr _%exprs256061%_))
                                                   (__tmp258376
                                                    (let* ((_%f256131%_
                                                            (lambda (_%id256128%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%r256129%_)
                      (if (let () (##fast-call __AST-e _%id256128%_))
                          (cons (cons (__SRC__0 _%id256128%_) '('#!void))
                                _%r256129%_)
                          _%r256129%_)))
                   (_%iv256134%_ _%bind256062%_)
                   (_%lst256137%_ _%hd256091%_))
              (##fast-call
               __foldl__case0
               _%f256131%_
               _%iv256134%_
               _%lst256137%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp258375
                                                    (cons (cons _%tmp256100%_
                                                                (cons (car _%exprs256061%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%len256098%_
                                    (let* ((_%f256157%_
                                            (lambda (_%id256154%_ _%k256155%_)
                                              (if (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%id256154%_))
                                                  (cons (__SRC__0 _%id256154%_)
                                                        _%k256155%_)
                                                  '#f)))
                                           (_%lst1256160%_ _%hd256091%_)
                                           (_%lst2256163%_
                                            (##iota _%len256098%_)))
                                      (##fast-call
                                       __filter-map__case1
                                       _%f256157%_
                                       _%lst1256160%_
                                       _%lst2256163%_)))))
                  _%post256063%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%lp256058%_
                                                _%rest256090%_
                                                __tmp258377
                                                __tmp258376
                                                __tmp258375)))
                                           (__compile-error__%
                                            _%stx255874%_
                                            _%hd256091%_))
                                       (let ((__tmp258379
                                              (cdr _%exprs256061%_))
                                             (__tmp258378
                                              (cons (list '#f
                                                          (car _%exprs256061%_))
                                                    _%post256063%_)))
                                         (declare (not safe))
                                         (_%lp256058%_
                                          _%rest256090%_
                                          __tmp258379
                                          _%bind256062%_
                                          __tmp258378)))))))
                        (if (pair? _%$%rest256064256078%_)
                            (let ((_%$%tl256074256195%_
                                   (##cdr _%$%rest256064256078%_))
                                  (_%$%hd256073256193%_
                                   (##car _%$%rest256064256078%_)))
                              (if (pair? _%$%hd256073256193%_)
                                  (let ((_%$%tl256076256200%_
                                         (##cdr _%$%hd256073256193%_))
                                        (_%$%hd256075256198%_
                                         (##car _%$%hd256073256193%_)))
                                    (if (null? _%$%tl256076256200%_)
                                        (let ((_%hd256203%_
                                               _%$%hd256075256198%_)
                                              (_%rest256205%_
                                               _%$%tl256074256195%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256072256190%_
                                             _%rest256205%_
                                             _%hd256203%_)))
                                        (let ((_%hd256178%_
                                               _%$%hd256073256193%_)
                                              (_%rest256180%_
                                               _%$%tl256074256195%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256069256170%_
                                             _%rest256180%_
                                             _%hd256178%_)))))
                                  (let ((_%hd256178%_ _%$%hd256073256193%_)
                                        (_%rest256180%_ _%$%tl256074256195%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K256069256170%_
                                       _%rest256180%_
                                       _%hd256178%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else256067256086%_))))))))
               (_%compile-bind255878%_
                (lambda (_%bind256050%_ _%post256051%_ _%body256052%_)
                  (__SRC__%
                   (list 'let
                         (reverse _%bind256050%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post255879%_
                            _%post256051%_
                            _%body256052%_)))
                   _%stx255874%_)))
               (_%compile-post255879%_
                (lambda (_%post255881%_ _%body255882%_)
                  (__SRC__%
                   (cons 'begin
                         (let* ((_%f256038%_
                                 (lambda (_%hd255900%_ _%r255901%_)
                                   (let* ((_%$%hd255902255925%_ _%hd255900%_)
                                          (_%$%E255906255929%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%hd255902255925%_
                                                      '([#f expr])
                                                      '([id expr])
                                                      '([tmp
                                                         expr
                                                         len
                                                         .
                                                         init])))
                                             '#!void)))
                                     (let ((_%$%K255919256023%_
                                            (lambda (_%expr256021%_)
                                              (cons _%expr256021%_
                                                    _%r255901%_)))
                                           (_%$%K255914256001%_
                                            (lambda (_%expr255998%_
                                                     _%id255999%_)
                                              (cons (__SRC__%
                                                     (list 'set!
                                                           _%id255999%_
                                                           _%expr255998%_)
                                                     _%stx255874%_)
                                                    _%r255901%_)))
                                           (_%$%K255907255968%_
                                            (lambda (_%init255933%_
                                                     _%len255934%_
                                                     _%expr255935%_
                                                     _%tmp255936%_)
                                              (cons (__SRC__%
                                                     (cons 'let
                                                           (cons (list (list _%tmp255936%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%expr255935%_))
                         (cons (__SRC__%
                                (list '__check-values
                                      _%tmp255936%_
                                      _%len255934%_)
                                _%stx255874%_)
                               (map (lambda (_%hd255938%_)
                                      (let* ((_%$%hd255939255946%_
                                              _%hd255938%_)
                                             (_%$%E255941255950%_
                                              (lambda ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"No clause matching"
                                                         _%$%hd255939255946%_
                                                         '([id . k])))
                                                '#!void))
                                             (_%$%K255942255956%_
                                              (lambda (_%k255953%_
                                                       _%id255954%_)
                                                (__SRC__%
                                                 (list 'set!
                                                       _%id255954%_
                                                       (list '##values-ref
                                                             _%tmp255936%_
                                                             _%k255953%_))
                                                 _%stx255874%_))))
                                        (if (pair? _%$%hd255939255946%_)
                                            (let ((_%$%hd255943255959%_
                                                   (##car _%$%hd255939255946%_))
                                                  (_%$%tl255944255961%_
                                                   (##cdr _%$%hd255939255946%_)))
                                              (let* ((_%id255964%_
                                                      _%$%hd255943255959%_)
                                                     (_%k255966%_
                                                      _%$%tl255944255961%_))
                                                (declare (not safe))
                                                (_%$%K255942255956%_
                                                 _%k255966%_
                                                 _%id255964%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E255941255950%_)))))
                                    _%init255933%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%stx255874%_)
                                                    _%r255901%_))))
                                       (let* ((_%__match258218258219%_
                                               (lambda (_%$%hd255908255971%_
                                                        _%$%tl255909255973%_
                                                        _%$%hd255910255978%_
                                                        _%$%tl255911255980%_)
                                                 (let ((_%tmp255976%_
                                                        _%$%hd255908255971%_)
                                                       (_%expr255983%_
                                                        _%$%hd255910255978%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E255906255929%_)))))
                                              (_%__match258212258213%_
                                               (lambda (_%$%hd255908255971%_
                                                        _%$%tl255909255973%_)
                                                 (let ((_%tmp255976%_
                                                        _%$%hd255908255971%_))
                                                   (declare (not safe))
                                                   (_%$%E255906255929%_)))))
                                         (if (pair? _%$%hd255902255925%_)
                                             (let ((_%$%tl255921256028%_
                                                    (##cdr _%$%hd255902255925%_))
                                                   (_%$%hd255920256026%_
                                                    (##car _%$%hd255902255925%_)))
                                               (if (##eq? _%$%hd255920256026%_
                                                          '#f)
                                                   (if (pair? _%$%tl255921256028%_)
                                                       (let ((_%$%tl255923256033%_
                                                              (##cdr _%$%tl255921256028%_))
                                                             (_%$%hd255922256031%_
                                                              (##car _%$%tl255921256028%_)))
                                                         (if (null? _%$%tl255923256033%_)
                                                             (let ((_%expr256036%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd255922256031%_))
                       (declare (not safe))
                       (_%$%K255919256023%_ _%expr256036%_))
                     (if (pair? _%$%tl255923256033%_)
                         (let ((_%$%tl255913255987%_
                                (##cdr _%$%tl255923256033%_))
                               (_%$%hd255912255985%_
                                (##car _%$%tl255923256033%_)))
                           (let ((_%tmp255976%_ _%$%hd255920256026%_)
                                 (_%expr255983%_ _%$%hd255922256031%_)
                                 (_%len255990%_ _%$%hd255912255985%_)
                                 (_%init255992%_ _%$%tl255913255987%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K255907255968%_
                                _%init255992%_
                                _%len255990%_
                                _%expr255983%_
                                _%tmp255976%_))))
                         (_%__match258218258219%_
                          _%$%hd255920256026%_
                          _%$%tl255921256028%_
                          _%$%hd255922256031%_
                          _%$%tl255923256033%_))))
               (_%__match258212258213%_
                _%$%hd255920256026%_
                _%$%tl255921256028%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%$%tl255921256028%_)
                                                       (let ((_%$%tl255918256013%_
                                                              (##cdr _%$%tl255921256028%_))
                                                             (_%$%hd255917256011%_
                                                              (##car _%$%tl255921256028%_)))
                                                         (if (null? _%$%tl255918256013%_)
                                                             (let ((_%id256009%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd255920256026%_)
                           (_%expr256016%_ _%$%hd255917256011%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K255914256001%_ _%expr256016%_ _%id256009%_)))
                     (if (pair? _%$%tl255918256013%_)
                         (let ((_%$%tl255913255987%_
                                (##cdr _%$%tl255918256013%_))
                               (_%$%hd255912255985%_
                                (##car _%$%tl255918256013%_)))
                           (let ((_%tmp255976%_ _%$%hd255920256026%_)
                                 (_%expr255983%_ _%$%hd255917256011%_)
                                 (_%len255990%_ _%$%hd255912255985%_)
                                 (_%init255992%_ _%$%tl255913255987%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K255907255968%_
                                _%init255992%_
                                _%len255990%_
                                _%expr255983%_
                                _%tmp255976%_))))
                         (_%__match258218258219%_
                          _%$%hd255920256026%_
                          _%$%tl255921256028%_
                          _%$%hd255917256011%_
                          _%$%tl255918256013%_))))
               (_%__match258212258213%_
                _%$%hd255920256026%_
                _%$%tl255921256028%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E255906255929%_))))))))
                                (_%iv256041%_ (list _%body255882%_))
                                (_%lst256044%_ _%post255881%_))
                           (##fast-call
                            __foldl__case0
                            _%f256038%_
                            _%iv256041%_
                            _%lst256044%_)))
                   _%stx255874%_))))
        (__compile-let-form
         _%stx255874%_
         _%compile-simple255876%_
         _%compile-values255877%_))))
  (define __compile-call%
    (lambda (_%stx255838%_)
      (let* ((_%$e255840%_ _%stx255838%_)
             (_%$%$E255842255851%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255840%_)))
             (_%$%$tgt255843255854%_
              (let () (##fast-call __AST-e _%$e255840%_))))
        (if (pair? _%$%$tgt255843255854%_)
            (let ((_%$%$hd255844255857%_ (##car _%$%$tgt255843255854%_))
                  (_%$%$tl255845255859%_ (##cdr _%$%$tgt255843255854%_)))
              (let ((_%$%$tgt255846255862%_
                     (let () (##fast-call __AST-e _%$%$tl255845255859%_))))
                (if (pair? _%$%$tgt255846255862%_)
                    (let ((_%$%$hd255847255865%_
                           (##car _%$%$tgt255846255862%_))
                          (_%$%$tl255848255867%_
                           (##cdr _%$%$tgt255846255862%_)))
                      (let* ((_%rator255870%_ _%$%$hd255847255865%_)
                             (_%rands255872%_ _%$%$tl255848255867%_))
                        (__SRC__%
                         (cons (__compile _%rator255870%_)
                               (map __compile _%rands255872%_))
                         _%stx255838%_)))
                    (let () (declare (not safe)) (_%$%$E255842255851%_)))))
            (let () (declare (not safe)) (_%$%$E255842255851%_))))))
  (define __compile-ref%
    (lambda (_%stx255804%_)
      (let* ((_%$e255806%_ _%stx255804%_)
             (_%$%$E255808255817%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255806%_)))
             (_%$%$tgt255809255820%_
              (let () (##fast-call __AST-e _%$e255806%_))))
        (if (pair? _%$%$tgt255809255820%_)
            (let ((_%$%$hd255810255823%_ (##car _%$%$tgt255809255820%_))
                  (_%$%$tl255811255825%_ (##cdr _%$%$tgt255809255820%_)))
              (let ((_%$%$tgt255812255828%_
                     (let () (##fast-call __AST-e _%$%$tl255811255825%_))))
                (if (pair? _%$%$tgt255812255828%_)
                    (let ((_%$%$hd255813255831%_
                           (##car _%$%$tgt255812255828%_))
                          (_%$%$tl255814255833%_
                           (##cdr _%$%$tgt255812255828%_)))
                      (let ((_%id255836%_ _%$%$hd255813255831%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl255814255833%_))
                                    '())
                            (__SRC__% _%id255836%_ _%stx255804%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E255808255817%_)))))
                    (let () (declare (not safe)) (_%$%$E255808255817%_)))))
            (let () (declare (not safe)) (_%$%$E255808255817%_))))))
  (define __compile-setq%
    (lambda (_%stx255757%_)
      (let* ((_%$e255759%_ _%stx255757%_)
             (_%$%$E255761255773%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255759%_)))
             (_%$%$tgt255762255776%_
              (let () (##fast-call __AST-e _%$e255759%_))))
        (if (pair? _%$%$tgt255762255776%_)
            (let ((_%$%$hd255763255779%_ (##car _%$%$tgt255762255776%_))
                  (_%$%$tl255764255781%_ (##cdr _%$%$tgt255762255776%_)))
              (let ((_%$%$tgt255765255784%_
                     (let () (##fast-call __AST-e _%$%$tl255764255781%_))))
                (if (pair? _%$%$tgt255765255784%_)
                    (let ((_%$%$hd255766255787%_
                           (##car _%$%$tgt255765255784%_))
                          (_%$%$tl255767255789%_
                           (##cdr _%$%$tgt255765255784%_)))
                      (let* ((_%id255792%_ _%$%$hd255766255787%_)
                             (_%$%$tgt255768255794%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl255767255789%_))))
                        (if (pair? _%$%$tgt255768255794%_)
                            (let ((_%$%$hd255769255797%_
                                   (##car _%$%$tgt255768255794%_))
                                  (_%$%$tl255770255799%_
                                   (##cdr _%$%$tgt255768255794%_)))
                              (let ((_%expr255802%_ _%$%$hd255769255797%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl255770255799%_))
                                            '())
                                    (__SRC__%
                                     (list 'set!
                                           (__SRC__%
                                            _%id255792%_
                                            _%stx255757%_)
                                           (__compile _%expr255802%_))
                                     _%stx255757%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E255761255773%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E255761255773%_)))))
                    (let () (declare (not safe)) (_%$%$E255761255773%_)))))
            (let () (declare (not safe)) (_%$%$E255761255773%_))))))
  (define __compile-if%
    (lambda (_%stx255697%_)
      (let* ((_%$e255699%_ _%stx255697%_)
             (_%$%$E255701255716%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255699%_)))
             (_%$%$tgt255702255719%_
              (let () (##fast-call __AST-e _%$e255699%_))))
        (if (pair? _%$%$tgt255702255719%_)
            (let ((_%$%$hd255703255722%_ (##car _%$%$tgt255702255719%_))
                  (_%$%$tl255704255724%_ (##cdr _%$%$tgt255702255719%_)))
              (let ((_%$%$tgt255705255727%_
                     (let () (##fast-call __AST-e _%$%$tl255704255724%_))))
                (if (pair? _%$%$tgt255705255727%_)
                    (let ((_%$%$hd255706255730%_
                           (##car _%$%$tgt255705255727%_))
                          (_%$%$tl255707255732%_
                           (##cdr _%$%$tgt255705255727%_)))
                      (let* ((_%p255735%_ _%$%$hd255706255730%_)
                             (_%$%$tgt255708255737%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl255707255732%_))))
                        (if (pair? _%$%$tgt255708255737%_)
                            (let ((_%$%$hd255709255740%_
                                   (##car _%$%$tgt255708255737%_))
                                  (_%$%$tl255710255742%_
                                   (##cdr _%$%$tgt255708255737%_)))
                              (let* ((_%t255745%_ _%$%$hd255709255740%_)
                                     (_%$%$tgt255711255747%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl255710255742%_))))
                                (if (pair? _%$%$tgt255711255747%_)
                                    (let ((_%$%$hd255712255750%_
                                           (##car _%$%$tgt255711255747%_))
                                          (_%$%$tl255713255752%_
                                           (##cdr _%$%$tgt255711255747%_)))
                                      (let ((_%f255755%_
                                             _%$%$hd255712255750%_))
                                        (if (equal? (let ()
                                                      (##fast-call
                                                       __AST-e
                                                       _%$%$tl255713255752%_))
                                                    '())
                                            (__SRC__%
                                             (list 'if
                                                   (__compile _%p255735%_)
                                                   (__compile _%t255745%_)
                                                   (__compile _%f255755%_))
                                             _%stx255697%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%$E255701255716%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E255701255716%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E255701255716%_)))))
                    (let () (declare (not safe)) (_%$%$E255701255716%_)))))
            (let () (declare (not safe)) (_%$%$E255701255716%_))))))
  (define __compile-quote%
    (lambda (_%stx255663%_)
      (let* ((_%$e255665%_ _%stx255663%_)
             (_%$%$E255667255676%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255665%_)))
             (_%$%$tgt255668255679%_
              (let () (##fast-call __AST-e _%$e255665%_))))
        (if (pair? _%$%$tgt255668255679%_)
            (let ((_%$%$hd255669255682%_ (##car _%$%$tgt255668255679%_))
                  (_%$%$tl255670255684%_ (##cdr _%$%$tgt255668255679%_)))
              (let ((_%$%$tgt255671255687%_
                     (let () (##fast-call __AST-e _%$%$tl255670255684%_))))
                (if (pair? _%$%$tgt255671255687%_)
                    (let ((_%$%$hd255672255690%_
                           (##car _%$%$tgt255671255687%_))
                          (_%$%$tl255673255692%_
                           (##cdr _%$%$tgt255671255687%_)))
                      (let ((_%e255695%_ _%$%$hd255672255690%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl255673255692%_))
                                    '())
                            (__SRC__%
                             (list 'quote
                                   (let ()
                                     (##fast-call __AST->datum _%e255695%_)))
                             _%stx255663%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E255667255676%_)))))
                    (let () (declare (not safe)) (_%$%$E255667255676%_)))))
            (let () (declare (not safe)) (_%$%$E255667255676%_))))))
  (define __compile-quote-syntax%
    (lambda (_%stx255629%_)
      (let* ((_%$e255631%_ _%stx255629%_)
             (_%$%$E255633255642%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255631%_)))
             (_%$%$tgt255634255645%_
              (let () (##fast-call __AST-e _%$e255631%_))))
        (if (pair? _%$%$tgt255634255645%_)
            (let ((_%$%$hd255635255648%_ (##car _%$%$tgt255634255645%_))
                  (_%$%$tl255636255650%_ (##cdr _%$%$tgt255634255645%_)))
              (let ((_%$%$tgt255637255653%_
                     (let () (##fast-call __AST-e _%$%$tl255636255650%_))))
                (if (pair? _%$%$tgt255637255653%_)
                    (let ((_%$%$hd255638255656%_
                           (##car _%$%$tgt255637255653%_))
                          (_%$%$tl255639255658%_
                           (##cdr _%$%$tgt255637255653%_)))
                      (let ((_%e255661%_ _%$%$hd255638255656%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl255639255658%_))
                                    '())
                            (__SRC__% (list 'quote _%e255661%_) _%stx255629%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E255633255642%_)))))
                    (let () (declare (not safe)) (_%$%$E255633255642%_)))))
            (let () (declare (not safe)) (_%$%$E255633255642%_))))))
  (__core-bind-syntax!__% '%#begin __compile-begin% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-syntax
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-foreign
   __compile-begin-foreign%
   make-__core-special-form)
  (__core-bind-syntax!__% '%#module __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__% '%#import __compile-import% make-__core-special-form)
  (__core-bind-syntax!__% '%#export __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#provide
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-values
   __compile-define-values%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-syntax
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-alias
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-runtime
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__% '%#extern __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#declare
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-annotation
   __compile-begin-annotation%
   make-__core-expression)
  (__core-bind-syntax!__% '%#quote __compile-quote% make-__core-expression)
  (__core-bind-syntax!__%
   '%#quote-syntax
   __compile-quote-syntax%
   make-__core-expression)
  (__core-bind-syntax!__% '%#lambda __compile-lambda% make-__core-expression)
  (__core-bind-syntax!__%
   '%#case-lambda
   __compile-case-lambda%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#let-values
   __compile-let-values%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#letrec-values
   __compile-letrec-values%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#letrec*-values
   __compile-letrec*-values%
   make-__core-expression)
  (__core-bind-syntax!__% '%#call __compile-call% make-__core-expression)
  (__core-bind-syntax!__% '%#if __compile-if% make-__core-expression)
  (__core-bind-syntax!__% '%#ref __compile-ref% make-__core-expression)
  (__core-bind-syntax!__% '%#set! __compile-setq% make-__core-expression)
  (__core-bind-syntax!__% '%#cond-expand __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#include __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#let-syntax __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#letrec-syntax __compile-error make-__core-form))
