(declare (block) (standard-bindings) (extended-bindings))
(begin
  (let ((__tmp258780
         (let ((__obj258777
                (##structure gx#top-context::t '#f '#f '#f '#f '#f)))
           (let () (##fast-call gx#top-context:::init!__0 __obj258777))
           __obj258777)))
    (declare (not safe))
    (gx#current-expander-context __tmp258780))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-import gx#core-import-module))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-eval gx#core-eval-module))
  (let () (declare (not safe)) (gx#current-expander-compile bootstrap-compile))
  (let () (declare (not safe)) (gx#current-expander-eval ##eval))
  (let ((__tmp258781
         (let ((__obj258778
                (##structure
                 gx#prelude-context::t
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f)))
           (let () (##fast-call gx#prelude-context:::init!__0 __obj258778 '#f))
           __obj258778)))
    (##fast-call gx#core-bind-root-syntax!__% ':<root> __tmp258781 '#t))
  (define __load-expander-promise
    (let ((__tmp258782 (lambda () (__load-gxi))))
      (##fast-call make-atomic-promise __tmp258782)))
  (define gerbil-load-expander!
    (lambda ()
      (if __runtime-initialized
          '#!void
          (let ()
            (declare (not safe))
            (error '"runtime has not been initialized")))
      (force __load-expander-promise)))
  (define __load-gxi
    (lambda ()
      (letrec* ((_%+readtable+258753%_ __*readtable*))
        (let* ((_%core258757%_
                (let () (##fast-call gx#import-module__0 ':gerbil/core)))
               (_%pre258759%_
                (let ((__obj258779
                       (##structure
                        gx#prelude-context::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (let ()
                    (##fast-call
                     gx#prelude-context:::init!__0
                     __obj258779
                     _%core258757%_))
                  __obj258779)))
          (let ()
            (declare (not safe))
            (gx#current-expander-module-prelude _%pre258759%_))
          (let ()
            (##fast-call
             gx#core-bind-root-syntax!__%
             ':<core>
             _%pre258759%_
             '#t))
          (let () (##fast-call gx#eval-syntax__0 '(import :gerbil/core))))
        (let ((__tmp258783
               (lambda (_%src258764%_)
                 (##eval (cons '__noexpand: _%src258764%_)))))
          (declare (not safe))
          (gx#current-expander-eval __tmp258783))
        (##expand-source-set! __expand-source)
        (##macro-descr-set! __macro-descr)
        (##main-readtable-set! __*readtable*)
        (for-each
         (lambda (_%port258766%_)
           (input-port-readtable-set! _%port258766%_ _%+readtable+258753%_))
         (list ##stdin-port ##console-port))
        (for-each
         (lambda (_%port258768%_)
           (output-port-readtable-set!
            _%port258768%_
            (readtable-sharing-allowed?-set
             (output-port-readtable _%port258768%_)
             '#t)))
         (list ##stdout-port ##console-port)))))
  (define __expand-source
    (lambda (_%src258734%_)
      (letrec ((_%expand258736%_
                (lambda (_%src258750%_)
                  ((let () (declare (not safe)) (gx#current-expander-compile))
                   (let ((__tmp258784 (__source->syntax _%src258750%_)))
                     (##fast-call gx#core-expand__0 __tmp258784)))))
               (_%no-expand258737%_
                (lambda (_%src258743%_)
                  (if (let () (declare (not safe)) (__scheme-source))
                      _%src258743%_
                      (if (##source? _%src258743%_)
                          (let ((_%code258747%_ (##source-code _%src258743%_)))
                            (if (pair? _%code258747%_)
                                (if (eq? '__noexpand: (##car _%code258747%_))
                                    (##cdr _%code258747%_)
                                    '#f)
                                '#f))
                          '#f)))))
        (let ((_%$e258739%_
               (let ()
                 (declare (not safe))
                 (_%no-expand258737%_ _%src258734%_))))
          (if _%$e258739%_
              _%$e258739%_
              (let ()
                (declare (not safe))
                (_%expand258736%_ _%src258734%_)))))))
  (define __macro-descr
    (lambda (_%src258720%_ _%def-syntax?258721%_)
      (letrec ((_%fail!258723%_
                (lambda ()
                  (##raise-expression-parsing-exception
                   'ill-formed-macro-transformer
                   _%src258720%_)))
               (_%make-descr258724%_
                (lambda (_%size258728%_)
                  (let ((_%expander258731%_
                         (let ((__tmp258785
                                (lambda ()
                                  (##eval-top
                                   _%src258720%_
                                   ##interaction-cte))))
                           (##fast-call
                            call-with-parameters__1
                            __tmp258785
                            __scheme-source
                            'macro))))
                    (if (procedure? _%expander258731%_)
                        (##make-macro-descr
                         _%def-syntax?258721%_
                         _%size258728%_
                         _%expander258731%_
                         _%src258720%_)
                        (let () (declare (not safe)) (_%fail!258723%_)))))))
        (if _%def-syntax?258721%_
            (let () (declare (not safe)) (_%make-descr258724%_ '-1))
            (let ((_%code258726%_ (##source-code _%src258720%_)))
              (if (and (##pair? _%code258726%_)
                       (##memq (##source-code
                                (##sourcify
                                 (##car _%code258726%_)
                                 _%src258720%_))
                               '(##lambda lambda)))
                  (begin
                    (##shape _%src258720%_ _%src258720%_ '-3)
                    (let ((__tmp258786
                           (##form-size
                            (##sourcify
                             (##cadr _%code258726%_)
                             _%src258720%_))))
                      (declare (not safe))
                      (_%make-descr258724%_ __tmp258786)))
                  (let () (declare (not safe)) (_%fail!258723%_))))))))
  (define __source->syntax
    (lambda (_%src258709%_)
      (let _%recur258711%_ ((_%e258713%_ _%src258709%_))
        (if (##source? _%e258713%_)
            (##structure
             AST::t
             (let ((__tmp258787 (##source-code _%e258713%_)))
               (declare (not safe))
               (_%recur258711%_ __tmp258787))
             (##source-locat _%e258713%_))
            (if (pair? _%e258713%_)
                (cons (let ((__tmp258788 (##car _%e258713%_)))
                        (declare (not safe))
                        (_%recur258711%_ __tmp258788))
                      (let ((__tmp258789 (##cdr _%e258713%_)))
                        (declare (not safe))
                        (_%recur258711%_ __tmp258789)))
                (if (vector? _%e258713%_)
                    (vector-map _%recur258711%_ _%e258713%_)
                    (if (box? _%e258713%_)
                        (box (let ((__tmp258790 (unbox _%e258713%_)))
                               (declare (not safe))
                               (_%recur258711%_ __tmp258790)))
                        _%e258713%_)))))))
  (define __modstate (let () (declare (not safe)) (make-hash-table-eq)))
  (define __modstate-mx (make-mutex 'import))
  (define __modstate-cv (make-condition-variable 'import))
  (define __eval-import
    (lambda (_%in258476%_)
      (letrec* ((_%first-visit?258478%_
                 (let () (##fast-call gx#make-import-visitor)))
                (_%import1258481%_
                 (lambda (_%in258694%_ _%phi258695%_)
                   (if (##structure-direct-instance-of?
                        _%in258694%_
                        'gx#module-import::t)
                       (let ((_%iphi258698%_
                              (fx+ _%phi258695%_
                                   (##unchecked-structure-ref
                                    _%in258694%_
                                    '3
                                    '#f
                                    '#f))))
                         (if (##fxzero? _%iphi258698%_)
                             (let ((__tmp258791
                                    (##direct-structure-ref
                                     (##unchecked-structure-ref
                                      _%in258694%_
                                      '1
                                      '#f
                                      '#f)
                                     '1
                                     gx#module-export::t
                                     '#f)))
                               (declare (not safe))
                               (_%eval1258482%_ __tmp258791))
                             '#!void))
                       (if (##structure-instance-of?
                            _%in258694%_
                            'gx#module-context::t)
                           (if (fxzero? _%phi258695%_)
                               (let ()
                                 (declare (not safe))
                                 (_%eval1258482%_ _%in258694%_))
                               '#!void)
                           (if (##structure-direct-instance-of?
                                _%in258694%_
                                'gx#import-set::t)
                               (let ((_%iphi258702%_
                                      (fx+ _%phi258695%_
                                           (##unchecked-structure-ref
                                            _%in258694%_
                                            '2
                                            '#f
                                            '#f))))
                                 (if (##fxzero? _%iphi258702%_)
                                     (let ((__tmp258792
                                            (##unchecked-structure-ref
                                             _%in258694%_
                                             '1
                                             '#f
                                             '#f)))
                                       (declare (not safe))
                                       (_%eval1258482%_ __tmp258792))
                                     (if (and (##fxpositive? _%iphi258702%_)
                                              (let ((__tmp258793
                                                     (##unchecked-structure-ref
                                                      _%in258694%_
                                                      '1
                                                      '#f
                                                      '#f)))
                                                (declare (not safe))
                                                (_%first-visit?258478%_
                                                 __tmp258793
                                                 _%iphi258702%_)))
                                         (for-each
                                          (lambda (_%in258706%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%import1258481%_
                                               _%in258706%_
                                               _%iphi258702%_)))
                                          (##structure-ref
                                           (##unchecked-structure-ref
                                            _%in258694%_
                                            '1
                                            '#f
                                            '#f)
                                           '8
                                           gx#module-context::t
                                           '#f))
                                         '#!void)))
                               (let ()
                                 (declare (not safe))
                                 (error '"Unexpected import"
                                        _%in258694%_)))))))
                (_%eval1258482%_
                 (lambda (_%ctx258486%_)
                   (mutex-lock! __modstate-mx)
                   (let ((_%$e258520%_
                          (let* ((_%h258494%_ __modstate)
                                 (_%key258497%_ _%ctx258486%_)
                                 (_%key258518%_
                                  (let ((_%owner258510%_ _%h258494%_)
                                        (_%candidate258512%_ _%key258497%_))
                                    _%candidate258512%_)))
                            (##fast-call
                             __hash-get
                             _%h258494%_
                             _%key258518%_))))
                     (if _%$e258520%_
                         (let* ((_%state258524%_ _%$e258520%_)
                                (_%$e258527%_ (car _%state258524%_)))
                           (if (eq? 'forcing _%$e258527%_)
                               (begin
                                 (mutex-unlock! __modstate-mx __modstate-cv)
                                 (let ()
                                   (declare (not safe))
                                   (_%eval1258482%_ _%ctx258486%_)))
                               (if (eq? 'ready _%$e258527%_)
                                   (begin
                                     (mutex-unlock! __modstate-mx)
                                     (cadr _%state258524%_))
                                   (if (eq? 'error _%$e258527%_)
                                       (begin
                                         (mutex-unlock! __modstate-mx)
                                         (let ((__tmp258794
                                                (cadr _%state258524%_)))
                                           (##fast-call raise __tmp258794)))
                                       (begin
                                         (mutex-unlock! __modstate-mx)
                                         (let ()
                                           (declare (not safe))
                                           (error '"internal error; unexpected module state"
                                                  _%state258524%_)))))))
                         (let ()
                           (let* ((_%h258537%_ __modstate)
                                  (_%key258540%_ _%ctx258486%_)
                                  (_%value258543%_ '(forcing))
                                  (_%key258565%_
                                   (let ((_%owner258557%_ _%h258537%_)
                                         (_%candidate258559%_ _%key258540%_))
                                     _%candidate258559%_))
                                  (_%value258575%_
                                   (let ((_%owner258567%_ _%h258537%_)
                                         (_%candidate258569%_ _%value258543%_))
                                     _%candidate258569%_)))
                             (##fast-call
                              __hash-put!
                              _%h258537%_
                              _%key258565%_
                              _%value258575%_))
                           (mutex-unlock! __modstate-mx)
                           (let* ((_%handler258633%_
                                   (lambda (_%exn258582%_)
                                     (mutex-lock! __modstate-mx)
                                     (let* ((_%h258593%_ __modstate)
                                            (_%key258596%_ _%ctx258486%_)
                                            (_%value258599%_
                                             (list 'error _%exn258582%_))
                                            (_%key258621%_
                                             (let ((_%owner258613%_
                                                    _%h258593%_)
                                                   (_%candidate258615%_
                                                    _%key258596%_))
                                               _%candidate258615%_))
                                            (_%value258631%_
                                             (let ((_%owner258623%_
                                                    _%h258593%_)
                                                   (_%candidate258625%_
                                                    _%value258599%_))
                                               _%candidate258625%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h258593%_
                                        _%key258621%_
                                        _%value258631%_))
                                     (condition-variable-broadcast!
                                      __modstate-cv)
                                     (mutex-unlock! __modstate-mx)
                                     (let ()
                                       (##fast-call raise _%exn258582%_))))
                                  (_%thunk258687%_
                                   (lambda ()
                                     (let ((_%result258637%_
                                            (let ()
                                              (##fast-call
                                               gx#core-eval-module
                                               _%ctx258486%_))))
                                       (mutex-lock! __modstate-mx)
                                       (let* ((_%h258647%_ __modstate)
                                              (_%key258650%_ _%ctx258486%_)
                                              (_%value258653%_
                                               (list 'ready _%result258637%_))
                                              (_%key258675%_
                                               (let ((_%owner258667%_
                                                      _%h258647%_)
                                                     (_%candidate258669%_
                                                      _%key258650%_))
                                                 _%candidate258669%_))
                                              (_%value258685%_
                                               (let ((_%owner258677%_
                                                      _%h258647%_)
                                                     (_%candidate258679%_
                                                      _%value258653%_))
                                                 _%candidate258679%_)))
                                         (##fast-call
                                          __hash-put!
                                          _%h258647%_
                                          _%key258675%_
                                          _%value258685%_))
                                       (condition-variable-broadcast!
                                        __modstate-cv)
                                       (mutex-unlock! __modstate-mx)
                                       _%result258637%_))))
                             (##fast-call
                              __with-catch
                              _%handler258633%_
                              _%thunk258687%_))))))))
        (if (list? _%in258476%_)
            (for-each
             (lambda (_%in258484%_)
               (let ()
                 (declare (not safe))
                 (_%import1258481%_ _%in258484%_ '0)))
             _%in258476%_)
            (let ()
              (declare (not safe))
              (_%import1258481%_ _%in258476%_ '0)))))))
