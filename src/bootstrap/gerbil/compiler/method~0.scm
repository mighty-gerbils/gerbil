(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-method (make-parameter '#f))
  (define gxc#compile-e__0
    (lambda (_%stx266671%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp266922
                 (let () (##fast-call gx#syntax->datum _%stx266671%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp266922))
          '#!void)
      (let* ((_%self266673%_
              (let () (declare (not safe)) (gxc#current-compile-method)))
             (_%$e266675%_
              (let ((__tmp266923 (gxc#stx-car-e _%stx266671%_)))
                (##fast-call method-ref _%self266673%_ __tmp266923))))
        (if _%$e266675%_
            (let ((_%method266678%_ _%$e266675%_))
              (declare (not safe))
              (let ((_%$e266681%_ (##fast-call gx#stx-source _%stx266671%_)))
                (if _%$e266681%_
                    (let ((_%source266684%_ _%$e266681%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method266678%_ _%self266673%_ _%stx266671%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source266684%_)
                             (let ((_%$e266688%_
                                    (gxc#current-compile-context)))
                               (if _%$e266688%_ _%$e266688%_ '())))))
                    (_%method266678%_ _%self266673%_ _%stx266671%_))))
            (let ((__tmp266925 (gxc#stx-car-e _%stx266671%_))
                  (__tmp266924
                   (let () (##fast-call gx#syntax->datum _%stx266671%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self266673%_
                     __tmp266925
                     __tmp266924))))))
  (define gxc#compile-e__1
    (lambda (_%self266693%_ _%stx266694%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp266926
                 (let () (##fast-call gx#syntax->datum _%stx266694%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp266926))
          '#!void)
      (let ((_%$e266696%_
             (let ((__tmp266927 (gxc#stx-car-e _%stx266694%_)))
               (##fast-call method-ref _%self266693%_ __tmp266927))))
        (if _%$e266696%_
            (let ((_%method266699%_ _%$e266696%_))
              (declare (not safe))
              (let ((_%$e266702%_ (##fast-call gx#stx-source _%stx266694%_)))
                (if _%$e266702%_
                    (let ((_%source266705%_ _%$e266702%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method266699%_ _%self266693%_ _%stx266694%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source266705%_)
                             (let ((_%$e266709%_
                                    (gxc#current-compile-context)))
                               (if _%$e266709%_ _%$e266709%_ '())))))
                    (_%method266699%_ _%self266693%_ _%stx266694%_))))
            (let ((__tmp266929 (gxc#stx-car-e _%stx266694%_))
                  (__tmp266928
                   (let () (##fast-call gx#syntax->datum _%stx266694%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self266693%_
                     __tmp266929
                     __tmp266928))))))
  (define gxc#compile-e
    (lambda (_g266930_ #!optional (_g266931_ '#!missing-argument))
      (cond ((##eq? _g266931_ '#!missing-argument)
             (gxc#compile-e__0 _g266930_))
            (else (gxc#compile-e__1 _g266930_ _g266931_)))))
  (define gxc#stx-car-e
    (lambda (_%stx266669%_)
      (let ((__tmp266932
             (##car (let () (##fast-call gx#stx-e _%stx266669%_)))))
        (##fast-call gx#stx-e __tmp266932))))
  (define gxc#void-method (lambda (_%self266666%_ _%stx266667%_) '#!void))
  (define gxc#false-method (lambda (_%self266663%_ _%stx266664%_) '#f))
  (define gxc#true-method (lambda (_%self266660%_ _%stx266661%_) '#t))
  (define gxc#identity-method
    (lambda (_%self266657%_ _%stx266658%_) _%stx266658%_))
  (define gxc#::void-expression::t
    (let ((__tmp266933 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-expression::t
       '::void-expression
       __tmp266933
       '()
       '()
       '#f)))
  (define gxc#::void-expression?
    (let () (##fast-call __make-class-predicate gxc#::void-expression::t)))
  (define gxc#make-::void-expression
    (lambda _%$args266654%_
      (##apply make-instance gxc#::void-expression::t _%$args266654%_)))
  (define gxc#::void-expression-bind-methods!
    (let ((__tmp266934
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#begin-annotation
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#lambda
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#case-lambda
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#let-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#letrec-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#letrec*-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#quote
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#quote-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#call
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#call-unchecked
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#if
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-instance?
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-instance?
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-unchecked-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-unchecked-set!
                gxc#void-method))
             (let () (##fast-call __seal-class! gxc#::void-expression::t)))))
      (##fast-call make-atomic-promise __tmp266934)))
  (define gxc#::void-special-form::t
    (let ((__tmp266935 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-special-form::t
       '::void-special-form
       __tmp266935
       '()
       '()
       '#f)))
  (define gxc#::void-special-form?
    (let () (##fast-call __make-class-predicate gxc#::void-special-form::t)))
  (define gxc#make-::void-special-form
    (lambda _%$args266650%_
      (##apply make-instance gxc#::void-special-form::t _%$args266650%_)))
  (define gxc#::void-special-form-bind-methods!
    (let ((__tmp266936
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin-foreign
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#module
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#import
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#export
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#provide
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#extern
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-alias
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-runtime
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#declare
                gxc#void-method))
             (let () (##fast-call __seal-class! gxc#::void-special-form::t)))))
      (##fast-call make-atomic-promise __tmp266936)))
  (define gxc#::void::t
    (let ((__tmp266937
           (list gxc#::void-special-form::t gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::void::t
       '::void
       __tmp266937
       '()
       '()
       '#f)))
  (define gxc#::void?
    (let () (##fast-call __make-class-predicate gxc#::void::t)))
  (define gxc#make-::void
    (lambda _%$args266646%_
      (##apply make-instance gxc#::void::t _%$args266646%_)))
  (define gxc#::void-bind-methods!
    (let ((__tmp266938
           (lambda ()
             (force gxc#::void-special-form-bind-methods!)
             (force gxc#::void-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::void::t)))))
      (##fast-call make-atomic-promise __tmp266938)))
  (define gxc#::walk-expression::t
    (let ((__tmp266939 (list gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::walk-expression::t
       '::walk-expression
       __tmp266939
       '()
       '()
       '#f)))
  (define gxc#::walk-expression?
    (let () (##fast-call __make-class-predicate gxc#::walk-expression::t)))
  (define gxc#make-::walk-expression
    (lambda _%$args266642%_
      (##apply make-instance gxc#::walk-expression::t _%$args266642%_)))
  (define gxc#::walk-expression-bind-methods!
    (let ((__tmp266940
           (lambda ()
             (force gxc#::void-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#case-lambda
                gxc#apply-body-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#let-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#letrec-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#letrec*-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#call
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#call-unchecked
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#if
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-instance?
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-instance?
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-unchecked-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-unchecked-set!
                gxc#apply-operands))
             (let () (##fast-call __seal-class! gxc#::walk-expression::t)))))
      (##fast-call make-atomic-promise __tmp266940)))
  (define gxc#::false-expression::t
    (let ((__tmp266941 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-expression::t
       '::false-expression
       __tmp266941
       '()
       '()
       '#f)))
  (define gxc#::false-expression?
    (let () (##fast-call __make-class-predicate gxc#::false-expression::t)))
  (define gxc#make-::false-expression
    (lambda _%$args266638%_
      (##apply make-instance gxc#::false-expression::t _%$args266638%_)))
  (define gxc#::false-expression-bind-methods!
    (let ((__tmp266942
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#begin-annotation
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#lambda
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#case-lambda
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#let-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#letrec-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#letrec*-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#quote
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#quote-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#call
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#call-unchecked
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#if
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-instance?
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-instance?
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-unchecked-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-unchecked-set!
                gxc#false-method))
             (let () (##fast-call __seal-class! gxc#::false-expression::t)))))
      (##fast-call make-atomic-promise __tmp266942)))
  (define gxc#::false-special-form::t
    (let ((__tmp266943 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-special-form::t
       '::false-special-form
       __tmp266943
       '()
       '()
       '#f)))
  (define gxc#::false-special-form?
    (let () (##fast-call __make-class-predicate gxc#::false-special-form::t)))
  (define gxc#make-::false-special-form
    (lambda _%$args266634%_
      (##apply make-instance gxc#::false-special-form::t _%$args266634%_)))
  (define gxc#::false-special-form-bind-methods!
    (let ((__tmp266944
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin-foreign
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#module
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#import
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#export
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#provide
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#extern
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-alias
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-runtime
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#declare
                gxc#false-method))
             (let ()
               (##fast-call __seal-class! gxc#::false-special-form::t)))))
      (##fast-call make-atomic-promise __tmp266944)))
  (define gxc#::false::t
    (let ((__tmp266945
           (list gxc#::false-special-form::t gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::false::t
       '::false
       __tmp266945
       '()
       '()
       '#f)))
  (define gxc#::false?
    (let () (##fast-call __make-class-predicate gxc#::false::t)))
  (define gxc#make-::false
    (lambda _%$args266630%_
      (##apply make-instance gxc#::false::t _%$args266630%_)))
  (define gxc#::false-bind-methods!
    (let ((__tmp266946
           (lambda ()
             (force gxc#::false-special-form-bind-methods!)
             (force gxc#::false-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::false::t)))))
      (##fast-call make-atomic-promise __tmp266946)))
  (define gxc#::identity-expression::t
    (let ((__tmp266947 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-expression::t
       '::identity-expression
       __tmp266947
       '()
       '()
       '#f)))
  (define gxc#::identity-expression?
    (let () (##fast-call __make-class-predicate gxc#::identity-expression::t)))
  (define gxc#make-::identity-expression
    (lambda _%$args266626%_
      (##apply make-instance gxc#::identity-expression::t _%$args266626%_)))
  (define gxc#::identity-expression-bind-methods!
    (let ((__tmp266948
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#begin-annotation
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#lambda
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#case-lambda
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#let-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#letrec-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#letrec*-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#quote
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#call
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#call-unchecked
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#if
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-instance?
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-instance?
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-unchecked-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-unchecked-set!
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::identity-expression::t)))))
      (##fast-call make-atomic-promise __tmp266948)))
  (define gxc#::identity-special-form::t
    (let ((__tmp266949 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-special-form::t
       '::identity-special-form
       __tmp266949
       '()
       '()
       '#f)))
  (define gxc#::identity-special-form?
    (let ()
      (##fast-call __make-class-predicate gxc#::identity-special-form::t)))
  (define gxc#make-::identity-special-form
    (lambda _%$args266622%_
      (##apply make-instance gxc#::identity-special-form::t _%$args266622%_)))
  (define gxc#::identity-special-form-bind-methods!
    (let ((__tmp266950
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin-foreign
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#module
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#import
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#export
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#provide
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#extern
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-alias
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-runtime
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#declare
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::identity-special-form::t)))))
      (##fast-call make-atomic-promise __tmp266950)))
  (define gxc#::identity::t
    (let ((__tmp266951
           (list gxc#::identity-special-form::t gxc#::identity-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::identity::t
       '::identity
       __tmp266951
       '()
       '()
       '#f)))
  (define gxc#::identity?
    (let () (##fast-call __make-class-predicate gxc#::identity::t)))
  (define gxc#make-::identity
    (lambda _%$args266618%_
      (##apply make-instance gxc#::identity::t _%$args266618%_)))
  (define gxc#::identity-bind-methods!
    (let ((__tmp266952
           (lambda ()
             (force gxc#::identity-special-form-bind-methods!)
             (force gxc#::identity-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::identity::t)))))
      (##fast-call make-atomic-promise __tmp266952)))
  (define gxc#::module-proof-definitions::t
    (let ((__tmp266953 (list gxc#::void::t)))
      (##fast-call
       make-class-type
       'gxc#::module-proof-definitions::t
       '::module-proof-definitions
       __tmp266953
       '(visit)
       '()
       '#f)))
  (define gxc#::module-proof-definitions?
    (let ()
      (##fast-call __make-class-predicate gxc#::module-proof-definitions::t)))
  (define gxc#::module-proof-definitions-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#::module-proof-definitions-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#&::module-proof-definitions-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#&::module-proof-definitions-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#__make-::module-proof-definitions__%
    (lambda (_%@@keywords266578%_ _%$%visit266575266579%_)
      (let* ((_%visit266582%_
              (if (eq? _%$%visit266575266579%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit266575266579%_))
             (_%visit266592%_ _%visit266582%_))
        (##structure gxc#::module-proof-definitions::t _%visit266592%_))))
  (define gxc#__make-::module-proof-definitions__@
    (letrec ((_g266955_
              (lambda (_g266956_
                       #!optional
                       (_g266958_ '#!missing-argument)
                       #!rest
                       _g266957_)
                (if (##vector? _g266956_)
                    (let _g266959_ ((_g266961_ _g266958_) (_g266962_ #f))
                      (cond ((##not (##pair? _g266961_))
                             (##apply gxc#__make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266958_))
                            ((##keyword? (##car _g266961_))
                             (let _g266960_ ((_g266961_ _g266961_)
                                             (_g266954_ absent-value))
                               (if (##pair? _g266961_)
                                   (let ((_g266963_ (##car _g266961_))
                                         (_g266964_ (##cdr _g266961_)))
                                     (cond ((##not (##pair? _g266964_))
                                            (##apply keyword-dispatch
                                                     _g266956_
                                                     _g266955_
                                                     _g266958_))
                                           ((and (##eq? _g266963_ 'visit:)
                                                 (##eq? _g266954_
                                                        absent-value))
                                            (_g266960_
                                             (##cdr _g266964_)
                                             (##car _g266964_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266956_
                                                     _g266955_
                                                     _g266958_))))
                                   (if _g266962_
                                       (begin
                                         (##set-cdr! _g266962_ '())
                                         (##apply gxc#__make-::module-proof-definitions__%
                                                  #f
                                                  _g266954_
                                                  _g266958_))
                                       (gxc#__make-::module-proof-definitions__%
                                        #f
                                        _g266954_)))))
                            ((or (##eq? (##car _g266961_) '#!key)
                                 (##eq? (##car _g266961_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266956_
                                      _g266955_
                                      _g266958_))
                            (else (_g266959_ (##cdr _g266961_) _g266961_))))
                    (##apply gxc#__make-::module-proof-definitions__%
                             _g266956_
                             (symbolic-table-ref
                              _g266956_
                              'visit:
                              absent-value)
                             (if (##eq? _g266958_ '#!missing-argument)
                                 _g266957_
                                 (##cons _g266958_ _g266957_)))))))
      _g266955_))
  (define gxc#__make-::module-proof-definitions
    (lambda _%$%args266576266614%_
      (gxc#__make-::module-proof-definitions__@
       '#(visit:)
       _%$%args266576266614%_)))
  (define gxc#make-::module-proof-definitions__%
    (lambda (_%@@keywords266532%_ _%$%visit266529266533%_)
      (let* ((_%visit266536%_
              (if (eq? _%$%visit266529266533%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit266529266533%_))
             (_%visit266549%_
              (let ((_%val266546%_ _%visit266536%_))
                (if (procedure? _%val266546%_)
                    _%val266546%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(procedure? val)
                         _%val266546%_))
                      '#!void)))))
        (gxc#__make-::module-proof-definitions__% '#f _%visit266549%_))))
  (define gxc#make-::module-proof-definitions__@
    (letrec ((_g266966_
              (lambda (_g266967_
                       #!optional
                       (_g266969_ '#!missing-argument)
                       #!rest
                       _g266968_)
                (if (##vector? _g266967_)
                    (let _g266970_ ((_g266972_ _g266969_) (_g266973_ #f))
                      (cond ((##not (##pair? _g266972_))
                             (##apply gxc#make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266969_))
                            ((##keyword? (##car _g266972_))
                             (let _g266971_ ((_g266972_ _g266972_)
                                             (_g266965_ absent-value))
                               (if (##pair? _g266972_)
                                   (let ((_g266974_ (##car _g266972_))
                                         (_g266975_ (##cdr _g266972_)))
                                     (cond ((##not (##pair? _g266975_))
                                            (##apply keyword-dispatch
                                                     _g266967_
                                                     _g266966_
                                                     _g266969_))
                                           ((and (##eq? _g266974_ 'visit:)
                                                 (##eq? _g266965_
                                                        absent-value))
                                            (_g266971_
                                             (##cdr _g266975_)
                                             (##car _g266975_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266967_
                                                     _g266966_
                                                     _g266969_))))
                                   (if _g266973_
                                       (begin
                                         (##set-cdr! _g266973_ '())
                                         (##apply gxc#make-::module-proof-definitions__%
                                                  #f
                                                  _g266965_
                                                  _g266969_))
                                       (gxc#make-::module-proof-definitions__%
                                        #f
                                        _g266965_)))))
                            ((or (##eq? (##car _g266972_) '#!key)
                                 (##eq? (##car _g266972_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266967_
                                      _g266966_
                                      _g266969_))
                            (else (_g266970_ (##cdr _g266972_) _g266972_))))
                    (##apply gxc#make-::module-proof-definitions__%
                             _g266967_
                             (symbolic-table-ref
                              _g266967_
                              'visit:
                              absent-value)
                             (if (##eq? _g266969_ '#!missing-argument)
                                 _g266968_
                                 (##cons _g266969_ _g266968_)))))))
      _g266966_))
  (define gxc#make-::module-proof-definitions
    (lambda _%$%args266530266571%_
      (gxc#make-::module-proof-definitions__@
       '#(visit:)
       _%$%args266530266571%_)))
  (define gxc#__::module-proof-definitions-visit-set!
    (lambda (_%$obj266503%_ _%visit266504%_)
      (let* ((_%$obj266513%_ _%$obj266503%_) (_%visit266518%_ _%visit266504%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj266513%_
         'visit
         _%visit266518%_))))
  (define gxc#::module-proof-definitions-visit-set!
    (lambda (_%$obj266470%_ _%visit266472%_)
      (let* ((_%$obj266485%_
              (let ((_%val266482%_ _%$obj266470%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::module-proof-definitions::t
                       _%val266482%_))
                    _%val266482%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(::module-proof-definitions? val)
                         _%val266482%_))
                      '#!void))))
             (_%visit266493%_
              (let ((_%val266490%_ _%visit266472%_))
                (if (procedure? _%val266490%_)
                    _%val266490%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(procedure? val)
                         _%val266490%_))
                      '#!void)))))
        (gxc#__::module-proof-definitions-visit-set!
         _%$obj266485%_
         _%visit266493%_))))
  (define gxc#::module-proof-definitions-bind-methods!
    (let ((__tmp266976
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin-syntax
                gxc#apply-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#define-values
                gxc#visit-proof-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#set!
                gxc#visit-proof-setq%))
             (let ()
               (##fast-call
                __seal-class!
                gxc#::module-proof-definitions::t)))))
      (##fast-call make-atomic-promise __tmp266976)))
  (define gxc#__apply-module-proof-definitions__%
    (lambda (_%@@keywords266411%_ _%$%visit266408266412%_ _%stx266413%_)
      (let* ((_%visit266415%_
              (if (eq? _%$%visit266408266412%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit266408266412%_))
             (_%visit266425%_ _%visit266415%_))
        (force gxc#::module-proof-definitions-bind-methods!)
        (let* ((_%self266451%_
                (let* ((_%visit266437%_ _%visit266425%_)
                       (_%visit266444%_
                        (let ((_%val266441%_ _%visit266437%_)) _%val266441%_)))
                  (gxc#__make-::module-proof-definitions__%
                   '#f
                   _%visit266444%_)))
               (__tmp266977
                (lambda () (gxc#compile-e__1 _%self266451%_ _%stx266413%_))))
          (##fast-call
           call-with-parameters__1
           __tmp266977
           gxc#current-compile-method
           _%self266451%_)))))
  (define gxc#__apply-module-proof-definitions__@
    (letrec ((_g266979_
              (lambda (_g266980_
                       #!optional
                       (_g266982_ '#!missing-argument)
                       #!rest
                       _g266981_)
                (if (##vector? _g266980_)
                    (let _g266983_ ((_g266985_ _g266982_) (_g266986_ #f))
                      (cond ((##not (##pair? _g266985_))
                             (##apply gxc#__apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266982_))
                            ((##keyword? (##car _g266985_))
                             (let _g266984_ ((_g266985_ _g266985_)
                                             (_g266978_ absent-value))
                               (if (##pair? _g266985_)
                                   (let ((_g266987_ (##car _g266985_))
                                         (_g266988_ (##cdr _g266985_)))
                                     (cond ((##not (##pair? _g266988_))
                                            (##apply keyword-dispatch
                                                     _g266980_
                                                     _g266979_
                                                     _g266982_))
                                           ((and (##eq? _g266987_ 'visit:)
                                                 (##eq? _g266978_
                                                        absent-value))
                                            (_g266984_
                                             (##cdr _g266988_)
                                             (##car _g266988_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266980_
                                                     _g266979_
                                                     _g266982_))))
                                   (if _g266986_
                                       (begin
                                         (##set-cdr! _g266986_ '())
                                         (##apply gxc#__apply-module-proof-definitions__%
                                                  #f
                                                  _g266978_
                                                  _g266982_))
                                       (gxc#__apply-module-proof-definitions__%
                                        #f
                                        _g266978_)))))
                            ((or (##eq? (##car _g266985_) '#!key)
                                 (##eq? (##car _g266985_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266980_
                                      _g266979_
                                      _g266982_))
                            (else (_g266983_ (##cdr _g266985_) _g266985_))))
                    (##apply gxc#__apply-module-proof-definitions__%
                             _g266980_
                             (symbolic-table-ref
                              _g266980_
                              'visit:
                              absent-value)
                             (if (##eq? _g266982_ '#!missing-argument)
                                 _g266981_
                                 (##cons _g266982_ _g266981_)))))))
      _g266979_))
  (define gxc#__apply-module-proof-definitions
    (lambda _%$%args266409266466%_
      (gxc#__apply-module-proof-definitions__@
       '#(visit:)
       _%$%args266409266466%_)))
  (define gxc#apply-module-proof-definitions__%
    (lambda (_%@@keywords266364%_ _%$%visit266361266365%_ _%stx266366%_)
      (let* ((_%visit266369%_
              (if (eq? _%$%visit266361266365%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit266361266365%_))
             (_%visit266382%_
              (let ((_%val266379%_ _%visit266369%_))
                (if (procedure? _%val266379%_)
                    _%val266379%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(procedure? val)
                         _%val266379%_))
                      '#!void)))))
        (gxc#__apply-module-proof-definitions__%
         '#f
         _%visit266382%_
         _%stx266366%_))))
  (define gxc#apply-module-proof-definitions__@
    (letrec ((_g266990_
              (lambda (_g266991_
                       #!optional
                       (_g266993_ '#!missing-argument)
                       #!rest
                       _g266992_)
                (if (##vector? _g266991_)
                    (let _g266994_ ((_g266996_ _g266993_) (_g266997_ #f))
                      (cond ((##not (##pair? _g266996_))
                             (##apply gxc#apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266993_))
                            ((##keyword? (##car _g266996_))
                             (let _g266995_ ((_g266996_ _g266996_)
                                             (_g266989_ absent-value))
                               (if (##pair? _g266996_)
                                   (let ((_g266998_ (##car _g266996_))
                                         (_g266999_ (##cdr _g266996_)))
                                     (cond ((##not (##pair? _g266999_))
                                            (##apply keyword-dispatch
                                                     _g266991_
                                                     _g266990_
                                                     _g266993_))
                                           ((and (##eq? _g266998_ 'visit:)
                                                 (##eq? _g266989_
                                                        absent-value))
                                            (_g266995_
                                             (##cdr _g266999_)
                                             (##car _g266999_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266991_
                                                     _g266990_
                                                     _g266993_))))
                                   (if _g266997_
                                       (begin
                                         (##set-cdr! _g266997_ '())
                                         (##apply gxc#apply-module-proof-definitions__%
                                                  #f
                                                  _g266989_
                                                  _g266993_))
                                       (gxc#apply-module-proof-definitions__%
                                        #f
                                        _g266989_)))))
                            ((or (##eq? (##car _g266996_) '#!key)
                                 (##eq? (##car _g266996_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266991_
                                      _g266990_
                                      _g266993_))
                            (else (_g266994_ (##cdr _g266996_) _g266996_))))
                    (##apply gxc#apply-module-proof-definitions__%
                             _g266991_
                             (symbolic-table-ref
                              _g266991_
                              'visit:
                              absent-value)
                             (if (##eq? _g266993_ '#!missing-argument)
                                 _g266992_
                                 (##cons _g266993_ _g266992_)))))))
      _g266990_))
  (define gxc#apply-module-proof-definitions
    (lambda _%$%args266362266404%_
      (gxc#apply-module-proof-definitions__@
       '#(visit:)
       _%$%args266362266404%_)))
  (define gxc#__visit-proof-define-values%
    (lambda (_%self266271%_ _%stx266272%_)
      (let* ((_%self266281%_ _%self266271%_)
             (_%$%g266293266310%_
              (lambda (_%$%g266294266307%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g266294266307%_))))
             (_%$%g266292266357%_
              (lambda (_%$%g266294266313%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g266294266313%_))
                    (let ((_%$%e266297266315%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g266294266313%_))))
                      (let ((_%$%hd266298266318%_ (##car _%$%e266297266315%_))
                            (_%$%tl266299266320%_ (##cdr _%$%e266297266315%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl266299266320%_))
                            (let ((_%$%e266300266323%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl266299266320%_))))
                              (let ((_%$%hd266301266326%_
                                     (##car _%$%e266300266323%_))
                                    (_%$%tl266302266328%_
                                     (##cdr _%$%e266300266323%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl266302266328%_))
                                    (let ((_%$%e266303266331%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl266302266328%_))))
                                      (let ((_%$%hd266304266334%_
                                             (##car _%$%e266303266331%_))
                                            (_%$%tl266305266336%_
                                             (##cdr _%$%e266303266331%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl266305266336%_))
                                            (let ((__tmp267000
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self266281%_
                                                      'visit))))
                                              (declare (not safe))
                                              (__tmp267000
                                               _%$%hd266301266326%_
                                               _%$%hd266304266334%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g266293266310%_
                                               _%$%g266294266313%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g266293266310%_
                                       _%$%g266294266313%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g266293266310%_ _%$%g266294266313%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g266293266310%_ _%$%g266294266313%_))))))
        (declare (not safe))
        (_%$%g266292266357%_ _%stx266272%_))))
  (define gxc#visit-proof-define-values%
    (lambda (_%self266249%_ _%stx266250%_)
      (let ((_%self266259%_ _%self266249%_))
        (gxc#__visit-proof-define-values% _%self266259%_ _%stx266250%_))))
  (define gxc#__visit-proof-setq%
    (lambda (_%self266160%_ _%stx266161%_)
      (let* ((_%self266170%_ _%self266160%_)
             (_%$%g266182266199%_
              (lambda (_%$%g266183266196%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g266183266196%_))))
             (_%$%g266181266246%_
              (lambda (_%$%g266183266202%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g266183266202%_))
                    (let ((_%$%e266186266204%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g266183266202%_))))
                      (let ((_%$%hd266187266207%_ (##car _%$%e266186266204%_))
                            (_%$%tl266188266209%_ (##cdr _%$%e266186266204%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl266188266209%_))
                            (let ((_%$%e266189266212%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl266188266209%_))))
                              (let ((_%$%hd266190266215%_
                                     (##car _%$%e266189266212%_))
                                    (_%$%tl266191266217%_
                                     (##cdr _%$%e266189266212%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl266191266217%_))
                                    (let ((_%$%e266192266220%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl266191266217%_))))
                                      (let ((_%$%hd266193266223%_
                                             (##car _%$%e266192266220%_))
                                            (_%$%tl266194266225%_
                                             (##cdr _%$%e266192266220%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl266194266225%_))
                                            (let ((__tmp267002
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self266170%_
                                                      'visit)))
                                                  (__tmp267001
                                                   (cons _%$%hd266190266215%_
                                                         '())))
                                              (declare (not safe))
                                              (__tmp267002
                                               __tmp267001
                                               _%$%hd266193266223%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g266182266199%_
                                               _%$%g266183266202%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g266182266199%_
                                       _%$%g266183266202%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g266182266199%_ _%$%g266183266202%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g266182266199%_ _%$%g266183266202%_))))))
        (declare (not safe))
        (_%$%g266181266246%_ _%stx266161%_))))
  (define gxc#visit-proof-setq%
    (lambda (_%self266138%_ _%stx266139%_)
      (let ((_%self266148%_ _%self266138%_))
        (gxc#__visit-proof-setq% _%self266148%_ _%stx266139%_))))
  (define gxc#visit-proof-bindings
    (lambda (_%visit266132%_ _%hd266133%_ _%rhs266134%_)
      (let ((__tmp267003
             (lambda (_%id266136%_)
               (if (let () (##fast-call gx#identifier? _%id266136%_))
                   (_%visit266132%_
                    (let () (##fast-call gxc#identifier-symbol _%id266136%_))
                    _%rhs266134%_)
                   '#!void))))
        (##fast-call gx#stx-for-each1 __tmp267003 _%hd266133%_))))
  (define gxc#::collect-proof-bindings::t
    (let ((__tmp267004
           (list gxc#::walk-expression::t gxc#::module-proof-definitions::t)))
      (##fast-call
       make-class-type
       'gxc#::collect-proof-bindings::t
       '::collect-proof-bindings
       __tmp267004
       '()
       '()
       '#f)))
  (define gxc#::collect-proof-bindings?
    (let ()
      (##fast-call __make-class-predicate gxc#::collect-proof-bindings::t)))
  (define gxc#::collect-proof-bindings-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#::collect-proof-bindings-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#&::collect-proof-bindings-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#&::collect-proof-bindings-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#__make-::collect-proof-bindings__%
    (lambda (_%@@keywords266093%_ _%$%visit266090266094%_)
      (let* ((_%visit266097%_
              (if (eq? _%$%visit266090266094%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit266090266094%_))
             (_%visit266107%_ _%visit266097%_))
        (##structure gxc#::collect-proof-bindings::t _%visit266107%_))))
  (define gxc#__make-::collect-proof-bindings__@
    (letrec ((_g267006_
              (lambda (_g267007_
                       #!optional
                       (_g267009_ '#!missing-argument)
                       #!rest
                       _g267008_)
                (if (##vector? _g267007_)
                    (let _g267010_ ((_g267012_ _g267009_) (_g267013_ #f))
                      (cond ((##not (##pair? _g267012_))
                             (##apply gxc#__make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g267009_))
                            ((##keyword? (##car _g267012_))
                             (let _g267011_ ((_g267012_ _g267012_)
                                             (_g267005_ absent-value))
                               (if (##pair? _g267012_)
                                   (let ((_g267014_ (##car _g267012_))
                                         (_g267015_ (##cdr _g267012_)))
                                     (cond ((##not (##pair? _g267015_))
                                            (##apply keyword-dispatch
                                                     _g267007_
                                                     _g267006_
                                                     _g267009_))
                                           ((and (##eq? _g267014_ 'visit:)
                                                 (##eq? _g267005_
                                                        absent-value))
                                            (_g267011_
                                             (##cdr _g267015_)
                                             (##car _g267015_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g267007_
                                                     _g267006_
                                                     _g267009_))))
                                   (if _g267013_
                                       (begin
                                         (##set-cdr! _g267013_ '())
                                         (##apply gxc#__make-::collect-proof-bindings__%
                                                  #f
                                                  _g267005_
                                                  _g267009_))
                                       (gxc#__make-::collect-proof-bindings__%
                                        #f
                                        _g267005_)))))
                            ((or (##eq? (##car _g267012_) '#!key)
                                 (##eq? (##car _g267012_) '#!rest))
                             (##apply keyword-dispatch
                                      _g267007_
                                      _g267006_
                                      _g267009_))
                            (else (_g267010_ (##cdr _g267012_) _g267012_))))
                    (##apply gxc#__make-::collect-proof-bindings__%
                             _g267007_
                             (symbolic-table-ref
                              _g267007_
                              'visit:
                              absent-value)
                             (if (##eq? _g267009_ '#!missing-argument)
                                 _g267008_
                                 (##cons _g267009_ _g267008_)))))))
      _g267006_))
  (define gxc#__make-::collect-proof-bindings
    (lambda _%$%args266091266129%_
      (gxc#__make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args266091266129%_)))
  (define gxc#make-::collect-proof-bindings__%
    (lambda (_%@@keywords266047%_ _%$%visit266044266048%_)
      (let* ((_%visit266051%_
              (if (eq? _%$%visit266044266048%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit266044266048%_))
             (_%visit266064%_
              (let ((_%val266061%_ _%visit266051%_))
                (if (procedure? _%val266061%_)
                    _%val266061%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(procedure? val)
                         _%val266061%_))
                      '#!void)))))
        (gxc#__make-::collect-proof-bindings__% '#f _%visit266064%_))))
  (define gxc#make-::collect-proof-bindings__@
    (letrec ((_g267017_
              (lambda (_g267018_
                       #!optional
                       (_g267020_ '#!missing-argument)
                       #!rest
                       _g267019_)
                (if (##vector? _g267018_)
                    (let _g267021_ ((_g267023_ _g267020_) (_g267024_ #f))
                      (cond ((##not (##pair? _g267023_))
                             (##apply gxc#make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g267020_))
                            ((##keyword? (##car _g267023_))
                             (let _g267022_ ((_g267023_ _g267023_)
                                             (_g267016_ absent-value))
                               (if (##pair? _g267023_)
                                   (let ((_g267025_ (##car _g267023_))
                                         (_g267026_ (##cdr _g267023_)))
                                     (cond ((##not (##pair? _g267026_))
                                            (##apply keyword-dispatch
                                                     _g267018_
                                                     _g267017_
                                                     _g267020_))
                                           ((and (##eq? _g267025_ 'visit:)
                                                 (##eq? _g267016_
                                                        absent-value))
                                            (_g267022_
                                             (##cdr _g267026_)
                                             (##car _g267026_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g267018_
                                                     _g267017_
                                                     _g267020_))))
                                   (if _g267024_
                                       (begin
                                         (##set-cdr! _g267024_ '())
                                         (##apply gxc#make-::collect-proof-bindings__%
                                                  #f
                                                  _g267016_
                                                  _g267020_))
                                       (gxc#make-::collect-proof-bindings__%
                                        #f
                                        _g267016_)))))
                            ((or (##eq? (##car _g267023_) '#!key)
                                 (##eq? (##car _g267023_) '#!rest))
                             (##apply keyword-dispatch
                                      _g267018_
                                      _g267017_
                                      _g267020_))
                            (else (_g267021_ (##cdr _g267023_) _g267023_))))
                    (##apply gxc#make-::collect-proof-bindings__%
                             _g267018_
                             (symbolic-table-ref
                              _g267018_
                              'visit:
                              absent-value)
                             (if (##eq? _g267020_ '#!missing-argument)
                                 _g267019_
                                 (##cons _g267020_ _g267019_)))))))
      _g267017_))
  (define gxc#make-::collect-proof-bindings
    (lambda _%$%args266045266086%_
      (gxc#make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args266045266086%_)))
  (define gxc#__::collect-proof-bindings-visit-set!
    (lambda (_%$obj266018%_ _%visit266019%_)
      (let* ((_%$obj266028%_ _%$obj266018%_) (_%visit266033%_ _%visit266019%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj266028%_
         'visit
         _%visit266033%_))))
  (define gxc#::collect-proof-bindings-visit-set!
    (lambda (_%$obj265985%_ _%visit265987%_)
      (let* ((_%$obj266000%_
              (let ((_%val265997%_ _%$obj265985%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::collect-proof-bindings::t
                       _%val265997%_))
                    _%val265997%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(::collect-proof-bindings? val)
                         _%val265997%_))
                      '#!void))))
             (_%visit266008%_
              (let ((_%val266005%_ _%visit265987%_))
                (if (procedure? _%val266005%_)
                    _%val266005%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(procedure? val)
                         _%val266005%_))
                      '#!void)))))
        (gxc#__::collect-proof-bindings-visit-set!
         _%$obj266000%_
         _%visit266008%_))))
  (define gxc#::collect-proof-bindings-bind-methods!
    (let ((__tmp267027
           (lambda ()
             (force gxc#::walk-expression-bind-methods!)
             (force gxc#::module-proof-definitions-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#define-syntax
                gxc#apply-define-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#define-values
                gxc#collect-proof-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#set!
                gxc#collect-proof-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#let-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#letrec-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#letrec*-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call __seal-class! gxc#::collect-proof-bindings::t)))))
      (##fast-call make-atomic-promise __tmp267027)))
  (define gxc#__apply-collect-proof-bindings__%
    (lambda (_%@@keywords265926%_ _%$%visit265923265927%_ _%stx265928%_)
      (let* ((_%visit265930%_
              (if (eq? _%$%visit265923265927%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265923265927%_))
             (_%visit265940%_ _%visit265930%_))
        (force gxc#::collect-proof-bindings-bind-methods!)
        (let* ((_%self265966%_
                (let* ((_%visit265952%_ _%visit265940%_)
                       (_%visit265959%_
                        (let ((_%val265956%_ _%visit265952%_)) _%val265956%_)))
                  (gxc#__make-::collect-proof-bindings__%
                   '#f
                   _%visit265959%_)))
               (__tmp267028
                (lambda () (gxc#compile-e__1 _%self265966%_ _%stx265928%_))))
          (##fast-call
           call-with-parameters__1
           __tmp267028
           gxc#current-compile-method
           _%self265966%_)))))
  (define gxc#__apply-collect-proof-bindings__@
    (letrec ((_g267030_
              (lambda (_g267031_
                       #!optional
                       (_g267033_ '#!missing-argument)
                       #!rest
                       _g267032_)
                (if (##vector? _g267031_)
                    (let _g267034_ ((_g267036_ _g267033_) (_g267037_ #f))
                      (cond ((##not (##pair? _g267036_))
                             (##apply gxc#__apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g267033_))
                            ((##keyword? (##car _g267036_))
                             (let _g267035_ ((_g267036_ _g267036_)
                                             (_g267029_ absent-value))
                               (if (##pair? _g267036_)
                                   (let ((_g267038_ (##car _g267036_))
                                         (_g267039_ (##cdr _g267036_)))
                                     (cond ((##not (##pair? _g267039_))
                                            (##apply keyword-dispatch
                                                     _g267031_
                                                     _g267030_
                                                     _g267033_))
                                           ((and (##eq? _g267038_ 'visit:)
                                                 (##eq? _g267029_
                                                        absent-value))
                                            (_g267035_
                                             (##cdr _g267039_)
                                             (##car _g267039_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g267031_
                                                     _g267030_
                                                     _g267033_))))
                                   (if _g267037_
                                       (begin
                                         (##set-cdr! _g267037_ '())
                                         (##apply gxc#__apply-collect-proof-bindings__%
                                                  #f
                                                  _g267029_
                                                  _g267033_))
                                       (gxc#__apply-collect-proof-bindings__%
                                        #f
                                        _g267029_)))))
                            ((or (##eq? (##car _g267036_) '#!key)
                                 (##eq? (##car _g267036_) '#!rest))
                             (##apply keyword-dispatch
                                      _g267031_
                                      _g267030_
                                      _g267033_))
                            (else (_g267034_ (##cdr _g267036_) _g267036_))))
                    (##apply gxc#__apply-collect-proof-bindings__%
                             _g267031_
                             (symbolic-table-ref
                              _g267031_
                              'visit:
                              absent-value)
                             (if (##eq? _g267033_ '#!missing-argument)
                                 _g267032_
                                 (##cons _g267033_ _g267032_)))))))
      _g267030_))
  (define gxc#__apply-collect-proof-bindings
    (lambda _%$%args265924265981%_
      (gxc#__apply-collect-proof-bindings__@
       '#(visit:)
       _%$%args265924265981%_)))
  (define gxc#apply-collect-proof-bindings__%
    (lambda (_%@@keywords265879%_ _%$%visit265876265880%_ _%stx265881%_)
      (let* ((_%visit265884%_
              (if (eq? _%$%visit265876265880%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265876265880%_))
             (_%visit265897%_
              (let ((_%val265894%_ _%visit265884%_))
                (if (procedure? _%val265894%_)
                    _%val265894%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/method
                         '(procedure? val)
                         _%val265894%_))
                      '#!void)))))
        (gxc#__apply-collect-proof-bindings__%
         '#f
         _%visit265897%_
         _%stx265881%_))))
  (define gxc#apply-collect-proof-bindings__@
    (letrec ((_g267041_
              (lambda (_g267042_
                       #!optional
                       (_g267044_ '#!missing-argument)
                       #!rest
                       _g267043_)
                (if (##vector? _g267042_)
                    (let _g267045_ ((_g267047_ _g267044_) (_g267048_ #f))
                      (cond ((##not (##pair? _g267047_))
                             (##apply gxc#apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g267044_))
                            ((##keyword? (##car _g267047_))
                             (let _g267046_ ((_g267047_ _g267047_)
                                             (_g267040_ absent-value))
                               (if (##pair? _g267047_)
                                   (let ((_g267049_ (##car _g267047_))
                                         (_g267050_ (##cdr _g267047_)))
                                     (cond ((##not (##pair? _g267050_))
                                            (##apply keyword-dispatch
                                                     _g267042_
                                                     _g267041_
                                                     _g267044_))
                                           ((and (##eq? _g267049_ 'visit:)
                                                 (##eq? _g267040_
                                                        absent-value))
                                            (_g267046_
                                             (##cdr _g267050_)
                                             (##car _g267050_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g267042_
                                                     _g267041_
                                                     _g267044_))))
                                   (if _g267048_
                                       (begin
                                         (##set-cdr! _g267048_ '())
                                         (##apply gxc#apply-collect-proof-bindings__%
                                                  #f
                                                  _g267040_
                                                  _g267044_))
                                       (gxc#apply-collect-proof-bindings__%
                                        #f
                                        _g267040_)))))
                            ((or (##eq? (##car _g267047_) '#!key)
                                 (##eq? (##car _g267047_) '#!rest))
                             (##apply keyword-dispatch
                                      _g267042_
                                      _g267041_
                                      _g267044_))
                            (else (_g267045_ (##cdr _g267047_) _g267047_))))
                    (##apply gxc#apply-collect-proof-bindings__%
                             _g267042_
                             (symbolic-table-ref
                              _g267042_
                              'visit:
                              absent-value)
                             (if (##eq? _g267044_ '#!missing-argument)
                                 _g267043_
                                 (##cons _g267044_ _g267043_)))))))
      _g267041_))
  (define gxc#apply-collect-proof-bindings
    (lambda _%$%args265877265919%_
      (gxc#apply-collect-proof-bindings__@ '#(visit:) _%$%args265877265919%_)))
  (define gxc#collect-proof-define-values%
    (lambda (_%self265857%_ _%stx265858%_)
      (let* ((_%self265860%_ _%self265857%_)
             (_%stx265863%_ _%stx265858%_)
             (_%self265867%_ _%self265860%_))
        (gxc#__visit-proof-define-values% _%self265867%_ _%stx265863%_))
      (gxc#apply-define-values% _%self265857%_ _%stx265858%_)))
  (define gxc#collect-proof-setq%
    (lambda (_%self265839%_ _%stx265840%_)
      (let* ((_%self265842%_ _%self265839%_)
             (_%stx265845%_ _%stx265840%_)
             (_%self265849%_ _%self265842%_))
        (gxc#__visit-proof-setq% _%self265849%_ _%stx265845%_))
      (gxc#apply-body-setq% _%self265839%_ _%stx265840%_)))
  (define gxc#__collect-proof-let-values%
    (lambda (_%self265674%_ _%stx265675%_)
      (let* ((_%self265684%_ _%self265674%_)
             (_%$%g265696265731%_
              (lambda (_%$%g265697265728%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265697265728%_))))
             (_%$%g265695265836%_
              (lambda (_%$%g265697265734%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265697265734%_))
                    (let ((_%$%e265701265736%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265697265734%_))))
                      (let ((_%$%hd265702265739%_ (##car _%$%e265701265736%_))
                            (_%$%tl265703265741%_ (##cdr _%$%e265701265736%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265703265741%_))
                            (let ((_%$%e265704265744%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265703265741%_))))
                              (let ((_%$%hd265705265747%_
                                     (##car _%$%e265704265744%_))
                                    (_%$%tl265706265749%_
                                     (##cdr _%$%e265704265744%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd265705265747%_))
                                    (let ((_g267051_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd265705265747%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target265707265752%_
                                               (##values-ref _g267051_ 0))
                                              (_%$%tl265709265754%_
                                               (##values-ref _g267051_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl265709265754%_))
                                              (letrec ((_%$%loop265710265757%_
                                                        (lambda (_%$%hd265708265760%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%rhs265714265762%_
                         _%$%hd265715265763%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd265708265760%_))
                      (let ((_%$%e265711265765%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd265708265760%_))))
                        (let ((_%$%lp-hd265712265768%_
                               (##car _%$%e265711265765%_))
                              (_%$%lp-tl265713265770%_
                               (##cdr _%$%e265711265765%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd265712265768%_))
                              (let ((_%$%e265718265773%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd265712265768%_))))
                                (let ((_%$%hd265719265776%_
                                       (##car _%$%e265718265773%_))
                                      (_%$%tl265720265778%_
                                       (##cdr _%$%e265718265773%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl265720265778%_))
                                      (let ((_%$%e265721265781%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl265720265778%_))))
                                        (let ((_%$%hd265722265784%_
                                               (##car _%$%e265721265781%_))
                                              (_%$%tl265723265786%_
                                               (##cdr _%$%e265721265781%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl265723265786%_))
                                              (let ((__tmp267053
                                                     (cons _%$%hd265722265784%_
                                                           _%$%rhs265714265762%_))
                                                    (__tmp267052
                                                     (cons _%$%hd265719265776%_
                                                           _%$%hd265715265763%_)))
                                                (declare (not safe))
                                                (_%$%loop265710265757%_
                                                 _%$%lp-tl265713265770%_
                                                 __tmp267053
                                                 __tmp267052))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g265696265731%_
                                                 _%$%g265697265734%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g265696265731%_
                                         _%$%g265697265734%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g265696265731%_ _%$%g265697265734%_)))))
                      (let ((_%$%rhs265716265789%_
                             (reverse _%$%rhs265714265762%_))
                            (_%$%hd265717265790%_
                             (reverse _%$%hd265715265763%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265706265749%_))
                            (let ((_%$%e265724265792%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265706265749%_))))
                              (let ((_%$%hd265725265795%_
                                     (##car _%$%e265724265792%_))
                                    (_%$%tl265726265797%_
                                     (##cdr _%$%e265724265792%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl265726265797%_))
                                    (let ()
                                      (for-each
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self265684%_
                                          'visit))
                                       (let ((__tmp267054
                                              (lambda (_%$%g265821265824%_
                                                       _%$%g265822265826%_)
                                                (cons _%$%g265821265824%_
                                                      _%$%g265822265826%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp267054
                                          '()
                                          _%$%hd265717265790%_))
                                       (let ((__tmp267055
                                              (lambda (_%$%g265828265831%_
                                                       _%$%g265829265833%_)
                                                (cons _%$%g265828265831%_
                                                      _%$%g265829265833%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp267055
                                          '()
                                          _%$%rhs265716265789%_)))
                                      (gxc#apply-body-let-values%
                                       _%self265684%_
                                       _%stx265675%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265696265731%_
                                       _%$%g265697265734%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265696265731%_ _%$%g265697265734%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop265710265757%_
                                                   _%$%target265707265752%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g265696265731%_
                                                 _%$%g265697265734%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265696265731%_
                                       _%$%g265697265734%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265696265731%_ _%$%g265697265734%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265696265731%_ _%$%g265697265734%_))))))
        (declare (not safe))
        (_%$%g265695265836%_ _%stx265675%_))))
  (define gxc#collect-proof-let-values%
    (lambda (_%self265652%_ _%stx265653%_)
      (let ((_%self265662%_ _%self265652%_))
        (gxc#__collect-proof-let-values% _%self265662%_ _%stx265653%_))))
  (define gxc#::basic-xform-expression::t
    (let ((__tmp267056 (list)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform-expression::t
       '::basic-xform-expression
       __tmp267056
       '()
       '()
       '#f)))
  (define gxc#::basic-xform-expression?
    (let ()
      (##fast-call __make-class-predicate gxc#::basic-xform-expression::t)))
  (define gxc#make-::basic-xform-expression
    (lambda _%$args265649%_
      (##apply make-instance gxc#::basic-xform-expression::t _%$args265649%_)))
  (define gxc#::basic-xform-expression-bind-methods!
    (let ((__tmp267057
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#begin-annotation
                gxc#xform-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#lambda
                gxc#xform-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#case-lambda
                gxc#xform-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#let-values
                gxc#xform-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#letrec-values
                gxc#xform-letrec-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#letrec*-values
                gxc#xform-letrec-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#quote
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#call
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#call-unchecked
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#if
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#set!
                gxc#xform-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-instance?
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-instance?
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-set!
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-set!
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-unchecked-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-unchecked-set!
                gxc#xform-operands))
             (let ()
               (##fast-call __seal-class! gxc#::basic-xform-expression::t)))))
      (##fast-call make-atomic-promise __tmp267057)))
  (define gxc#::basic-xform::t
    (let ((__tmp267058
           (list gxc#::basic-xform-expression::t gxc#::identity::t)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform::t
       '::basic-xform
       __tmp267058
       '()
       '()
       '#f)))
  (define gxc#::basic-xform?
    (let () (##fast-call __make-class-predicate gxc#::basic-xform::t)))
  (define gxc#make-::basic-xform
    (lambda _%$args265645%_
      (##apply make-instance gxc#::basic-xform::t _%$args265645%_)))
  (define gxc#::basic-xform-bind-methods!
    (let ((__tmp267059
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#begin-syntax
                gxc#xform-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#module
                gxc#xform-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#define-values
                gxc#xform-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#define-syntax
                gxc#xform-define-syntax%))
             (let () (##fast-call __seal-class! gxc#::basic-xform::t)))))
      (##fast-call make-atomic-promise __tmp267059)))
  (define gxc#apply-begin%
    (lambda (_%self265601%_ _%stx265602%_)
      (let* ((_%$%g265604265614%_
              (lambda (_%$%g265605265611%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265605265611%_))))
             (_%$%g265603265641%_
              (lambda (_%$%g265605265617%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265605265617%_))
                    (let ((_%$%e265607265619%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265605265617%_))))
                      (let ((_%$%hd265608265622%_ (##car _%$%e265607265619%_))
                            (_%$%tl265609265624%_ (##cdr _%$%e265607265619%_)))
                        (for-each
                         (lambda (_%$%g265636265638%_)
                           (gxc#compile-e__1
                            _%self265601%_
                            _%$%g265636265638%_))
                         (let ()
                           (##fast-call gx#stx-e _%$%tl265609265624%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265604265614%_ _%$%g265605265617%_))))))
        (declare (not safe))
        (_%$%g265603265641%_ _%stx265602%_))))
  (define gxc#apply-last-begin%
    (lambda (_%self265562%_ _%stx265563%_)
      (let* ((_%$%g265565265575%_
              (lambda (_%$%g265566265572%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265566265572%_))))
             (_%$%g265564265598%_
              (lambda (_%$%g265566265578%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265566265578%_))
                    (let ((_%$%e265568265580%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265566265578%_))))
                      (let ((_%$%hd265569265583%_ (##car _%$%e265568265580%_))
                            (_%$%tl265570265585%_ (##cdr _%$%e265568265580%_)))
                        (gxc#compile-e__1
                         _%self265562%_
                         (last _%$%tl265570265585%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265565265575%_ _%$%g265566265578%_))))))
        (declare (not safe))
        (_%$%g265564265598%_ _%stx265563%_))))
  (define gxc#apply-begin-syntax%
    (lambda (_%self265558%_ _%stx265559%_)
      (let ((__tmp267061
             (lambda () (gxc#apply-begin% _%self265558%_ _%stx265559%_)))
            (__tmp267060
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp267061
         gx#current-expander-phi
         __tmp267060))))
  (define gxc#apply-module%
    (lambda (_%self265497%_ _%stx265498%_)
      (let* ((_%$%g265500265514%_
              (lambda (_%$%g265501265511%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265501265511%_))))
             (_%$%g265499265555%_
              (lambda (_%$%g265501265517%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265501265517%_))
                    (let ((_%$%e265504265519%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265501265517%_))))
                      (let ((_%$%hd265505265522%_ (##car _%$%e265504265519%_))
                            (_%$%tl265506265524%_ (##cdr _%$%e265504265519%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265506265524%_))
                            (let ((_%$%e265507265527%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265506265524%_))))
                              (let ((_%$%hd265508265530%_
                                     (##car _%$%e265507265527%_))
                                    (_%$%tl265509265532%_
                                     (##cdr _%$%e265507265527%_)))
                                (let* ((_%ctx265549%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd265508265530%_)))
                                       (_%ctx-stx265551%_
                                        (##structure-ref
                                         _%ctx265549%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp267062
                                        (lambda ()
                                          (gxc#compile-e__1
                                           _%self265497%_
                                           _%ctx-stx265551%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp267062
                                   gx#current-expander-context
                                   _%ctx265549%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265500265514%_ _%$%g265501265517%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265500265514%_ _%$%g265501265517%_))))))
        (declare (not safe))
        (_%$%g265499265555%_ _%stx265498%_))))
  (define gxc#apply-begin-annotation%
    (lambda (_%self265429%_ _%stx265430%_)
      (let* ((_%$%g265432265449%_
              (lambda (_%$%g265433265446%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265433265446%_))))
             (_%$%g265431265494%_
              (lambda (_%$%g265433265452%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265433265452%_))
                    (let ((_%$%e265436265454%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265433265452%_))))
                      (let ((_%$%hd265437265457%_ (##car _%$%e265436265454%_))
                            (_%$%tl265438265459%_ (##cdr _%$%e265436265454%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265438265459%_))
                            (let ((_%$%e265439265462%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265438265459%_))))
                              (let ((_%$%hd265440265465%_
                                     (##car _%$%e265439265462%_))
                                    (_%$%tl265441265467%_
                                     (##cdr _%$%e265439265462%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl265441265467%_))
                                    (let ((_%$%e265442265470%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl265441265467%_))))
                                      (let ((_%$%hd265443265473%_
                                             (##car _%$%e265442265470%_))
                                            (_%$%tl265444265475%_
                                             (##cdr _%$%e265442265470%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl265444265475%_))
                                            (gxc#compile-e__1
                                             _%self265429%_
                                             _%$%hd265443265473%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g265432265449%_
                                               _%$%g265433265452%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265432265449%_
                                       _%$%g265433265452%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265432265449%_ _%$%g265433265452%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265432265449%_ _%$%g265433265452%_))))))
        (declare (not safe))
        (_%$%g265431265494%_ _%stx265430%_))))
  (define gxc#apply-define-values%
    (lambda (_%self265361%_ _%stx265362%_)
      (let* ((_%$%g265364265381%_
              (lambda (_%$%g265365265378%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265365265378%_))))
             (_%$%g265363265426%_
              (lambda (_%$%g265365265384%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265365265384%_))
                    (let ((_%$%e265368265386%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265365265384%_))))
                      (let ((_%$%hd265369265389%_ (##car _%$%e265368265386%_))
                            (_%$%tl265370265391%_ (##cdr _%$%e265368265386%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265370265391%_))
                            (let ((_%$%e265371265394%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265370265391%_))))
                              (let ((_%$%hd265372265397%_
                                     (##car _%$%e265371265394%_))
                                    (_%$%tl265373265399%_
                                     (##cdr _%$%e265371265394%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl265373265399%_))
                                    (let ((_%$%e265374265402%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl265373265399%_))))
                                      (let ((_%$%hd265375265405%_
                                             (##car _%$%e265374265402%_))
                                            (_%$%tl265376265407%_
                                             (##cdr _%$%e265374265402%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl265376265407%_))
                                            (gxc#compile-e__1
                                             _%self265361%_
                                             _%$%hd265375265405%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g265364265381%_
                                               _%$%g265365265384%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265364265381%_
                                       _%$%g265365265384%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265364265381%_ _%$%g265365265384%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265364265381%_ _%$%g265365265384%_))))))
        (declare (not safe))
        (_%$%g265363265426%_ _%stx265362%_))))
  (define gxc#apply-define-syntax%
    (lambda (_%self265292%_ _%stx265293%_)
      (let* ((_%$%g265295265312%_
              (lambda (_%$%g265296265309%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265296265309%_))))
             (_%$%g265294265358%_
              (lambda (_%$%g265296265315%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265296265315%_))
                    (let ((_%$%e265299265317%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265296265315%_))))
                      (let ((_%$%hd265300265320%_ (##car _%$%e265299265317%_))
                            (_%$%tl265301265322%_ (##cdr _%$%e265299265317%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265301265322%_))
                            (let ((_%$%e265302265325%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265301265322%_))))
                              (let ((_%$%hd265303265328%_
                                     (##car _%$%e265302265325%_))
                                    (_%$%tl265304265330%_
                                     (##cdr _%$%e265302265325%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl265304265330%_))
                                    (let ((_%$%e265305265333%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl265304265330%_))))
                                      (let ((_%$%hd265306265336%_
                                             (##car _%$%e265305265333%_))
                                            (_%$%tl265307265338%_
                                             (##cdr _%$%e265305265333%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl265307265338%_))
                                            (let ((__tmp267064
                                                   (lambda ()
                                                     (gxc#compile-e__1
                                                      _%self265292%_
                                                      _%$%hd265306265336%_)))
                                                  (__tmp267063
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp267064
                                               gx#current-expander-phi
                                               __tmp267063))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g265295265312%_
                                               _%$%g265296265315%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265295265312%_
                                       _%$%g265296265315%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265295265312%_ _%$%g265296265315%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265295265312%_ _%$%g265296265315%_))))))
        (declare (not safe))
        (_%$%g265294265358%_ _%stx265293%_))))
  (define gxc#apply-body-lambda%
    (lambda (_%self265224%_ _%stx265225%_)
      (let* ((_%$%g265227265244%_
              (lambda (_%$%g265228265241%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265228265241%_))))
             (_%$%g265226265289%_
              (lambda (_%$%g265228265247%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265228265247%_))
                    (let ((_%$%e265231265249%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265228265247%_))))
                      (let ((_%$%hd265232265252%_ (##car _%$%e265231265249%_))
                            (_%$%tl265233265254%_ (##cdr _%$%e265231265249%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265233265254%_))
                            (let ((_%$%e265234265257%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265233265254%_))))
                              (let ((_%$%hd265235265260%_
                                     (##car _%$%e265234265257%_))
                                    (_%$%tl265236265262%_
                                     (##cdr _%$%e265234265257%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl265236265262%_))
                                    (let ((_%$%e265237265265%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl265236265262%_))))
                                      (let ((_%$%hd265238265268%_
                                             (##car _%$%e265237265265%_))
                                            (_%$%tl265239265270%_
                                             (##cdr _%$%e265237265265%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl265239265270%_))
                                            (gxc#compile-e__1
                                             _%self265224%_
                                             _%$%hd265238265268%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g265227265244%_
                                               _%$%g265228265247%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265227265244%_
                                       _%$%g265228265247%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265227265244%_ _%$%g265228265247%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265227265244%_ _%$%g265228265247%_))))))
        (declare (not safe))
        (_%$%g265226265289%_ _%stx265225%_))))
  (define gxc#apply-body-case-lambda%
    (lambda (_%self265110%_ _%stx265111%_)
      (let* ((_%$%g265113265141%_
              (lambda (_%$%g265114265138%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265114265138%_))))
             (_%$%g265112265221%_
              (lambda (_%$%g265114265144%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265114265144%_))
                    (let ((_%$%e265117265146%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265114265144%_))))
                      (let ((_%$%hd265118265149%_ (##car _%$%e265117265146%_))
                            (_%$%tl265119265151%_ (##cdr _%$%e265117265146%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl265119265151%_))
                            (let ((_g267065_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl265119265151%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target265120265154%_
                                       (##values-ref _g267065_ 0))
                                      (_%$%tl265122265156%_
                                       (##values-ref _g267065_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl265122265156%_))
                                      (letrec ((_%$%loop265123265159%_
                                                (lambda (_%$%hd265121265162%_
                                                         _%$%body265127265164%_
                                                         _%$%hd265128265165%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd265121265162%_))
                                                      (let ((_%$%e265124265167%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd265121265162%_))))
                                                        (let ((_%$%lp-hd265125265170%_
                                                               (##car _%$%e265124265167%_))
                                                              (_%$%lp-tl265126265172%_
                                                               (##cdr _%$%e265124265167%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd265125265170%_))
                      (let ((_%$%e265131265175%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd265125265170%_))))
                        (let ((_%$%hd265132265178%_
                               (##car _%$%e265131265175%_))
                              (_%$%tl265133265180%_
                               (##cdr _%$%e265131265175%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl265133265180%_))
                              (let ((_%$%e265134265183%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl265133265180%_))))
                                (let ((_%$%hd265135265186%_
                                       (##car _%$%e265134265183%_))
                                      (_%$%tl265136265188%_
                                       (##cdr _%$%e265134265183%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl265136265188%_))
                                      (let ((__tmp267067
                                             (cons _%$%hd265135265186%_
                                                   _%$%body265127265164%_))
                                            (__tmp267066
                                             (cons _%$%hd265132265178%_
                                                   _%$%hd265128265165%_)))
                                        (declare (not safe))
                                        (_%$%loop265123265159%_
                                         _%$%lp-tl265126265172%_
                                         __tmp267067
                                         __tmp267066))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g265113265141%_
                                         _%$%g265114265144%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g265113265141%_ _%$%g265114265144%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g265113265141%_ _%$%g265114265144%_)))))
              (let ((_%$%body265129265191%_ (reverse _%$%body265127265164%_))
                    (_%$%hd265130265192%_ (reverse _%$%hd265128265165%_)))
                (for-each
                 (lambda (_%$%g265209265211%_)
                   (gxc#compile-e__1 _%self265110%_ _%$%g265209265211%_))
                 (let ((__tmp267068
                        (lambda (_%$%g265213265216%_ _%$%g265214265218%_)
                          (cons _%$%g265213265216%_ _%$%g265214265218%_))))
                   (##fast-call
                    foldr__0
                    __tmp267068
                    '()
                    _%$%body265129265191%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop265123265159%_
                                           _%$%target265120265154%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g265113265141%_
                                         _%$%g265114265144%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265113265141%_ _%$%g265114265144%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265113265141%_ _%$%g265114265144%_))))))
        (declare (not safe))
        (_%$%g265112265221%_ _%stx265111%_))))
  (define gxc#apply-body-let-values%
    (lambda (_%self264967%_ _%stx264968%_)
      (let* ((_%$%g264970265005%_
              (lambda (_%$%g264971265002%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264971265002%_))))
             (_%$%g264969265107%_
              (lambda (_%$%g264971265008%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264971265008%_))
                    (let ((_%$%e264975265010%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264971265008%_))))
                      (let ((_%$%hd264976265013%_ (##car _%$%e264975265010%_))
                            (_%$%tl264977265015%_ (##cdr _%$%e264975265010%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264977265015%_))
                            (let ((_%$%e264978265018%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264977265015%_))))
                              (let ((_%$%hd264979265021%_
                                     (##car _%$%e264978265018%_))
                                    (_%$%tl264980265023%_
                                     (##cdr _%$%e264978265018%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd264979265021%_))
                                    (let ((_g267069_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd264979265021%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target264981265026%_
                                               (##values-ref _g267069_ 0))
                                              (_%$%tl264983265028%_
                                               (##values-ref _g267069_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl264983265028%_))
                                              (letrec ((_%$%loop264984265031%_
                                                        (lambda (_%$%hd264982265034%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr264988265036%_
                         _%$%hd264989265037%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd264982265034%_))
                      (let ((_%$%e264985265039%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd264982265034%_))))
                        (let ((_%$%lp-hd264986265042%_
                               (##car _%$%e264985265039%_))
                              (_%$%lp-tl264987265044%_
                               (##cdr _%$%e264985265039%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd264986265042%_))
                              (let ((_%$%e264992265047%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd264986265042%_))))
                                (let ((_%$%hd264993265050%_
                                       (##car _%$%e264992265047%_))
                                      (_%$%tl264994265052%_
                                       (##cdr _%$%e264992265047%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl264994265052%_))
                                      (let ((_%$%e264995265055%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl264994265052%_))))
                                        (let ((_%$%hd264996265058%_
                                               (##car _%$%e264995265055%_))
                                              (_%$%tl264997265060%_
                                               (##cdr _%$%e264995265055%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl264997265060%_))
                                              (let ((__tmp267071
                                                     (cons _%$%hd264996265058%_
                                                           _%$%expr264988265036%_))
                                                    (__tmp267070
                                                     (cons _%$%hd264993265050%_
                                                           _%$%hd264989265037%_)))
                                                (declare (not safe))
                                                (_%$%loop264984265031%_
                                                 _%$%lp-tl264987265044%_
                                                 __tmp267071
                                                 __tmp267070))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g264970265005%_
                                                 _%$%g264971265008%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g264970265005%_
                                         _%$%g264971265008%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g264970265005%_ _%$%g264971265008%_)))))
                      (let ((_%$%expr264990265063%_
                             (reverse _%$%expr264988265036%_))
                            (_%$%hd264991265064%_
                             (reverse _%$%hd264989265037%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264980265023%_))
                            (let ((_%$%e264998265066%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264980265023%_))))
                              (let ((_%$%hd264999265069%_
                                     (##car _%$%e264998265066%_))
                                    (_%$%tl265000265071%_
                                     (##cdr _%$%e264998265066%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl265000265071%_))
                                    (for-each
                                     (lambda (_%$%g265095265097%_)
                                       (gxc#compile-e__1
                                        _%self264967%_
                                        _%$%g265095265097%_))
                                     (let ((__tmp267073
                                            (lambda (_%$%g265099265102%_
                                                     _%$%g265100265104%_)
                                              (cons _%$%g265099265102%_
                                                    _%$%g265100265104%_)))
                                           (__tmp267072
                                            (cons _%$%hd264999265069%_ '())))
                                       (##fast-call
                                        foldr__0
                                        __tmp267073
                                        __tmp267072
                                        _%$%expr264990265063%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264970265005%_
                                       _%$%g264971265008%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264970265005%_ _%$%g264971265008%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop264984265031%_
                                                   _%$%target264981265026%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g264970265005%_
                                                 _%$%g264971265008%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264970265005%_
                                       _%$%g264971265008%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264970265005%_ _%$%g264971265008%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264970265005%_ _%$%g264971265008%_))))))
        (declare (not safe))
        (_%$%g264969265107%_ _%stx264968%_))))
  (define gxc#apply-body-last-let-values%
    (lambda (_%self264912%_ _%stx264913%_)
      (let* ((_%$%g264915264929%_
              (lambda (_%$%g264916264926%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264916264926%_))))
             (_%$%g264914264964%_
              (lambda (_%$%g264916264932%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264916264932%_))
                    (let ((_%$%e264919264934%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264916264932%_))))
                      (let ((_%$%hd264920264937%_ (##car _%$%e264919264934%_))
                            (_%$%tl264921264939%_ (##cdr _%$%e264919264934%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264921264939%_))
                            (let ((_%$%e264922264942%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264921264939%_))))
                              (let ((_%$%hd264923264945%_
                                     (##car _%$%e264922264942%_))
                                    (_%$%tl264924264947%_
                                     (##cdr _%$%e264922264942%_)))
                                (gxc#compile-e__1
                                 _%self264912%_
                                 (last _%$%tl264924264947%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264915264929%_ _%$%g264916264932%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264915264929%_ _%$%g264916264932%_))))))
        (declare (not safe))
        (_%$%g264914264964%_ _%stx264913%_))))
  (define gxc#apply-body-setq%
    (lambda (_%self264844%_ _%stx264845%_)
      (let* ((_%$%g264847264864%_
              (lambda (_%$%g264848264861%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264848264861%_))))
             (_%$%g264846264909%_
              (lambda (_%$%g264848264867%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264848264867%_))
                    (let ((_%$%e264851264869%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264848264867%_))))
                      (let ((_%$%hd264852264872%_ (##car _%$%e264851264869%_))
                            (_%$%tl264853264874%_ (##cdr _%$%e264851264869%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264853264874%_))
                            (let ((_%$%e264854264877%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264853264874%_))))
                              (let ((_%$%hd264855264880%_
                                     (##car _%$%e264854264877%_))
                                    (_%$%tl264856264882%_
                                     (##cdr _%$%e264854264877%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264856264882%_))
                                    (let ((_%$%e264857264885%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264856264882%_))))
                                      (let ((_%$%hd264858264888%_
                                             (##car _%$%e264857264885%_))
                                            (_%$%tl264859264890%_
                                             (##cdr _%$%e264857264885%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264859264890%_))
                                            (gxc#compile-e__1
                                             _%self264844%_
                                             _%$%hd264858264888%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264847264864%_
                                               _%$%g264848264867%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264847264864%_
                                       _%$%g264848264867%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264847264864%_ _%$%g264848264867%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264847264864%_ _%$%g264848264867%_))))))
        (declare (not safe))
        (_%$%g264846264909%_ _%stx264845%_))))
  (define gxc#apply-operands
    (lambda (_%self264759%_ _%stx264760%_)
      (let* ((_%$%g264762264781%_
              (lambda (_%$%g264763264778%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264763264778%_))))
             (_%$%g264761264841%_
              (lambda (_%$%g264763264784%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264763264784%_))
                    (let ((_%$%e264765264786%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264763264784%_))))
                      (let ((_%$%hd264766264789%_ (##car _%$%e264765264786%_))
                            (_%$%tl264767264791%_ (##cdr _%$%e264765264786%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl264767264791%_))
                            (let ((_g267074_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl264767264791%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target264768264794%_
                                       (##values-ref _g267074_ 0))
                                      (_%$%tl264770264796%_
                                       (##values-ref _g267074_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl264770264796%_))
                                      (letrec ((_%$%loop264771264799%_
                                                (lambda (_%$%hd264769264802%_
                                                         _%$%rands264775264804%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd264769264802%_))
                                                      (let ((_%$%e264772264806%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd264769264802%_))))
                                                        (let ((_%$%lp-hd264773264809%_
                                                               (##car _%$%e264772264806%_))
                                                              (_%$%lp-tl264774264811%_
                                                               (##cdr _%$%e264772264806%_)))
                                                          (let ((__tmp267075
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd264773264809%_
                               _%$%rands264775264804%_)))
                    (declare (not safe))
                    (_%$%loop264771264799%_
                     _%$%lp-tl264774264811%_
                     __tmp267075))))
              (let ((_%$%rands264776264814%_
                     (reverse _%$%rands264775264804%_)))
                (for-each
                 (lambda (_%$%g264829264831%_)
                   (gxc#compile-e__1 _%self264759%_ _%$%g264829264831%_))
                 (let ((__tmp267076
                        (lambda (_%$%g264833264836%_ _%$%g264834264838%_)
                          (cons _%$%g264833264836%_ _%$%g264834264838%_))))
                   (##fast-call
                    foldr__0
                    __tmp267076
                    '()
                    _%$%rands264776264814%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop264771264799%_
                                           _%$%target264768264794%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g264762264781%_
                                         _%$%g264763264784%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264762264781%_ _%$%g264763264784%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264762264781%_ _%$%g264763264784%_))))))
        (declare (not safe))
        (_%$%g264761264841%_ _%stx264760%_))))
  (define gxc#xform-wrap-source
    (lambda (_%stx264756%_ _%src-stx264757%_)
      (let ((__tmp267077
             (let () (##fast-call gx#stx-source _%src-stx264757%_))))
        (##fast-call gx#stx-wrap-source _%stx264756%_ __tmp267077))))
  (define gxc#xform-wrap-apply
    (lambda (_%stx264752%_ _%src-stx264753%_ _%ctx264754%_)
      (gxc#compile-e__1
       _%ctx264754%_
       (gxc#xform-wrap-source _%stx264752%_ _%src-stx264753%_))))
  (define gxc#xform-begin%
    (lambda (_%self264707%_ _%stx264708%_)
      (let* ((_%$%g264710264720%_
              (lambda (_%$%g264711264717%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264711264717%_))))
             (_%$%g264709264749%_
              (lambda (_%$%g264711264723%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264711264723%_))
                    (let ((_%$%e264713264725%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264711264723%_))))
                      (let ((_%$%hd264714264728%_ (##car _%$%e264713264725%_))
                            (_%$%tl264715264730%_ (##cdr _%$%e264713264725%_)))
                        (let ((_%forms264747%_
                               (map (lambda (_%$%g264742264744%_)
                                      (gxc#compile-e__1
                                       _%self264707%_
                                       _%$%g264742264744%_))
                                    _%$%tl264715264730%_)))
                          (gxc#xform-wrap-source
                           (cons '%#begin _%forms264747%_)
                           _%stx264708%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264710264720%_ _%$%g264711264723%_))))))
        (declare (not safe))
        (_%$%g264709264749%_ _%stx264708%_))))
  (define gxc#xform-begin-syntax%
    (lambda (_%self264661%_ _%stx264662%_)
      (let* ((_%$%g264664264674%_
              (lambda (_%$%g264665264671%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264665264671%_))))
             (_%$%g264663264704%_
              (lambda (_%$%g264665264677%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264665264677%_))
                    (let ((_%$%e264667264679%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264665264677%_))))
                      (let ((_%$%hd264668264682%_ (##car _%$%e264667264679%_))
                            (_%$%tl264669264684%_ (##cdr _%$%e264667264679%_)))
                        (let ((__tmp267079
                               (lambda ()
                                 (let ((_%forms264702%_
                                        (map (lambda (_%$%g264697264699%_)
                                               (gxc#compile-e__1
                                                _%self264661%_
                                                _%$%g264697264699%_))
                                             _%$%tl264669264684%_)))
                                   (gxc#xform-wrap-source
                                    (cons '%#begin-syntax _%forms264702%_)
                                    _%stx264662%_))))
                              (__tmp267078
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp267079
                           gx#current-expander-phi
                           __tmp267078))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264664264674%_ _%$%g264665264677%_))))))
        (declare (not safe))
        (_%$%g264663264704%_ _%stx264662%_))))
  (define gxc#xform-module%
    (lambda (_%self264598%_ _%stx264599%_)
      (let* ((_%$%g264601264615%_
              (lambda (_%$%g264602264612%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264602264612%_))))
             (_%$%g264600264658%_
              (lambda (_%$%g264602264618%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264602264618%_))
                    (let ((_%$%e264605264620%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264602264618%_))))
                      (let ((_%$%hd264606264623%_ (##car _%$%e264605264620%_))
                            (_%$%tl264607264625%_ (##cdr _%$%e264605264620%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264607264625%_))
                            (let ((_%$%e264608264628%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264607264625%_))))
                              (let ((_%$%hd264609264631%_
                                     (##car _%$%e264608264628%_))
                                    (_%$%tl264610264633%_
                                     (##cdr _%$%e264608264628%_)))
                                (let* ((_%ctx264650%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd264609264631%_)))
                                       (_%code264652%_
                                        (##structure-ref
                                         _%ctx264650%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (_%code264655%_
                                        (let ((__tmp267080
                                               (lambda ()
                                                 (gxc#compile-e__1
                                                  _%self264598%_
                                                  _%code264652%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp267080
                                           gx#current-expander-context
                                           _%ctx264650%_))))
                                  (##structure-set!
                                   _%ctx264650%_
                                   _%code264655%_
                                   '11
                                   gx#module-context::t
                                   '#f)
                                  (gxc#xform-wrap-source
                                   (cons '%#module
                                         (cons _%$%hd264609264631%_
                                               (cons _%code264655%_ '())))
                                   _%stx264599%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264601264615%_ _%$%g264602264618%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264601264615%_ _%$%g264602264618%_))))))
        (declare (not safe))
        (_%$%g264600264658%_ _%stx264599%_))))
  (define gxc#xform-define-values%
    (lambda (_%self264528%_ _%stx264529%_)
      (let* ((_%$%g264531264548%_
              (lambda (_%$%g264532264545%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264532264545%_))))
             (_%$%g264530264595%_
              (lambda (_%$%g264532264551%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264532264551%_))
                    (let ((_%$%e264535264553%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264532264551%_))))
                      (let ((_%$%hd264536264556%_ (##car _%$%e264535264553%_))
                            (_%$%tl264537264558%_ (##cdr _%$%e264535264553%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264537264558%_))
                            (let ((_%$%e264538264561%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264537264558%_))))
                              (let ((_%$%hd264539264564%_
                                     (##car _%$%e264538264561%_))
                                    (_%$%tl264540264566%_
                                     (##cdr _%$%e264538264561%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264540264566%_))
                                    (let ((_%$%e264541264569%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264540264566%_))))
                                      (let ((_%$%hd264542264572%_
                                             (##car _%$%e264541264569%_))
                                            (_%$%tl264543264574%_
                                             (##cdr _%$%e264541264569%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264543264574%_))
                                            (let ((_%expr264593%_
                                                   (gxc#compile-e__1
                                                    _%self264528%_
                                                    _%$%hd264542264572%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#define-values
                                                     (cons _%$%hd264539264564%_
                                                           (cons _%expr264593%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx264529%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264531264548%_
                                               _%$%g264532264551%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264531264548%_
                                       _%$%g264532264551%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264531264548%_ _%$%g264532264551%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264531264548%_ _%$%g264532264551%_))))))
        (declare (not safe))
        (_%$%g264530264595%_ _%stx264529%_))))
  (define gxc#xform-define-syntax%
    (lambda (_%self264457%_ _%stx264458%_)
      (let* ((_%$%g264460264477%_
              (lambda (_%$%g264461264474%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264461264474%_))))
             (_%$%g264459264525%_
              (lambda (_%$%g264461264480%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264461264480%_))
                    (let ((_%$%e264464264482%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264461264480%_))))
                      (let ((_%$%hd264465264485%_ (##car _%$%e264464264482%_))
                            (_%$%tl264466264487%_ (##cdr _%$%e264464264482%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264466264487%_))
                            (let ((_%$%e264467264490%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264466264487%_))))
                              (let ((_%$%hd264468264493%_
                                     (##car _%$%e264467264490%_))
                                    (_%$%tl264469264495%_
                                     (##cdr _%$%e264467264490%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264469264495%_))
                                    (let ((_%$%e264470264498%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264469264495%_))))
                                      (let ((_%$%hd264471264501%_
                                             (##car _%$%e264470264498%_))
                                            (_%$%tl264472264503%_
                                             (##cdr _%$%e264470264498%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264472264503%_))
                                            (let ((__tmp267082
                                                   (lambda ()
                                                     (let ((_%expr264523%_
                                                            (gxc#compile-e__1
                                                             _%self264457%_
                                                             _%$%hd264471264501%_)))
                                                       (gxc#xform-wrap-source
                                                        (cons '%#define-syntax
                                                              (cons _%$%hd264468264493%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%expr264523%_ '())))
                _%stx264458%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp267081
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp267082
                                               gx#current-expander-phi
                                               __tmp267081))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264460264477%_
                                               _%$%g264461264480%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264460264477%_
                                       _%$%g264461264480%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264460264477%_ _%$%g264461264480%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264460264477%_ _%$%g264461264480%_))))))
        (declare (not safe))
        (_%$%g264459264525%_ _%stx264458%_))))
  (define gxc#xform-begin-annotation%
    (lambda (_%self264387%_ _%stx264388%_)
      (let* ((_%$%g264390264407%_
              (lambda (_%$%g264391264404%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264391264404%_))))
             (_%$%g264389264454%_
              (lambda (_%$%g264391264410%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264391264410%_))
                    (let ((_%$%e264394264412%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264391264410%_))))
                      (let ((_%$%hd264395264415%_ (##car _%$%e264394264412%_))
                            (_%$%tl264396264417%_ (##cdr _%$%e264394264412%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264396264417%_))
                            (let ((_%$%e264397264420%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264396264417%_))))
                              (let ((_%$%hd264398264423%_
                                     (##car _%$%e264397264420%_))
                                    (_%$%tl264399264425%_
                                     (##cdr _%$%e264397264420%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264399264425%_))
                                    (let ((_%$%e264400264428%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264399264425%_))))
                                      (let ((_%$%hd264401264431%_
                                             (##car _%$%e264400264428%_))
                                            (_%$%tl264402264433%_
                                             (##cdr _%$%e264400264428%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264402264433%_))
                                            (let ((_%expr264452%_
                                                   (gxc#compile-e__1
                                                    _%self264387%_
                                                    _%$%hd264401264431%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#begin-annotation
                                                     (cons _%$%hd264398264423%_
                                                           (cons _%expr264452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx264388%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264390264407%_
                                               _%$%g264391264410%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264390264407%_
                                       _%$%g264391264410%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264390264407%_ _%$%g264391264410%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264390264407%_ _%$%g264391264410%_))))))
        (declare (not safe))
        (_%$%g264389264454%_ _%stx264388%_))))
  (define gxc#xform-lambda%
    (lambda (_%self264325%_ _%stx264326%_)
      (let* ((_%$%g264328264342%_
              (lambda (_%$%g264329264339%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264329264339%_))))
             (_%$%g264327264384%_
              (lambda (_%$%g264329264345%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264329264345%_))
                    (let ((_%$%e264332264347%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264329264345%_))))
                      (let ((_%$%hd264333264350%_ (##car _%$%e264332264347%_))
                            (_%$%tl264334264352%_ (##cdr _%$%e264332264347%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264334264352%_))
                            (let ((_%$%e264335264355%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264334264352%_))))
                              (let ((_%$%hd264336264358%_
                                     (##car _%$%e264335264355%_))
                                    (_%$%tl264337264360%_
                                     (##cdr _%$%e264335264355%_)))
                                (let ((__tmp267084
                                       (lambda ()
                                         (let ((_%body264382%_
                                                (map (lambda (_%$%g264377264379%_)
                                                       (gxc#compile-e__1
                                                        _%self264325%_
                                                        _%$%g264377264379%_))
                                                     _%$%tl264337264360%_)))
                                           (gxc#xform-wrap-source
                                            (cons '%#lambda
                                                  (cons _%$%hd264336264358%_
                                                        _%body264382%_))
                                            _%stx264326%_))))
                                      (__tmp267083
                                       (gxc#xform-let-locals
                                        _%$%hd264336264358%_)))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp267084
                                   gxc#current-compile-local-env
                                   __tmp267083))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264328264342%_ _%$%g264329264345%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264328264342%_ _%$%g264329264345%_))))))
        (declare (not safe))
        (_%$%g264327264384%_ _%stx264326%_))))
  (define gxc#xform-case-lambda%
    (lambda (_%self264233%_ _%stx264234%_)
      (letrec ((_%clause-e264236%_
                (lambda (_%clause264277%_)
                  (let* ((_%$%g264279264290%_
                          (lambda (_%$%g264280264287%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g264280264287%_))))
                         (_%$%g264278264322%_
                          (lambda (_%$%g264280264293%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g264280264293%_))
                                (let ((_%$%e264283264295%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g264280264293%_))))
                                  (let ((_%$%hd264284264298%_
                                         (##car _%$%e264283264295%_))
                                        (_%$%tl264285264300%_
                                         (##cdr _%$%e264283264295%_)))
                                    (let ((__tmp267086
                                           (lambda ()
                                             (let ((_%body264320%_
                                                    (map (lambda (_%$%g264315264317%_)
                                                           (gxc#compile-e__1
                                                            _%self264233%_
                                                            _%$%g264315264317%_))
                                                         _%$%tl264285264300%_)))
                                               (cons _%$%hd264284264298%_
                                                     _%body264320%_))))
                                          (__tmp267085
                                           (gxc#xform-let-locals
                                            _%$%hd264284264298%_)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp267086
                                       gxc#current-compile-local-env
                                       __tmp267085))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g264279264290%_
                                   _%$%g264280264293%_))))))
                    (declare (not safe))
                    (_%$%g264278264322%_ _%clause264277%_)))))
        (let* ((_%$%g264238264248%_
                (lambda (_%$%g264239264245%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g264239264245%_))))
               (_%$%g264237264274%_
                (lambda (_%$%g264239264251%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g264239264251%_))
                      (let ((_%$%e264241264253%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g264239264251%_))))
                        (let ((_%$%hd264242264256%_
                               (##car _%$%e264241264253%_))
                              (_%$%tl264243264258%_
                               (##cdr _%$%e264241264253%_)))
                          (let ((_%clauses264272%_
                                 (map _%clause-e264236%_
                                      _%$%tl264243264258%_)))
                            (gxc#xform-wrap-source
                             (cons '%#case-lambda _%clauses264272%_)
                             _%stx264234%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g264238264248%_ _%$%g264239264251%_))))))
          (declare (not safe))
          (_%$%g264237264274%_ _%stx264234%_)))))
  (define gxc#xform-let-values%__%
    (lambda (_%self263980%_ _%stx263981%_ _%inner263982%_)
      (let* ((_%$%g263984264017%_
              (lambda (_%$%g263985264014%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263985264014%_))))
             (_%$%g263983264218%_
              (lambda (_%$%g263985264020%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263985264020%_))
                    (let ((_%$%e263990264022%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263985264020%_))))
                      (let ((_%$%hd263991264025%_ (##car _%$%e263990264022%_))
                            (_%$%tl263992264027%_ (##cdr _%$%e263990264022%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263992264027%_))
                            (let ((_%$%e263993264030%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263992264027%_))))
                              (let ((_%$%hd263994264033%_
                                     (##car _%$%e263993264030%_))
                                    (_%$%tl263995264035%_
                                     (##cdr _%$%e263993264030%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd263994264033%_))
                                    (let ((_g267087_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd263994264033%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target263996264038%_
                                               (##values-ref _g267087_ 0))
                                              (_%$%tl263998264040%_
                                               (##values-ref _g267087_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl263998264040%_))
                                              (letrec ((_%$%loop263999264043%_
                                                        (lambda (_%$%hd263997264046%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr264003264048%_
                         _%$%hd264004264049%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd263997264046%_))
                      (let ((_%$%e264000264051%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd263997264046%_))))
                        (let ((_%$%lp-hd264001264054%_
                               (##car _%$%e264000264051%_))
                              (_%$%lp-tl264002264056%_
                               (##cdr _%$%e264000264051%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd264001264054%_))
                              (let ((_%$%e264007264059%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd264001264054%_))))
                                (let ((_%$%hd264008264062%_
                                       (##car _%$%e264007264059%_))
                                      (_%$%tl264009264064%_
                                       (##cdr _%$%e264007264059%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl264009264064%_))
                                      (let ((_%$%e264010264067%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl264009264064%_))))
                                        (let ((_%$%hd264011264070%_
                                               (##car _%$%e264010264067%_))
                                              (_%$%tl264012264072%_
                                               (##cdr _%$%e264010264067%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl264012264072%_))
                                              (let ((__tmp267089
                                                     (cons _%$%hd264011264070%_
                                                           _%$%expr264003264048%_))
                                                    (__tmp267088
                                                     (cons _%$%hd264008264062%_
                                                           _%$%hd264004264049%_)))
                                                (declare (not safe))
                                                (_%$%loop263999264043%_
                                                 _%$%lp-tl264002264056%_
                                                 __tmp267089
                                                 __tmp267088))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263984264017%_
                                                 _%$%g263985264020%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g263984264017%_
                                         _%$%g263985264020%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g263984264017%_ _%$%g263985264020%_)))))
                      (let ((_%$%expr264005264075%_
                             (reverse _%$%expr264003264048%_))
                            (_%$%hd264006264076%_
                             (reverse _%$%hd264004264049%_)))
                        (let* ((_%$%g264100264116%_
                                (lambda (_%$%g264101264113%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g264101264113%_))))
                               (_%$%g264099264204%_
                                (lambda (_%$%g264101264119%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%g264101264119%_))
                                      (let ((_g267090_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%g264101264119%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target264103264121%_
                                                 (##values-ref _g267090_ 0))
                                                (_%$%tl264105264123%_
                                                 (##values-ref _g267090_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl264105264123%_))
                                                (letrec ((_%$%loop264106264126%_
                                                          (lambda (_%$%hd264104264129%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr264110264131%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd264104264129%_))
                        (let ((_%$%e264107264133%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%hd264104264129%_))))
                          (let ((_%$%lp-hd264108264136%_
                                 (##car _%$%e264107264133%_))
                                (_%$%lp-tl264109264138%_
                                 (##cdr _%$%e264107264133%_)))
                            (let ((__tmp267091
                                   (cons _%$%lp-hd264108264136%_
                                         _%$%expr264110264131%_)))
                              (declare (not safe))
                              (_%$%loop264106264126%_
                               _%$%lp-tl264109264138%_
                               __tmp267091))))
                        (let ((_%$%expr264111264141%_
                               (reverse _%$%expr264110264131%_)))
                          (let ((__tmp267094
                                 (lambda ()
                                   (let* ((_%$%g264157264164%_
                                           (lambda (_%$%g264158264161%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g264158264161%_))))
                                          (_%$%g264156264190%_
                                           (lambda (_%$%g264158264167%_)
                                             (gxc#xform-wrap-source
                                              (cons _%$%hd263991264025%_
                                                    (cons (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-check-splice-targets
                                                               _%$%expr264111264141%_
                                                               _%$%hd264006264076%_))
                                                            (let ((__tmp267095
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g264179264183%_
                                    _%$%g264180264185%_
                                    _%$%g264181264187%_)
                             (cons (cons _%$%g264180264185%_
                                         (cons _%$%g264179264183%_ '()))
                                   _%$%g264181264187%_))))
                      (##fast-call
                       foldr__1
                       __tmp267095
                       '()
                       _%$%expr264111264141%_
                       _%$%hd264006264076%_)))
                  _%$%g264158264167%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%stx263981%_)))
                                          (__tmp267096
                                           (map (lambda (_%$%g264192264194%_)
                                                  (gxc#compile-e__1
                                                   _%inner263982%_
                                                   _%$%g264192264194%_))
                                                _%$%tl263995264035%_)))
                                     (declare (not safe))
                                     (_%$%g264156264190%_ __tmp267096))))
                                (__tmp267092
                                 (gxc#xform-let-locals
                                  (let ((__tmp267093
                                         (lambda (_%$%g264196264199%_
                                                  _%$%g264197264201%_)
                                           (cons _%$%g264196264199%_
                                                 _%$%g264197264201%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp267093
                                     '()
                                     _%$%hd264006264076%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp267094
                             gxc#current-compile-local-env
                             __tmp267092)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop264106264126%_
                                                     _%$%target264103264121%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g264100264116%_
                                                   _%$%g264101264119%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g264100264116%_
                                         _%$%g264101264119%_)))))
                               (__tmp267097
                                (map (lambda (_%$%g264206264208%_)
                                       (gxc#compile-e__1
                                        _%self263980%_
                                        _%$%g264206264208%_))
                                     (let ((__tmp267098
                                            (lambda (_%$%g264210264213%_
                                                     _%$%g264211264215%_)
                                              (cons _%$%g264210264213%_
                                                    _%$%g264211264215%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp267098
                                        '()
                                        _%$%expr264005264075%_)))))
                          (declare (not safe))
                          (_%$%g264099264204%_ __tmp267097)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop263999264043%_
                                                   _%$%target263996264038%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263984264017%_
                                                 _%$%g263985264020%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263984264017%_
                                       _%$%g263985264020%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263984264017%_ _%$%g263985264020%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263984264017%_ _%$%g263985264020%_))))))
        (declare (not safe))
        (_%$%g263983264218%_ _%stx263981%_))))
  (define gxc#xform-let-values%__0
    (lambda (_%self264224%_ _%stx264225%_)
      (let ((_%inner264227%_ _%self264224%_))
        (gxc#xform-let-values%__%
         _%self264224%_
         _%stx264225%_
         _%inner264227%_))))
  (define gxc#xform-let-values%
    (lambda (_g267099_ _g267100_ #!optional (_g267101_ '#!missing-argument))
      (cond ((##eq? _g267101_ '#!missing-argument)
             (gxc#xform-let-values%__0 _g267099_ _g267100_))
            (else (gxc#xform-let-values%__% _g267099_ _g267100_ _g267101_)))))
  (define gxc#xform-letrec-values%
    (lambda (_%self263739%_ _%stx263740%_)
      (let* ((_%$%g263742263775%_
              (lambda (_%$%g263743263772%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263743263772%_))))
             (_%$%g263741263976%_
              (lambda (_%$%g263743263778%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263743263778%_))
                    (let ((_%$%e263748263780%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263743263778%_))))
                      (let ((_%$%hd263749263783%_ (##car _%$%e263748263780%_))
                            (_%$%tl263750263785%_ (##cdr _%$%e263748263780%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263750263785%_))
                            (let ((_%$%e263751263788%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263750263785%_))))
                              (let ((_%$%hd263752263791%_
                                     (##car _%$%e263751263788%_))
                                    (_%$%tl263753263793%_
                                     (##cdr _%$%e263751263788%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd263752263791%_))
                                    (let ((_g267102_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd263752263791%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target263754263796%_
                                               (##values-ref _g267102_ 0))
                                              (_%$%tl263756263798%_
                                               (##values-ref _g267102_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl263756263798%_))
                                              (letrec ((_%$%loop263757263801%_
                                                        (lambda (_%$%hd263755263804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr263761263806%_
                         _%$%hd263762263807%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd263755263804%_))
                      (let ((_%$%e263758263809%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd263755263804%_))))
                        (let ((_%$%lp-hd263759263812%_
                               (##car _%$%e263758263809%_))
                              (_%$%lp-tl263760263814%_
                               (##cdr _%$%e263758263809%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd263759263812%_))
                              (let ((_%$%e263765263817%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd263759263812%_))))
                                (let ((_%$%hd263766263820%_
                                       (##car _%$%e263765263817%_))
                                      (_%$%tl263767263822%_
                                       (##cdr _%$%e263765263817%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl263767263822%_))
                                      (let ((_%$%e263768263825%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl263767263822%_))))
                                        (let ((_%$%hd263769263828%_
                                               (##car _%$%e263768263825%_))
                                              (_%$%tl263770263830%_
                                               (##cdr _%$%e263768263825%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl263770263830%_))
                                              (let ((__tmp267104
                                                     (cons _%$%hd263769263828%_
                                                           _%$%expr263761263806%_))
                                                    (__tmp267103
                                                     (cons _%$%hd263766263820%_
                                                           _%$%hd263762263807%_)))
                                                (declare (not safe))
                                                (_%$%loop263757263801%_
                                                 _%$%lp-tl263760263814%_
                                                 __tmp267104
                                                 __tmp267103))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263742263775%_
                                                 _%$%g263743263778%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g263742263775%_
                                         _%$%g263743263778%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g263742263775%_ _%$%g263743263778%_)))))
                      (let ((_%$%expr263763263833%_
                             (reverse _%$%expr263761263806%_))
                            (_%$%hd263764263834%_
                             (reverse _%$%hd263762263807%_)))
                        (let ((__tmp267107
                               (lambda ()
                                 (let* ((_%$%g263859263875%_
                                         (lambda (_%$%g263860263872%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g263860263872%_))))
                                        (_%$%g263858263955%_
                                         (lambda (_%$%g263860263878%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair/null?
                                                  _%$%g263860263878%_))
                                               (let ((_g267108_
                                                      (let ()
                                                        (##fast-call
                                                         gx#syntax-split-splice
                                                         _%$%g263860263878%_
                                                         '0))))
                                                 (begin
                                                   #!void
                                                   (let ((_%$%target263862263880%_
                                                          (##values-ref
                                                           _g267108_
                                                           0))
                                                         (_%$%tl263864263882%_
                                                          (##values-ref
                                                           _g267108_
                                                           1)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl263864263882%_))
                                                         (letrec ((_%$%loop263865263885%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd263863263888%_
                                    _%$%expr263869263890%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd263863263888%_))
                                 (let ((_%$%e263866263892%_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd263863263888%_))))
                                   (let ((_%$%lp-hd263867263895%_
                                          (##car _%$%e263866263892%_))
                                         (_%$%lp-tl263868263897%_
                                          (##cdr _%$%e263866263892%_)))
                                     (let ((__tmp267109
                                            (cons _%$%lp-hd263867263895%_
                                                  _%$%expr263869263890%_)))
                                       (declare (not safe))
                                       (_%$%loop263865263885%_
                                        _%$%lp-tl263868263897%_
                                        __tmp267109))))
                                 (let* ((_%$%expr263870263900%_
                                         (reverse _%$%expr263869263890%_))
                                        (_%$%g263916263923%_
                                         (lambda (_%$%g263917263920%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g263917263920%_))))
                                        (_%$%g263915263948%_
                                         (lambda (_%$%g263917263926%_)
                                           (gxc#xform-wrap-source
                                            (cons _%$%hd263749263783%_
                                                  (cons (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-check-splice-targets
                                                             _%$%expr263870263900%_
                                                             _%$%hd263764263834%_))
                                                          (let ((__tmp267110
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g263937263941%_
                                  _%$%g263938263943%_
                                  _%$%g263939263945%_)
                           (cons (cons _%$%g263938263943%_
                                       (cons _%$%g263937263941%_ '()))
                                 _%$%g263939263945%_))))
                    (##fast-call
                     foldr__1
                     __tmp267110
                     '()
                     _%$%expr263870263900%_
                     _%$%hd263764263834%_)))
                _%$%g263917263926%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%stx263740%_)))
                                        (__tmp267111
                                         (map (lambda (_%$%g263950263952%_)
                                                (gxc#compile-e__1
                                                 _%self263739%_
                                                 _%$%g263950263952%_))
                                              _%$%tl263753263793%_)))
                                   (declare (not safe))
                                   (_%$%g263915263948%_ __tmp267111))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop263865263885%_ _%$%target263862263880%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g263859263875%_ _%$%g263860263878%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g263859263875%_
                                                  _%$%g263860263878%_)))))
                                        (__tmp267112
                                         (map (lambda (_%$%g263957263959%_)
                                                (gxc#compile-e__1
                                                 _%self263739%_
                                                 _%$%g263957263959%_))
                                              (let ((__tmp267113
                                                     (lambda (_%$%g263961263964%_
                                                              _%$%g263962263966%_)
                                                       (cons _%$%g263961263964%_
                                                             _%$%g263962263966%_))))
                                                (##fast-call
                                                 foldr__0
                                                 __tmp267113
                                                 '()
                                                 _%$%expr263763263833%_)))))
                                   (declare (not safe))
                                   (_%$%g263858263955%_ __tmp267112))))
                              (__tmp267105
                               (gxc#xform-let-locals
                                (let ((__tmp267106
                                       (lambda (_%$%g263968263971%_
                                                _%$%g263969263973%_)
                                         (cons _%$%g263968263971%_
                                               _%$%g263969263973%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp267106
                                   '()
                                   _%$%hd263764263834%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp267107
                           gxc#current-compile-local-env
                           __tmp267105)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop263757263801%_
                                                   _%$%target263754263796%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263742263775%_
                                                 _%$%g263743263778%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263742263775%_
                                       _%$%g263743263778%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263742263775%_ _%$%g263743263778%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263742263775%_ _%$%g263743263778%_))))))
        (declare (not safe))
        (_%$%g263741263976%_ _%stx263740%_))))
  (define gxc#xform-let-locals
    (lambda (_%bindings263606%_)
      (letrec ((_%flatten263608%_
                (lambda (_%maybe-lst263666%_)
                  (if (let () (##fast-call gx#identifier? _%maybe-lst263666%_))
                      (cons _%maybe-lst263666%_ '())
                      (let _%loop263668%_ ((_%rest263670%_ _%maybe-lst263666%_)
                                           (_%result263671%_ '()))
                        (let* ((_%__stx266884266885%_ _%rest263670%_)
                               (_%$%g263675263687%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx266884266885%_)))))
                          (let ((_%__kont266886266887%_
                                 (lambda (_%$%g263677263725%_
                                          _%$%g263678263726%_)
                                   (let ((__tmp267114
                                          (let ((__tmp267115
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%flatten263608%_
                                                    _%$%g263678263726%_))))
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%result263671%_
                                             __tmp267115))))
                                     (declare (not safe))
                                     (_%loop263668%_
                                      _%$%g263677263725%_
                                      __tmp267114))))
                                (_%__kont266888266889%_
                                 (lambda (_%$%g263682263699%_)
                                   (cons _%$%g263682263699%_
                                         _%result263671%_)))
                                (_%__kont266890266891%_
                                 (lambda () _%result263671%_)))
                            (let ((_%$%g263673263712%_
                                   (lambda ()
                                     (let ((_%$%g263682263699%_
                                            _%__stx266884266885%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%g263682263699%_))
                                           (_%__kont266888266889%_
                                            _%$%g263682263699%_)
                                           (_%__kont266890266891%_))))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx266884266885%_))
                                  (let ((_%$%e263679263717%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx266884266885%_))))
                                    (let ((_%$%tl263681263722%_
                                           (##cdr _%$%e263679263717%_))
                                          (_%$%hd263680263720%_
                                           (##car _%$%e263679263717%_)))
                                      (_%__kont266886266887%_
                                       _%$%tl263681263722%_
                                       _%$%hd263680263720%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g263673263712%_)))))))))))
        (let _%loop263610%_ ((_%rest263612%_
                              (let ()
                                (declare (not safe))
                                (_%flatten263608%_ _%bindings263606%_)))
                             (_%locals263613%_
                              (let ()
                                (declare (not safe))
                                (gxc#current-compile-local-env))))
          (let* ((_%$%rest263614263625%_ _%rest263612%_)
                 (_%$%E263618263629%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%rest263614263625%_
                             '([(? identifier? id) . rest])
                             '((? identifier? id))
                             '(_)))
                    '#!void)))
            (let ((_%$%K263621263654%_
                   (lambda (_%rest263651%_ _%id263652%_)
                     (let ((__tmp267116
                            (cons (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%id263652%_))
                                  _%locals263613%_)))
                       (declare (not safe))
                       (_%loop263610%_ _%rest263651%_ __tmp267116))))
                  (_%$%K263620263643%_
                   (lambda (_%id263641%_)
                     (cons (let ()
                             (##fast-call gxc#identifier-symbol _%id263641%_))
                           _%locals263613%_)))
                  (_%$%K263619263634%_ (lambda () _%locals263613%_)))
              (let ((_%$%try-match263616263648%_
                     (lambda ()
                       (if (let ()
                             (##fast-call
                              gx#identifier?
                              _%$%rest263614263625%_))
                           (let ((_%id263646%_ _%$%rest263614263625%_))
                             (declare (not safe))
                             (_%$%K263620263643%_ _%id263646%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K263619263634%_))))))
                (if (pair? _%$%rest263614263625%_)
                    (let ((_%$%tl263623263659%_ (##cdr _%$%rest263614263625%_))
                          (_%$%hd263622263657%_
                           (##car _%$%rest263614263625%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd263622263657%_))
                          (let ((_%id263662%_ _%$%hd263622263657%_)
                                (_%rest263664%_ _%$%tl263623263659%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K263621263654%_
                               _%rest263664%_
                               _%id263662%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match263616263648%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match263616263648%_))))))))))
  (define gxc#xform-operands
    (lambda (_%self263558%_ _%stx263559%_)
      (let* ((_%$%g263561263572%_
              (lambda (_%$%g263562263569%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263562263569%_))))
             (_%$%g263560263603%_
              (lambda (_%$%g263562263575%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263562263575%_))
                    (let ((_%$%e263565263577%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263562263575%_))))
                      (let ((_%$%hd263566263580%_ (##car _%$%e263565263577%_))
                            (_%$%tl263567263582%_ (##cdr _%$%e263565263577%_)))
                        (let ((_%rands263601%_
                               (map (lambda (_%$%g263596263598%_)
                                      (gxc#compile-e__1
                                       _%self263558%_
                                       _%$%g263596263598%_))
                                    _%$%tl263567263582%_)))
                          (gxc#xform-wrap-source
                           (cons _%$%hd263566263580%_ _%rands263601%_)
                           _%stx263559%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263561263572%_ _%$%g263562263575%_))))))
        (declare (not safe))
        (_%$%g263560263603%_ _%stx263559%_))))
  (define gxc#xform-call% gxc#xform-operands)
  (define gxc#xform-setq%
    (lambda (_%self263488%_ _%stx263489%_)
      (let* ((_%$%g263491263508%_
              (lambda (_%$%g263492263505%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263492263505%_))))
             (_%$%g263490263555%_
              (lambda (_%$%g263492263511%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263492263511%_))
                    (let ((_%$%e263495263513%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263492263511%_))))
                      (let ((_%$%hd263496263516%_ (##car _%$%e263495263513%_))
                            (_%$%tl263497263518%_ (##cdr _%$%e263495263513%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263497263518%_))
                            (let ((_%$%e263498263521%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263497263518%_))))
                              (let ((_%$%hd263499263524%_
                                     (##car _%$%e263498263521%_))
                                    (_%$%tl263500263526%_
                                     (##cdr _%$%e263498263521%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl263500263526%_))
                                    (let ((_%$%e263501263529%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl263500263526%_))))
                                      (let ((_%$%hd263502263532%_
                                             (##car _%$%e263501263529%_))
                                            (_%$%tl263503263534%_
                                             (##cdr _%$%e263501263529%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl263503263534%_))
                                            (let ((_%expr263553%_
                                                   (gxc#compile-e__1
                                                    _%self263488%_
                                                    _%$%hd263502263532%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#set!
                                                     (cons _%$%hd263499263524%_
                                                           (cons _%expr263553%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx263489%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g263491263508%_
                                               _%$%g263492263511%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263491263508%_
                                       _%$%g263492263511%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263491263508%_ _%$%g263492263511%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263491263508%_ _%$%g263492263511%_))))))
        (declare (not safe))
        (_%$%g263490263555%_ _%stx263489%_)))))
