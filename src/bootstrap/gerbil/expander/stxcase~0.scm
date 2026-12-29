(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gx#syntax-pattern::t
    (let ((__tmp253894 (list gx#expander::t))
          (__tmp253893 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gx#syntax-pattern::t
       'syntax-pattern
       __tmp253894
       '(id depth)
       __tmp253893
       '#f)))
  (define gx#syntax-pattern?
    (let () (##fast-call __make-class-predicate gx#syntax-pattern::t)))
  (define gx#make-syntax-pattern
    (lambda _%$args253888%_
      (##apply make-instance gx#syntax-pattern::t _%$args253888%_)))
  (define gx#syntax-pattern-id
    (let () (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'id)))
  (define gx#syntax-pattern-depth
    (let ()
      (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'depth)))
  (define gx#syntax-pattern-e
    (let () (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'e)))
  (define gx#syntax-pattern-id-set!
    (let () (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'id)))
  (define gx#syntax-pattern-depth-set!
    (let ()
      (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'depth)))
  (define gx#syntax-pattern-e-set!
    (let () (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'e)))
  (define gx#&syntax-pattern-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'id)))
  (define gx#&syntax-pattern-depth
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'depth)))
  (define gx#&syntax-pattern-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'e)))
  (define gx#&syntax-pattern-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'id)))
  (define gx#&syntax-pattern-depth-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'depth)))
  (define gx#&syntax-pattern-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'e)))
  (define gx#syntax-pattern::apply-macro-expander
    (lambda (_%self253865%_ _%stx253866%_)
      (let ((_%self253876%_ _%self253865%_))
        (declare (not safe))
        (gx#raise-syntax-error
         '#f
         '"Identifier used out of context"
         _%stx253866%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gx#syntax-pattern::t
     'apply-macro-expander
     gx#syntax-pattern::apply-macro-expander
     '#f))
  (define gx#macro-expand-syntax
    (lambda (_%stx253331%_)
      (letrec ((_%generate253333%_
                (lambda (_%e253573%_)
                  (letrec ((_%BUG253575%_
                            (lambda (_%q253741%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax; generate"
                                       _%stx253331%_
                                       _%e253573%_
                                       _%q253741%_))))
                           (_%local-pattern-e253576%_
                            (lambda (_%pat253739%_)
                              (let ((__tmp253895
                                     (##structure-ref
                                      _%pat253739%_
                                      '2
                                      gx#syntax-pattern::t
                                      '#f)))
                                (##fast-call
                                 gx#syntax-local-rewrap
                                 __tmp253895))))
                           (_%getvar253577%_
                            (lambda (_%q253735%_ _%vars253736%_)
                              (let ((__tmp253896
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (_%BUG253575%_ _%q253735%_)))))
                                (##fast-call
                                 agetq/else
                                 _%q253735%_
                                 _%vars253736%_
                                 __tmp253896))))
                           (_%getarg253578%_
                            (lambda (_%arg253701%_ _%vars253702%_)
                              (let* ((_%$%arg253703253710%_ _%arg253701%_)
                                     (_%$%E253705253714%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%arg253703253710%_
                                                 '([tag . e])))
                                        '#!void))
                                     (_%$%K253706253723%_
                                      (lambda (_%e253717%_ _%tag253718%_)
                                        (let ((_%$e253720%_ _%tag253718%_))
                                          (if (eq? 'ref _%$e253720%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%getvar253577%_
                                                 _%e253717%_
                                                 _%vars253702%_))
                                              (if (eq? 'pattern _%$e253720%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%local-pattern-e253576%_
                                                     _%e253717%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%BUG253575%_
                                                     _%arg253701%_))))))))
                                (if (pair? _%$%arg253703253710%_)
                                    (let ((_%$%hd253707253726%_
                                           (##car _%$%arg253703253710%_))
                                          (_%$%tl253708253728%_
                                           (##cdr _%$%arg253703253710%_)))
                                      (let* ((_%tag253731%_
                                              _%$%hd253707253726%_)
                                             (_%e253733%_
                                              _%$%tl253708253728%_))
                                        (declare (not safe))
                                        (_%$%K253706253723%_
                                         _%e253733%_
                                         _%tag253731%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E253705253714%_)))))))
                    (let _%recur253580%_ ((_%e253582%_ _%e253573%_)
                                          (_%vars253583%_ '()))
                      (let* ((_%$%e253584253591%_ _%e253582%_)
                             (_%$%E253586253595%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%e253584253591%_
                                         '([tag . body])))
                                '#!void))
                             (_%$%K253587253689%_
                              (lambda (_%body253598%_ _%tag253599%_)
                                (let ((_%$e253601%_ _%tag253599%_))
                                  (if (eq? 'datum _%$e253601%_)
                                      (let ()
                                        (declare (not safe))
                                        (gx#core-list 'quote _%body253598%_))
                                      (if (eq? 'term _%$e253601%_)
                                          (let ((_%id253604%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-local-unwrap
                                                    _%body253598%_))))
                                            (if (##structure-direct-instance-of?
                                                 _%id253604%_
                                                 'gx#identifier-wrap::t)
                                                (let ((_%marks253607%_
                                                       (##unchecked-structure-ref
                                                        _%id253604%_
                                                        '3
                                                        '#f
                                                        '#f)))
                                                  (if (null? _%marks253607%_)
                                                      (let ((__tmp253897
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'quote _%body253598%_))))
                (declare (not safe))
                (gx#core-list 'datum->syntax '#f __tmp253897))
              (let ((__tmp253899
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote-syntax _%body253598%_)))
                    (__tmp253898
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote _%body253598%_))))
                (declare (not safe))
                (gx#core-list
                 'datum->syntax
                 __tmp253899
                 __tmp253898
                 '#f
                 '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (##structure-direct-instance-of?
                                                     _%id253604%_
                                                     'gx#syntax-quote::t)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'quote-syntax
                                                       _%body253598%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%BUG253575%_
                                                       _%e253582%_)))))
                                          (if (eq? 'pattern _%$e253601%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%local-pattern-e253576%_
                                                 _%body253598%_))
                                              (if (eq? 'ref _%$e253601%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%getvar253577%_
                                                     _%body253598%_
                                                     _%vars253583%_))
                                                  (if (eq? 'cons _%$e253601%_)
                                                      (let ((__tmp253902
                                                             (let ((__tmp253903
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (car _%body253598%_)))
                       (declare (not safe))
                       (_%recur253580%_ __tmp253903 _%vars253583%_)))
                    (__tmp253900
                     (let ((__tmp253901 (cdr _%body253598%_)))
                       (declare (not safe))
                       (_%recur253580%_ __tmp253901 _%vars253583%_))))
                (declare (not safe))
                (gx#core-list 'cons __tmp253902 __tmp253900))
              (if (eq? 'vector _%$e253601%_)
                  (let ((__tmp253904
                         (let ()
                           (declare (not safe))
                           (_%recur253580%_ _%body253598%_ _%vars253583%_))))
                    (declare (not safe))
                    (gx#core-list 'list->vector __tmp253904))
                  (if (eq? 'box _%$e253601%_)
                      (let ((__tmp253905
                             (let ()
                               (declare (not safe))
                               (_%recur253580%_
                                _%body253598%_
                                _%vars253583%_))))
                        (declare (not safe))
                        (gx#core-list 'box __tmp253905))
                      (if (eq? 'splice _%$e253601%_)
                          (let* ((_%$%body253610253621%_ _%body253598%_)
                                 (_%$%E253612253625%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (error '"No clause matching"
                                             _%$%body253610253621%_
                                             '([depth hd iv . args])))
                                    '#!void))
                                 (_%$%K253613253663%_
                                  (lambda (_%args253628%_
                                           _%iv253629%_
                                           _%hd253630%_
                                           _%depth253631%_)
                                    (let* ((_%targets253637%_
                                            (map (lambda (_%$%g253632253634%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%getarg253578%_
                                                      _%$%g253632253634%_
                                                      _%vars253583%_)))
                                                 _%args253628%_))
                                           (_%fold-in253639%_
                                            (let ()
                                              (##fast-call
                                               gx#gentemps
                                               _%args253628%_)))
                                           (_%fold-out253641%_
                                            (let ()
                                              (##fast-call gx#genident__0)))
                                           (_%lambda-args253643%_
                                            (append _%fold-in253639%_
                                                    (cons _%fold-out253641%_
                                                          '())))
                                           (_%lambda-body253660%_
                                            (if (fx> _%depth253631%_ '1)
                                                (let ((_%r-args253651%_
                                                       (map (lambda (_%arg253645%_)
                                                              (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cdr _%arg253645%_)))
                    _%args253628%_))
              (_%r-vars253652%_
               (let ((__tmp253906
                      (lambda (_%arg253647%_ _%var253648%_ _%r253649%_)
                        (cons (cons (cdr _%arg253647%_) _%var253648%_)
                              _%r253649%_))))
                 (##fast-call
                  foldr__1
                  __tmp253906
                  _%vars253583%_
                  _%args253628%_
                  _%fold-in253639%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp253907
                                                         (cons 'splice
                                                               (cons (fx- _%depth253631%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '1)
                             (cons _%hd253630%_
                                   (cons (cons 'var _%fold-out253641%_)
                                         _%r-args253651%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%recur253580%_
                                                     __tmp253907
                                                     _%r-vars253652%_)))
                                                (let* ((_%hd-vars253658%_
                                                        (let ((__tmp253908
                                                               (lambda (_%arg253654%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%var253655%_
                                _%r253656%_)
                         (cons (cons (cdr _%arg253654%_) _%var253655%_)
                               _%r253656%_))))
                  (##fast-call
                   foldr__1
                   __tmp253908
                   _%vars253583%_
                   _%args253628%_
                   _%fold-in253639%_)))
               (__tmp253909
                (let ()
                  (declare (not safe))
                  (_%recur253580%_ _%hd253630%_ _%hd-vars253658%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (gx#core-list
                                                   'cons
                                                   __tmp253909
                                                   _%fold-out253641%_)))))
                                      (let ((__tmp253913
                                             (if (##fx> (##length
                                                         _%targets253637%_)
                                                        '1)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#core-cons*
                                                    'syntax-check-splice-targets
                                                    _%targets253637%_))
                                                 '#!void))
                                            (__tmp253910
                                             (let ((__tmp253912
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'lambda%
                                                       _%lambda-args253643%_
                                                       _%lambda-body253660%_)))
                                                   (__tmp253911
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%recur253580%_
                                                       _%iv253629%_
                                                       _%vars253583%_))))
                                               (declare (not safe))
                                               (gx#core-cons*
                                                'foldr
                                                __tmp253912
                                                __tmp253911
                                                _%targets253637%_))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'begin
                                         __tmp253913
                                         __tmp253910))))))
                            (if (pair? _%$%body253610253621%_)
                                (let ((_%$%hd253614253666%_
                                       (##car _%$%body253610253621%_))
                                      (_%$%tl253615253668%_
                                       (##cdr _%$%body253610253621%_)))
                                  (let ((_%depth253671%_ _%$%hd253614253666%_))
                                    (if (pair? _%$%tl253615253668%_)
                                        (let ((_%$%hd253616253673%_
                                               (##car _%$%tl253615253668%_))
                                              (_%$%tl253617253675%_
                                               (##cdr _%$%tl253615253668%_)))
                                          (let ((_%hd253678%_
                                                 _%$%hd253616253673%_))
                                            (if (pair? _%$%tl253617253675%_)
                                                (let ((_%$%hd253618253680%_
                                                       (##car _%$%tl253617253675%_))
                                                      (_%$%tl253619253682%_
                                                       (##cdr _%$%tl253617253675%_)))
                                                  (let* ((_%iv253685%_
                                                          _%$%hd253618253680%_)
                                                         (_%args253687%_
                                                          _%$%tl253619253682%_))
                                                    (declare (not safe))
                                                    (_%$%K253613253663%_
                                                     _%args253687%_
                                                     _%iv253685%_
                                                     _%hd253678%_
                                                     _%depth253671%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E253612253625%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E253612253625%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E253612253625%_))))
                          (if (eq? 'var _%$e253601%_)
                              _%body253598%_
                              (let ()
                                (declare (not safe))
                                (_%BUG253575%_ _%e253582%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        (if (pair? _%$%e253584253591%_)
                            (let ((_%$%hd253588253692%_
                                   (##car _%$%e253584253591%_))
                                  (_%$%tl253589253694%_
                                   (##cdr _%$%e253584253591%_)))
                              (let* ((_%tag253697%_ _%$%hd253588253692%_)
                                     (_%body253699%_ _%$%tl253589253694%_))
                                (declare (not safe))
                                (_%$%K253587253689%_
                                 _%body253699%_
                                 _%tag253697%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E253586253595%_))))))))
               (_%parse253334%_
                (lambda (_%e253375%_)
                  (letrec ((_%make-cons253377%_
                            (lambda (_%hd253565%_ _%tl253566%_)
                              (let ((_g253914_ _%hd253565%_)
                                    (_g253916_ _%tl253566%_))
                                (begin
                                  (let ((_g253915_
                                         (if (##values? _g253914_)
                                             (##values-length _g253914_)
                                             1)))
                                    (if (not (##fx= _g253915_ 2))
                                        (error "Context expects 2 values"
                                               _g253915_)))
                                  (let ((_g253917_
                                         (if (##values? _g253916_)
                                             (##values-length _g253916_)
                                             1)))
                                    (if (not (##fx= _g253917_ 2))
                                        (error "Context expects 2 values"
                                               _g253917_)))
                                  (let ((_%hd-e253568%_
                                         (##values-ref _g253914_ 0))
                                        (_%hd-vars253569%_
                                         (##values-ref _g253914_ 1)))
                                    (let ((_%tl-e253570%_
                                           (##values-ref _g253916_ 0))
                                          (_%tl-vars253571%_
                                           (##values-ref _g253916_ 1)))
                                      (values (cons 'cons
                                                    (cons _%hd-e253568%_
                                                          _%tl-e253570%_))
                                              (append _%hd-vars253569%_
                                                      _%tl-vars253571%_))))))))
                           (_%make-splice253378%_
                            (lambda (_%where253501%_
                                     _%depth253502%_
                                     _%hd253503%_
                                     _%tl253504%_)
                              (let ((_g253918_ _%hd253503%_)
                                    (_g253920_ _%tl253504%_))
                                (begin
                                  (let ((_g253919_
                                         (if (##values? _g253918_)
                                             (##values-length _g253918_)
                                             1)))
                                    (if (not (##fx= _g253919_ 2))
                                        (error "Context expects 2 values"
                                               _g253919_)))
                                  (let ((_g253921_
                                         (if (##values? _g253920_)
                                             (##values-length _g253920_)
                                             1)))
                                    (if (not (##fx= _g253921_ 2))
                                        (error "Context expects 2 values"
                                               _g253921_)))
                                  (let ((_%hd-e253506%_
                                         (##values-ref _g253918_ 0))
                                        (_%hd-vars253507%_
                                         (##values-ref _g253918_ 1)))
                                    (let ((_%tl-e253508%_
                                           (##values-ref _g253920_ 0))
                                          (_%tl-vars253509%_
                                           (##values-ref _g253920_ 1)))
                                      (let _%lp253511%_ ((_%rest253513%_
                                                          _%hd-vars253507%_)
                                                         (_%targets253514%_
                                                          '())
                                                         (_%vars253515%_
                                                          _%tl-vars253509%_))
                                        (let* ((_%$%rest253516253526%_
                                                _%rest253513%_)
                                               (_%$%else253518253534%_
                                                (lambda ()
                                                  (if (null? _%targets253514%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Misplaced ellipsis"
                                                         _%stx253331%_
                                                         _%where253501%_))
                                                      (values (cons 'splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%depth253502%_
                                  (cons _%hd-e253506%_
                                        (cons _%tl-e253508%_
                                              _%targets253514%_))))
                      _%vars253515%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%$%K253520253546%_
                                                (lambda (_%rest253537%_
                                                         _%hd-pat253538%_
                                                         _%hd-depth*253539%_)
                                                  (let ((_%hd-depth253541%_
                                                         (fx- _%hd-depth*253539%_
                                                              _%depth253502%_)))
                                                    (if (##fxpositive?
                                                         _%hd-depth253541%_)
                                                        (let ((__tmp253923
                                                               (cons (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%hd-pat253538%_)
                             _%targets253514%_))
                      (__tmp253922
                       (cons (cons _%hd-depth253541%_ _%hd-pat253538%_)
                             _%vars253515%_)))
                  (declare (not safe))
                  (_%lp253511%_ _%rest253537%_ __tmp253923 __tmp253922))
                (if (##fxzero? _%hd-depth253541%_)
                    (let ((__tmp253924
                           (cons (cons 'pattern _%hd-pat253538%_)
                                 _%targets253514%_)))
                      (declare (not safe))
                      (_%lp253511%_ _%rest253537%_ __tmp253924 _%vars253515%_))
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Too many ellipses"
                       _%stx253331%_
                       _%where253501%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rest253516253526%_)
                                              (let ((_%$%hd253521253549%_
                                                     (##car _%$%rest253516253526%_))
                                                    (_%$%tl253522253551%_
                                                     (##cdr _%$%rest253516253526%_)))
                                                (if (pair? _%$%hd253521253549%_)
                                                    (let ((_%$%hd253523253554%_
                                                           (##car _%$%hd253521253549%_))
                                                          (_%$%tl253524253556%_
                                                           (##cdr _%$%hd253521253549%_)))
                                                      (let* ((_%hd-depth*253559%_
                                                              _%$%hd253523253554%_)
                                                             (_%hd-pat253561%_
                                                              _%$%tl253524253556%_)
                                                             (_%rest253563%_
                                                              _%$%tl253522253551%_))
                                                        (declare (not safe))
                                                        (_%$%K253520253546%_
                                                         _%rest253563%_
                                                         _%hd-pat253561%_
                                                         _%hd-depth*253559%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else253518253534%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else253518253534%_)))))))))))
                           (_%recur253379%_
                            (lambda (_%e253384%_ _%is-e?253385%_)
                              (if (_%is-e?253385%_ _%e253384%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Mislpaced ellipsis"
                                     _%stx253331%_))
                                  (if (gx#syntax-local-pattern? _%e253384%_)
                                      (let* ((_%pat253389%_
                                              (let ()
                                                (##fast-call
                                                 gx#syntax-local-e__0
                                                 _%e253384%_)))
                                             (_%depth253391%_
                                              (##structure-ref
                                               _%pat253389%_
                                               '3
                                               gx#syntax-pattern::t
                                               '#f)))
                                        (if (fxpositive? _%depth253391%_)
                                            (values (cons 'ref _%pat253389%_)
                                                    (cons (cons _%depth253391%_
                                                                _%pat253389%_)
                                                          '()))
                                            (values (cons 'pattern
                                                          _%pat253389%_)
                                                    '())))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%e253384%_))
                                          (values (cons 'term _%e253384%_) '())
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%e253384%_))
                                              (let* ((_%$%e253395253402%_
                                                      _%e253384%_)
                                                     (_%$%E253397253406%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid syntax-case clause"
                                                           _%$%e253395253402%_))))
                                                     (_%$%E253396253488%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e253395253402%_))
                                                            (let ((_%$%e253398253410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e253395253402%_))))
                      (let ((_%$%hd253399253413%_ (##car _%$%e253398253410%_))
                            (_%$%tl253400253415%_ (##cdr _%$%e253398253410%_)))
                        (let* ((_%hd253418%_ _%$%hd253399253413%_)
                               (_%rest253420%_ _%$%tl253400253415%_))
                          (if (_%is-e?253385%_ _%hd253418%_)
                              (let* ((_%$%e253421253428%_ _%rest253420%_)
                                     (_%$%E253423253432%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad ellipsis syntax"
                                           _%stx253331%_
                                           _%e253384%_))))
                                     (_%$%E253422253446%_
                                      (lambda ()
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%e253421253428%_))
                                            (let ((_%$%e253424253436%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%e253421253428%_))))
                                              (let ((_%$%hd253425253439%_
                                                     (##car _%$%e253424253436%_))
                                                    (_%$%tl253426253441%_
                                                     (##cdr _%$%e253424253436%_)))
                                                (let ((_%rest253444%_
                                                       _%$%hd253425253439%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl253426253441%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%recur253379%_
                                                         _%rest253444%_
                                                         false))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E253423253432%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E253423253432%_))))))
                                (declare (not safe))
                                (_%$%E253422253446%_))
                              (let _%lp253450%_ ((_%rest253452%_
                                                  _%rest253420%_)
                                                 (_%depth253453%_ '0))
                                (let* ((_%$%e253454253461%_ _%rest253452%_)
                                       (_%$%E253456253465%_
                                        (lambda ()
                                          (if (##fxpositive? _%depth253453%_)
                                              (let ((__tmp253926
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur253379%_
                                                        _%hd253418%_
                                                        _%is-e?253385%_)))
                                                    (__tmp253925
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur253379%_
                                                        _%rest253452%_
                                                        _%is-e?253385%_))))
                                                (declare (not safe))
                                                (_%make-splice253378%_
                                                 _%e253384%_
                                                 _%depth253453%_
                                                 __tmp253926
                                                 __tmp253925))
                                              (let ((__tmp253928
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur253379%_
                                                        _%hd253418%_
                                                        _%is-e?253385%_)))
                                                    (__tmp253927
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur253379%_
                                                        _%rest253452%_
                                                        _%is-e?253385%_))))
                                                (declare (not safe))
                                                (_%make-cons253377%_
                                                 __tmp253928
                                                 __tmp253927)))))
                                       (_%$%E253455253484%_
                                        (lambda ()
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%e253454253461%_))
                                              (let ((_%$%e253457253469%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%e253454253461%_))))
                                                (let ((_%$%hd253458253472%_
                                                       (##car _%$%e253457253469%_))
                                                      (_%$%tl253459253474%_
                                                       (##cdr _%$%e253457253469%_)))
                                                  (let* ((_%rest-hd253477%_
                                                          _%$%hd253458253472%_)
                                                         (_%rest-tl253479%_
                                                          _%$%tl253459253474%_))
                                                    (if (_%is-e?253385%_
                                                         _%rest-hd253477%_)
                                                        (let ((__tmp253929
                                                               (fx+ _%depth253453%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '1)))
                  (declare (not safe))
                  (_%lp253450%_ _%rest-tl253479%_ __tmp253929))
                (if (##fxpositive? _%depth253453%_)
                    (let ((__tmp253931
                           (let ()
                             (declare (not safe))
                             (_%recur253379%_ _%hd253418%_ _%is-e?253385%_)))
                          (__tmp253930
                           (let ()
                             (declare (not safe))
                             (_%recur253379%_
                              _%rest253452%_
                              _%is-e?253385%_))))
                      (declare (not safe))
                      (_%make-splice253378%_
                       _%e253384%_
                       _%depth253453%_
                       __tmp253931
                       __tmp253930))
                    (let ((__tmp253933
                           (let ()
                             (declare (not safe))
                             (_%recur253379%_ _%hd253418%_ _%is-e?253385%_)))
                          (__tmp253932
                           (let ()
                             (declare (not safe))
                             (_%recur253379%_
                              _%rest253452%_
                              _%is-e?253385%_))))
                      (declare (not safe))
                      (_%make-cons253377%_ __tmp253933 __tmp253932)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E253456253465%_))))))
                                  (declare (not safe))
                                  (_%$%E253455253484%_)))))))
                    (let () (declare (not safe)) (_%$%E253397253406%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E253396253488%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-vector?
                                                     _%e253384%_))
                                                  (let ((_g253934_
                                                         (let ((__tmp253935
                                                                (vector->list
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-unwrap__0 _%e253384%_)))))
                   (declare (not safe))
                   (_%recur253379%_ __tmp253935 _%is-e?253385%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%e253493%_
                                                             (##values-ref
                                                              _g253934_
                                                              0))
                                                            (_%vars253494%_
                                                             (##values-ref
                                                              _g253934_
                                                              1)))
                                                        (values (cons 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%e253493%_)
                        _%vars253494%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-box?
                                                         _%e253384%_))
                                                      (let ((_g253936_
                                                             (let ((__tmp253937
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (unbox (let ()
                                     (##fast-call
                                      gx#stx-unwrap__0
                                      _%e253384%_)))))
                       (declare (not safe))
                       (_%recur253379%_ __tmp253937 _%is-e?253385%_))))
                (begin
                  #!void
                  (let ((_%e253497%_ (##values-ref _g253936_ 0))
                        (_%vars253498%_ (##values-ref _g253936_ 1)))
                    (values (cons 'box _%e253497%_) _%vars253498%_))))
              (values (cons 'datum _%e253384%_) '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ((_g253938_
                           (let ()
                             (declare (not safe))
                             (_%recur253379%_ _%e253375%_ gx#ellipsis?))))
                      (begin
                        #!void
                        (let ((_%tree253381%_ (##values-ref _g253938_ 0))
                              (_%vars253382%_ (##values-ref _g253938_ 1)))
                          (if (null? _%vars253382%_)
                              _%tree253381%_
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Missing ellipsis"
                                 _%stx253331%_
                                 _%vars253382%_))))))))))
        (let* ((_%$%e253335253345%_ _%stx253331%_)
               (_%$%E253337253349%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; expand-syntax expects a single argument"
                     _%stx253331%_))))
               (_%$%E253336253371%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e253335253345%_))
                      (let ((_%$%e253338253353%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e253335253345%_))))
                        (let ((_%$%hd253339253356%_
                               (##car _%$%e253338253353%_))
                              (_%$%tl253340253358%_
                               (##cdr _%$%e253338253353%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl253340253358%_))
                              (let ((_%$%e253341253361%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl253340253358%_))))
                                (let ((_%$%hd253342253364%_
                                       (##car _%$%e253341253361%_))
                                      (_%$%tl253343253366%_
                                       (##cdr _%$%e253341253361%_)))
                                  (let ((_%form253369%_ _%$%hd253342253364%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl253343253366%_))
                                        (let ((__tmp253940
                                               (let ((__tmp253941
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%parse253334%_
                                                         _%form253369%_))))
                                                 (declare (not safe))
                                                 (_%generate253333%_
                                                  __tmp253941)))
                                              (__tmp253939
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx253331%_))))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           __tmp253940
                                           __tmp253939))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E253337253349%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E253337253349%_)))))
                      (let () (declare (not safe)) (_%$%E253337253349%_))))))
          (declare (not safe))
          (_%$%E253336253371%_)))))
  (define gx#macro-expand-syntax-case__%
    (lambda (_%stx252576%_
             _%identifier=?252577%_
             _%unwrap-e252578%_
             _%wrap-e252579%_)
      (letrec ((_%generate-bindings252581%_
                (lambda (_%target253195%_
                         _%ids253196%_
                         _%clauses253197%_
                         _%clause-ids253198%_
                         _%E253199%_)
                  (letrec ((_%generate1253201%_
                            (lambda (_%clause253298%_
                                     _%clause-id253299%_
                                     _%E253300%_)
                              (cons (cons _%clause-id253299%_ '())
                                    (cons (let ((__tmp253943
                                                 (cons _%target253195%_ '()))
                                                (__tmp253942
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%generate-clause252583%_
                                                    _%target253195%_
                                                    _%ids253196%_
                                                    _%clause253298%_
                                                    _%E253300%_))))
                                            (declare (not safe))
                                            (gx#core-list
                                             'lambda%
                                             __tmp253943
                                             __tmp253942))
                                          '())))))
                    (let _%lp253203%_ ((_%rest253205%_ _%clauses253197%_)
                                       (_%rest-ids253206%_
                                        _%clause-ids253198%_)
                                       (_%bindings253207%_ '()))
                      (let* ((_%$%rest253208253216%_ _%rest253205%_)
                             (_%$%else253210253224%_
                              (lambda () _%bindings253207%_))
                             (_%$%K253212253286%_
                              (lambda (_%rest253227%_ _%clause253228%_)
                                (let* ((_%$%rest-ids253229253236%_
                                        _%rest-ids253206%_)
                                       (_%$%E253231253240%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%rest-ids253229253236%_
                                                   '([clause-id . rest-ids])))
                                          '#!void))
                                       (_%$%K253232253274%_
                                        (lambda (_%rest-ids253243%_
                                                 _%clause-id253244%_)
                                          (let* ((_%$%rest-ids253245253253%_
                                                  _%rest-ids253243%_)
                                                 (_%$%else253247253261%_
                                                  (lambda ()
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%generate1253201%_
                                                             _%clause253228%_
                                                             _%clause-id253244%_
                                                             _%E253199%_))
                                                          _%bindings253207%_)))
                                                 (_%$%K253249253266%_
                                                  (lambda (_%next-clause-id253264%_)
                                                    (let ((__tmp253944
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (declare (not safe))
                           (_%generate1253201%_
                            _%clause253228%_
                            _%clause-id253244%_
                            _%next-clause-id253264%_))
                         _%bindings253207%_)))
              (declare (not safe))
              (_%lp253203%_ _%rest253227%_ _%rest-ids253243%_ __tmp253944)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (pair? _%$%rest-ids253245253253%_)
                                                (let* ((_%$%hd253250253269%_
                                                        (##car _%$%rest-ids253245253253%_))
                                                       (_%next-clause-id253272%_
                                                        _%$%hd253250253269%_))
                                                  (declare (not safe))
                                                  (_%$%K253249253266%_
                                                   _%next-clause-id253272%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else253247253261%_)))))))
                                  (if (pair? _%$%rest-ids253229253236%_)
                                      (let ((_%$%hd253233253277%_
                                             (##car _%$%rest-ids253229253236%_))
                                            (_%$%tl253234253279%_
                                             (##cdr _%$%rest-ids253229253236%_)))
                                        (let* ((_%clause-id253282%_
                                                _%$%hd253233253277%_)
                                               (_%rest-ids253284%_
                                                _%$%tl253234253279%_))
                                          (declare (not safe))
                                          (_%$%K253232253274%_
                                           _%rest-ids253284%_
                                           _%clause-id253282%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E253231253240%_)))))))
                        (if (pair? _%$%rest253208253216%_)
                            (let ((_%$%hd253213253289%_
                                   (##car _%$%rest253208253216%_))
                                  (_%$%tl253214253291%_
                                   (##cdr _%$%rest253208253216%_)))
                              (let* ((_%clause253294%_ _%$%hd253213253289%_)
                                     (_%rest253296%_ _%$%tl253214253291%_))
                                (declare (not safe))
                                (_%$%K253212253286%_
                                 _%rest253296%_
                                 _%clause253294%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else253210253224%_))))))))
               (_%generate-body252582%_
                (lambda (_%bindings253155%_ _%body253156%_)
                  (let _%recur253158%_ ((_%rest253160%_ _%bindings253155%_))
                    (let* ((_%$%rest253161253169%_ _%rest253160%_)
                           (_%$%else253163253177%_ (lambda () _%body253156%_))
                           (_%$%K253165253183%_
                            (lambda (_%rest253180%_ _%hd253181%_)
                              (let ((__tmp253946 (cons _%hd253181%_ '()))
                                    (__tmp253945
                                     (let ()
                                       (declare (not safe))
                                       (_%recur253158%_ _%rest253180%_))))
                                (declare (not safe))
                                (gx#core-list
                                 'let-values
                                 __tmp253946
                                 __tmp253945)))))
                      (if (pair? _%$%rest253161253169%_)
                          (let ((_%$%hd253166253186%_
                                 (##car _%$%rest253161253169%_))
                                (_%$%tl253167253188%_
                                 (##cdr _%$%rest253161253169%_)))
                            (let* ((_%hd253191%_ _%$%hd253166253186%_)
                                   (_%rest253193%_ _%$%tl253167253188%_))
                              (declare (not safe))
                              (_%$%K253165253183%_
                               _%rest253193%_
                               _%hd253191%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else253163253177%_)))))))
               (_%generate-clause252583%_
                (lambda (_%target253018%_
                         _%ids253019%_
                         _%clause253020%_
                         _%E253021%_)
                  (letrec ((_%generate1253023%_
                            (lambda (_%hd253110%_
                                     _%fender253111%_
                                     _%body253112%_)
                              (let ((_g253947_
                                     (let ()
                                       (declare (not safe))
                                       (_%parse-clause252585%_
                                        _%hd253110%_
                                        _%ids253019%_))))
                                (begin
                                  #!void
                                  (let ((_%e253114%_
                                         (##values-ref _g253947_ 0))
                                        (_%mvars253115%_
                                         (##values-ref _g253947_ 1)))
                                    (let* ((_%pvars253117%_
                                            (map gx#syntax-local-rewrap
                                                 (let ()
                                                   (##fast-call
                                                    gx#gentemps
                                                    _%mvars253115%_))))
                                           (_%E253119%_
                                            (cons _%E253021%_
                                                  (cons _%target253018%_ '())))
                                           (_%K253152%_
                                            (let ((__tmp253948
                                                   (let ((__tmp253950
                                                          (map (lambda (_%mvar253121%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%pvar253122%_)
                         (let* ((_%$%mvar253123253130%_ _%mvar253121%_)
                                (_%$%E253125253134%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%mvar253123253130%_
                                            '([id . depth])))
                                   '#!void))
                                (_%$%K253126253140%_
                                 (lambda (_%depth253137%_ _%id253138%_)
                                   (cons _%id253138%_
                                         (cons (let ((__tmp253952
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%id253138%_)))
                                                     (__tmp253951
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%pvar253122%_))))
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'make-syntax-pattern
                                                  __tmp253952
                                                  __tmp253951
                                                  _%depth253137%_))
                                               '())))))
                           (if (pair? _%$%mvar253123253130%_)
                               (let ((_%$%hd253127253143%_
                                      (##car _%$%mvar253123253130%_))
                                     (_%$%tl253128253145%_
                                      (##cdr _%$%mvar253123253130%_)))
                                 (let* ((_%id253148%_ _%$%hd253127253143%_)
                                        (_%depth253150%_ _%$%tl253128253145%_))
                                   (declare (not safe))
                                   (_%$%K253126253140%_
                                    _%depth253150%_
                                    _%id253148%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E253125253134%_)))))
                       _%mvars253115%_
                       _%pvars253117%_))
                 (__tmp253949
                  (if (eq? _%fender253111%_ '#t)
                      _%body253112%_
                      (let ()
                        (declare (not safe))
                        (gx#core-list
                         'if
                         _%fender253111%_
                         _%body253112%_
                         _%E253119%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (gx#core-list
                                                      'let-syntax
                                                      __tmp253950
                                                      __tmp253949))))
                                              (declare (not safe))
                                              (gx#core-list
                                               'lambda%
                                               _%pvars253117%_
                                               __tmp253948))))
                                      (declare (not safe))
                                      (_%generate-match252584%_
                                       _%hd253110%_
                                       _%target253018%_
                                       _%e253114%_
                                       _%mvars253115%_
                                       _%K253152%_
                                       _%E253119%_))))))))
                    (let* ((_%$%e253024253044%_ _%clause253020%_)
                           (_%$%E253033253048%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid syntax-case clause"
                                 _%$%e253024253044%_))))
                           (_%$%E253026253082%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e253024253044%_))
                                  (let ((_%$%e253034253052%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e253024253044%_))))
                                    (let ((_%$%hd253035253055%_
                                           (##car _%$%e253034253052%_))
                                          (_%$%tl253036253057%_
                                           (##cdr _%$%e253034253052%_)))
                                      (let ((_%hd253060%_
                                             _%$%hd253035253055%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl253036253057%_))
                                            (let ((_%$%e253037253062%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl253036253057%_))))
                                              (let ((_%$%hd253038253065%_
                                                     (##car _%$%e253037253062%_))
                                                    (_%$%tl253039253067%_
                                                     (##cdr _%$%e253037253062%_)))
                                                (let ((_%fender253070%_
                                                       _%$%hd253038253065%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl253039253067%_))
                                                      (let ((_%$%e253040253072%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl253039253067%_))))
                                                        (let ((_%$%hd253041253075%_
                                                               (##car _%$%e253040253072%_))
                                                              (_%$%tl253042253077%_
                                                               (##cdr _%$%e253040253072%_)))
                                                          (let ((_%body253080%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd253041253075%_))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl253042253077%_))
                        (let ()
                          (declare (not safe))
                          (_%generate1253023%_
                           _%hd253060%_
                           _%fender253070%_
                           _%body253080%_))
                        (let () (declare (not safe)) (_%$%E253033253048%_))))))
              (let () (declare (not safe)) (_%$%E253033253048%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E253033253048%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E253033253048%_)))))
                           (_%$%E253025253106%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e253024253044%_))
                                  (let ((_%$%e253027253086%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e253024253044%_))))
                                    (let ((_%$%hd253028253089%_
                                           (##car _%$%e253027253086%_))
                                          (_%$%tl253029253091%_
                                           (##cdr _%$%e253027253086%_)))
                                      (let ((_%hd253094%_
                                             _%$%hd253028253089%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl253029253091%_))
                                            (let ((_%$%e253030253096%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl253029253091%_))))
                                              (let ((_%$%hd253031253099%_
                                                     (##car _%$%e253030253096%_))
                                                    (_%$%tl253032253101%_
                                                     (##cdr _%$%e253030253096%_)))
                                                (let ((_%body253104%_
                                                       _%$%hd253031253099%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl253032253101%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate1253023%_
                                                         _%hd253094%_
                                                         '#t
                                                         _%body253104%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E253026253082%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E253026253082%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E253026253082%_))))))
                      (declare (not safe))
                      (_%$%E253025253106%_)))))
               (_%generate-match252584%_
                (lambda (_%where252763%_
                         _%target252764%_
                         _%hd252765%_
                         _%mvars252766%_
                         _%K252767%_
                         _%E252768%_)
                  (letrec ((_%BUG252770%_
                            (lambda (_%q253016%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax-case; generate"
                                       _%stx252576%_
                                       _%hd252765%_
                                       _%q253016%_))))
                           (_%recur252771%_
                            (lambda (_%e252865%_
                                     _%vars252866%_
                                     _%target252867%_
                                     _%E252868%_
                                     _%k252869%_)
                              (let* ((_%$%e252870252877%_ _%e252865%_)
                                     (_%$%E252872252881%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%e252870252877%_
                                                 '([tag . body])))
                                        '#!void))
                                     (_%$%K252873253004%_
                                      (lambda (_%body252884%_ _%tag252885%_)
                                        (let ((_%$e252887%_ _%tag252885%_))
                                          (if (eq? 'any _%$e252887%_)
                                              (_%k252869%_ _%vars252866%_)
                                              (if (eq? 'id _%$e252887%_)
                                                  (let ((__tmp253957
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#core-list
                                                            'identifier?
                                                            _%target252867%_)))
                                                        (__tmp253953
                                                         (let ((__tmp253955
                                                                (let ((__tmp253956
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%wrap-e252579%_
                                  _%body252884%_))))
                          (declare (not safe))
                          (gx#core-list
                           _%identifier=?252577%_
                           __tmp253956
                           _%target252867%_)))
                       (__tmp253954 (_%k252869%_ _%vars252866%_)))
                   (declare (not safe))
                   (gx#core-list 'if __tmp253955 __tmp253954 _%E252868%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (gx#core-list
                                                     'if
                                                     __tmp253957
                                                     __tmp253953
                                                     _%E252868%_))
                                                  (if (eq? 'var _%$e252887%_)
                                                      (_%k252869%_
                                                       (cons (cons _%body252884%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%target252867%_)
                     _%vars252866%_))
              (if (eq? 'cons _%$e252887%_)
                  (let ((_%$e252890%_ (let () (##fast-call gx#genident__1 'e)))
                        (_%$hd252891%_
                         (let () (##fast-call gx#genident__1 'hd)))
                        (_%$tl252892%_
                         (let () (##fast-call gx#genident__1 'tl))))
                    (let ((__tmp253964
                           (let ()
                             (declare (not safe))
                             (gx#core-list 'stx-pair? _%target252867%_)))
                          (__tmp253958
                           (let ((__tmp253963
                                  (cons (cons (cons _%$e252890%_ '())
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       _%unwrap-e252578%_
                                                       _%target252867%_))
                                                    '()))
                                        '()))
                                 (__tmp253959
                                  (let ((__tmp253962
                                         (cons (cons (cons _%$hd252891%_ '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#core-list
                                                              '##car
                                                              _%$e252890%_))
                                                           '()))
                                               (cons (cons (cons _%$tl252892%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons (let ()
                           (declare (not safe))
                           (gx#core-list '##cdr _%$e252890%_))
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                        (__tmp253960
                                         (let* ((_%$%body252893252900%_
                                                 _%body252884%_)
                                                (_%$%E252895252904%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (error '"No clause matching"
                                                            _%$%body252893252900%_
                                                            '([hd . tl])))
                                                   '#!void))
                                                (_%$%K252896252912%_
                                                 (lambda (_%tl252907%_
                                                          _%hd252908%_)
                                                   (let ((__tmp253961
                                                          (lambda (_%vars252910%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%recur252771%_
                                                               _%tl252907%_
                                                               _%vars252910%_
                                                               _%$tl252892%_
                                                               _%E252868%_
                                                               _%k252869%_)))))
                                                     (declare (not safe))
                                                     (_%recur252771%_
                                                      _%hd252908%_
                                                      _%vars252866%_
                                                      _%$hd252891%_
                                                      _%E252868%_
                                                      __tmp253961)))))
                                           (if (pair? _%$%body252893252900%_)
                                               (let ((_%$%hd252897252915%_
                                                      (##car _%$%body252893252900%_))
                                                     (_%$%tl252898252917%_
                                                      (##cdr _%$%body252893252900%_)))
                                                 (let* ((_%hd252920%_
                                                         _%$%hd252897252915%_)
                                                        (_%tl252922%_
                                                         _%$%tl252898252917%_))
                                                   (declare (not safe))
                                                   (_%$%K252896252912%_
                                                    _%tl252922%_
                                                    _%hd252920%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E252895252904%_))))))
                                    (declare (not safe))
                                    (gx#core-list
                                     'let-values
                                     __tmp253962
                                     __tmp253960))))
                             (declare (not safe))
                             (gx#core-list
                              'let-values
                              __tmp253963
                              __tmp253959))))
                      (declare (not safe))
                      (gx#core-list 'if __tmp253964 __tmp253958 _%E252868%_)))
                  (if (eq? 'splice _%$e252887%_)
                      (let* ((_%$%body252923252930%_ _%body252884%_)
                             (_%$%E252925252934%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%body252923252930%_
                                         '([hd . tl])))
                                '#!void))
                             (_%$%K252926252986%_
                              (lambda (_%tl252937%_ _%hd252938%_)
                                (let* ((_%rlen252940%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-rlen252772%_
                                           _%tl252937%_)))
                                       (_%$target252942%_
                                        (let ()
                                          (##fast-call
                                           gx#genident__1
                                           'target)))
                                       (_%$hd252944%_
                                        (let ()
                                          (##fast-call gx#genident__1 'hd)))
                                       (_%$tl252946%_
                                        (let ()
                                          (##fast-call gx#genident__1 'tl)))
                                       (_%$lp252948%_
                                        (let ()
                                          (##fast-call gx#genident__1 'loop)))
                                       (_%$lp-e252950%_
                                        (let ()
                                          (##fast-call gx#genident__1 'e)))
                                       (_%$lp-hd252952%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-hd)))
                                       (_%$lp-tl252954%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-tl)))
                                       (_%svars252956%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-vars252773%_
                                           _%hd252938%_)))
                                       (_%lvars252958%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars252956%_)))
                                       (_%tlvars252960%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars252956%_)))
                                       (_%linit252964%_
                                        (map (lambda (_%var252962%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list 'quote '())))
                                             _%lvars252958%_)))
                                  (letrec ((_%make-loop252967%_
                                            (lambda (_%vars252971%_)
                                              (let ((__tmp253966
                                                     (cons (cons (cons _%$lp252948%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (let ((__tmp253981
                                      (cons _%$hd252944%_ _%lvars252958%_))
                                     (__tmp253967
                                      (let ((__tmp253980
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair?
                                                _%$hd252944%_)))
                                            (__tmp253972
                                             (let ((__tmp253979
                                                    (cons (cons (cons _%$lp-e252950%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons (let ()
                                (declare (not safe))
                                (gx#core-list
                                 _%unwrap-e252578%_
                                 _%$hd252944%_))
                              '()))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp253973
                                                    (let ((__tmp253978
                                                           (cons (cons (cons _%$lp-hd252952%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '())
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#core-list '##car _%$lp-e252950%_))
                                     '()))
                         (cons (cons (cons _%$lp-tl252954%_ '())
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              '##cdr
                                              _%$lp-e252950%_))
                                           '()))
                               '())))
                  (__tmp253974
                   (let ((__tmp253975
                          (lambda (_%hdvars252973%_)
                            (cons _%$lp252948%_
                                  (cons _%$lp-tl252954%_
                                        (map (lambda (_%svar252975%_
                                                      _%lvar252976%_)
                                               (let ((__tmp253976
                                                      (let ((__tmp253977
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%BUG252770%_ _%svar252975%_)))))
                (##fast-call
                 agetq/else
                 _%svar252975%_
                 _%hdvars252973%_
                 __tmp253977))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'cons
                                                  __tmp253976
                                                  _%lvar252976%_)))
                                             _%svars252956%_
                                             _%lvars252958%_))))))
                     (declare (not safe))
                     (_%recur252771%_
                      _%hd252938%_
                      '()
                      _%$lp-hd252952%_
                      _%E252868%_
                      __tmp253975))))
              (declare (not safe))
              (gx#core-list 'let-values __tmp253978 __tmp253974))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp253979
                                                __tmp253973)))
                                            (__tmp253968
                                             (let ((__tmp253971
                                                    (map (lambda (_%lvar252979%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%tlvar252980%_)
                   (cons (cons _%tlvar252980%_ '())
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#core-list 'reverse _%lvar252979%_))
                               '())))
                 _%lvars252958%_
                 _%tlvars252960%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp253969
                                                    (_%k252869%_
                                                     (let ((__tmp253970
                                                            (lambda (_%svar252982%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%tlvar252983%_
                             _%r252984%_)
                      (cons (cons _%svar252982%_ _%tlvar252983%_)
                            _%r252984%_))))
               (##fast-call
                foldl__1
                __tmp253970
                _%vars252971%_
                _%svars252956%_
                _%tlvars252960%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp253971
                                                __tmp253969))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp253980
                                         __tmp253972
                                         __tmp253968))))
                                 (declare (not safe))
                                 (gx#core-list
                                  'lambda%
                                  __tmp253981
                                  __tmp253967))
                               '()))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp253965
                                                     (cons _%$lp252948%_
                                                           (cons _%$target252942%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%linit252964%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (gx#core-list
                                                 'letrec-values
                                                 __tmp253966
                                                 __tmp253965)))))
                                    (let ((_%body252969%_
                                           (let ((__tmp253983
                                                  (cons (cons (cons _%$target252942%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tl252946%_ '()))
                      (cons (let ()
                              (declare (not safe))
                              (gx#core-list
                               'syntax-split-splice
                               _%target252867%_
                               _%rlen252940%_))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp253982
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur252771%_
                                                     _%tl252937%_
                                                     _%vars252866%_
                                                     _%$tl252946%_
                                                     _%E252868%_
                                                     _%make-loop252967%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp253983
                                              __tmp253982))))
                                      (let ((__tmp253987
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair/null?
                                                _%target252867%_)))
                                            (__tmp253984
                                             (if (zero? _%rlen252940%_)
                                                 _%body252969%_
                                                 (let ((__tmp253985
                                                        (let ((__tmp253986
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#core-list 'stx-length _%target252867%_))))
                  (declare (not safe))
                  (gx#core-list 'fx>= __tmp253986 _%rlen252940%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (gx#core-list
                                                    'if
                                                    __tmp253985
                                                    _%body252969%_
                                                    _%E252868%_)))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp253987
                                         __tmp253984
                                         _%E252868%_))))))))
                        (if (pair? _%$%body252923252930%_)
                            (let ((_%$%hd252927252989%_
                                   (##car _%$%body252923252930%_))
                                  (_%$%tl252928252991%_
                                   (##cdr _%$%body252923252930%_)))
                              (let* ((_%hd252994%_ _%$%hd252927252989%_)
                                     (_%tl252996%_ _%$%tl252928252991%_))
                                (declare (not safe))
                                (_%$%K252926252986%_
                                 _%tl252996%_
                                 _%hd252994%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E252925252934%_))))
                      (if (eq? 'null _%$e252887%_)
                          (let ((__tmp253989
                                 (let ()
                                   (declare (not safe))
                                   (gx#core-list 'stx-null? _%target252867%_)))
                                (__tmp253988 (_%k252869%_ _%vars252866%_)))
                            (declare (not safe))
                            (gx#core-list
                             'if
                             __tmp253989
                             __tmp253988
                             _%E252868%_))
                          (if (eq? 'vector _%$e252887%_)
                              (let ((_%$e252998%_
                                     (let () (##fast-call gx#genident__1 'e))))
                                (let ((__tmp253994
                                       (let ()
                                         (declare (not safe))
                                         (gx#core-list
                                          'stx-vector?
                                          _%target252867%_)))
                                      (__tmp253990
                                       (let ((__tmp253992
                                              (cons (cons (cons _%$e252998%_
                                                                '())
                                                          (cons (let ((__tmp253993
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%unwrap-e252578%_
                                  _%target252867%_))))
                          (declare (not safe))
                          (gx#core-list 'vector->list __tmp253993))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                             (__tmp253991
                                              (let ()
                                                (declare (not safe))
                                                (_%recur252771%_
                                                 _%body252884%_
                                                 _%vars252866%_
                                                 _%$e252998%_
                                                 _%E252868%_
                                                 _%k252869%_))))
                                         (declare (not safe))
                                         (gx#core-list
                                          'let-values
                                          __tmp253992
                                          __tmp253991))))
                                  (declare (not safe))
                                  (gx#core-list
                                   'if
                                   __tmp253994
                                   __tmp253990
                                   _%E252868%_)))
                              (if (eq? 'box _%$e252887%_)
                                  (let ((_%$e253000%_
                                         (let ()
                                           (##fast-call gx#genident__1 'e))))
                                    (let ((__tmp253999
                                           (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              'stx-box?
                                              _%target252867%_)))
                                          (__tmp253995
                                           (let ((__tmp253997
                                                  (cons (cons (cons _%$e253000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons (let ((__tmp253998
                                   (let ()
                                     (declare (not safe))
                                     (gx#core-list
                                      _%unwrap-e252578%_
                                      _%target252867%_))))
                              (declare (not safe))
                              (gx#core-list 'unbox __tmp253998))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp253996
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur252771%_
                                                     _%body252884%_
                                                     _%vars252866%_
                                                     _%$e253000%_
                                                     _%E252868%_
                                                     _%k252869%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp253997
                                              __tmp253996))))
                                      (declare (not safe))
                                      (gx#core-list
                                       'if
                                       __tmp253999
                                       __tmp253995
                                       _%E252868%_)))
                                  (if (eq? 'datum _%$e252887%_)
                                      (let ((_%$e253002%_
                                             (let ()
                                               (##fast-call
                                                gx#genident__1
                                                'e))))
                                        (let ((__tmp254005
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'stx-datum?
                                                  _%target252867%_)))
                                              (__tmp254000
                                               (let ((__tmp254004
                                                      (cons (cons (cons _%$e253002%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#core-list 'stx-e _%target252867%_))
                                '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp254001
                                                      (let ((__tmp254003
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'equal? _%$e253002%_ _%body252884%_)))
                    (__tmp254002 (_%k252869%_ _%vars252866%_)))
                (declare (not safe))
                (gx#core-list 'if __tmp254003 __tmp254002 _%E252868%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'let-values
                                                  __tmp254004
                                                  __tmp254001))))
                                          (declare (not safe))
                                          (gx#core-list
                                           'if
                                           __tmp254005
                                           __tmp254000
                                           _%E252868%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%BUG252770%_
                                         _%e252865%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (if (pair? _%$%e252870252877%_)
                                    (let ((_%$%hd252874253007%_
                                           (##car _%$%e252870252877%_))
                                          (_%$%tl252875253009%_
                                           (##cdr _%$%e252870252877%_)))
                                      (let* ((_%tag253012%_
                                              _%$%hd252874253007%_)
                                             (_%body253014%_
                                              _%$%tl252875253009%_))
                                        (declare (not safe))
                                        (_%$%K252873253004%_
                                         _%body253014%_
                                         _%tag253012%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E252872252881%_))))))
                           (_%splice-rlen252772%_
                            (lambda (_%e252827%_)
                              (let _%lp252829%_ ((_%e252831%_ _%e252827%_)
                                                 (_%n252832%_ '0))
                                (let* ((_%$%e252833252840%_ _%e252831%_)
                                       (_%$%E252835252844%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e252833252840%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K252836252853%_
                                        (lambda (_%body252847%_ _%tag252848%_)
                                          (let ((_%$e252850%_ _%tag252848%_))
                                            (if (eq? 'splice _%$e252850%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Ambiguous pattern"
                                                   _%stx252576%_
                                                   _%where252763%_))
                                                (if (eq? 'cons _%$e252850%_)
                                                    (let ((__tmp254007
                                                           (cdr _%body252847%_))
                                                          (__tmp254006
                                                           (fx+ _%n252832%_
                                                                '1)))
                                                      (declare (not safe))
                                                      (_%lp252829%_
                                                       __tmp254007
                                                       __tmp254006))
                                                    _%n252832%_))))))
                                  (if (pair? _%$%e252833252840%_)
                                      (let ((_%$%hd252837252856%_
                                             (##car _%$%e252833252840%_))
                                            (_%$%tl252838252858%_
                                             (##cdr _%$%e252833252840%_)))
                                        (let* ((_%tag252861%_
                                                _%$%hd252837252856%_)
                                               (_%body252863%_
                                                _%$%tl252838252858%_))
                                          (declare (not safe))
                                          (_%$%K252836252853%_
                                           _%body252863%_
                                           _%tag252861%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E252835252844%_)))))))
                           (_%splice-vars252773%_
                            (lambda (_%e252783%_)
                              (let _%recur252785%_ ((_%e252787%_ _%e252783%_)
                                                    (_%vars252788%_ '()))
                                (let* ((_%$%e252789252796%_ _%e252787%_)
                                       (_%$%E252791252800%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e252789252796%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K252792252815%_
                                        (lambda (_%body252803%_ _%tag252804%_)
                                          (let ((_%$e252806%_ _%tag252804%_))
                                            (if (eq? 'var _%$e252806%_)
                                                (cons _%body252803%_
                                                      _%vars252788%_)
                                                (if (or (eq? 'cons
                                                             _%$e252806%_)
                                                        (eq? 'splice
                                                             _%$e252806%_))
                                                    (let ((__tmp254010
                                                           (cdr _%body252803%_))
                                                          (__tmp254008
                                                           (let ((__tmp254009
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (car _%body252803%_)))
                     (declare (not safe))
                     (_%recur252785%_ __tmp254009 _%vars252788%_))))
              (declare (not safe))
              (_%recur252785%_ __tmp254010 __tmp254008))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (or (eq? 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e252806%_)
                    (eq? 'box _%$e252806%_))
                (let ()
                  (declare (not safe))
                  (_%recur252785%_ _%body252803%_ _%vars252788%_))
                _%vars252788%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (if (pair? _%$%e252789252796%_)
                                      (let ((_%$%hd252793252818%_
                                             (##car _%$%e252789252796%_))
                                            (_%$%tl252794252820%_
                                             (##cdr _%$%e252789252796%_)))
                                        (let* ((_%tag252823%_
                                                _%$%hd252793252818%_)
                                               (_%body252825%_
                                                _%$%tl252794252820%_))
                                          (declare (not safe))
                                          (_%$%K252792252815%_
                                           _%body252825%_
                                           _%tag252823%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E252791252800%_)))))))
                           (_%make-body252774%_
                            (lambda (_%vars252776%_)
                              (cons _%K252767%_
                                    (map (lambda (_%mvar252778%_)
                                           (let* ((_%id252780%_
                                                   (car _%mvar252778%_))
                                                  (__tmp254011
                                                   (lambda ()
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%BUG252770%_
                                                        _%id252780%_)))))
                                             (##fast-call
                                              agetq/else
                                              _%id252780%_
                                              _%vars252776%_
                                              __tmp254011)))
                                         _%mvars252766%_)))))
                    (let ()
                      (declare (not safe))
                      (_%recur252771%_
                       _%hd252765%_
                       '()
                       _%target252764%_
                       _%E252768%_
                       _%make-body252774%_)))))
               (_%parse-clause252585%_
                (lambda (_%hd252657%_ _%ids252658%_)
                  (let _%recur252660%_ ((_%e252662%_ _%hd252657%_)
                                        (_%vars252663%_ '())
                                        (_%depth252664%_ '0))
                    (if (let () (##fast-call gx#identifier? _%e252662%_))
                        (if (let () (##fast-call gx#underscore? _%e252662%_))
                            (values '(any) _%vars252663%_)
                            (if (let () (##fast-call gx#ellipsis? _%e252662%_))
                                (let ()
                                  (declare (not safe))
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Misplaced ellipsis"
                                   _%stx252576%_
                                   _%hd252657%_))
                                (if (let ((__tmp254012
                                           (lambda (_%id252669%_)
                                             (let ()
                                               (##fast-call
                                                gx#bound-identifier=?
                                                _%e252662%_
                                                _%id252669%_)))))
                                      (##fast-call
                                       find
                                       __tmp254012
                                       _%ids252658%_))
                                    (values (cons 'id _%e252662%_)
                                            _%vars252663%_)
                                    (if (let ((__tmp254013
                                               (lambda (_%var252672%_)
                                                 (let ((__tmp254014
                                                        (car _%var252672%_)))
                                                   (##fast-call
                                                    gx#bound-identifier=?
                                                    _%e252662%_
                                                    __tmp254014)))))
                                          (##fast-call
                                           find
                                           __tmp254013
                                           _%vars252663%_))
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Duplicate pattern variable"
                                           _%stx252576%_
                                           _%e252662%_))
                                        (values (cons 'var _%e252662%_)
                                                (cons (cons _%e252662%_
                                                            _%depth252664%_)
                                                      _%vars252663%_))))))
                        (if (let () (##fast-call gx#stx-pair? _%e252662%_))
                            (let* ((_%$%e252676252683%_ _%e252662%_)
                                   (_%$%E252678252687%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid syntax-case clause"
                                         _%$%e252676252683%_))))
                                   (_%$%E252677252748%_
                                    (lambda ()
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%e252676252683%_))
                                          (let ((_%$%e252679252691%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%e252676252683%_))))
                                            (let ((_%$%hd252680252694%_
                                                   (##car _%$%e252679252691%_))
                                                  (_%$%tl252681252696%_
                                                   (##cdr _%$%e252679252691%_)))
                                              (let* ((_%hd252699%_
                                                      _%$%hd252680252694%_)
                                                     (_%rest252701%_
                                                      _%$%tl252681252696%_)
                                                     (_%make-pair252716%_
                                                      (lambda (_%tag252703%_
                                                               _%hd252704%_
                                                               _%tl252705%_)
                                                        (let* ((_%hd-depth252707%_
                                                                (if (eq? _%tag252703%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'splice)
                            (fx+ _%depth252664%_ '1)
                            _%depth252664%_))
                       (_g254015_
                        (let ()
                          (declare (not safe))
                          (_%recur252660%_
                           _%hd252704%_
                           _%vars252663%_
                           _%hd-depth252707%_))))
                  (begin
                    #!void
                    (let ((_%hd252709%_ (##values-ref _g254015_ 0))
                          (_%vars252710%_ (##values-ref _g254015_ 1)))
                      (let ((_g254016_
                             (let ()
                               (declare (not safe))
                               (_%recur252660%_
                                _%tl252705%_
                                _%vars252710%_
                                _%depth252664%_))))
                        (begin
                          #!void
                          (let ((_%tl252712%_ (##values-ref _g254016_ 0))
                                (_%vars252713%_ (##values-ref _g254016_ 1)))
                            (values (cons _%tag252703%_
                                          (cons _%hd252709%_ _%tl252712%_))
                                    _%vars252713%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%e252717252724%_
                                                      _%rest252701%_)
                                                     (_%$%E252719252728%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%make-pair252716%_
                                                           'cons
                                                           _%hd252699%_
                                                           _%rest252701%_))))
                                                     (_%$%E252718252744%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e252717252724%_))
                                                            (let ((_%$%e252720252732%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e252717252724%_))))
                      (let ((_%$%hd252721252735%_ (##car _%$%e252720252732%_))
                            (_%$%tl252722252737%_ (##cdr _%$%e252720252732%_)))
                        (let* ((_%rest-hd252740%_ _%$%hd252721252735%_)
                               (_%rest-tl252742%_ _%$%tl252722252737%_))
                          (if (let ()
                                (##fast-call gx#ellipsis? _%rest-hd252740%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair252716%_
                                 'splice
                                 _%hd252699%_
                                 _%rest-tl252742%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair252716%_
                                 'cons
                                 _%hd252699%_
                                 _%rest252701%_))))))
                    (let () (declare (not safe)) (_%$%E252719252728%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E252718252744%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E252678252687%_))))))
                              (declare (not safe))
                              (_%$%E252677252748%_))
                            (if (let () (##fast-call gx#stx-null? _%e252662%_))
                                (values '(null) _%vars252663%_)
                                (if (let ()
                                      (##fast-call gx#stx-vector? _%e252662%_))
                                    (let ((_g254017_
                                           (let ((__tmp254018
                                                  (vector->list
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%e252662%_)))))
                                             (declare (not safe))
                                             (_%recur252660%_
                                              __tmp254018
                                              _%vars252663%_
                                              _%depth252664%_))))
                                      (begin
                                        #!void
                                        (let ((_%e252754%_
                                               (##values-ref _g254017_ 0))
                                              (_%vars252755%_
                                               (##values-ref _g254017_ 1)))
                                          (values (cons 'vector _%e252754%_)
                                                  _%vars252755%_))))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-box?
                                           _%e252662%_))
                                        (let ((_g254019_
                                               (let ((__tmp254020
                                                      (unbox (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%e252662%_)))))
                                                 (declare (not safe))
                                                 (_%recur252660%_
                                                  __tmp254020
                                                  _%vars252663%_
                                                  _%depth252664%_))))
                                          (begin
                                            #!void
                                            (let ((_%e252758%_
                                                   (##values-ref _g254019_ 0))
                                                  (_%vars252759%_
                                                   (##values-ref _g254019_ 1)))
                                              (values (cons 'box _%e252758%_)
                                                      _%vars252759%_))))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-datum?
                                               _%e252662%_))
                                            (values (cons 'datum
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%e252662%_)))
                                                    _%vars252663%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad pattern"
                                               _%stx252576%_
                                               _%e252662%_))))))))))))
        (let* ((_%$%e252586252599%_ _%stx252576%_)
               (_%$%E252588252603%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e252586252599%_))))
               (_%$%E252587252653%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e252586252599%_))
                      (let ((_%$%e252589252607%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e252586252599%_))))
                        (let ((_%$%hd252590252610%_
                               (##car _%$%e252589252607%_))
                              (_%$%tl252591252612%_
                               (##cdr _%$%e252589252607%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl252591252612%_))
                              (let ((_%$%e252592252615%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl252591252612%_))))
                                (let ((_%$%hd252593252618%_
                                       (##car _%$%e252592252615%_))
                                      (_%$%tl252594252620%_
                                       (##cdr _%$%e252592252615%_)))
                                  (let ((_%expr252623%_ _%$%hd252593252618%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl252594252620%_))
                                        (let ((_%$%e252595252625%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl252594252620%_))))
                                          (let ((_%$%hd252596252628%_
                                                 (##car _%$%e252595252625%_))
                                                (_%$%tl252597252630%_
                                                 (##cdr _%$%e252595252625%_)))
                                            (let* ((_%ids252633%_
                                                    _%$%hd252596252628%_)
                                                   (_%clauses252635%_
                                                    _%$%tl252597252630%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier-list?
                                                     _%ids252633%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-list?
                                                         _%clauses252635%_))
                                                      (let* ((_%ids252640%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax->list
                         _%ids252633%_)))
                     (_%clauses252642%_
                      (let () (##fast-call gx#syntax->list _%clauses252635%_)))
                     (_%clause-ids252644%_
                      (let () (##fast-call gx#gentemps _%clauses252642%_)))
                     (_%E252646%_ (let () (##fast-call gx#genident__0)))
                     (_%target252648%_ (let () (##fast-call gx#genident__0)))
                     (_%first252650%_
                      (if (null? _%clauses252642%_)
                          _%E252646%_
                          (car _%clause-ids252644%_))))
                (let ((__tmp254022
                       (let ((__tmp254023
                              (let ((__tmp254025
                                     (let ((__tmp254029
                                            (cons (cons (cons _%E252646%_ '())
                                                        (cons (let ((__tmp254031
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%target252648%_ '()))
                            (__tmp254030
                             (let ()
                               (declare (not safe))
                               (gx#core-list
                                'raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%target252648%_))))
                        (declare (not safe))
                        (gx#core-list 'lambda% __tmp254031 __tmp254030))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                           (__tmp254026
                                            (let ((__tmp254028
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%generate-bindings252581%_
                                                      _%target252648%_
                                                      _%ids252640%_
                                                      _%clauses252642%_
                                                      _%clause-ids252644%_
                                                      _%E252646%_)))
                                                  (__tmp254027
                                                   (cons _%first252650%_
                                                         (cons _%expr252623%_
                                                               '()))))
                                              (declare (not safe))
                                              (_%generate-body252582%_
                                               __tmp254028
                                               __tmp254027))))
                                       (declare (not safe))
                                       (gx#core-list
                                        'let-values
                                        __tmp254029
                                        __tmp254026)))
                                    (__tmp254024
                                     (let ()
                                       (##fast-call
                                        gx#stx-source
                                        _%stx252576%_))))
                                (##fast-call
                                 gx#stx-wrap-source
                                 __tmp254025
                                 __tmp254024))))
                         (declare (not safe))
                         (gx#core-list
                          'begin-annotation
                          '@syntax-case
                          __tmp254023)))
                      (__tmp254021
                       (let () (##fast-call gx#stx-source _%stx252576%_))))
                  (##fast-call gx#stx-wrap-source __tmp254022 __tmp254021)))
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; clauses expected"
                 _%stx252576%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad template identifier list"
                                                     _%stx252576%_
                                                     _%ids252633%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E252588252603%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E252588252603%_)))))
                      (let () (declare (not safe)) (_%$%E252588252603%_))))))
          (declare (not safe))
          (_%$%E252587252653%_)))))
  (define gx#macro-expand-syntax-case__0
    (lambda (_%stx253305%_)
      (let* ((_%identifier=?253307%_ 'free-identifier=?)
             (_%unwrap-e253309%_ 'syntax-e)
             (_%wrap-e253311%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx253305%_
         _%identifier=?253307%_
         _%unwrap-e253309%_
         _%wrap-e253311%_))))
  (define gx#macro-expand-syntax-case__1
    (lambda (_%stx253313%_ _%identifier=?253314%_)
      (let* ((_%unwrap-e253316%_ 'syntax-e) (_%wrap-e253318%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx253313%_
         _%identifier=?253314%_
         _%unwrap-e253316%_
         _%wrap-e253318%_))))
  (define gx#macro-expand-syntax-case__2
    (lambda (_%stx253320%_ _%identifier=?253321%_ _%unwrap-e253322%_)
      (let ((_%wrap-e253324%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx253320%_
         _%identifier=?253321%_
         _%unwrap-e253322%_
         _%wrap-e253324%_))))
  (define gx#macro-expand-syntax-case
    (lambda (_g254032_
             #!optional
             (_g254033_ '#!missing-argument)
             (_g254034_ '#!missing-argument)
             (_g254035_ '#!missing-argument))
      (cond ((##eq? _g254033_ '#!missing-argument)
             (gx#macro-expand-syntax-case__0 _g254032_))
            ((##eq? _g254034_ '#!missing-argument)
             (gx#macro-expand-syntax-case__1 _g254032_ _g254033_))
            ((##eq? _g254035_ '#!missing-argument)
             (gx#macro-expand-syntax-case__2 _g254032_ _g254033_ _g254034_))
            (else
             (gx#macro-expand-syntax-case__%
              _g254032_
              _g254033_
              _g254034_
              _g254035_)))))
  (define gx#syntax-local-pattern?
    (lambda (_%stx252573%_)
      (if (let () (##fast-call gx#identifier? _%stx252573%_))
          (##structure-instance-of?
           (let () (##fast-call gx#syntax-local-e__% _%stx252573%_ false))
           'gx#syntax-pattern::t)
          '#f)))
  (define gx#syntax-check-splice-targets
    (lambda (_%hd252531%_ . _%rest252532%_)
      (let ((_%len252534%_ (length _%hd252531%_)))
        (let _%lp252536%_ ((_%rest252538%_ _%rest252532%_))
          (let* ((_%$%rest252539252547%_ _%rest252538%_)
                 (_%$%else252541252555%_ (lambda () '#!void))
                 (_%$%K252543252561%_
                  (lambda (_%rest252558%_ _%hd252559%_)
                    (if (##fx= _%len252534%_ (length _%hd252559%_))
                        (let ()
                          (declare (not safe))
                          (_%lp252536%_ _%rest252558%_))
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Splice length mismatch"
                           _%hd252559%_))))))
            (if (pair? _%$%rest252539252547%_)
                (let ((_%$%hd252544252564%_ (##car _%$%rest252539252547%_))
                      (_%$%tl252545252566%_ (##cdr _%$%rest252539252547%_)))
                  (let* ((_%hd252569%_ _%$%hd252544252564%_)
                         (_%rest252571%_ _%$%tl252545252566%_))
                    (declare (not safe))
                    (_%$%K252543252561%_ _%rest252571%_ _%hd252569%_)))
                '#!void))))))
  (define gx#syntax-split-splice
    (lambda (_%stx252481%_ _%n252482%_)
      (let _%lp252484%_ ((_%rest252487%_ _%stx252481%_) (_%r252489%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest252487%_))
            (let* ((_%$%g252491252498%_
                    (let () (##fast-call gx#syntax-e _%rest252487%_)))
                   (_%$%E252493252502%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g252491252498%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K252494252509%_
                    (lambda (_%rest252505%_ _%hd252506%_)
                      (let ((__tmp254036 (cons _%hd252506%_ _%r252489%_)))
                        (declare (not safe))
                        (_%lp252484%_ _%rest252505%_ __tmp254036)))))
              (if (pair? _%$%g252491252498%_)
                  (let ((_%$%hd252495252512%_ (##car _%$%g252491252498%_))
                        (_%$%tl252496252514%_ (##cdr _%$%g252491252498%_)))
                    (let* ((_%hd252517%_ _%$%hd252495252512%_)
                           (_%rest252519%_ _%$%tl252496252514%_))
                      (declare (not safe))
                      (_%$%K252494252509%_ _%rest252519%_ _%hd252517%_)))
                  (let () (declare (not safe)) (_%$%E252493252502%_))))
            (let _%lp252521%_ ((_%n252523%_ _%n252482%_)
                               (_%l252524%_ _%r252489%_)
                               (_%r252526%_ _%rest252487%_))
              (if (null? _%l252524%_)
                  (values _%l252524%_ _%r252526%_)
                  (if (fxpositive? _%n252523%_)
                      (let ((__tmp254039 (fx- _%n252523%_ '1))
                            (__tmp254038 (cdr _%l252524%_))
                            (__tmp254037 (cons (car _%l252524%_) _%r252526%_)))
                        (declare (not safe))
                        (_%lp252521%_ __tmp254039 __tmp254038 __tmp254037))
                      (values (reverse! _%l252524%_) _%r252526%_))))))))
  (define gx#syntax-split-splice->vector
    (lambda (_%stx252431%_ _%n252432%_)
      (let _%lp252434%_ ((_%rest252437%_ _%stx252431%_) (_%r252439%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest252437%_))
            (let* ((_%$%g252441252448%_
                    (let () (##fast-call gx#syntax-e _%rest252437%_)))
                   (_%$%E252443252452%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g252441252448%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K252444252459%_
                    (lambda (_%rest252455%_ _%hd252456%_)
                      (let ((__tmp254040 (cons _%hd252456%_ _%r252439%_)))
                        (declare (not safe))
                        (_%lp252434%_ _%rest252455%_ __tmp254040)))))
              (if (pair? _%$%g252441252448%_)
                  (let ((_%$%hd252445252462%_ (##car _%$%g252441252448%_))
                        (_%$%tl252446252464%_ (##cdr _%$%g252441252448%_)))
                    (let* ((_%hd252467%_ _%$%hd252445252462%_)
                           (_%rest252469%_ _%$%tl252446252464%_))
                      (declare (not safe))
                      (_%$%K252444252459%_ _%rest252469%_ _%hd252467%_)))
                  (let () (declare (not safe)) (_%$%E252443252452%_))))
            (let _%lp252471%_ ((_%n252473%_ _%n252432%_)
                               (_%l252474%_ _%r252439%_)
                               (_%r252476%_ _%rest252437%_))
              (if (null? _%l252474%_)
                  (vector _%l252474%_ _%r252476%_)
                  (if (fxpositive? _%n252473%_)
                      (let ((__tmp254043 (fx- _%n252473%_ '1))
                            (__tmp254042 (cdr _%l252474%_))
                            (__tmp254041 (cons (car _%l252474%_) _%r252476%_)))
                        (declare (not safe))
                        (_%lp252471%_ __tmp254043 __tmp254042 __tmp254041))
                      (vector (reverse! _%l252474%_) _%r252476%_)))))))))
