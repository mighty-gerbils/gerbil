(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define Exception::t
    (let ((__tmp205753 (list)))
      (##fast-call
       make-class-type
       'Exception::t
       'Exception
       __tmp205753
       '()
       '()
       '#f)))
  (define Exception?
    (let () (##fast-call __make-class-predicate Exception::t)))
  (define make-Exception
    (lambda _%$args205678%_
      (##apply make-instance Exception::t _%$args205678%_)))
  (define StackTrace::t
    (let ((__tmp205754 (list)))
      (##fast-call
       make-class-type
       'StackTrace::t
       'StackTrace
       __tmp205754
       '(continuation)
       '((transparent: . #t))
       '#f)))
  (define StackTrace?
    (let () (##fast-call __make-class-predicate StackTrace::t)))
  (define make-StackTrace
    (lambda _%$args205675%_
      (##apply make-instance StackTrace::t _%$args205675%_)))
  (define StackTrace-continuation
    (let ()
      (##fast-call __make-class-slot-accessor StackTrace::t 'continuation)))
  (define StackTrace-continuation-set!
    (let ()
      (##fast-call __make-class-slot-mutator StackTrace::t 'continuation)))
  (define &StackTrace-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       StackTrace::t
       'continuation)))
  (define &StackTrace-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       StackTrace::t
       'continuation)))
  (define Error::t
    (let ((__tmp205755 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'Error::t
       'Error
       __tmp205755
       '(message irritants where)
       '((transparent: . #t))
       ':init!)))
  (define Error? (let () (##fast-call __make-class-predicate Error::t)))
  (define make-Error
    (lambda _%$args205672%_ (##apply make-instance Error::t _%$args205672%_)))
  (define Error-message
    (let () (##fast-call __make-class-slot-accessor Error::t 'message)))
  (define Error-irritants
    (let () (##fast-call __make-class-slot-accessor Error::t 'irritants)))
  (define Error-where
    (let () (##fast-call __make-class-slot-accessor Error::t 'where)))
  (define Error-continuation
    (let () (##fast-call __make-class-slot-accessor Error::t 'continuation)))
  (define Error-message-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'message)))
  (define Error-irritants-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'irritants)))
  (define Error-where-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'where)))
  (define Error-continuation-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'continuation)))
  (define &Error-message
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'message)))
  (define &Error-irritants
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'irritants)))
  (define &Error-where
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'where)))
  (define &Error-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       Error::t
       'continuation)))
  (define &Error-message-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator Error::t 'message)))
  (define &Error-irritants-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator Error::t 'irritants)))
  (define &Error-where-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator Error::t 'where)))
  (define &Error-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       Error::t
       'continuation)))
  (define ContractViolation::t
    (let ((__tmp205756 (list Error::t)))
      (##fast-call
       make-class-type
       'ContractViolation::t
       'ContractViolation
       __tmp205756
       '()
       '()
       ':init!)))
  (define ContractViolation?
    (let () (##fast-call __make-class-predicate ContractViolation::t)))
  (define make-ContractViolation
    (lambda _%$args205669%_
      (##apply make-instance ContractViolation::t _%$args205669%_)))
  (define ContractViolation-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       ContractViolation::t
       'continuation)))
  (define ContractViolation-message
    (let ()
      (##fast-call __make-class-slot-accessor ContractViolation::t 'message)))
  (define ContractViolation-irritants
    (let ()
      (##fast-call
       __make-class-slot-accessor
       ContractViolation::t
       'irritants)))
  (define ContractViolation-where
    (let ()
      (##fast-call __make-class-slot-accessor ContractViolation::t 'where)))
  (define ContractViolation-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       ContractViolation::t
       'continuation)))
  (define ContractViolation-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'message)))
  (define ContractViolation-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'irritants)))
  (define ContractViolation-where-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'where)))
  (define &ContractViolation-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'continuation)))
  (define &ContractViolation-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'message)))
  (define &ContractViolation-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'irritants)))
  (define &ContractViolation-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'where)))
  (define &ContractViolation-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'continuation)))
  (define &ContractViolation-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'message)))
  (define &ContractViolation-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'irritants)))
  (define &ContractViolation-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'where)))
  (define RuntimeException::t
    (let ((__tmp205757 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'RuntimeException::t
       'RuntimeException
       __tmp205757
       '(exception)
       '((transparent: . #t))
       '#f)))
  (define RuntimeException?
    (let () (##fast-call __make-class-predicate RuntimeException::t)))
  (define make-RuntimeException
    (lambda _%$args205666%_
      (##apply make-instance RuntimeException::t _%$args205666%_)))
  (define RuntimeException-exception
    (let ()
      (##fast-call __make-class-slot-accessor RuntimeException::t 'exception)))
  (define RuntimeException-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       RuntimeException::t
       'continuation)))
  (define RuntimeException-exception-set!
    (let ()
      (##fast-call __make-class-slot-mutator RuntimeException::t 'exception)))
  (define RuntimeException-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       RuntimeException::t
       'continuation)))
  (define &RuntimeException-exception
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       RuntimeException::t
       'exception)))
  (define &RuntimeException-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       RuntimeException::t
       'continuation)))
  (define &RuntimeException-exception-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       RuntimeException::t
       'exception)))
  (define &RuntimeException-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       RuntimeException::t
       'continuation)))
  (define gerbil-exception-handler-hook
    (lambda (_%exn205661%_ _%continue205662%_)
      (let ((_%exn205664%_ (wrap-runtime-exception _%exn205661%_)))
        (##repl-exception-handler-hook _%exn205664%_ _%continue205662%_))))
  (##primordial-exception-handler-hook-set! gerbil-exception-handler-hook)
  (define raise
    (lambda (_%exn205657%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn205657%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn205657%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont205659%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn205657%_
                    'continuation
                    _%cont205659%_)))))
          '#!void)
      (##raise _%exn205657%_)
      (##thread-end-with-uncaught-exception! _%exn205657%_)
      '#!void))
  (define raise-continuable
    (lambda (_%exn205653%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn205653%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn205653%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont205655%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn205653%_
                    'continuation
                    _%cont205655%_)))))
          '#!void)
      (##raise _%exn205653%_)))
  (define error
    (lambda (_%message205650%_ . _%irritants205651%_)
      (raise (let ((__obj205739 (##structure Error::t '#f '#f '#f '#f)))
               (Error:::init!
                __obj205739
                _%message205650%_
                'irritants:
                _%irritants205651%_)
               __obj205739))))
  (define __raise-contract-violation-error__%
    (lambda (_%@@keywords205625%_
             _%$%ctx205620205626%_
             _%$%contract-expr205621205627%_
             _%$%value205622205628%_
             _%message205629%_)
      (let* ((_%ctx205631%_
              (if (eq? _%$%ctx205620205626%_ absent-value)
                  '#f
                  _%$%ctx205620205626%_))
             (_%contract-expr205633%_
              (if (eq? _%$%contract-expr205621205627%_ absent-value)
                  '#f
                  _%$%contract-expr205621205627%_))
             (_%value205635%_
              (if (eq? _%$%value205622205628%_ absent-value)
                  '#f
                  _%$%value205622205628%_)))
        (raise (let ((__obj205740
                      (##structure ContractViolation::t '#f '#f '#f '#f)))
                 (ContractViolation:::init!
                  __obj205740
                  _%message205629%_
                  'where:
                  _%ctx205631%_
                  'irritants:
                  (cons 'contract:
                        (cons _%contract-expr205633%_
                              (cons 'value: (cons _%value205635%_ '())))))
                 __obj205740)))))
  (define __raise-contract-violation-error__@
    (letrec ((_g205761_
              (lambda (_g205762_
                       #!optional
                       (_g205764_ '#!missing-argument)
                       #!rest
                       _g205763_)
                (if (##vector? _g205762_)
                    (let _g205765_ ((_g205767_ _g205764_) (_g205768_ #f))
                      (cond ((##not (##pair? _g205767_))
                             (##apply __raise-contract-violation-error__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g205764_))
                            ((##keyword? (##car _g205767_))
                             (let _g205766_ ((_g205767_ _g205767_)
                                             (_g205758_ absent-value)
                                             (_g205759_ absent-value)
                                             (_g205760_ absent-value))
                               (if (##pair? _g205767_)
                                   (let ((_g205769_ (##car _g205767_))
                                         (_g205770_ (##cdr _g205767_)))
                                     (cond ((##not (##pair? _g205770_))
                                            (##apply keyword-dispatch
                                                     _g205762_
                                                     _g205761_
                                                     _g205764_))
                                           ((and (##eq? _g205769_ 'context:)
                                                 (##eq? _g205758_
                                                        absent-value))
                                            (_g205766_
                                             (##cdr _g205770_)
                                             (##car _g205770_)
                                             _g205759_
                                             _g205760_))
                                           ((and (##eq? _g205769_ 'contract:)
                                                 (##eq? _g205759_
                                                        absent-value))
                                            (_g205766_
                                             (##cdr _g205770_)
                                             _g205758_
                                             (##car _g205770_)
                                             _g205760_))
                                           ((and (##eq? _g205769_ 'value:)
                                                 (##eq? _g205760_
                                                        absent-value))
                                            (_g205766_
                                             (##cdr _g205770_)
                                             _g205758_
                                             _g205759_
                                             (##car _g205770_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g205762_
                                                     _g205761_
                                                     _g205764_))))
                                   (if _g205768_
                                       (begin
                                         (##set-cdr! _g205768_ '())
                                         (##apply __raise-contract-violation-error__%
                                                  #f
                                                  _g205758_
                                                  _g205759_
                                                  _g205760_
                                                  _g205764_))
                                       (__raise-contract-violation-error__%
                                        #f
                                        _g205758_
                                        _g205759_
                                        _g205760_)))))
                            ((or (##eq? (##car _g205767_) '#!key)
                                 (##eq? (##car _g205767_) '#!rest))
                             (##apply keyword-dispatch
                                      _g205762_
                                      _g205761_
                                      _g205764_))
                            (else (_g205765_ (##cdr _g205767_) _g205767_))))
                    (##apply __raise-contract-violation-error__%
                             _g205762_
                             (symbolic-table-ref
                              _g205762_
                              'context:
                              absent-value)
                             (symbolic-table-ref
                              _g205762_
                              'contract:
                              absent-value)
                             (symbolic-table-ref
                              _g205762_
                              'value:
                              absent-value)
                             (if (##eq? _g205764_ '#!missing-argument)
                                 _g205763_
                                 (##cons _g205764_ _g205763_)))))))
      _g205761_))
  (define __raise-contract-violation-error
    (lambda _%$%args205623205647%_
      (__raise-contract-violation-error__@
       '#(context: #f value: contract:)
       _%$%args205623205647%_)))
  (define __raise-contract-violation-impl
    (lambda (_%ctx205615%_ _%contract-expr205616%_ _%value205617%_)
      (raise (let ((__obj205741
                    (##structure ContractViolation::t '#f '#f '#f '#f)))
               (ContractViolation:::init!
                __obj205741
                '"contract violation"
                'where:
                _%ctx205615%_
                'irritants:
                (cons 'contract:
                      (cons _%contract-expr205616%_
                            (cons 'value: (cons _%value205617%_ '())))))
               __obj205741))))
  (set! raise-contract-violation-error
        (let ((_%val205612%_ __raise-contract-violation-error)) _%val205612%_))
  (set! __raise-contract-violation
        (let ((_%val205609%_ __raise-contract-violation-impl)) _%val205609%_))
  (define contract-violation-error? ContractViolation?)
  (define __with-exception-handler
    (lambda (_%handler205579%_ _%thunk205580%_)
      (let* ((_%handler205590%_ _%handler205579%_)
             (_%thunk205595%_ _%thunk205580%_))
        (##with-exception-handler
         (lambda (_%exn205606%_)
           (let ((__tmp205771 (wrap-runtime-exception _%exn205606%_)))
             (declare (not safe))
             (_%handler205590%_ __tmp205771)))
         _%thunk205595%_))))
  (define with-exception-handler
    (lambda (_%handler205546%_ _%thunk205547%_)
      (if (procedure? _%handler205546%_)
          (let ((_%handler205558%_ _%handler205546%_))
            (if (procedure? _%thunk205547%_)
                (let ((_%thunk205565%_ _%thunk205547%_))
                  (declare (not safe))
                  (__with-exception-handler _%handler205558%_ _%thunk205565%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/error.ss\"@79.37-79.42"
                     'procedure?
                     _%thunk205547%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/error.ss\"@78.37-78.44"
               'procedure?
               _%handler205546%_))
            '#!void))))
  (define __with-catch
    (lambda (_%handler205490%_ _%thunk205491%_)
      (let* ((_%handler205501%_ _%handler205490%_)
             (_%thunk205506%_ _%thunk205491%_))
        (##continuation-capture
         (lambda (_%cont205517%_)
           (let* ((_%handler205533%_
                   (lambda (_%exn205527%_)
                     (if (eq? _%exn205527%_ (macro-absent-obj))
                         (##continuation-graft
                          _%cont205517%_
                          ##apply
                          _%handler205501%_
                          (cons _%exn205527%_ '()))
                         (##continuation-graft
                          _%cont205517%_
                          _%handler205501%_
                          _%exn205527%_))))
                  (_%thunk205536%_ _%thunk205506%_))
             (declare (not safe))
             (__with-exception-handler _%handler205533%_ _%thunk205536%_)))))))
  (define with-catch
    (lambda (_%handler205457%_ _%thunk205458%_)
      (if (procedure? _%handler205457%_)
          (let ((_%handler205469%_ _%handler205457%_))
            (if (procedure? _%thunk205458%_)
                (let ((_%thunk205476%_ _%thunk205458%_))
                  (declare (not safe))
                  (__with-catch _%handler205469%_ _%thunk205476%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/error.ss\"@86.25-86.30"
                     'procedure?
                     _%thunk205458%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/error.ss\"@85.25-85.32"
               'procedure?
               _%handler205457%_))
            '#!void))))
  (define with-exception-catcher with-catch)
  (define wrap-runtime-exception
    (lambda (_%exn205438%_)
      (if (or (heap-overflow-exception? _%exn205438%_)
              (stack-overflow-exception? _%exn205438%_))
          _%exn205438%_
          (if (let () (##fast-call class-instance? Exception::t _%exn205438%_))
              _%exn205438%_
              (if (macro-exception? _%exn205438%_)
                  (let ((_%rte205446%_
                         (let ((__obj205742
                                (##structure RuntimeException::t '#f '#f)))
                           (##unchecked-structure-set!
                            __obj205742
                            _%exn205438%_
                            '2
                            '#f
                            '#f)
                           __obj205742)))
                    (##continuation-capture
                     (lambda (_%cont205451%_)
                       (let ((__tmp205772
                              (##continuation-next _%cont205451%_)))
                         (##fast-call
                          unchecked-slot-set!
                          _%rte205446%_
                          'continuation
                          __tmp205772))))
                    _%rte205446%_)
                  _%exn205438%_)))))
  (define exception? Exception?)
  (define error? Error?)
  (define error-object?
    (lambda (_%obj205433%_)
      (let ((_%$e205435%_
             (let () (##fast-call class-instance? Error::t _%obj205433%_))))
        (if _%$e205435%_ _%$e205435%_ (error-exception? _%obj205433%_)))))
  (define error-message
    (lambda (_%obj205398%_)
      (let ((_%$e205428%_
             (let* ((_%obj205400%_ _%obj205398%_)
                    (_%slot205403%_ 'message)
                    (_%E205406%_ false)
                    (_%slot205413%_
                     (let ((_%val205410%_ _%slot205403%_)) _%val205410%_))
                    (_%E205424%_
                     (let ((_%val205421%_ _%E205406%_)) _%val205421%_)))
               (##fast-call
                __slot-ref__%
                _%obj205400%_
                _%slot205413%_
                _%E205424%_))))
        (if _%$e205428%_
            _%$e205428%_
            (if (error-exception? _%obj205398%_)
                (error-exception-message _%obj205398%_)
                '#f)))))
  (define error-irritants
    (lambda (_%obj205393%_)
      (if (let () (##fast-call class-instance? Error::t _%obj205393%_))
          (let () (##fast-call unchecked-slot-ref _%obj205393%_ 'irritants))
          (if (error-exception? _%obj205393%_)
              (error-exception-parameters _%obj205393%_)
              '#f))))
  (define error-trace
    (lambda (_%obj205391%_)
      (if (let () (##fast-call class-instance? Error::t _%obj205391%_))
          (let () (##fast-call unchecked-slot-ref _%obj205391%_ 'where))
          '#f)))
  (define display-exception__%
    (lambda (_%e205354%_ _%port205355%_)
      (let ((_%$e205375%_
             (let* ((_%obj205357%_ _%e205354%_)
                    (_%id205360%_ 'display-exception)
                    (_%id205367%_
                     (let ((_%val205364%_ _%id205360%_)) _%val205364%_)))
               (##fast-call __method-ref _%obj205357%_ _%id205367%_))))
        (if _%$e205375%_
            (let ((_%f205378%_ _%$e205375%_))
              (declare (not safe))
              (_%f205378%_ _%e205354%_ _%port205355%_))
            (##default-display-exception _%e205354%_ _%port205355%_)))))
  (define display-exception__0
    (lambda (_%e205384%_)
      (let ((_%port205386%_ (current-error-port)))
        (display-exception__% _%e205384%_ _%port205386%_))))
  (define display-exception
    (lambda (_g205773_ #!optional (_g205774_ '#!missing-argument))
      (cond ((##eq? _g205774_ '#!missing-argument)
             (display-exception__0 _g205773_))
            (else (display-exception__% _g205773_ _g205774_)))))
  (##display-exception-hook-set! display-exception)
  (define Error:::init!
    (lambda (_%self205323%_ _%message205324%_ . _%rest205325%_)
      (let* ((_%self205335%_ _%self205323%_)
             (_%message205351%_
              (if (string? _%message205324%_)
                  _%message205324%_
                  (call-with-output-string
                   '""
                   (lambda (_%$%g205346205348%_)
                     (display _%message205324%_ _%$%g205346205348%_))))))
        (let ()
          (##fast-call
           unchecked-slot-set!
           _%self205335%_
           'message
           _%message205351%_))
        (##apply class-instance-init! _%self205335%_ _%rest205325%_))))
  (define Error:::init!::specialize
    (lambda (__klass205688 __method-table205689)
      (let ((__message205690
             (let ((__slot205691
                    (let ()
                      (##fast-call class-slot-offset __klass205688 'message))))
               (if __slot205691
                   __slot205691
                   (error '"Unknown slot" 'message)))))
        (lambda (_%self205323%_ _%message205324%_ . _%rest205325%_)
          (let* ((_%self205335%_ _%self205323%_)
                 (_%message205351%_
                  (if (string? _%message205324%_)
                      _%message205324%_
                      (call-with-output-string
                       '""
                       (lambda (_%$%g205346205348%_)
                         (display _%message205324%_ _%$%g205346205348%_))))))
            (##unchecked-structure-set!
             _%self205335%_
             _%message205351%_
             __message205690
             '#f
             '#f)
            (##apply class-instance-init! _%self205335%_ _%rest205325%_))))))
  (let ()
    (##fast-call bind-specializer! Error:::init! Error:::init!::specialize))
  (let () (##fast-call bind-method!__% Error::t ':init! Error:::init! '#f))
  (define ContractViolation:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     ContractViolation::t
     ':init!
     ContractViolation:::init!
     '#f))
  (define dump-stack-trace? (make-parameter '#f))
  (define Error::display-exception
    (lambda (_%self205023%_ _%port205024%_)
      (let ((_%self205034%_ _%self205023%_))
        (let ((_%tmp-port205046%_ (open-output-string))
              (_%display-error-newline205047%_
               (> (output-port-column _%port205024%_) '0)))
          (fix-port-width! _%tmp-port205046%_)
          (let ((__tmp205775
                 (lambda ()
                   (if _%display-error-newline205047%_ (newline) '#!void)
                   (display '"*** ERROR IN ")
                   (let ((_%$e205050%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self205034%_
                             'where))))
                     (if _%$e205050%_ (display _%$e205050%_) (display '"?")))
                   (let ((__tmp205776
                          (##type-name
                           (let* ((_%obj205054%_ _%self205034%_)
                                  (_%obj205061%_
                                   (let ((_%val205058%_ _%obj205054%_))
                                     (if (let ()
                                           (##fast-call object? _%val205058%_))
                                         _%val205058%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (__raise-contract-violation
                                              'gerbil/runtime/error
                                              '(object? val)
                                              _%val205058%_))
                                           '#!void)))))
                             (##fast-call __object-class _%obj205061%_)))))
                     (declare (not safe))
                     (display* '" [" __tmp205776 '"]: "))
                   (let ((__tmp205777
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self205034%_
                             'message))))
                     (declare (not safe))
                     (displayln __tmp205777))
                   (let ((_%irritants205070%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self205034%_
                             'irritants))))
                     (if (null? _%irritants205070%_)
                         '#!void
                         (begin
                           (display '"--- irritants: ")
                           (for-each
                            (lambda (_%obj205072%_)
                              (if (u8vector? _%obj205072%_)
                                  (##write (cons '<u8vector>
                                                 (cons (##u8vector-length
                                                        _%obj205072%_)
                                                       '())))
                                  (##write _%obj205072%_))
                              (##write-char '#\space))
                            _%irritants205070%_)
                           (newline))))
                   (if (let () (declare (not safe)) (dump-stack-trace?))
                       (let ((_%$%cont205073205075%_
                              (let ()
                                (##fast-call
                                 unchecked-slot-ref
                                 _%self205034%_
                                 'continuation))))
                         (if _%$%cont205073205075%_
                             (let ((_%cont205077%_ _%$%cont205073205075%_))
                               (let ()
                                 (declare (not safe))
                                 (displayln '"--- continuation backtrace:"))
                               (display-continuation-backtrace _%cont205077%_))
                             '#f))
                       '#!void))))
            (##fast-call
             call-with-parameters__1
             __tmp205775
             current-output-port
             _%tmp-port205046%_))
          (##write-string
           (get-output-string _%tmp-port205046%_)
           _%port205024%_)))))
  (define Error::display-exception::specialize
    (lambda (__klass205692 __method-table205693)
      (let ((__irritants205694
             (let ((__slot205698
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205692
                       'irritants))))
               (if __slot205698
                   __slot205698
                   (error '"Unknown slot" 'irritants))))
            (__message205695
             (let ((__slot205699
                    (let ()
                      (##fast-call class-slot-offset __klass205692 'message))))
               (if __slot205699
                   __slot205699
                   (error '"Unknown slot" 'message))))
            (__continuation205696
             (let ((__slot205700
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205692
                       'continuation))))
               (if __slot205700
                   __slot205700
                   (error '"Unknown slot" 'continuation))))
            (__where205697
             (let ((__slot205701
                    (let ()
                      (##fast-call class-slot-offset __klass205692 'where))))
               (if __slot205701 __slot205701 (error '"Unknown slot" 'where)))))
        (lambda (_%self205023%_ _%port205024%_)
          (let ((_%self205034%_ _%self205023%_))
            (let ((_%tmp-port205046%_ (open-output-string))
                  (_%display-error-newline205047%_
                   (> (output-port-column _%port205024%_) '0)))
              (fix-port-width! _%tmp-port205046%_)
              (let ((__tmp205778
                     (lambda ()
                       (if _%display-error-newline205047%_ (newline) '#!void)
                       (display '"*** ERROR IN ")
                       (let ((_%$e205050%_
                              (##unchecked-structure-ref
                               _%self205034%_
                               __where205697
                               '#f
                               '#f)))
                         (if _%$e205050%_
                             (display _%$e205050%_)
                             (display '"?")))
                       (let ((__tmp205779
                              (##type-name
                               (let* ((_%obj205054%_ _%self205034%_)
                                      (_%obj205061%_
                                       (let ((_%val205058%_ _%obj205054%_))
                                         (if (let ()
                                               (##fast-call
                                                object?
                                                _%val205058%_))
                                             _%val205058%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (__raise-contract-violation
                                                  'gerbil/runtime/error
                                                  '(object? val)
                                                  _%val205058%_))
                                               '#!void)))))
                                 (##fast-call __object-class _%obj205061%_)))))
                         (declare (not safe))
                         (display* '" [" __tmp205779 '"]: "))
                       (let ((__tmp205780
                              (##unchecked-structure-ref
                               _%self205034%_
                               __message205695
                               '#f
                               '#f)))
                         (declare (not safe))
                         (displayln __tmp205780))
                       (let ((_%irritants205070%_
                              (##unchecked-structure-ref
                               _%self205034%_
                               __irritants205694
                               '#f
                               '#f)))
                         (if (null? _%irritants205070%_)
                             '#!void
                             (begin
                               (display '"--- irritants: ")
                               (for-each
                                (lambda (_%obj205072%_)
                                  (if (u8vector? _%obj205072%_)
                                      (##write (cons '<u8vector>
                                                     (cons (##u8vector-length
                                                            _%obj205072%_)
                                                           '())))
                                      (##write _%obj205072%_))
                                  (##write-char '#\space))
                                _%irritants205070%_)
                               (newline))))
                       (if (let () (declare (not safe)) (dump-stack-trace?))
                           (let ((_%$%cont205073205075%_
                                  (##unchecked-structure-ref
                                   _%self205034%_
                                   __continuation205696
                                   '#f
                                   '#f)))
                             (if _%$%cont205073205075%_
                                 (let ((_%cont205077%_ _%$%cont205073205075%_))
                                   (let ()
                                     (declare (not safe))
                                     (displayln
                                      '"--- continuation backtrace:"))
                                   (display-continuation-backtrace
                                    _%cont205077%_))
                                 '#f))
                           '#!void))))
                (##fast-call
                 call-with-parameters__1
                 __tmp205778
                 current-output-port
                 _%tmp-port205046%_))
              (##write-string
               (get-output-string _%tmp-port205046%_)
               _%port205024%_)))))))
  (let ()
    (##fast-call
     bind-specializer!
     Error::display-exception
     Error::display-exception::specialize))
  (let ()
    (##fast-call
     bind-method!__%
     Error::t
     'display-exception
     Error::display-exception
     '#t))
  (define RuntimeException::display-exception
    (lambda (_%self204871%_ _%port204872%_)
      (let* ((_%self204882%_ _%self204871%_)
             (_%tmp-port204894%_ (open-output-string)))
        (fix-port-width! _%tmp-port204894%_)
        (##default-display-exception
         (let () (##fast-call unchecked-slot-ref _%self204882%_ 'exception))
         _%tmp-port204894%_)
        (if (let () (declare (not safe)) (dump-stack-trace?))
            (let ((_%$%cont204895204897%_
                   (let ()
                     (##fast-call
                      unchecked-slot-ref
                      _%self204882%_
                      'continuation))))
              (if _%$%cont204895204897%_
                  (let ((_%cont204899%_ _%$%cont204895204897%_))
                    (display '"--- continuation backtrace:" _%tmp-port204894%_)
                    (newline _%tmp-port204894%_)
                    (display-continuation-backtrace
                     _%cont204899%_
                     _%tmp-port204894%_))
                  '#f))
            '#!void)
        (##write-string
         (get-output-string _%tmp-port204894%_)
         _%port204872%_))))
  (define RuntimeException::display-exception::specialize
    (lambda (__klass205702 __method-table205703)
      (let ((__exception205704
             (let ((__slot205706
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205702
                       'exception))))
               (if __slot205706
                   __slot205706
                   (error '"Unknown slot" 'exception))))
            (__continuation205705
             (let ((__slot205707
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205702
                       'continuation))))
               (if __slot205707
                   __slot205707
                   (error '"Unknown slot" 'continuation)))))
        (lambda (_%self204871%_ _%port204872%_)
          (let* ((_%self204882%_ _%self204871%_)
                 (_%tmp-port204894%_ (open-output-string)))
            (fix-port-width! _%tmp-port204894%_)
            (##default-display-exception
             (##unchecked-structure-ref
              _%self204882%_
              __exception205704
              '#f
              '#f)
             _%tmp-port204894%_)
            (if (let () (declare (not safe)) (dump-stack-trace?))
                (let ((_%$%cont204895204897%_
                       (##unchecked-structure-ref
                        _%self204882%_
                        __continuation205705
                        '#f
                        '#f)))
                  (if _%$%cont204895204897%_
                      (let ((_%cont204899%_ _%$%cont204895204897%_))
                        (display '"--- continuation backtrace:"
                                 _%tmp-port204894%_)
                        (newline _%tmp-port204894%_)
                        (display-continuation-backtrace
                         _%cont204899%_
                         _%tmp-port204894%_))
                      '#f))
                '#!void)
            (##write-string
             (get-output-string _%tmp-port204894%_)
             _%port204872%_))))))
  (let ()
    (##fast-call
     bind-specializer!
     RuntimeException::display-exception
     RuntimeException::display-exception::specialize))
  (let ()
    (##fast-call
     bind-method!__%
     RuntimeException::t
     'display-exception
     RuntimeException::display-exception
     '#f))
  (define fix-port-width!
    (lambda (_%port204743%_)
      (if (macro-character-port? _%port204743%_)
          (let ((_%old-width204745%_
                 (macro-character-port-output-width _%port204743%_)))
            (macro-character-port-output-width-set!
             _%port204743%_
             (lambda (_%port204747%_) '512))
            _%old-width204745%_)
          '#!void)))
  (define reset-port-width!
    (lambda (_%port204740%_ _%old-width204741%_)
      (if (macro-character-port? _%port204740%_)
          (macro-character-port-output-width-set!
           _%port204740%_
           _%old-width204741%_)
          '#!void)))
  (define datum-parsing-exception-filepos
    (lambda (_%e204738%_)
      (macro-readenv-filepos (datum-parsing-exception-readenv _%e204738%_))))
  (define abandoned-mutex-exception?
    (lambda (_%exn204732%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204732%_))
          (let ((_%e204735%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204732%_ 'exception))))
            (macro-abandoned-mutex-exception? _%e204735%_))
          (macro-abandoned-mutex-exception? _%exn204732%_))))
  (define cfun-conversion-exception?
    (lambda (_%exn204728%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204728%_))
          (let ((_%e204730%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204728%_ 'exception))))
            (macro-cfun-conversion-exception? _%e204730%_))
          (macro-cfun-conversion-exception? _%exn204728%_))))
  (define cfun-conversion-exception-arguments
    (lambda (_%exn204724%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204724%_))
          (let ((_%e204726%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204724%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204726%_)
                (macro-cfun-conversion-exception-arguments _%e204726%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-arguments
                             (cons _%e204726%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204724%_)
              (macro-cfun-conversion-exception-arguments _%exn204724%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-arguments
                           (cons _%exn204724%_ '())))))))
  (define cfun-conversion-exception-code
    (lambda (_%exn204720%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204720%_))
          (let ((_%e204722%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204720%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204722%_)
                (macro-cfun-conversion-exception-code _%e204722%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-code
                             (cons _%e204722%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204720%_)
              (macro-cfun-conversion-exception-code _%exn204720%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-code
                           (cons _%exn204720%_ '())))))))
  (define cfun-conversion-exception-message
    (lambda (_%exn204716%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204716%_))
          (let ((_%e204718%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204716%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204718%_)
                (macro-cfun-conversion-exception-message _%e204718%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-message
                             (cons _%e204718%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204716%_)
              (macro-cfun-conversion-exception-message _%exn204716%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-message
                           (cons _%exn204716%_ '())))))))
  (define cfun-conversion-exception-procedure
    (lambda (_%exn204710%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204710%_))
          (let ((_%e204713%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204710%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204713%_)
                (macro-cfun-conversion-exception-procedure _%e204713%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-procedure
                             (cons _%e204713%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204710%_)
              (macro-cfun-conversion-exception-procedure _%exn204710%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-procedure
                           (cons _%exn204710%_ '())))))))
  (define datum-parsing-exception?
    (lambda (_%exn204706%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204706%_))
          (let ((_%e204708%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204706%_ 'exception))))
            (macro-datum-parsing-exception? _%e204708%_))
          (macro-datum-parsing-exception? _%exn204706%_))))
  (define datum-parsing-exception-kind
    (lambda (_%exn204702%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204702%_))
          (let ((_%e204704%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204702%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e204704%_)
                (macro-datum-parsing-exception-kind _%e204704%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-kind
                             (cons _%e204704%_ '())))))
          (if (macro-datum-parsing-exception? _%exn204702%_)
              (macro-datum-parsing-exception-kind _%exn204702%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-kind
                           (cons _%exn204702%_ '())))))))
  (define datum-parsing-exception-parameters
    (lambda (_%exn204698%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204698%_))
          (let ((_%e204700%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204698%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e204700%_)
                (macro-datum-parsing-exception-parameters _%e204700%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-parameters
                             (cons _%e204700%_ '())))))
          (if (macro-datum-parsing-exception? _%exn204698%_)
              (macro-datum-parsing-exception-parameters _%exn204698%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-parameters
                           (cons _%exn204698%_ '())))))))
  (define datum-parsing-exception-readenv
    (lambda (_%exn204692%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204692%_))
          (let ((_%e204695%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204692%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e204695%_)
                (macro-datum-parsing-exception-readenv _%e204695%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-readenv
                             (cons _%e204695%_ '())))))
          (if (macro-datum-parsing-exception? _%exn204692%_)
              (macro-datum-parsing-exception-readenv _%exn204692%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-readenv
                           (cons _%exn204692%_ '())))))))
  (define deadlock-exception?
    (lambda (_%exn204686%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204686%_))
          (let ((_%e204689%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204686%_ 'exception))))
            (macro-deadlock-exception? _%e204689%_))
          (macro-deadlock-exception? _%exn204686%_))))
  (define divide-by-zero-exception?
    (lambda (_%exn204682%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204682%_))
          (let ((_%e204684%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204682%_ 'exception))))
            (macro-divide-by-zero-exception? _%e204684%_))
          (macro-divide-by-zero-exception? _%exn204682%_))))
  (define divide-by-zero-exception-arguments
    (lambda (_%exn204678%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204678%_))
          (let ((_%e204680%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204678%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e204680%_)
                (macro-divide-by-zero-exception-arguments _%e204680%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-arguments
                             (cons _%e204680%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn204678%_)
              (macro-divide-by-zero-exception-arguments _%exn204678%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-arguments
                           (cons _%exn204678%_ '())))))))
  (define divide-by-zero-exception-procedure
    (lambda (_%exn204672%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204672%_))
          (let ((_%e204675%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204672%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e204675%_)
                (macro-divide-by-zero-exception-procedure _%e204675%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-procedure
                             (cons _%e204675%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn204672%_)
              (macro-divide-by-zero-exception-procedure _%exn204672%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-procedure
                           (cons _%exn204672%_ '())))))))
  (define error-exception?
    (lambda (_%exn204668%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204668%_))
          (let ((_%e204670%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204668%_ 'exception))))
            (macro-error-exception? _%e204670%_))
          (macro-error-exception? _%exn204668%_))))
  (define error-exception-message
    (lambda (_%exn204664%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204664%_))
          (let ((_%e204666%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204664%_ 'exception))))
            (if (macro-error-exception? _%e204666%_)
                (macro-error-exception-message _%e204666%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-message
                             (cons _%e204666%_ '())))))
          (if (macro-error-exception? _%exn204664%_)
              (macro-error-exception-message _%exn204664%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-message
                           (cons _%exn204664%_ '())))))))
  (define error-exception-parameters
    (lambda (_%exn204658%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204658%_))
          (let ((_%e204661%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204658%_ 'exception))))
            (if (macro-error-exception? _%e204661%_)
                (macro-error-exception-parameters _%e204661%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-parameters
                             (cons _%e204661%_ '())))))
          (if (macro-error-exception? _%exn204658%_)
              (macro-error-exception-parameters _%exn204658%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-parameters
                           (cons _%exn204658%_ '())))))))
  (define expression-parsing-exception?
    (lambda (_%exn204654%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204654%_))
          (let ((_%e204656%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204654%_ 'exception))))
            (macro-expression-parsing-exception? _%e204656%_))
          (macro-expression-parsing-exception? _%exn204654%_))))
  (define expression-parsing-exception-kind
    (lambda (_%exn204650%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204650%_))
          (let ((_%e204652%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204650%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e204652%_)
                (macro-expression-parsing-exception-kind _%e204652%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-kind
                             (cons _%e204652%_ '())))))
          (if (macro-expression-parsing-exception? _%exn204650%_)
              (macro-expression-parsing-exception-kind _%exn204650%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-kind
                           (cons _%exn204650%_ '())))))))
  (define expression-parsing-exception-parameters
    (lambda (_%exn204646%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204646%_))
          (let ((_%e204648%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204646%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e204648%_)
                (macro-expression-parsing-exception-parameters _%e204648%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-parameters
                             (cons _%e204648%_ '())))))
          (if (macro-expression-parsing-exception? _%exn204646%_)
              (macro-expression-parsing-exception-parameters _%exn204646%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-parameters
                           (cons _%exn204646%_ '())))))))
  (define expression-parsing-exception-source
    (lambda (_%exn204640%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204640%_))
          (let ((_%e204643%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204640%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e204643%_)
                (macro-expression-parsing-exception-source _%e204643%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-source
                             (cons _%e204643%_ '())))))
          (if (macro-expression-parsing-exception? _%exn204640%_)
              (macro-expression-parsing-exception-source _%exn204640%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-source
                           (cons _%exn204640%_ '())))))))
  (define file-exists-exception?
    (lambda (_%exn204636%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204636%_))
          (let ((_%e204638%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204636%_ 'exception))))
            (macro-file-exists-exception? _%e204638%_))
          (macro-file-exists-exception? _%exn204636%_))))
  (define file-exists-exception-arguments
    (lambda (_%exn204632%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204632%_))
          (let ((_%e204634%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204632%_ 'exception))))
            (if (macro-file-exists-exception? _%e204634%_)
                (macro-file-exists-exception-arguments _%e204634%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-arguments
                             (cons _%e204634%_ '())))))
          (if (macro-file-exists-exception? _%exn204632%_)
              (macro-file-exists-exception-arguments _%exn204632%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-arguments
                           (cons _%exn204632%_ '())))))))
  (define file-exists-exception-procedure
    (lambda (_%exn204626%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204626%_))
          (let ((_%e204629%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204626%_ 'exception))))
            (if (macro-file-exists-exception? _%e204629%_)
                (macro-file-exists-exception-procedure _%e204629%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-procedure
                             (cons _%e204629%_ '())))))
          (if (macro-file-exists-exception? _%exn204626%_)
              (macro-file-exists-exception-procedure _%exn204626%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-procedure
                           (cons _%exn204626%_ '())))))))
  (define fixnum-overflow-exception?
    (lambda (_%exn204622%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204622%_))
          (let ((_%e204624%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204622%_ 'exception))))
            (macro-fixnum-overflow-exception? _%e204624%_))
          (macro-fixnum-overflow-exception? _%exn204622%_))))
  (define fixnum-overflow-exception-arguments
    (lambda (_%exn204618%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204618%_))
          (let ((_%e204620%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204618%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e204620%_)
                (macro-fixnum-overflow-exception-arguments _%e204620%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-arguments
                             (cons _%e204620%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn204618%_)
              (macro-fixnum-overflow-exception-arguments _%exn204618%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-arguments
                           (cons _%exn204618%_ '())))))))
  (define fixnum-overflow-exception-procedure
    (lambda (_%exn204612%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204612%_))
          (let ((_%e204615%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204612%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e204615%_)
                (macro-fixnum-overflow-exception-procedure _%e204615%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-procedure
                             (cons _%e204615%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn204612%_)
              (macro-fixnum-overflow-exception-procedure _%exn204612%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-procedure
                           (cons _%exn204612%_ '())))))))
  (define heap-overflow-exception?
    (lambda (_%exn204606%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204606%_))
          (let ((_%e204609%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204606%_ 'exception))))
            (macro-heap-overflow-exception? _%e204609%_))
          (macro-heap-overflow-exception? _%exn204606%_))))
  (define inactive-thread-exception?
    (lambda (_%exn204602%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204602%_))
          (let ((_%e204604%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204602%_ 'exception))))
            (macro-inactive-thread-exception? _%e204604%_))
          (macro-inactive-thread-exception? _%exn204602%_))))
  (define inactive-thread-exception-arguments
    (lambda (_%exn204598%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204598%_))
          (let ((_%e204600%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204598%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e204600%_)
                (macro-inactive-thread-exception-arguments _%e204600%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-arguments
                             (cons _%e204600%_ '())))))
          (if (macro-inactive-thread-exception? _%exn204598%_)
              (macro-inactive-thread-exception-arguments _%exn204598%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-arguments
                           (cons _%exn204598%_ '())))))))
  (define inactive-thread-exception-procedure
    (lambda (_%exn204592%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204592%_))
          (let ((_%e204595%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204592%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e204595%_)
                (macro-inactive-thread-exception-procedure _%e204595%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-procedure
                             (cons _%e204595%_ '())))))
          (if (macro-inactive-thread-exception? _%exn204592%_)
              (macro-inactive-thread-exception-procedure _%exn204592%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-procedure
                           (cons _%exn204592%_ '())))))))
  (define initialized-thread-exception?
    (lambda (_%exn204588%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204588%_))
          (let ((_%e204590%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204588%_ 'exception))))
            (macro-initialized-thread-exception? _%e204590%_))
          (macro-initialized-thread-exception? _%exn204588%_))))
  (define initialized-thread-exception-arguments
    (lambda (_%exn204584%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204584%_))
          (let ((_%e204586%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204584%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e204586%_)
                (macro-initialized-thread-exception-arguments _%e204586%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-arguments
                             (cons _%e204586%_ '())))))
          (if (macro-initialized-thread-exception? _%exn204584%_)
              (macro-initialized-thread-exception-arguments _%exn204584%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-arguments
                           (cons _%exn204584%_ '())))))))
  (define initialized-thread-exception-procedure
    (lambda (_%exn204578%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204578%_))
          (let ((_%e204581%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204578%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e204581%_)
                (macro-initialized-thread-exception-procedure _%e204581%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-procedure
                             (cons _%e204581%_ '())))))
          (if (macro-initialized-thread-exception? _%exn204578%_)
              (macro-initialized-thread-exception-procedure _%exn204578%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-procedure
                           (cons _%exn204578%_ '())))))))
  (define invalid-hash-number-exception?
    (lambda (_%exn204574%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204574%_))
          (let ((_%e204576%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204574%_ 'exception))))
            (macro-invalid-hash-number-exception? _%e204576%_))
          (macro-invalid-hash-number-exception? _%exn204574%_))))
  (define invalid-hash-number-exception-arguments
    (lambda (_%exn204570%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204570%_))
          (let ((_%e204572%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204570%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e204572%_)
                (macro-invalid-hash-number-exception-arguments _%e204572%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-arguments
                             (cons _%e204572%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn204570%_)
              (macro-invalid-hash-number-exception-arguments _%exn204570%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-arguments
                           (cons _%exn204570%_ '())))))))
  (define invalid-hash-number-exception-procedure
    (lambda (_%exn204564%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204564%_))
          (let ((_%e204567%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204564%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e204567%_)
                (macro-invalid-hash-number-exception-procedure _%e204567%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-procedure
                             (cons _%e204567%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn204564%_)
              (macro-invalid-hash-number-exception-procedure _%exn204564%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-procedure
                           (cons _%exn204564%_ '())))))))
  (define invalid-utf8-encoding-exception?
    (lambda (_%exn204560%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204560%_))
          (let ((_%e204562%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204560%_ 'exception))))
            (macro-invalid-utf8-encoding-exception? _%e204562%_))
          (macro-invalid-utf8-encoding-exception? _%exn204560%_))))
  (define invalid-utf8-encoding-exception-arguments
    (lambda (_%exn204556%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204556%_))
          (let ((_%e204558%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204556%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e204558%_)
                (macro-invalid-utf8-encoding-exception-arguments _%e204558%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-arguments
                             (cons _%e204558%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn204556%_)
              (macro-invalid-utf8-encoding-exception-arguments _%exn204556%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-arguments
                           (cons _%exn204556%_ '())))))))
  (define invalid-utf8-encoding-exception-procedure
    (lambda (_%exn204550%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204550%_))
          (let ((_%e204553%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204550%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e204553%_)
                (macro-invalid-utf8-encoding-exception-procedure _%e204553%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-procedure
                             (cons _%e204553%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn204550%_)
              (macro-invalid-utf8-encoding-exception-procedure _%exn204550%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-procedure
                           (cons _%exn204550%_ '())))))))
  (define join-timeout-exception?
    (lambda (_%exn204546%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204546%_))
          (let ((_%e204548%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204546%_ 'exception))))
            (macro-join-timeout-exception? _%e204548%_))
          (macro-join-timeout-exception? _%exn204546%_))))
  (define join-timeout-exception-arguments
    (lambda (_%exn204542%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204542%_))
          (let ((_%e204544%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204542%_ 'exception))))
            (if (macro-join-timeout-exception? _%e204544%_)
                (macro-join-timeout-exception-arguments _%e204544%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-arguments
                             (cons _%e204544%_ '())))))
          (if (macro-join-timeout-exception? _%exn204542%_)
              (macro-join-timeout-exception-arguments _%exn204542%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-arguments
                           (cons _%exn204542%_ '())))))))
  (define join-timeout-exception-procedure
    (lambda (_%exn204536%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204536%_))
          (let ((_%e204539%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204536%_ 'exception))))
            (if (macro-join-timeout-exception? _%e204539%_)
                (macro-join-timeout-exception-procedure _%e204539%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-procedure
                             (cons _%e204539%_ '())))))
          (if (macro-join-timeout-exception? _%exn204536%_)
              (macro-join-timeout-exception-procedure _%exn204536%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-procedure
                           (cons _%exn204536%_ '())))))))
  (define keyword-expected-exception?
    (lambda (_%exn204532%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204532%_))
          (let ((_%e204534%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204532%_ 'exception))))
            (macro-keyword-expected-exception? _%e204534%_))
          (macro-keyword-expected-exception? _%exn204532%_))))
  (define keyword-expected-exception-arguments
    (lambda (_%exn204528%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204528%_))
          (let ((_%e204530%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204528%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e204530%_)
                (macro-keyword-expected-exception-arguments _%e204530%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-arguments
                             (cons _%e204530%_ '())))))
          (if (macro-keyword-expected-exception? _%exn204528%_)
              (macro-keyword-expected-exception-arguments _%exn204528%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-arguments
                           (cons _%exn204528%_ '())))))))
  (define keyword-expected-exception-procedure
    (lambda (_%exn204522%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204522%_))
          (let ((_%e204525%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204522%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e204525%_)
                (macro-keyword-expected-exception-procedure _%e204525%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-procedure
                             (cons _%e204525%_ '())))))
          (if (macro-keyword-expected-exception? _%exn204522%_)
              (macro-keyword-expected-exception-procedure _%exn204522%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-procedure
                           (cons _%exn204522%_ '())))))))
  (define length-mismatch-exception?
    (lambda (_%exn204518%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204518%_))
          (let ((_%e204520%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204518%_ 'exception))))
            (macro-length-mismatch-exception? _%e204520%_))
          (macro-length-mismatch-exception? _%exn204518%_))))
  (define length-mismatch-exception-arg-id
    (lambda (_%exn204514%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204514%_))
          (let ((_%e204516%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204514%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e204516%_)
                (macro-length-mismatch-exception-arg-id _%e204516%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arg-id
                             (cons _%e204516%_ '())))))
          (if (macro-length-mismatch-exception? _%exn204514%_)
              (macro-length-mismatch-exception-arg-id _%exn204514%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arg-id
                           (cons _%exn204514%_ '())))))))
  (define length-mismatch-exception-arguments
    (lambda (_%exn204510%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204510%_))
          (let ((_%e204512%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204510%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e204512%_)
                (macro-length-mismatch-exception-arguments _%e204512%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arguments
                             (cons _%e204512%_ '())))))
          (if (macro-length-mismatch-exception? _%exn204510%_)
              (macro-length-mismatch-exception-arguments _%exn204510%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arguments
                           (cons _%exn204510%_ '())))))))
  (define length-mismatch-exception-procedure
    (lambda (_%exn204504%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204504%_))
          (let ((_%e204507%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204504%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e204507%_)
                (macro-length-mismatch-exception-procedure _%e204507%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-procedure
                             (cons _%e204507%_ '())))))
          (if (macro-length-mismatch-exception? _%exn204504%_)
              (macro-length-mismatch-exception-procedure _%exn204504%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-procedure
                           (cons _%exn204504%_ '())))))))
  (define mailbox-receive-timeout-exception?
    (lambda (_%exn204500%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204500%_))
          (let ((_%e204502%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204500%_ 'exception))))
            (macro-mailbox-receive-timeout-exception? _%e204502%_))
          (macro-mailbox-receive-timeout-exception? _%exn204500%_))))
  (define mailbox-receive-timeout-exception-arguments
    (lambda (_%exn204496%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204496%_))
          (let ((_%e204498%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204496%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e204498%_)
                (macro-mailbox-receive-timeout-exception-arguments _%e204498%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-arguments
                             (cons _%e204498%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn204496%_)
              (macro-mailbox-receive-timeout-exception-arguments _%exn204496%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-arguments
                           (cons _%exn204496%_ '())))))))
  (define mailbox-receive-timeout-exception-procedure
    (lambda (_%exn204490%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204490%_))
          (let ((_%e204493%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204490%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e204493%_)
                (macro-mailbox-receive-timeout-exception-procedure _%e204493%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-procedure
                             (cons _%e204493%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn204490%_)
              (macro-mailbox-receive-timeout-exception-procedure _%exn204490%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-procedure
                           (cons _%exn204490%_ '())))))))
  (define module-not-found-exception?
    (lambda (_%exn204486%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204486%_))
          (let ((_%e204488%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204486%_ 'exception))))
            (macro-module-not-found-exception? _%e204488%_))
          (macro-module-not-found-exception? _%exn204486%_))))
  (define module-not-found-exception-arguments
    (lambda (_%exn204482%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204482%_))
          (let ((_%e204484%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204482%_ 'exception))))
            (if (macro-module-not-found-exception? _%e204484%_)
                (macro-module-not-found-exception-arguments _%e204484%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-arguments
                             (cons _%e204484%_ '())))))
          (if (macro-module-not-found-exception? _%exn204482%_)
              (macro-module-not-found-exception-arguments _%exn204482%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-arguments
                           (cons _%exn204482%_ '())))))))
  (define module-not-found-exception-procedure
    (lambda (_%exn204476%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204476%_))
          (let ((_%e204479%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204476%_ 'exception))))
            (if (macro-module-not-found-exception? _%e204479%_)
                (macro-module-not-found-exception-procedure _%e204479%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-procedure
                             (cons _%e204479%_ '())))))
          (if (macro-module-not-found-exception? _%exn204476%_)
              (macro-module-not-found-exception-procedure _%exn204476%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-procedure
                           (cons _%exn204476%_ '())))))))
  (define multiple-c-return-exception?
    (lambda (_%exn204470%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204470%_))
          (let ((_%e204473%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204470%_ 'exception))))
            (macro-multiple-c-return-exception? _%e204473%_))
          (macro-multiple-c-return-exception? _%exn204470%_))))
  (define no-such-file-or-directory-exception?
    (lambda (_%exn204466%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204466%_))
          (let ((_%e204468%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204466%_ 'exception))))
            (macro-no-such-file-or-directory-exception? _%e204468%_))
          (macro-no-such-file-or-directory-exception? _%exn204466%_))))
  (define no-such-file-or-directory-exception-arguments
    (lambda (_%exn204462%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204462%_))
          (let ((_%e204464%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204462%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e204464%_)
                (macro-no-such-file-or-directory-exception-arguments
                 _%e204464%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-arguments
                             (cons _%e204464%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn204462%_)
              (macro-no-such-file-or-directory-exception-arguments
               _%exn204462%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-arguments
                           (cons _%exn204462%_ '())))))))
  (define no-such-file-or-directory-exception-procedure
    (lambda (_%exn204456%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204456%_))
          (let ((_%e204459%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204456%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e204459%_)
                (macro-no-such-file-or-directory-exception-procedure
                 _%e204459%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-procedure
                             (cons _%e204459%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn204456%_)
              (macro-no-such-file-or-directory-exception-procedure
               _%exn204456%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-procedure
                           (cons _%exn204456%_ '())))))))
  (define noncontinuable-exception?
    (lambda (_%exn204452%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204452%_))
          (let ((_%e204454%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204452%_ 'exception))))
            (macro-noncontinuable-exception? _%e204454%_))
          (macro-noncontinuable-exception? _%exn204452%_))))
  (define noncontinuable-exception-reason
    (lambda (_%exn204446%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204446%_))
          (let ((_%e204449%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204446%_ 'exception))))
            (if (macro-noncontinuable-exception? _%e204449%_)
                (macro-noncontinuable-exception-reason _%e204449%_)
                (error '"not an instance"
                       'noncontinuable-exception?
                       (cons 'noncontinuable-exception-reason
                             (cons _%e204449%_ '())))))
          (if (macro-noncontinuable-exception? _%exn204446%_)
              (macro-noncontinuable-exception-reason _%exn204446%_)
              (error '"not an instance"
                     'noncontinuable-exception?
                     (cons 'noncontinuable-exception-reason
                           (cons _%exn204446%_ '())))))))
  (define nonempty-input-port-character-buffer-exception?
    (lambda (_%exn204442%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204442%_))
          (let ((_%e204444%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204442%_ 'exception))))
            (macro-nonempty-input-port-character-buffer-exception?
             _%e204444%_))
          (macro-nonempty-input-port-character-buffer-exception?
           _%exn204442%_))))
  (define nonempty-input-port-character-buffer-exception-arguments
    (lambda (_%exn204438%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204438%_))
          (let ((_%e204440%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204438%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e204440%_)
                (macro-nonempty-input-port-character-buffer-exception-arguments
                 _%e204440%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-arguments
                             (cons _%e204440%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn204438%_)
              (macro-nonempty-input-port-character-buffer-exception-arguments
               _%exn204438%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-arguments
                           (cons _%exn204438%_ '())))))))
  (define nonempty-input-port-character-buffer-exception-procedure
    (lambda (_%exn204432%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204432%_))
          (let ((_%e204435%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204432%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e204435%_)
                (macro-nonempty-input-port-character-buffer-exception-procedure
                 _%e204435%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-procedure
                             (cons _%e204435%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn204432%_)
              (macro-nonempty-input-port-character-buffer-exception-procedure
               _%exn204432%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-procedure
                           (cons _%exn204432%_ '())))))))
  (define nonprocedure-operator-exception?
    (lambda (_%exn204428%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204428%_))
          (let ((_%e204430%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204428%_ 'exception))))
            (macro-nonprocedure-operator-exception? _%e204430%_))
          (macro-nonprocedure-operator-exception? _%exn204428%_))))
  (define nonprocedure-operator-exception-arguments
    (lambda (_%exn204424%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204424%_))
          (let ((_%e204426%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204424%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204426%_)
                (macro-nonprocedure-operator-exception-arguments _%e204426%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-arguments
                             (cons _%e204426%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204424%_)
              (macro-nonprocedure-operator-exception-arguments _%exn204424%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-arguments
                           (cons _%exn204424%_ '())))))))
  (define nonprocedure-operator-exception-code
    (lambda (_%exn204420%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204420%_))
          (let ((_%e204422%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204420%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204422%_)
                (macro-nonprocedure-operator-exception-code _%e204422%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-code
                             (cons _%e204422%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204420%_)
              (macro-nonprocedure-operator-exception-code _%exn204420%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-code
                           (cons _%exn204420%_ '())))))))
  (define nonprocedure-operator-exception-operator
    (lambda (_%exn204416%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204416%_))
          (let ((_%e204418%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204416%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204418%_)
                (macro-nonprocedure-operator-exception-operator _%e204418%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-operator
                             (cons _%e204418%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204416%_)
              (macro-nonprocedure-operator-exception-operator _%exn204416%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-operator
                           (cons _%exn204416%_ '())))))))
  (define nonprocedure-operator-exception-rte
    (lambda (_%exn204410%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204410%_))
          (let ((_%e204413%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204410%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204413%_)
                (macro-nonprocedure-operator-exception-rte _%e204413%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-rte
                             (cons _%e204413%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204410%_)
              (macro-nonprocedure-operator-exception-rte _%exn204410%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-rte
                           (cons _%exn204410%_ '())))))))
  (define not-in-compilation-context-exception?
    (lambda (_%exn204406%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204406%_))
          (let ((_%e204408%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204406%_ 'exception))))
            (macro-not-in-compilation-context-exception? _%e204408%_))
          (macro-not-in-compilation-context-exception? _%exn204406%_))))
  (define not-in-compilation-context-exception-arguments
    (lambda (_%exn204402%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204402%_))
          (let ((_%e204404%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204402%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e204404%_)
                (macro-not-in-compilation-context-exception-arguments
                 _%e204404%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-arguments
                             (cons _%e204404%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn204402%_)
              (macro-not-in-compilation-context-exception-arguments
               _%exn204402%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-arguments
                           (cons _%exn204402%_ '())))))))
  (define not-in-compilation-context-exception-procedure
    (lambda (_%exn204396%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204396%_))
          (let ((_%e204399%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204396%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e204399%_)
                (macro-not-in-compilation-context-exception-procedure
                 _%e204399%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-procedure
                             (cons _%e204399%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn204396%_)
              (macro-not-in-compilation-context-exception-procedure
               _%exn204396%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-procedure
                           (cons _%exn204396%_ '())))))))
  (define number-of-arguments-limit-exception?
    (lambda (_%exn204392%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204392%_))
          (let ((_%e204394%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204392%_ 'exception))))
            (macro-number-of-arguments-limit-exception? _%e204394%_))
          (macro-number-of-arguments-limit-exception? _%exn204392%_))))
  (define number-of-arguments-limit-exception-arguments
    (lambda (_%exn204388%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204388%_))
          (let ((_%e204390%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204388%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e204390%_)
                (macro-number-of-arguments-limit-exception-arguments
                 _%e204390%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-arguments
                             (cons _%e204390%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn204388%_)
              (macro-number-of-arguments-limit-exception-arguments
               _%exn204388%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-arguments
                           (cons _%exn204388%_ '())))))))
  (define number-of-arguments-limit-exception-procedure
    (lambda (_%exn204382%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204382%_))
          (let ((_%e204385%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204382%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e204385%_)
                (macro-number-of-arguments-limit-exception-procedure
                 _%e204385%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-procedure
                             (cons _%e204385%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn204382%_)
              (macro-number-of-arguments-limit-exception-procedure
               _%exn204382%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-procedure
                           (cons _%exn204382%_ '())))))))
  (define os-exception?
    (lambda (_%exn204378%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204378%_))
          (let ((_%e204380%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204378%_ 'exception))))
            (macro-os-exception? _%e204380%_))
          (macro-os-exception? _%exn204378%_))))
  (define os-exception-arguments
    (lambda (_%exn204374%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204374%_))
          (let ((_%e204376%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204374%_ 'exception))))
            (if (macro-os-exception? _%e204376%_)
                (macro-os-exception-arguments _%e204376%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-arguments (cons _%e204376%_ '())))))
          (if (macro-os-exception? _%exn204374%_)
              (macro-os-exception-arguments _%exn204374%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-arguments
                           (cons _%exn204374%_ '())))))))
  (define os-exception-code
    (lambda (_%exn204370%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204370%_))
          (let ((_%e204372%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204370%_ 'exception))))
            (if (macro-os-exception? _%e204372%_)
                (macro-os-exception-code _%e204372%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-code (cons _%e204372%_ '())))))
          (if (macro-os-exception? _%exn204370%_)
              (macro-os-exception-code _%exn204370%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-code (cons _%exn204370%_ '())))))))
  (define os-exception-message
    (lambda (_%exn204366%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204366%_))
          (let ((_%e204368%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204366%_ 'exception))))
            (if (macro-os-exception? _%e204368%_)
                (macro-os-exception-message _%e204368%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-message (cons _%e204368%_ '())))))
          (if (macro-os-exception? _%exn204366%_)
              (macro-os-exception-message _%exn204366%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-message (cons _%exn204366%_ '())))))))
  (define os-exception-procedure
    (lambda (_%exn204360%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204360%_))
          (let ((_%e204363%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204360%_ 'exception))))
            (if (macro-os-exception? _%e204363%_)
                (macro-os-exception-procedure _%e204363%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-procedure (cons _%e204363%_ '())))))
          (if (macro-os-exception? _%exn204360%_)
              (macro-os-exception-procedure _%exn204360%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-procedure
                           (cons _%exn204360%_ '())))))))
  (define permission-denied-exception?
    (lambda (_%exn204356%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204356%_))
          (let ((_%e204358%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204356%_ 'exception))))
            (macro-permission-denied-exception? _%e204358%_))
          (macro-permission-denied-exception? _%exn204356%_))))
  (define permission-denied-exception-arguments
    (lambda (_%exn204352%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204352%_))
          (let ((_%e204354%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204352%_ 'exception))))
            (if (macro-permission-denied-exception? _%e204354%_)
                (macro-permission-denied-exception-arguments _%e204354%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-arguments
                             (cons _%e204354%_ '())))))
          (if (macro-permission-denied-exception? _%exn204352%_)
              (macro-permission-denied-exception-arguments _%exn204352%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-arguments
                           (cons _%exn204352%_ '())))))))
  (define permission-denied-exception-procedure
    (lambda (_%exn204346%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204346%_))
          (let ((_%e204349%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204346%_ 'exception))))
            (if (macro-permission-denied-exception? _%e204349%_)
                (macro-permission-denied-exception-procedure _%e204349%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-procedure
                             (cons _%e204349%_ '())))))
          (if (macro-permission-denied-exception? _%exn204346%_)
              (macro-permission-denied-exception-procedure _%exn204346%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-procedure
                           (cons _%exn204346%_ '())))))))
  (define range-exception?
    (lambda (_%exn204342%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204342%_))
          (let ((_%e204344%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204342%_ 'exception))))
            (macro-range-exception? _%e204344%_))
          (macro-range-exception? _%exn204342%_))))
  (define range-exception-arg-id
    (lambda (_%exn204338%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204338%_))
          (let ((_%e204340%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204338%_ 'exception))))
            (if (macro-range-exception? _%e204340%_)
                (macro-range-exception-arg-id _%e204340%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arg-id (cons _%e204340%_ '())))))
          (if (macro-range-exception? _%exn204338%_)
              (macro-range-exception-arg-id _%exn204338%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arg-id
                           (cons _%exn204338%_ '())))))))
  (define range-exception-arguments
    (lambda (_%exn204334%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204334%_))
          (let ((_%e204336%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204334%_ 'exception))))
            (if (macro-range-exception? _%e204336%_)
                (macro-range-exception-arguments _%e204336%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arguments
                             (cons _%e204336%_ '())))))
          (if (macro-range-exception? _%exn204334%_)
              (macro-range-exception-arguments _%exn204334%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arguments
                           (cons _%exn204334%_ '())))))))
  (define range-exception-procedure
    (lambda (_%exn204328%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204328%_))
          (let ((_%e204331%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204328%_ 'exception))))
            (if (macro-range-exception? _%e204331%_)
                (macro-range-exception-procedure _%e204331%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-procedure
                             (cons _%e204331%_ '())))))
          (if (macro-range-exception? _%exn204328%_)
              (macro-range-exception-procedure _%exn204328%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-procedure
                           (cons _%exn204328%_ '())))))))
  (define rpc-remote-error-exception?
    (lambda (_%exn204324%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204324%_))
          (let ((_%e204326%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204324%_ 'exception))))
            (macro-rpc-remote-error-exception? _%e204326%_))
          (macro-rpc-remote-error-exception? _%exn204324%_))))
  (define rpc-remote-error-exception-arguments
    (lambda (_%exn204320%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204320%_))
          (let ((_%e204322%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204320%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e204322%_)
                (macro-rpc-remote-error-exception-arguments _%e204322%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-arguments
                             (cons _%e204322%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn204320%_)
              (macro-rpc-remote-error-exception-arguments _%exn204320%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-arguments
                           (cons _%exn204320%_ '())))))))
  (define rpc-remote-error-exception-message
    (lambda (_%exn204316%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204316%_))
          (let ((_%e204318%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204316%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e204318%_)
                (macro-rpc-remote-error-exception-message _%e204318%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-message
                             (cons _%e204318%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn204316%_)
              (macro-rpc-remote-error-exception-message _%exn204316%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-message
                           (cons _%exn204316%_ '())))))))
  (define rpc-remote-error-exception-procedure
    (lambda (_%exn204310%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204310%_))
          (let ((_%e204313%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204310%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e204313%_)
                (macro-rpc-remote-error-exception-procedure _%e204313%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-procedure
                             (cons _%e204313%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn204310%_)
              (macro-rpc-remote-error-exception-procedure _%exn204310%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-procedure
                           (cons _%exn204310%_ '())))))))
  (define scheduler-exception?
    (lambda (_%exn204306%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204306%_))
          (let ((_%e204308%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204306%_ 'exception))))
            (macro-scheduler-exception? _%e204308%_))
          (macro-scheduler-exception? _%exn204306%_))))
  (define scheduler-exception-reason
    (lambda (_%exn204300%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204300%_))
          (let ((_%e204303%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204300%_ 'exception))))
            (if (macro-scheduler-exception? _%e204303%_)
                (macro-scheduler-exception-reason _%e204303%_)
                (error '"not an instance"
                       'scheduler-exception?
                       (cons 'scheduler-exception-reason
                             (cons _%e204303%_ '())))))
          (if (macro-scheduler-exception? _%exn204300%_)
              (macro-scheduler-exception-reason _%exn204300%_)
              (error '"not an instance"
                     'scheduler-exception?
                     (cons 'scheduler-exception-reason
                           (cons _%exn204300%_ '())))))))
  (define sfun-conversion-exception?
    (lambda (_%exn204296%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204296%_))
          (let ((_%e204298%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204296%_ 'exception))))
            (macro-sfun-conversion-exception? _%e204298%_))
          (macro-sfun-conversion-exception? _%exn204296%_))))
  (define sfun-conversion-exception-arguments
    (lambda (_%exn204292%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204292%_))
          (let ((_%e204294%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204292%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204294%_)
                (macro-sfun-conversion-exception-arguments _%e204294%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-arguments
                             (cons _%e204294%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204292%_)
              (macro-sfun-conversion-exception-arguments _%exn204292%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-arguments
                           (cons _%exn204292%_ '())))))))
  (define sfun-conversion-exception-code
    (lambda (_%exn204288%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204288%_))
          (let ((_%e204290%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204288%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204290%_)
                (macro-sfun-conversion-exception-code _%e204290%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-code
                             (cons _%e204290%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204288%_)
              (macro-sfun-conversion-exception-code _%exn204288%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-code
                           (cons _%exn204288%_ '())))))))
  (define sfun-conversion-exception-message
    (lambda (_%exn204284%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204284%_))
          (let ((_%e204286%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204284%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204286%_)
                (macro-sfun-conversion-exception-message _%e204286%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-message
                             (cons _%e204286%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204284%_)
              (macro-sfun-conversion-exception-message _%exn204284%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-message
                           (cons _%exn204284%_ '())))))))
  (define sfun-conversion-exception-procedure
    (lambda (_%exn204278%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204278%_))
          (let ((_%e204281%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204278%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204281%_)
                (macro-sfun-conversion-exception-procedure _%e204281%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-procedure
                             (cons _%e204281%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204278%_)
              (macro-sfun-conversion-exception-procedure _%exn204278%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-procedure
                           (cons _%exn204278%_ '())))))))
  (define stack-overflow-exception?
    (lambda (_%exn204272%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204272%_))
          (let ((_%e204275%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204272%_ 'exception))))
            (macro-stack-overflow-exception? _%e204275%_))
          (macro-stack-overflow-exception? _%exn204272%_))))
  (define started-thread-exception?
    (lambda (_%exn204268%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204268%_))
          (let ((_%e204270%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204268%_ 'exception))))
            (macro-started-thread-exception? _%e204270%_))
          (macro-started-thread-exception? _%exn204268%_))))
  (define started-thread-exception-arguments
    (lambda (_%exn204264%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204264%_))
          (let ((_%e204266%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204264%_ 'exception))))
            (if (macro-started-thread-exception? _%e204266%_)
                (macro-started-thread-exception-arguments _%e204266%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-arguments
                             (cons _%e204266%_ '())))))
          (if (macro-started-thread-exception? _%exn204264%_)
              (macro-started-thread-exception-arguments _%exn204264%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-arguments
                           (cons _%exn204264%_ '())))))))
  (define started-thread-exception-procedure
    (lambda (_%exn204258%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204258%_))
          (let ((_%e204261%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204258%_ 'exception))))
            (if (macro-started-thread-exception? _%e204261%_)
                (macro-started-thread-exception-procedure _%e204261%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-procedure
                             (cons _%e204261%_ '())))))
          (if (macro-started-thread-exception? _%exn204258%_)
              (macro-started-thread-exception-procedure _%exn204258%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-procedure
                           (cons _%exn204258%_ '())))))))
  (define terminated-thread-exception?
    (lambda (_%exn204254%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204254%_))
          (let ((_%e204256%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204254%_ 'exception))))
            (macro-terminated-thread-exception? _%e204256%_))
          (macro-terminated-thread-exception? _%exn204254%_))))
  (define terminated-thread-exception-arguments
    (lambda (_%exn204250%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204250%_))
          (let ((_%e204252%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204250%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e204252%_)
                (macro-terminated-thread-exception-arguments _%e204252%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-arguments
                             (cons _%e204252%_ '())))))
          (if (macro-terminated-thread-exception? _%exn204250%_)
              (macro-terminated-thread-exception-arguments _%exn204250%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-arguments
                           (cons _%exn204250%_ '())))))))
  (define terminated-thread-exception-procedure
    (lambda (_%exn204244%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204244%_))
          (let ((_%e204247%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204244%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e204247%_)
                (macro-terminated-thread-exception-procedure _%e204247%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-procedure
                             (cons _%e204247%_ '())))))
          (if (macro-terminated-thread-exception? _%exn204244%_)
              (macro-terminated-thread-exception-procedure _%exn204244%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-procedure
                           (cons _%exn204244%_ '())))))))
  (define type-exception?
    (lambda (_%exn204240%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204240%_))
          (let ((_%e204242%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204240%_ 'exception))))
            (macro-type-exception? _%e204242%_))
          (macro-type-exception? _%exn204240%_))))
  (define type-exception-arg-id
    (lambda (_%exn204236%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204236%_))
          (let ((_%e204238%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204236%_ 'exception))))
            (if (macro-type-exception? _%e204238%_)
                (macro-type-exception-arg-id _%e204238%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arg-id (cons _%e204238%_ '())))))
          (if (macro-type-exception? _%exn204236%_)
              (macro-type-exception-arg-id _%exn204236%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arg-id
                           (cons _%exn204236%_ '())))))))
  (define type-exception-arguments
    (lambda (_%exn204232%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204232%_))
          (let ((_%e204234%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204232%_ 'exception))))
            (if (macro-type-exception? _%e204234%_)
                (macro-type-exception-arguments _%e204234%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arguments
                             (cons _%e204234%_ '())))))
          (if (macro-type-exception? _%exn204232%_)
              (macro-type-exception-arguments _%exn204232%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arguments
                           (cons _%exn204232%_ '())))))))
  (define type-exception-procedure
    (lambda (_%exn204228%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204228%_))
          (let ((_%e204230%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204228%_ 'exception))))
            (if (macro-type-exception? _%e204230%_)
                (macro-type-exception-procedure _%e204230%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-procedure
                             (cons _%e204230%_ '())))))
          (if (macro-type-exception? _%exn204228%_)
              (macro-type-exception-procedure _%exn204228%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-procedure
                           (cons _%exn204228%_ '())))))))
  (define type-exception-type-id
    (lambda (_%exn204222%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204222%_))
          (let ((_%e204225%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204222%_ 'exception))))
            (if (macro-type-exception? _%e204225%_)
                (macro-type-exception-type-id _%e204225%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-type-id (cons _%e204225%_ '())))))
          (if (macro-type-exception? _%exn204222%_)
              (macro-type-exception-type-id _%exn204222%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-type-id
                           (cons _%exn204222%_ '())))))))
  (define unbound-global-exception?
    (lambda (_%exn204218%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204218%_))
          (let ((_%e204220%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204218%_ 'exception))))
            (macro-unbound-global-exception? _%e204220%_))
          (macro-unbound-global-exception? _%exn204218%_))))
  (define unbound-global-exception-code
    (lambda (_%exn204214%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204214%_))
          (let ((_%e204216%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204214%_ 'exception))))
            (if (macro-unbound-global-exception? _%e204216%_)
                (macro-unbound-global-exception-code _%e204216%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-code
                             (cons _%e204216%_ '())))))
          (if (macro-unbound-global-exception? _%exn204214%_)
              (macro-unbound-global-exception-code _%exn204214%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-code
                           (cons _%exn204214%_ '())))))))
  (define unbound-global-exception-rte
    (lambda (_%exn204210%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204210%_))
          (let ((_%e204212%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204210%_ 'exception))))
            (if (macro-unbound-global-exception? _%e204212%_)
                (macro-unbound-global-exception-rte _%e204212%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-rte
                             (cons _%e204212%_ '())))))
          (if (macro-unbound-global-exception? _%exn204210%_)
              (macro-unbound-global-exception-rte _%exn204210%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-rte
                           (cons _%exn204210%_ '())))))))
  (define unbound-global-exception-variable
    (lambda (_%exn204204%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204204%_))
          (let ((_%e204207%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204204%_ 'exception))))
            (if (macro-unbound-global-exception? _%e204207%_)
                (macro-unbound-global-exception-variable _%e204207%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-variable
                             (cons _%e204207%_ '())))))
          (if (macro-unbound-global-exception? _%exn204204%_)
              (macro-unbound-global-exception-variable _%exn204204%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-variable
                           (cons _%exn204204%_ '())))))))
  (define unbound-key-exception?
    (lambda (_%exn204200%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204200%_))
          (let ((_%e204202%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204200%_ 'exception))))
            (macro-unbound-key-exception? _%e204202%_))
          (macro-unbound-key-exception? _%exn204200%_))))
  (define unbound-key-exception-arguments
    (lambda (_%exn204196%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204196%_))
          (let ((_%e204198%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204196%_ 'exception))))
            (if (macro-unbound-key-exception? _%e204198%_)
                (macro-unbound-key-exception-arguments _%e204198%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-arguments
                             (cons _%e204198%_ '())))))
          (if (macro-unbound-key-exception? _%exn204196%_)
              (macro-unbound-key-exception-arguments _%exn204196%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-arguments
                           (cons _%exn204196%_ '())))))))
  (define unbound-key-exception-procedure
    (lambda (_%exn204190%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204190%_))
          (let ((_%e204193%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204190%_ 'exception))))
            (if (macro-unbound-key-exception? _%e204193%_)
                (macro-unbound-key-exception-procedure _%e204193%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-procedure
                             (cons _%e204193%_ '())))))
          (if (macro-unbound-key-exception? _%exn204190%_)
              (macro-unbound-key-exception-procedure _%exn204190%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-procedure
                           (cons _%exn204190%_ '())))))))
  (define unbound-os-environment-variable-exception?
    (lambda (_%exn204186%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204186%_))
          (let ((_%e204188%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204186%_ 'exception))))
            (macro-unbound-os-environment-variable-exception? _%e204188%_))
          (macro-unbound-os-environment-variable-exception? _%exn204186%_))))
  (define unbound-os-environment-variable-exception-arguments
    (lambda (_%exn204182%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204182%_))
          (let ((_%e204184%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204182%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e204184%_)
                (macro-unbound-os-environment-variable-exception-arguments
                 _%e204184%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-arguments
                             (cons _%e204184%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn204182%_)
              (macro-unbound-os-environment-variable-exception-arguments
               _%exn204182%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-arguments
                           (cons _%exn204182%_ '())))))))
  (define unbound-os-environment-variable-exception-procedure
    (lambda (_%exn204176%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204176%_))
          (let ((_%e204179%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204176%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e204179%_)
                (macro-unbound-os-environment-variable-exception-procedure
                 _%e204179%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-procedure
                             (cons _%e204179%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn204176%_)
              (macro-unbound-os-environment-variable-exception-procedure
               _%exn204176%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-procedure
                           (cons _%exn204176%_ '())))))))
  (define unbound-serial-number-exception?
    (lambda (_%exn204172%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204172%_))
          (let ((_%e204174%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204172%_ 'exception))))
            (macro-unbound-serial-number-exception? _%e204174%_))
          (macro-unbound-serial-number-exception? _%exn204172%_))))
  (define unbound-serial-number-exception-arguments
    (lambda (_%exn204168%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204168%_))
          (let ((_%e204170%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204168%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e204170%_)
                (macro-unbound-serial-number-exception-arguments _%e204170%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-arguments
                             (cons _%e204170%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn204168%_)
              (macro-unbound-serial-number-exception-arguments _%exn204168%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-arguments
                           (cons _%exn204168%_ '())))))))
  (define unbound-serial-number-exception-procedure
    (lambda (_%exn204162%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204162%_))
          (let ((_%e204165%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204162%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e204165%_)
                (macro-unbound-serial-number-exception-procedure _%e204165%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-procedure
                             (cons _%e204165%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn204162%_)
              (macro-unbound-serial-number-exception-procedure _%exn204162%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-procedure
                           (cons _%exn204162%_ '())))))))
  (define uncaught-exception?
    (lambda (_%exn204158%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204158%_))
          (let ((_%e204160%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204158%_ 'exception))))
            (macro-uncaught-exception? _%e204160%_))
          (macro-uncaught-exception? _%exn204158%_))))
  (define uncaught-exception-arguments
    (lambda (_%exn204154%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204154%_))
          (let ((_%e204156%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204154%_ 'exception))))
            (if (macro-uncaught-exception? _%e204156%_)
                (macro-uncaught-exception-arguments _%e204156%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-arguments
                             (cons _%e204156%_ '())))))
          (if (macro-uncaught-exception? _%exn204154%_)
              (macro-uncaught-exception-arguments _%exn204154%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-arguments
                           (cons _%exn204154%_ '())))))))
  (define uncaught-exception-procedure
    (lambda (_%exn204150%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204150%_))
          (let ((_%e204152%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204150%_ 'exception))))
            (if (macro-uncaught-exception? _%e204152%_)
                (macro-uncaught-exception-procedure _%e204152%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-procedure
                             (cons _%e204152%_ '())))))
          (if (macro-uncaught-exception? _%exn204150%_)
              (macro-uncaught-exception-procedure _%exn204150%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-procedure
                           (cons _%exn204150%_ '())))))))
  (define uncaught-exception-reason
    (lambda (_%exn204144%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204144%_))
          (let ((_%e204147%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204144%_ 'exception))))
            (if (macro-uncaught-exception? _%e204147%_)
                (macro-uncaught-exception-reason _%e204147%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-reason
                             (cons _%e204147%_ '())))))
          (if (macro-uncaught-exception? _%exn204144%_)
              (macro-uncaught-exception-reason _%exn204144%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-reason
                           (cons _%exn204144%_ '())))))))
  (define uninitialized-thread-exception?
    (lambda (_%exn204140%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204140%_))
          (let ((_%e204142%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204140%_ 'exception))))
            (macro-uninitialized-thread-exception? _%e204142%_))
          (macro-uninitialized-thread-exception? _%exn204140%_))))
  (define uninitialized-thread-exception-arguments
    (lambda (_%exn204136%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204136%_))
          (let ((_%e204138%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204136%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e204138%_)
                (macro-uninitialized-thread-exception-arguments _%e204138%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-arguments
                             (cons _%e204138%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn204136%_)
              (macro-uninitialized-thread-exception-arguments _%exn204136%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-arguments
                           (cons _%exn204136%_ '())))))))
  (define uninitialized-thread-exception-procedure
    (lambda (_%exn204130%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204130%_))
          (let ((_%e204133%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204130%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e204133%_)
                (macro-uninitialized-thread-exception-procedure _%e204133%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-procedure
                             (cons _%e204133%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn204130%_)
              (macro-uninitialized-thread-exception-procedure _%exn204130%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-procedure
                           (cons _%exn204130%_ '())))))))
  (define unknown-keyword-argument-exception?
    (lambda (_%exn204126%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204126%_))
          (let ((_%e204128%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204126%_ 'exception))))
            (macro-unknown-keyword-argument-exception? _%e204128%_))
          (macro-unknown-keyword-argument-exception? _%exn204126%_))))
  (define unknown-keyword-argument-exception-arguments
    (lambda (_%exn204122%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204122%_))
          (let ((_%e204124%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204122%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e204124%_)
                (macro-unknown-keyword-argument-exception-arguments
                 _%e204124%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-arguments
                             (cons _%e204124%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn204122%_)
              (macro-unknown-keyword-argument-exception-arguments
               _%exn204122%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-arguments
                           (cons _%exn204122%_ '())))))))
  (define unknown-keyword-argument-exception-procedure
    (lambda (_%exn204116%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204116%_))
          (let ((_%e204119%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204116%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e204119%_)
                (macro-unknown-keyword-argument-exception-procedure
                 _%e204119%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-procedure
                             (cons _%e204119%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn204116%_)
              (macro-unknown-keyword-argument-exception-procedure
               _%exn204116%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-procedure
                           (cons _%exn204116%_ '())))))))
  (define unterminated-process-exception?
    (lambda (_%exn204112%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204112%_))
          (let ((_%e204114%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204112%_ 'exception))))
            (macro-unterminated-process-exception? _%e204114%_))
          (macro-unterminated-process-exception? _%exn204112%_))))
  (define unterminated-process-exception-arguments
    (lambda (_%exn204108%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204108%_))
          (let ((_%e204110%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204108%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e204110%_)
                (macro-unterminated-process-exception-arguments _%e204110%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-arguments
                             (cons _%e204110%_ '())))))
          (if (macro-unterminated-process-exception? _%exn204108%_)
              (macro-unterminated-process-exception-arguments _%exn204108%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-arguments
                           (cons _%exn204108%_ '())))))))
  (define unterminated-process-exception-procedure
    (lambda (_%exn204102%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204102%_))
          (let ((_%e204105%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204102%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e204105%_)
                (macro-unterminated-process-exception-procedure _%e204105%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-procedure
                             (cons _%e204105%_ '())))))
          (if (macro-unterminated-process-exception? _%exn204102%_)
              (macro-unterminated-process-exception-procedure _%exn204102%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-procedure
                           (cons _%exn204102%_ '())))))))
  (define wrong-number-of-arguments-exception?
    (lambda (_%exn204098%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204098%_))
          (let ((_%e204100%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204098%_ 'exception))))
            (macro-wrong-number-of-arguments-exception? _%e204100%_))
          (macro-wrong-number-of-arguments-exception? _%exn204098%_))))
  (define wrong-number-of-arguments-exception-arguments
    (lambda (_%exn204094%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204094%_))
          (let ((_%e204096%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204094%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e204096%_)
                (macro-wrong-number-of-arguments-exception-arguments
                 _%e204096%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-arguments
                             (cons _%e204096%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn204094%_)
              (macro-wrong-number-of-arguments-exception-arguments
               _%exn204094%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-arguments
                           (cons _%exn204094%_ '())))))))
  (define wrong-number-of-arguments-exception-procedure
    (lambda (_%exn204088%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204088%_))
          (let ((_%e204091%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204088%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e204091%_)
                (macro-wrong-number-of-arguments-exception-procedure
                 _%e204091%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-procedure
                             (cons _%e204091%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn204088%_)
              (macro-wrong-number-of-arguments-exception-procedure
               _%exn204088%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-procedure
                           (cons _%exn204088%_ '())))))))
  (define wrong-number-of-values-exception?
    (lambda (_%exn204084%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204084%_))
          (let ((_%e204086%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204084%_ 'exception))))
            (macro-wrong-number-of-values-exception? _%e204086%_))
          (macro-wrong-number-of-values-exception? _%exn204084%_))))
  (define wrong-number-of-values-exception-vals
    (lambda (_%exn204078%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204078%_))
          (let ((_%e204081%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204078%_ 'exception))))
            (if (macro-wrong-number-of-values-exception? _%e204081%_)
                (macro-wrong-number-of-values-exception-vals _%e204081%_)
                (error '"not an instance"
                       'wrong-number-of-values-exception?
                       (cons 'wrong-number-of-values-exception-vals
                             (cons _%e204081%_ '())))))
          (if (macro-wrong-number-of-values-exception? _%exn204078%_)
              (macro-wrong-number-of-values-exception-vals _%exn204078%_)
              (error '"not an instance"
                     'wrong-number-of-values-exception?
                     (cons 'wrong-number-of-values-exception-vals
                           (cons _%exn204078%_ '())))))))
  (define wrong-processor-c-return-exception?
    (lambda (_%exn204072%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204072%_))
          (let ((_%e204075%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204072%_ 'exception))))
            (macro-wrong-processor-c-return-exception? _%e204075%_))
          (macro-wrong-processor-c-return-exception? _%exn204072%_)))))
