(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#inference-proof::t
    (let ((__tmp288950 (list))
          (__tmp288949
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-proof::t
       'inference-proof
       __tmp288950
       '(goal source premises)
       __tmp288949
       '#f)))
  (define gxc#inference-proof?
    (let () (##fast-call __make-class-predicate gxc#inference-proof::t)))
  (define gxc#make-inference-proof
    (lambda _%$args288919%_
      (##apply make-instance gxc#inference-proof::t _%$args288919%_)))
  (define gxc#inference-proof-goal
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-proof::t 'goal)))
  (define gxc#inference-proof-source
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-proof::t 'source)))
  (define gxc#inference-proof-premises
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#inference-proof::t
       'premises)))
  (define gxc#inference-proof-goal-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-proof::t 'goal)))
  (define gxc#inference-proof-source-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-proof::t 'source)))
  (define gxc#inference-proof-premises-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#inference-proof::t
       'premises)))
  (define gxc#&inference-proof-goal
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'goal)))
  (define gxc#&inference-proof-source
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'source)))
  (define gxc#&inference-proof-premises
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'premises)))
  (define gxc#&inference-proof-goal-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'goal)))
  (define gxc#&inference-proof-source-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'source)))
  (define gxc#&inference-proof-premises-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'premises)))
  (define gxc#inference-answer::t
    (let ((__tmp288952 (list))
          (__tmp288951
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-answer::t
       'inference-answer
       __tmp288952
       '(status proof)
       __tmp288951
       '#f)))
  (define gxc#inference-answer?
    (let () (##fast-call __make-class-predicate gxc#inference-answer::t)))
  (define gxc#inference-answer-status
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#inference-answer::t
       'status)))
  (define gxc#inference-answer-proof
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-answer::t 'proof)))
  (define gxc#inference-answer-unchecked-status-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-answer::t 'status)))
  (define gxc#inference-answer-unchecked-proof-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-answer::t 'proof)))
  (define gxc#&inference-answer-status
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-answer::t
       'status)))
  (define gxc#&inference-answer-proof
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-answer::t
       'proof)))
  (define gxc#&inference-answer-unchecked-status-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-answer::t
       'status)))
  (define gxc#&inference-answer-unchecked-proof-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-answer::t
       'proof)))
  (define gxc#__make-inference-answer
    (lambda (_%status288894%_ _%proof288895%_)
      (let* ((_%status288904%_ _%status288894%_)
             (_%proof288909%_ _%proof288895%_))
        (##structure
         gxc#inference-answer::t
         _%status288904%_
         _%proof288909%_))))
  (define gxc#make-inference-answer
    (lambda (_%status288858%_ _%proof288859%_)
      (let* ((_%status288871%_
              (let ((_%val288868%_ _%status288858%_))
                (if (symbol? _%val288868%_)
                    _%val288868%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(symbol? val)
                         _%val288868%_))
                      '#!void))))
             (_%proof288884%_
              (let ((_%val288876%_ _%proof288859%_))
                (if (or (not _%val288876%_)
                        (##structure-direct-instance-of?
                         _%val288876%_
                         'gxc#inference-proof::t))
                    _%val288876%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '((lambda (val) (or (not val) (inference-proof? val)))
                           val)
                         _%val288876%_))
                      '#!void)))))
        (gxc#__make-inference-answer _%status288871%_ _%proof288884%_))))
  (define gxc#__inference-answer-status-set!
    (lambda (_%$obj288833%_ _%status288834%_)
      (let* ((_%$obj288843%_ _%$obj288833%_)
             (_%status288848%_ _%status288834%_))
        (##unchecked-structure-set!
         _%$obj288843%_
         _%status288848%_
         '1
         '#f
         '#f))))
  (define gxc#inference-answer-status-set!
    (lambda (_%$obj288801%_ _%status288802%_)
      (let* ((_%$obj288815%_
              (let ((_%val288812%_ _%$obj288801%_))
                (if (##structure-direct-instance-of?
                     _%val288812%_
                     'gxc#inference-answer::t)
                    _%val288812%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(inference-answer? val)
                         _%val288812%_))
                      '#!void))))
             (_%status288823%_
              (let ((_%val288820%_ _%status288802%_))
                (if (symbol? _%val288820%_)
                    _%val288820%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(symbol? val)
                         _%val288820%_))
                      '#!void)))))
        (gxc#__inference-answer-status-set! _%$obj288815%_ _%status288823%_))))
  (define gxc#__inference-answer-proof-set!
    (lambda (_%$obj288776%_ _%proof288777%_)
      (let* ((_%$obj288786%_ _%$obj288776%_) (_%proof288791%_ _%proof288777%_))
        (##unchecked-structure-set!
         _%$obj288786%_
         _%proof288791%_
         '2
         '#f
         '#f))))
  (define gxc#inference-answer-proof-set!
    (lambda (_%$obj288738%_ _%proof288740%_)
      (let* ((_%$obj288753%_
              (let ((_%val288750%_ _%$obj288738%_))
                (if (##structure-direct-instance-of?
                     _%val288750%_
                     'gxc#inference-answer::t)
                    _%val288750%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(inference-answer? val)
                         _%val288750%_))
                      '#!void))))
             (_%proof288766%_
              (let ((_%val288758%_ _%proof288740%_))
                (if (or (not _%val288758%_)
                        (##structure-direct-instance-of?
                         _%val288758%_
                         'gxc#inference-proof::t))
                    _%val288758%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '((lambda (val) (or (not val) (inference-proof? val)))
                           val)
                         _%val288758%_))
                      '#!void)))))
        (gxc#__inference-answer-proof-set! _%$obj288753%_ _%proof288766%_))))
  (define gxc#inference-guard::t
    (let ((__tmp288954 (list))
          (__tmp288953
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-guard::t
       'inference-guard
       __tmp288954
       '(arity test)
       __tmp288953
       '#f)))
  (define gxc#inference-guard?
    (let () (##fast-call __make-class-predicate gxc#inference-guard::t)))
  (define gxc#inference-guard-arity
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-guard::t 'arity)))
  (define gxc#inference-guard-test
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-guard::t 'test)))
  (define gxc#inference-guard-unchecked-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-guard::t 'arity)))
  (define gxc#inference-guard-unchecked-test-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-guard::t 'test)))
  (define gxc#&inference-guard-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-guard::t
       'arity)))
  (define gxc#&inference-guard-test
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-guard::t
       'test)))
  (define gxc#&inference-guard-unchecked-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-guard::t
       'arity)))
  (define gxc#&inference-guard-unchecked-test-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-guard::t
       'test)))
  (define gxc#__make-inference-guard
    (lambda (_%arity288713%_ _%test288714%_)
      (let* ((_%arity288723%_ _%arity288713%_) (_%test288728%_ _%test288714%_))
        (##structure gxc#inference-guard::t _%arity288723%_ _%test288728%_))))
  (define gxc#make-inference-guard
    (lambda (_%arity288682%_ _%test288683%_)
      (let* ((_%arity288695%_
              (let ((_%val288692%_ _%arity288682%_))
                (if (fixnum? _%val288692%_)
                    _%val288692%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(fixnum? val)
                         _%val288692%_))
                      '#!void))))
             (_%test288703%_
              (let ((_%val288700%_ _%test288683%_))
                (if (procedure? _%val288700%_)
                    _%val288700%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(procedure? val)
                         _%val288700%_))
                      '#!void)))))
        (gxc#__make-inference-guard _%arity288695%_ _%test288703%_))))
  (define gxc#__inference-guard-arity-set!
    (lambda (_%$obj288657%_ _%arity288658%_)
      (let* ((_%$obj288667%_ _%$obj288657%_) (_%arity288672%_ _%arity288658%_))
        (##unchecked-structure-set!
         _%$obj288667%_
         _%arity288672%_
         '1
         '#f
         '#f))))
  (define gxc#inference-guard-arity-set!
    (lambda (_%$obj288625%_ _%arity288626%_)
      (let* ((_%$obj288639%_
              (let ((_%val288636%_ _%$obj288625%_))
                (if (##structure-direct-instance-of?
                     _%val288636%_
                     'gxc#inference-guard::t)
                    _%val288636%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(inference-guard? val)
                         _%val288636%_))
                      '#!void))))
             (_%arity288647%_
              (let ((_%val288644%_ _%arity288626%_))
                (if (fixnum? _%val288644%_)
                    _%val288644%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(fixnum? val)
                         _%val288644%_))
                      '#!void)))))
        (gxc#__inference-guard-arity-set! _%$obj288639%_ _%arity288647%_))))
  (define gxc#__inference-guard-test-set!
    (lambda (_%$obj288600%_ _%test288601%_)
      (let* ((_%$obj288610%_ _%$obj288600%_) (_%test288615%_ _%test288601%_))
        (##unchecked-structure-set!
         _%$obj288610%_
         _%test288615%_
         '2
         '#f
         '#f))))
  (define gxc#inference-guard-test-set!
    (lambda (_%$obj288567%_ _%test288569%_)
      (let* ((_%$obj288582%_
              (let ((_%val288579%_ _%$obj288567%_))
                (if (##structure-direct-instance-of?
                     _%val288579%_
                     'gxc#inference-guard::t)
                    _%val288579%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(inference-guard? val)
                         _%val288579%_))
                      '#!void))))
             (_%test288590%_
              (let ((_%val288587%_ _%test288569%_))
                (if (procedure? _%val288587%_)
                    _%val288587%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/inference
                         '(procedure? val)
                         _%val288587%_))
                      '#!void)))))
        (gxc#__inference-guard-test-set! _%$obj288582%_ _%test288590%_))))
  (define gxc#integer-comparison
    (lambda (_%compare288533%_)
      (let* ((_%arity288535%_ '2)
             (_%test288548%_
              (lambda (_%operands288538%_)
                (let ((_%a288545%_ (car _%operands288538%_))
                      (_%b288546%_ (cadr _%operands288538%_)))
                  (if (exact-integer? _%a288545%_)
                      (if (exact-integer? _%b288546%_)
                          (_%compare288533%_ _%a288545%_ _%b288546%_)
                          '#f)
                      '#f))))
             (_%arity288555%_
              (let ((_%val288552%_ _%arity288535%_)) _%val288552%_))
             (_%test288563%_
              (let ((_%val288560%_ _%test288548%_)) _%val288560%_)))
        (gxc#__make-inference-guard _%arity288555%_ _%test288563%_))))
  (define gxc#integer-operations
    (let ((_%ht288527%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '4))))
      (let () (##fast-call hash-put! _%ht288527%_ '+ +))
      (let () (##fast-call hash-put! _%ht288527%_ '- -))
      (let () (##fast-call hash-put! _%ht288527%_ '* *))
      (let ((__tmp288955
             (lambda (_%x288530%_ _%y288531%_)
               (if (zero? _%y288531%_) '#f (/ _%x288530%_ _%y288531%_)))))
        (##fast-call hash-put! _%ht288527%_ '/ __tmp288955))
      _%ht288527%_))
  (define gxc#inference-integer-result
    (lambda (_%op288480%_ _%x288481%_ _%y288482%_)
      (if (exact-integer? _%x288481%_)
          (if (exact-integer? _%y288482%_)
              (let ((_%$%proc288483288517%_
                     (let* ((_%h288491%_ gxc#integer-operations)
                            (_%key288494%_ _%op288480%_)
                            (_%key288515%_
                             (let ((_%owner288507%_ _%h288491%_)
                                   (_%candidate288509%_ _%key288494%_))
                               _%candidate288509%_)))
                       (##fast-call __hash-get _%h288491%_ _%key288515%_))))
                (if _%$%proc288483288517%_
                    (let* ((_%proc288519%_ _%$%proc288483288517%_)
                           (_%$%n288520288522%_
                            (_%proc288519%_ _%x288481%_ _%y288482%_)))
                      (if _%$%n288520288522%_
                          (let ((_%n288524%_ _%$%n288520288522%_))
                            (if (exact-integer? _%n288524%_) _%n288524%_ '#f))
                          '#f))
                    '#f))
              '#f)
          '#f)))
  (define gxc#inference-guards
    (let ((_%ht288230%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '5))))
      (let ((__tmp288956 (gxc#integer-comparison <)))
        (##fast-call hash-put! _%ht288230%_ 'integer< __tmp288956))
      (let ((__tmp288957 (gxc#integer-comparison <=)))
        (##fast-call hash-put! _%ht288230%_ 'integer<= __tmp288957))
      (let ((__tmp288958
             (let* ((_%arity288233%_ '3)
                    (_%test288289%_
                     (lambda (_%args288236%_)
                       (let* ((_%$%args288242288253%_ _%args288236%_)
                              (_%$%E288244288256%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args288242288253%_
                                          '([lower upper greatest])))
                                 '#!void))
                              (_%$%K288245288265%_
                               (lambda (_%greatest288259%_
                                        _%upper288260%_
                                        _%lower288261%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args288236%_))
                                     (let ((_%digits288263%_
                                            (integer-length
                                             _%greatest288259%_)))
                                       (<= (- _%digits288263%_)
                                           _%lower288261%_
                                           _%upper288260%_
                                           _%digits288263%_))
                                     '#f))))
                         (if (pair? _%$%args288242288253%_)
                             (let ((_%$%hd288246288268%_
                                    (##car _%$%args288242288253%_))
                                   (_%$%tl288247288270%_
                                    (##cdr _%$%args288242288253%_)))
                               (let ((_%lower288273%_ _%$%hd288246288268%_))
                                 (if (pair? _%$%tl288247288270%_)
                                     (let ((_%$%hd288248288275%_
                                            (##car _%$%tl288247288270%_))
                                           (_%$%tl288249288277%_
                                            (##cdr _%$%tl288247288270%_)))
                                       (let ((_%upper288280%_
                                              _%$%hd288248288275%_))
                                         (if (pair? _%$%tl288249288277%_)
                                             (let ((_%$%hd288250288282%_
                                                    (##car _%$%tl288249288277%_))
                                                   (_%$%tl288251288284%_
                                                    (##cdr _%$%tl288249288277%_)))
                                               (let ((_%greatest288287%_
                                                      _%$%hd288250288282%_))
                                                 (if (null? _%$%tl288251288284%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K288245288265%_
                                                        _%greatest288287%_
                                                        _%upper288280%_
                                                        _%lower288273%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E288244288256%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E288244288256%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E288244288256%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E288244288256%_))))))
                    (_%arity288296%_
                     (let ((_%val288293%_ _%arity288233%_)) _%val288293%_))
                    (_%test288304%_
                     (let ((_%val288301%_ _%test288289%_)) _%val288301%_)))
               (gxc#__make-inference-guard _%arity288296%_ _%test288304%_))))
        (##fast-call hash-put! _%ht288230%_ 'shift-count-range __tmp288958))
      (let ((__tmp288959
             (let* ((_%arity288308%_ '3)
                    (_%test288364%_
                     (lambda (_%args288311%_)
                       (let* ((_%$%args288316288327%_ _%args288311%_)
                              (_%$%E288318288330%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args288316288327%_
                                          '([value count greatest])))
                                 '#!void))
                              (_%$%K288319288340%_
                               (lambda (_%greatest288333%_
                                        _%count288334%_
                                        _%value288335%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args288311%_))
                                     (if (>= _%count288334%_ '0)
                                         (let ((_%$e288337%_
                                                (zero? _%value288335%_)))
                                           (if _%$e288337%_
                                               _%$e288337%_
                                               (<= (+ (integer-length
                                                       _%value288335%_)
                                                      _%count288334%_)
                                                   (integer-length
                                                    _%greatest288333%_))))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args288316288327%_)
                             (let ((_%$%hd288320288343%_
                                    (##car _%$%args288316288327%_))
                                   (_%$%tl288321288345%_
                                    (##cdr _%$%args288316288327%_)))
                               (let ((_%value288348%_ _%$%hd288320288343%_))
                                 (if (pair? _%$%tl288321288345%_)
                                     (let ((_%$%hd288322288350%_
                                            (##car _%$%tl288321288345%_))
                                           (_%$%tl288323288352%_
                                            (##cdr _%$%tl288321288345%_)))
                                       (let ((_%count288355%_
                                              _%$%hd288322288350%_))
                                         (if (pair? _%$%tl288323288352%_)
                                             (let ((_%$%hd288324288357%_
                                                    (##car _%$%tl288323288352%_))
                                                   (_%$%tl288325288359%_
                                                    (##cdr _%$%tl288323288352%_)))
                                               (let ((_%greatest288362%_
                                                      _%$%hd288324288357%_))
                                                 (if (null? _%$%tl288325288359%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K288319288340%_
                                                        _%greatest288362%_
                                                        _%count288355%_
                                                        _%value288348%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E288318288330%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E288318288330%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E288318288330%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E288318288330%_))))))
                    (_%arity288371%_
                     (let ((_%val288368%_ _%arity288308%_)) _%val288368%_))
                    (_%test288379%_
                     (let ((_%val288376%_ _%test288364%_)) _%val288376%_)))
               (gxc#__make-inference-guard _%arity288371%_ _%test288379%_))))
        (##fast-call hash-put! _%ht288230%_ 'left-shift-fits __tmp288959))
      (let ((__tmp288960
             (let* ((_%arity288383%_ '5)
                    (_%test288461%_
                     (lambda (_%args288386%_)
                       (let* ((_%$%args288391288406%_ _%args288386%_)
                              (_%$%E288393288409%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args288391288406%_
                                          '([op lo a b hi])))
                                 '#!void))
                              (_%$%K288394288423%_
                               (lambda (_%hi288412%_
                                        _%b288413%_
                                        _%a288414%_
                                        _%lo288415%_
                                        _%op288416%_)
                                 (if (exact-integer? _%lo288415%_)
                                     (if (exact-integer? _%hi288412%_)
                                         (let ((_%$%n288417288419%_
                                                (gxc#inference-integer-result
                                                 _%op288416%_
                                                 _%a288414%_
                                                 _%b288413%_)))
                                           (if _%$%n288417288419%_
                                               (let ((_%n288421%_
                                                      _%$%n288417288419%_))
                                                 (<= _%lo288415%_
                                                     _%n288421%_
                                                     _%hi288412%_))
                                               '#f))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args288391288406%_)
                             (let ((_%$%hd288395288426%_
                                    (##car _%$%args288391288406%_))
                                   (_%$%tl288396288428%_
                                    (##cdr _%$%args288391288406%_)))
                               (let ((_%op288431%_ _%$%hd288395288426%_))
                                 (if (pair? _%$%tl288396288428%_)
                                     (let ((_%$%hd288397288433%_
                                            (##car _%$%tl288396288428%_))
                                           (_%$%tl288398288435%_
                                            (##cdr _%$%tl288396288428%_)))
                                       (let ((_%lo288438%_
                                              _%$%hd288397288433%_))
                                         (if (pair? _%$%tl288398288435%_)
                                             (let ((_%$%hd288399288440%_
                                                    (##car _%$%tl288398288435%_))
                                                   (_%$%tl288400288442%_
                                                    (##cdr _%$%tl288398288435%_)))
                                               (let ((_%a288445%_
                                                      _%$%hd288399288440%_))
                                                 (if (pair? _%$%tl288400288442%_)
                                                     (let ((_%$%hd288401288447%_
                                                            (##car _%$%tl288400288442%_))
                                                           (_%$%tl288402288449%_
                                                            (##cdr _%$%tl288400288442%_)))
                                                       (let ((_%b288452%_
                                                              _%$%hd288401288447%_))
                                                         (if (pair? _%$%tl288402288449%_)
                                                             (let ((_%$%hd288403288454%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl288402288449%_))
                           (_%$%tl288404288456%_ (##cdr _%$%tl288402288449%_)))
                       (let ((_%hi288459%_ _%$%hd288403288454%_))
                         (if (null? _%$%tl288404288456%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K288394288423%_
                                _%hi288459%_
                                _%b288452%_
                                _%a288445%_
                                _%lo288438%_
                                _%op288431%_))
                             (let ()
                               (declare (not safe))
                               (_%$%E288393288409%_)))))
                     (let () (declare (not safe)) (_%$%E288393288409%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E288393288409%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E288393288409%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E288393288409%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E288393288409%_))))))
                    (_%arity288468%_
                     (let ((_%val288465%_ _%arity288383%_)) _%val288465%_))
                    (_%test288476%_
                     (let ((_%val288473%_ _%test288461%_)) _%val288473%_)))
               (gxc#__make-inference-guard _%arity288468%_ _%test288476%_))))
        (##fast-call
         hash-put!
         _%ht288230%_
         'integer-result-in-range
         __tmp288960))
      _%ht288230%_))
  (define gxc#make-inference-rules
    (lambda ()
      (let ()
        (##fast-call
         make-hash-table__%
         '#f
         absent-value
         '0
         eq?
         symbolic-hash
         absent-value
         absent-value
         absent-value))))
  (define gxc#inference-variable?
    (lambda (_%x288225%_)
      (if (symbol? _%x288225%_)
          (let ((_%s288227%_ (##symbol->string _%x288225%_)))
            (if (##fxpositive? (##string-length _%s288227%_))
                (##char=? (##string-ref _%s288227%_ '0) '#\?)
                '#f))
          '#f)))
  (define gxc#__inference-add-rule!
    (lambda (_%rules288009%_ _%name288010%_ _%head288011%_ _%premises288012%_)
      (let ((_%rules288021%_ _%rules288009%_))
        (letrec ((_%atom?288033%_
                  (lambda (_%x288221%_)
                    (if (list? _%x288221%_)
                        (if (pair? _%x288221%_)
                            (if (symbol? (##car _%x288221%_))
                                (if (gxc#inference-variable?
                                     (##car _%x288221%_))
                                    '#f
                                    (let ((__tmp288962
                                           (lambda (_%term288223%_)
                                             (not (pair? _%term288223%_))))
                                          (__tmp288961 (##cdr _%x288221%_)))
                                      (##fast-call
                                       andmap__0
                                       __tmp288962
                                       __tmp288961)))
                                '#f)
                            '#f)
                        '#f)))
                 (_%grounded?288034%_
                  (lambda (_%terms288213%_ _%bound288214%_)
                    (let ((__tmp288963
                           (lambda (_%v288216%_)
                             (let ((_%$e288218%_
                                    (not (gxc#inference-variable?
                                          _%v288216%_))))
                               (if _%$e288218%_
                                   _%$e288218%_
                                   (memq _%v288216%_ _%bound288214%_))))))
                      (##fast-call andmap__0 __tmp288963 _%terms288213%_))))
                 (_%bindings-valid?288035%_
                  (lambda (_%rest288133%_ _%bound288134%_)
                    (let* ((_%$%rest288135288144%_ _%rest288133%_)
                           (_%$%E288138288148%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%rest288135288144%_
                                       '([])
                                       '([premise . tail])))
                              '#!void)))
                      (let ((_%$%K288142288210%_
                             (lambda ()
                               (let ((__tmp288964 (cdr _%head288011%_)))
                                 (declare (not safe))
                                 (_%grounded?288034%_
                                  __tmp288964
                                  _%bound288134%_))))
                            (_%$%K288139288194%_
                             (lambda (_%tail288152%_ _%premise288153%_)
                               (let ((_%guard288191%_
                                      (let* ((_%h288165%_ gxc#inference-guards)
                                             (_%key288168%_
                                              (car _%premise288153%_))
                                             (_%key288189%_
                                              (let ((_%owner288181%_
                                                     _%h288165%_)
                                                    (_%candidate288183%_
                                                     _%key288168%_))
                                                _%candidate288183%_)))
                                        (##fast-call
                                         __hash-get
                                         _%h288165%_
                                         _%key288189%_)))
                                     (_%args288192%_ (cdr _%premise288153%_)))
                                 (if _%guard288191%_
                                     (if (##fx= (length _%args288192%_)
                                                (##direct-structure-ref
                                                 _%guard288191%_
                                                 '1
                                                 gxc#inference-guard::t
                                                 '#f))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%grounded?288034%_
                                                _%args288192%_
                                                _%bound288134%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%bindings-valid?288035%_
                                                _%tail288152%_
                                                _%bound288134%_))
                                             '#f)
                                         '#f)
                                     (let ((__tmp288965
                                            (append _%args288192%_
                                                    _%bound288134%_)))
                                       (declare (not safe))
                                       (_%bindings-valid?288035%_
                                        _%tail288152%_
                                        __tmp288965)))))))
                        (let ((_%$%try-match288137288206%_
                               (lambda ()
                                 (if (pair? _%$%rest288135288144%_)
                                     (let ((_%$%tl288141288199%_
                                            (##cdr _%$%rest288135288144%_))
                                           (_%$%hd288140288197%_
                                            (##car _%$%rest288135288144%_)))
                                       (let ((_%premise288202%_
                                              _%$%hd288140288197%_)
                                             (_%tail288204%_
                                              _%$%tl288141288199%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K288139288194%_
                                            _%tail288204%_
                                            _%premise288202%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E288138288148%_))))))
                          (if (null? _%$%rest288135288144%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K288142288210%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match288137288206%_)))))))))
          (if (and (symbol? _%name288010%_)
                   (let ()
                     (declare (not safe))
                     (_%atom?288033%_ _%head288011%_))
                   (if (let* ((_%h288044%_ gxc#inference-guards)
                              (_%key288047%_ (car _%head288011%_))
                              (_%key288068%_
                               (let ((_%owner288060%_ _%h288044%_)
                                     (_%candidate288062%_ _%key288047%_))
                                 _%candidate288062%_)))
                         (##fast-call __hash-get _%h288044%_ _%key288068%_))
                       '#f
                       (and (list? _%premises288012%_)
                            (let ()
                              (##fast-call
                               andmap__0
                               _%atom?288033%_
                               _%premises288012%_))
                            (let ()
                              (declare (not safe))
                              (_%bindings-valid?288035%_
                               _%premises288012%_
                               '())))))
              '#!void
              (let ()
                (declare (not safe))
                (error '"Malformed inference rule"
                       _%name288010%_
                       _%head288011%_
                       _%premises288012%_)))
          (let* ((_%h288077%_ _%rules288021%_)
                 (_%key288080%_ (car _%head288011%_))
                 (_%update288087%_
                  (lambda (_%$%g288082288084%_)
                    (cons (cons _%name288010%_
                                (cons _%head288011%_
                                      (cons _%premises288012%_ '())))
                          _%$%g288082288084%_)))
                 (_%default288090%_ '())
                 (_%key288115%_
                  (let ((_%owner288107%_ _%h288077%_)
                        (_%candidate288109%_ _%key288080%_))
                    _%candidate288109%_))
                 (_%update288131%_
                  (let ((_%owner288117%_ _%h288077%_)
                        (_%candidate288119%_ _%update288087%_))
                    _%candidate288119%_)))
            (##fast-call
             __hash-update!__case1
             _%h288077%_
             _%key288115%_
             _%update288131%_
             _%default288090%_))))))
  (define gxc#inference-add-rule!
    (lambda (_%rules287985%_ _%name287986%_ _%head287987%_ _%premises287988%_)
      (let ((_%rules287997%_
             (let ((_g288944_ _%rules287985%_))
               (if (##structure-direct-instance-of? _g288944_ 'HashTable::t)
                   _g288944_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g288944_))))))
        (gxc#__inference-add-rule!
         _%rules287997%_
         _%name287986%_
         _%head287987%_
         _%premises287988%_))))
  (define gxc#inference-match
    (lambda (_%pattern287968%_ _%actual287969%_ _%env287970%_)
      (if (null? _%pattern287968%_)
          (if (null? _%actual287969%_) _%env287970%_ '#f)
          (if (null? _%actual287969%_)
              '#f
              (let ((_%p287975%_ (car _%pattern287968%_))
                    (_%v287976%_ (car _%actual287969%_)))
                (if (gxc#inference-variable? _%p287975%_)
                    (let ((_%$e287979%_ (assq _%p287975%_ _%env287970%_)))
                      (if _%$e287979%_
                          (let ((_%binding287982%_ _%$e287979%_))
                            (if (equal? (##cdr _%binding287982%_) _%v287976%_)
                                (gxc#inference-match
                                 (cdr _%pattern287968%_)
                                 (cdr _%actual287969%_)
                                 _%env287970%_)
                                '#f))
                          (gxc#inference-match
                           (cdr _%pattern287968%_)
                           (cdr _%actual287969%_)
                           (cons (cons _%p287975%_ _%v287976%_)
                                 _%env287970%_))))
                    (if (equal? _%p287975%_ _%v287976%_)
                        (gxc#inference-match
                         (cdr _%pattern287968%_)
                         (cdr _%actual287969%_)
                         _%env287970%_)
                        '#f)))))))
  (define gxc#inference-substitute
    (lambda (_%atom287963%_ _%env287964%_)
      (map (lambda (_%x287966%_)
             (let ()
               (##fast-call
                agetq__case1
                _%x287966%_
                _%env287964%_
                _%x287966%_)))
           _%atom287963%_)))
  (define gxc#__inference-obligations
    (lambda (_%rules287892%_ _%goal287893%_)
      (let ((_%rules287902%_ _%rules287892%_))
        (let ((__tmp288967
               (lambda (_%rule287914%_)
                 (let ((_%$%env287915287917%_
                        (gxc#inference-match
                         (cadr _%rule287914%_)
                         _%goal287893%_
                         '())))
                   (if _%$%env287915287917%_
                       (let ((_%env287919%_ _%$%env287915287917%_))
                         (map (lambda (_%$%g287920287922%_)
                                (gxc#inference-substitute
                                 _%$%g287920287922%_
                                 _%env287919%_))
                              (caddr _%rule287914%_)))
                       '#f))))
              (__tmp288966
               (let* ((_%h287933%_ _%rules287902%_)
                      (_%key287936%_ (car _%goal287893%_))
                      (_%default287939%_ '())
                      (_%key287961%_
                       (let ((_%owner287953%_ _%h287933%_)
                             (_%candidate287955%_ _%key287936%_))
                         _%candidate287955%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h287933%_
                  _%key287961%_
                  _%default287939%_))))
          (##fast-call ormap__0 __tmp288967 __tmp288966)))))
  (define gxc#inference-obligations
    (lambda (_%rules287870%_ _%goal287871%_)
      (let ((_%rules287880%_
             (let ((_g288945_ _%rules287870%_))
               (if (##structure-direct-instance-of? _g288945_ 'HashTable::t)
                   _g288945_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g288945_))))))
        (gxc#__inference-obligations _%rules287880%_ _%goal287871%_))))
  (define gxc#inference-consequences__%
    (lambda (_%rules287824%_
             _%facts287825%_
             _%relation287826%_
             _%limit287827%_)
      (let* ((_%rules287829%_ _%rules287824%_)
             (_%facts287832%_ _%facts287825%_)
             (_%relation287835%_ _%relation287826%_)
             (_%goal287838%_ '#f)
             (_%budget287841%_ _%limit287827%_)
             (_%rules287845%_
              (let ((_g288946_ _%rules287829%_))
                (if (##structure-direct-instance-of? _g288946_ 'HashTable::t)
                    _g288946_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g288946_))))))
        (gxc#__inference-search
         _%rules287845%_
         _%facts287832%_
         _%relation287835%_
         _%goal287838%_
         _%budget287841%_))))
  (define gxc#inference-consequences__0
    (lambda (_%rules287859%_ _%facts287860%_ _%relation287861%_)
      (let ((_%limit287863%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-consequences__%
         _%rules287859%_
         _%facts287860%_
         _%relation287861%_
         _%limit287863%_))))
  (define gxc#inference-consequences
    (lambda (_g288968_
             _g288969_
             _g288970_
             #!optional
             (_g288971_ '#!missing-argument))
      (cond ((##eq? _g288971_ '#!missing-argument)
             (gxc#inference-consequences__0 _g288968_ _g288969_ _g288970_))
            (else
             (gxc#inference-consequences__%
              _g288968_
              _g288969_
              _g288970_
              _g288971_)))))
  (define gxc#inference-query__%
    (lambda (_%rules287777%_ _%facts287778%_ _%goal287779%_ _%limit287780%_)
      (let* ((_%rules287782%_ _%rules287777%_)
             (_%facts287785%_ _%facts287778%_)
             (_%relation287788%_ (car _%goal287779%_))
             (_%goal287791%_ _%goal287779%_)
             (_%budget287794%_ _%limit287780%_)
             (_%rules287798%_
              (let ((_g288947_ _%rules287782%_))
                (if (##structure-direct-instance-of? _g288947_ 'HashTable::t)
                    _g288947_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g288947_))))))
        (gxc#__inference-search
         _%rules287798%_
         _%facts287785%_
         _%relation287788%_
         _%goal287791%_
         _%budget287794%_))))
  (define gxc#inference-query__0
    (lambda (_%rules287812%_ _%facts287813%_ _%goal287814%_)
      (let ((_%limit287816%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-query__%
         _%rules287812%_
         _%facts287813%_
         _%goal287814%_
         _%limit287816%_))))
  (define gxc#inference-query
    (lambda (_g288972_
             _g288973_
             _g288974_
             #!optional
             (_g288975_ '#!missing-argument))
      (cond ((##eq? _g288975_ '#!missing-argument)
             (gxc#inference-query__0 _g288972_ _g288973_ _g288974_))
            (else
             (gxc#inference-query__%
              _g288972_
              _g288973_
              _g288974_
              _g288975_)))))
  (define gxc#__inference-search
    (lambda (_%rules287003%_
             _%facts287004%_
             _%relation287005%_
             _%goal287006%_
             _%budget287007%_)
      (let ((_%rules287016%_ _%rules287003%_))
        (letrec* ((_%limit287028%_ _%budget287007%_)
                  (_%exhausted?287031%_ '#f)
                  (_%known287032%_
                   (let ()
                     (##fast-call
                      make-hash-table__%
                      '#f
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value)))
                  (_%by-relation287033%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%by-operand287034%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%matching-facts287035%_
                   (lambda (_%pattern287702%_ _%env287703%_)
                     (let* ((_%first287705%_
                             (if (pair? (cdr _%pattern287702%_))
                                 (cadr _%pattern287702%_)
                                 '#f))
                            (_%key287707%_
                             (if (gxc#inference-variable? _%first287705%_)
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    _%first287705%_
                                    _%env287703%_))
                                 _%first287705%_)))
                       (if (symbol? _%key287707%_)
                           (let* ((_%h287719%_ _%by-operand287034%_)
                                  (_%key287722%_ _%key287707%_)
                                  (_%key287743%_
                                   (let ((_%owner287735%_ _%h287719%_)
                                         (_%candidate287737%_ _%key287722%_))
                                     _%candidate287737%_)))
                             (##fast-call
                              __hash-get
                              _%h287719%_
                              _%key287743%_))
                           (let* ((_%h287750%_ _%by-relation287033%_)
                                  (_%key287753%_ (car _%pattern287702%_))
                                  (_%key287774%_
                                   (let ((_%owner287766%_ _%h287750%_)
                                         (_%candidate287768%_ _%key287753%_))
                                     _%candidate287768%_)))
                             (##fast-call
                              __hash-get
                              _%h287750%_
                              _%key287774%_))))))
                  (_%selected287036%_ '())
                  (_%seen287037%_ '())
                  (_%changed287038%_ '())
                  (_%contrary287039%_
                   (if _%goal287006%_ (cons 'refutes _%goal287006%_) '#f))
                  (_%select!287040%_
                   (lambda (_%relation287623%_)
                     (if (or (memq _%relation287623%_ _%seen287037%_)
                             (let* ((_%h287635%_ gxc#inference-guards)
                                    (_%key287638%_ _%relation287623%_)
                                    (_%key287659%_
                                     (let ((_%owner287651%_ _%h287635%_)
                                           (_%candidate287653%_ _%key287638%_))
                                       _%candidate287653%_)))
                               (##fast-call
                                __hash-get
                                _%h287635%_
                                _%key287659%_)))
                         '#!void
                         (begin
                           (set! _%seen287037%_
                                 (cons _%relation287623%_ _%seen287037%_))
                           (for-each
                            (lambda (_%rule287661%_)
                              (set! _%selected287036%_
                                    (cons _%rule287661%_ _%selected287036%_))
                              (for-each
                               (lambda (_%atom287663%_)
                                 (let ((__tmp288976 (car _%atom287663%_)))
                                   (declare (not safe))
                                   (_%select!287040%_ __tmp288976)))
                               (caddr _%rule287661%_)))
                            (let* ((_%h287672%_ _%rules287016%_)
                                   (_%key287675%_ _%relation287623%_)
                                   (_%default287678%_ '())
                                   (_%key287700%_
                                    (let ((_%owner287692%_ _%h287672%_)
                                          (_%candidate287694%_ _%key287675%_))
                                      _%candidate287694%_)))
                              (##fast-call
                               __hash-ref__case1
                               _%h287672%_
                               _%key287700%_
                               _%default287678%_)))))))
                  (_%record!287041%_
                   (lambda (_%proof287415%_)
                     (let ((_%atom287417%_
                            (##direct-structure-ref
                             _%proof287415%_
                             '1
                             gxc#inference-proof::t
                             '#f)))
                       (if (let* ((_%h287426%_ _%known287032%_)
                                  (_%key287429%_ _%atom287417%_)
                                  (_%key287450%_
                                   (let ((_%owner287442%_ _%h287426%_)
                                         (_%candidate287444%_ _%key287429%_))
                                     _%candidate287444%_)))
                             (##fast-call
                              __hash-get
                              _%h287426%_
                              _%key287450%_))
                           '#!void
                           (begin
                             (let* ((_%h287457%_ _%known287032%_)
                                    (_%key287460%_ _%atom287417%_)
                                    (_%value287463%_ _%proof287415%_)
                                    (_%key287485%_
                                     (let ((_%owner287477%_ _%h287457%_)
                                           (_%candidate287479%_ _%key287460%_))
                                       _%candidate287479%_))
                                    (_%value287495%_
                                     (let ((_%owner287487%_ _%h287457%_)
                                           (_%candidate287489%_
                                            _%value287463%_))
                                       _%candidate287489%_)))
                               (##fast-call
                                __hash-put!
                                _%h287457%_
                                _%key287485%_
                                _%value287495%_))
                             (let* ((_%h287504%_ _%by-relation287033%_)
                                    (_%key287507%_ (car _%atom287417%_))
                                    (_%update287514%_
                                     (lambda (_%$%g287509287511%_)
                                       (cons _%proof287415%_
                                             _%$%g287509287511%_)))
                                    (_%default287517%_ '())
                                    (_%key287542%_
                                     (let ((_%owner287534%_ _%h287504%_)
                                           (_%candidate287536%_ _%key287507%_))
                                       _%candidate287536%_))
                                    (_%update287558%_
                                     (let ((_%owner287544%_ _%h287504%_)
                                           (_%candidate287546%_
                                            _%update287514%_))
                                       _%candidate287546%_)))
                               (##fast-call
                                __hash-update!__case1
                                _%h287504%_
                                _%key287542%_
                                _%update287558%_
                                _%default287517%_))
                             (if (and (pair? (cdr _%atom287417%_))
                                      (symbol? (cadr _%atom287417%_)))
                                 (let* ((_%h287567%_ _%by-operand287034%_)
                                        (_%key287570%_ (cadr _%atom287417%_))
                                        (_%update287577%_
                                         (lambda (_%$%g287572287574%_)
                                           (cons _%proof287415%_
                                                 _%$%g287572287574%_)))
                                        (_%default287580%_ '())
                                        (_%key287605%_
                                         (let ((_%owner287597%_ _%h287567%_)
                                               (_%candidate287599%_
                                                _%key287570%_))
                                           _%candidate287599%_))
                                        (_%update287621%_
                                         (let ((_%owner287607%_ _%h287567%_)
                                               (_%candidate287609%_
                                                _%update287577%_))
                                           _%candidate287609%_)))
                                   (##fast-call
                                    __hash-update!__case1
                                    _%h287567%_
                                    _%key287605%_
                                    _%update287621%_
                                    _%default287580%_))
                                 '#!void)
                             (if (memq (car _%atom287417%_) _%changed287038%_)
                                 '#!void
                                 (set! _%changed287038%_
                                       (cons (car _%atom287417%_)
                                             _%changed287038%_))))))))
                  (_%apply-rule!287042%_
                   (lambda (_%rule287264%_)
                     (let* ((_%$%rule287265287276%_ _%rule287264%_)
                            (_%$%E287267287280%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%rule287265287276%_
                                        '([name head premises])))
                               '#!void))
                            (_%$%K287268287391%_
                             (lambda (_%premises287283%_
                                      _%head287284%_
                                      _%name287285%_)
                               (let _%join287287%_ ((_%rest287289%_
                                                     _%premises287283%_)
                                                    (_%env287290%_ '())
                                                    (_%proofs287291%_ '()))
                                 (if _%exhausted?287031%_
                                     '#!void
                                     (if (null? _%rest287289%_)
                                         (let ((_%goal287295%_
                                                (gxc#inference-substitute
                                                 _%head287284%_
                                                 _%env287290%_)))
                                           (if (let* ((_%h287310%_
                                                       _%known287032%_)
                                                      (_%key287313%_
                                                       _%goal287295%_)
                                                      (_%key287334%_
                                                       (let ((_%owner287326%_
                                                              _%h287310%_)
                                                             (_%candidate287328%_
                                                              _%key287313%_))
                                                         _%candidate287328%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h287310%_
                                                  _%key287334%_))
                                               '#!void
                                               (let ((__tmp288977
                                                      (##structure
                                                       gxc#inference-proof::t
                                                       _%goal287295%_
                                                       _%name287285%_
                                                       (reverse _%proofs287291%_))))
                                                 (declare (not safe))
                                                 (_%record!287041%_
                                                  __tmp288977))))
                                         (let ((_%$e287367%_
                                                (let* ((_%h287341%_
                                                        gxc#inference-guards)
                                                       (_%key287344%_
                                                        (caar _%rest287289%_))
                                                       (_%key287365%_
                                                        (let ((_%owner287357%_
                                                               _%h287341%_)
                                                              (_%candidate287359%_
                                                               _%key287344%_))
                                                          _%candidate287359%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h287341%_
                                                   _%key287365%_))))
                                           (if _%$e287367%_
                                               (let* ((_%guard287370%_
                                                       _%$e287367%_)
                                                      (_%premise287372%_
                                                       (gxc#inference-substitute
                                                        (car _%rest287289%_)
                                                        _%env287290%_)))
                                                 (if (let ((__tmp288979
                                                            (##direct-structure-ref
                                                             _%guard287370%_
                                                             '2
                                                             gxc#inference-guard::t
                                                             '#f))
                                                           (__tmp288978
                                                            (cdr _%premise287372%_)))
                                                       (declare (not safe))
                                                       (__tmp288979
                                                        __tmp288978))
                                                     (let ((__tmp288981
                                                            (cdr _%rest287289%_))
                                                           (__tmp288980
                                                            (cons (##structure
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gxc#inference-proof::t
                           _%premise287372%_
                           (car _%premise287372%_)
                           '())
                          _%proofs287291%_)))
               (declare (not safe))
               (_%join287287%_ __tmp288981 _%env287290%_ __tmp288980))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#!void))
                                               (let ((_%pattern287375%_
                                                      (car _%rest287289%_)))
                                                 (let _%scan287377%_ ((_%candidates287379%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%matching-facts287035%_
                                  _%pattern287375%_
                                  _%env287290%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%candidates287379%_)
                                                       (if (zero? _%limit287028%_)
                                                           (set! _%exhausted?287031%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#t)
                   (let ()
                     (set! _%limit287028%_ (fx- _%limit287028%_ '1))
                     (let* ((_%proof287384%_ (##car _%candidates287379%_))
                            (_%$%extended287385287387%_
                             (gxc#inference-match
                              _%pattern287375%_
                              (##direct-structure-ref
                               _%proof287384%_
                               '1
                               gxc#inference-proof::t
                               '#f)
                              _%env287290%_)))
                       (if _%$%extended287385287387%_
                           (let ((_%extended287389%_
                                  _%$%extended287385287387%_))
                             (let ((__tmp288983 (cdr _%rest287289%_))
                                   (__tmp288982
                                    (cons _%proof287384%_ _%proofs287291%_)))
                               (declare (not safe))
                               (_%join287287%_
                                __tmp288983
                                _%extended287389%_
                                __tmp288982)))
                           '#f))
                     (let ((__tmp288984 (##cdr _%candidates287379%_)))
                       (declare (not safe))
                       (_%scan287377%_ __tmp288984))))
               '#!void)))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%rule287265287276%_)
                           (let ((_%$%hd287269287394%_
                                  (##car _%$%rule287265287276%_))
                                 (_%$%tl287270287396%_
                                  (##cdr _%$%rule287265287276%_)))
                             (let ((_%name287399%_ _%$%hd287269287394%_))
                               (if (pair? _%$%tl287270287396%_)
                                   (let ((_%$%hd287271287401%_
                                          (##car _%$%tl287270287396%_))
                                         (_%$%tl287272287403%_
                                          (##cdr _%$%tl287270287396%_)))
                                     (let ((_%head287406%_
                                            _%$%hd287271287401%_))
                                       (if (pair? _%$%tl287272287403%_)
                                           (let ((_%$%hd287273287408%_
                                                  (##car _%$%tl287272287403%_))
                                                 (_%$%tl287274287410%_
                                                  (##cdr _%$%tl287272287403%_)))
                                             (let ((_%premises287413%_
                                                    _%$%hd287273287408%_))
                                               (if (null? _%$%tl287274287410%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K287268287391%_
                                                      _%premises287413%_
                                                      _%head287406%_
                                                      _%name287399%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E287267287280%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E287267287280%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E287267287280%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E287267287280%_)))))))
          (let () (declare (not safe)) (_%select!287040%_ _%relation287005%_))
          (if _%goal287006%_
              (let () (declare (not safe)) (_%select!287040%_ 'refutes))
              '#!void)
          (for-each _%record!287041%_ _%facts287004%_)
          (let _%saturate287044%_ ((_%dirty287046%_ '#f))
            (let ((_%$e287081%_
                   (if _%goal287006%_
                       (let* ((_%h287055%_ _%known287032%_)
                              (_%key287058%_ _%goal287006%_)
                              (_%key287079%_
                               (let ((_%owner287071%_ _%h287055%_)
                                     (_%candidate287073%_ _%key287058%_))
                                 _%candidate287073%_)))
                         (##fast-call __hash-get _%h287055%_ _%key287079%_))
                       '#f)))
              (if _%$e287081%_
                  (let* ((_%status287088%_ 'proven)
                         (_%proof287091%_ _%$e287081%_)
                         (_%status287098%_
                          (let ((_%val287095%_ _%status287088%_))
                            _%val287095%_))
                         (_%proof287114%_
                          (let ((_%val287106%_ _%proof287091%_))
                            (if (or (not _%val287106%_)
                                    (##structure-direct-instance-of?
                                     _%val287106%_
                                     'gxc#inference-proof::t))
                                _%val287106%_
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (__raise-contract-violation
                                     'gerbil/compiler/inference
                                     '((lambda (val)
                                         (or (not val) (inference-proof? val)))
                                       val)
                                     _%val287106%_))
                                  '#!void)))))
                    (gxc#__make-inference-answer
                     _%status287098%_
                     _%proof287114%_))
                  (let ((_%$e287149%_
                         (if _%contrary287039%_
                             (let* ((_%h287123%_ _%known287032%_)
                                    (_%key287126%_ _%contrary287039%_)
                                    (_%key287147%_
                                     (let ((_%owner287139%_ _%h287123%_)
                                           (_%candidate287141%_ _%key287126%_))
                                       _%candidate287141%_)))
                               (##fast-call
                                __hash-get
                                _%h287123%_
                                _%key287147%_))
                             '#f)))
                    (if _%$e287149%_
                        (let* ((_%status287156%_ 'refuted)
                               (_%proof287159%_ _%$e287149%_)
                               (_%status287166%_
                                (let ((_%val287163%_ _%status287156%_))
                                  _%val287163%_))
                               (_%proof287182%_
                                (let ((_%val287174%_ _%proof287159%_))
                                  (if (or (not _%val287174%_)
                                          (##structure-direct-instance-of?
                                           _%val287174%_
                                           'gxc#inference-proof::t))
                                      _%val287174%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (__raise-contract-violation
                                           'gerbil/compiler/inference
                                           '((lambda (val)
                                               (or (not val)
                                                   (inference-proof? val)))
                                             val)
                                           _%val287174%_))
                                        '#!void)))))
                          (gxc#__make-inference-answer
                           _%status287166%_
                           _%proof287182%_))
                        (if (or (null? _%dirty287046%_) _%exhausted?287031%_)
                            (let ()
                              (if _%exhausted?287031%_
                                  (let ((__tmp288985
                                         (if _%goal287006%_
                                             '"could not settle query for"
                                             '"partial results for")))
                                    (declare (not safe))
                                    (gxc#warn-budget-exhausted
                                     'inference
                                     _%budget287007%_
                                     '#f
                                     __tmp288985
                                     _%relation287005%_))
                                  '#!void)
                              (if _%goal287006%_
                                  (let* ((_%status287190%_ 'unknown)
                                         (_%proof287193%_ '#f)
                                         (_%status287200%_
                                          (let ((_%val287197%_
                                                 _%status287190%_))
                                            _%val287197%_))
                                         (_%proof287215%_ _%proof287193%_))
                                    (gxc#__make-inference-answer
                                     _%status287200%_
                                     _%proof287215%_))
                                  (let* ((_%h287226%_ _%by-relation287033%_)
                                         (_%key287229%_ _%relation287005%_)
                                         (_%default287232%_ '())
                                         (_%key287254%_
                                          (let ((_%owner287246%_ _%h287226%_)
                                                (_%candidate287248%_
                                                 _%key287229%_))
                                            _%candidate287248%_)))
                                    (##fast-call
                                     __hash-ref__case1
                                     _%h287226%_
                                     _%key287254%_
                                     _%default287232%_))))
                            (let ()
                              (set! _%changed287038%_ '())
                              (for-each
                               (lambda (_%rule287257%_)
                                 (if (or (not _%dirty287046%_)
                                         (let ((__tmp288987
                                                (lambda (_%atom287262%_)
                                                  (memq (car _%atom287262%_)
                                                        _%dirty287046%_)))
                                               (__tmp288986
                                                (caddr _%rule287257%_)))
                                           (##fast-call
                                            ormap__0
                                            __tmp288987
                                            __tmp288986)))
                                     (let ()
                                       (declare (not safe))
                                       (_%apply-rule!287042%_ _%rule287257%_))
                                     '#!void))
                               _%selected287036%_)
                              (let ()
                                (declare (not safe))
                                (_%saturate287044%_
                                 _%changed287038%_)))))))))))))
  (define gxc#inference-search
    (lambda (_%rules286978%_
             _%facts286979%_
             _%relation286980%_
             _%goal286981%_
             _%budget286982%_)
      (let ((_%rules286991%_
             (let ((_g288948_ _%rules286978%_))
               (if (##structure-direct-instance-of? _g288948_ 'HashTable::t)
                   _g288948_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g288948_))))))
        (gxc#__inference-search
         _%rules286991%_
         _%facts286979%_
         _%relation286980%_
         _%goal286981%_
         _%budget286982%_)))))
