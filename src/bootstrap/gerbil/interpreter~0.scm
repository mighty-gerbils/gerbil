(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/interpreter#::interpreter-calls::t
    (let ((__tmp493033 (list gxc#::collect-proof-bindings::t))
          (__tmp493032 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-calls::t
       '::interpreter-calls
       __tmp493033
       '(record guards)
       __tmp493032
       '#f)))
  (define gerbil/interpreter#::interpreter-calls?
    (let ()
      (##fast-call
       __make-class-predicate
       gerbil/interpreter#::interpreter-calls::t)))
  (define gerbil/interpreter#::interpreter-calls-record
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#::interpreter-calls-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#::interpreter-calls-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#::interpreter-calls-record-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#::interpreter-calls-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#::interpreter-calls-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#&::interpreter-calls-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#&::interpreter-calls-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-calls-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#&::interpreter-calls-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#&::interpreter-calls-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-calls-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#__make-::interpreter-calls__%
    (lambda (_%@@keywords492619%_
             _%$%visit492614492620%_
             _%$%record492615492622%_
             _%$%guards492616492624%_)
      (let* ((_%visit492627%_
              (if (eq? _%$%visit492614492620%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit492614492620%_))
             (_%record492629%_
              (if (eq? _%$%record492615492622%_ absent-value)
                  '#f
                  _%$%record492615492622%_))
             (_%guards492631%_
              (if (eq? _%$%guards492616492624%_ absent-value)
                  '#f
                  _%$%guards492616492624%_))
             (_%visit492643%_ _%visit492627%_))
        (##structure
         gerbil/interpreter#::interpreter-calls::t
         _%visit492643%_
         _%record492629%_
         _%guards492631%_))))
  (define gerbil/interpreter#__make-::interpreter-calls__@
    (letrec ((_g493037_
              (lambda (_g493038_
                       #!optional
                       (_g493040_ '#!missing-argument)
                       #!rest
                       _g493039_)
                (if (##vector? _g493038_)
                    (let _g493041_ ((_g493043_ _g493040_) (_g493044_ #f))
                      (cond ((##not (##pair? _g493043_))
                             (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g493040_))
                            ((##keyword? (##car _g493043_))
                             (let _g493042_ ((_g493043_ _g493043_)
                                             (_g493034_ absent-value)
                                             (_g493035_ absent-value)
                                             (_g493036_ absent-value))
                               (if (##pair? _g493043_)
                                   (let ((_g493045_ (##car _g493043_))
                                         (_g493046_ (##cdr _g493043_)))
                                     (cond ((##not (##pair? _g493046_))
                                            (##apply keyword-dispatch
                                                     _g493038_
                                                     _g493037_
                                                     _g493040_))
                                           ((and (##eq? _g493045_ 'visit:)
                                                 (##eq? _g493034_
                                                        absent-value))
                                            (_g493042_
                                             (##cdr _g493046_)
                                             (##car _g493046_)
                                             _g493035_
                                             _g493036_))
                                           ((and (##eq? _g493045_ 'record:)
                                                 (##eq? _g493035_
                                                        absent-value))
                                            (_g493042_
                                             (##cdr _g493046_)
                                             _g493034_
                                             (##car _g493046_)
                                             _g493036_))
                                           ((and (##eq? _g493045_ 'guards:)
                                                 (##eq? _g493036_
                                                        absent-value))
                                            (_g493042_
                                             (##cdr _g493046_)
                                             _g493034_
                                             _g493035_
                                             (##car _g493046_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493038_
                                                     _g493037_
                                                     _g493040_))))
                                   (if _g493044_
                                       (begin
                                         (##set-cdr! _g493044_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                                  #f
                                                  _g493034_
                                                  _g493035_
                                                  _g493036_
                                                  _g493040_))
                                       (gerbil/interpreter#__make-::interpreter-calls__%
                                        #f
                                        _g493034_
                                        _g493035_
                                        _g493036_)))))
                            ((or (##eq? (##car _g493043_) '#!key)
                                 (##eq? (##car _g493043_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493038_
                                      _g493037_
                                      _g493040_))
                            (else (_g493041_ (##cdr _g493043_) _g493043_))))
                    (##apply gerbil/interpreter#__make-::interpreter-calls__%
                             _g493038_
                             (symbolic-table-ref
                              _g493038_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g493038_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g493038_
                              'guards:
                              absent-value)
                             (if (##eq? _g493040_ '#!missing-argument)
                                 _g493039_
                                 (##cons _g493040_ _g493039_)))))))
      _g493037_))
  (define gerbil/interpreter#__make-::interpreter-calls
    (lambda _%$%args492617492665%_
      (gerbil/interpreter#__make-::interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args492617492665%_)))
  (define gerbil/interpreter#make-::interpreter-calls__%
    (lambda (_%@@keywords492559%_
             _%$%visit492554492560%_
             _%$%record492555492562%_
             _%$%guards492556492564%_)
      (let* ((_%visit492567%_
              (if (eq? _%$%visit492554492560%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit492554492560%_))
             (_%record492569%_
              (if (eq? _%$%record492555492562%_ absent-value)
                  '#f
                  _%$%record492555492562%_))
             (_%guards492572%_
              (if (eq? _%$%guards492556492564%_ absent-value)
                  '#f
                  _%$%guards492556492564%_))
             (_%visit492588%_
              (let ((_%val492585%_ _%visit492567%_))
                (if (procedure? _%val492585%_)
                    _%val492585%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/interpreter
                         '(procedure? val)
                         _%val492585%_))
                      '#!void)))))
        (gerbil/interpreter#__make-::interpreter-calls__%
         '#f
         _%visit492588%_
         _%record492569%_
         _%guards492572%_))))
  (define gerbil/interpreter#make-::interpreter-calls__@
    (letrec ((_g493050_
              (lambda (_g493051_
                       #!optional
                       (_g493053_ '#!missing-argument)
                       #!rest
                       _g493052_)
                (if (##vector? _g493051_)
                    (let _g493054_ ((_g493056_ _g493053_) (_g493057_ #f))
                      (cond ((##not (##pair? _g493056_))
                             (##apply gerbil/interpreter#make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g493053_))
                            ((##keyword? (##car _g493056_))
                             (let _g493055_ ((_g493056_ _g493056_)
                                             (_g493047_ absent-value)
                                             (_g493048_ absent-value)
                                             (_g493049_ absent-value))
                               (if (##pair? _g493056_)
                                   (let ((_g493058_ (##car _g493056_))
                                         (_g493059_ (##cdr _g493056_)))
                                     (cond ((##not (##pair? _g493059_))
                                            (##apply keyword-dispatch
                                                     _g493051_
                                                     _g493050_
                                                     _g493053_))
                                           ((and (##eq? _g493058_ 'visit:)
                                                 (##eq? _g493047_
                                                        absent-value))
                                            (_g493055_
                                             (##cdr _g493059_)
                                             (##car _g493059_)
                                             _g493048_
                                             _g493049_))
                                           ((and (##eq? _g493058_ 'record:)
                                                 (##eq? _g493048_
                                                        absent-value))
                                            (_g493055_
                                             (##cdr _g493059_)
                                             _g493047_
                                             (##car _g493059_)
                                             _g493049_))
                                           ((and (##eq? _g493058_ 'guards:)
                                                 (##eq? _g493049_
                                                        absent-value))
                                            (_g493055_
                                             (##cdr _g493059_)
                                             _g493047_
                                             _g493048_
                                             (##car _g493059_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493051_
                                                     _g493050_
                                                     _g493053_))))
                                   (if _g493057_
                                       (begin
                                         (##set-cdr! _g493057_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-calls__%
                                                  #f
                                                  _g493047_
                                                  _g493048_
                                                  _g493049_
                                                  _g493053_))
                                       (gerbil/interpreter#make-::interpreter-calls__%
                                        #f
                                        _g493047_
                                        _g493048_
                                        _g493049_)))))
                            ((or (##eq? (##car _g493056_) '#!key)
                                 (##eq? (##car _g493056_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493051_
                                      _g493050_
                                      _g493053_))
                            (else (_g493054_ (##cdr _g493056_) _g493056_))))
                    (##apply gerbil/interpreter#make-::interpreter-calls__%
                             _g493051_
                             (symbolic-table-ref
                              _g493051_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g493051_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g493051_
                              'guards:
                              absent-value)
                             (if (##eq? _g493053_ '#!missing-argument)
                                 _g493052_
                                 (##cons _g493053_ _g493052_)))))))
      _g493050_))
  (define gerbil/interpreter#make-::interpreter-calls
    (lambda _%$%args492557492610%_
      (gerbil/interpreter#make-::interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args492557492610%_)))
  (define gerbil/interpreter#__::interpreter-calls-visit-set!
    (lambda (_%$obj492528%_ _%visit492529%_)
      (let* ((_%$obj492538%_ _%$obj492528%_) (_%visit492543%_ _%visit492529%_))
        (##unchecked-structure-set!
         _%$obj492538%_
         _%visit492543%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-calls-visit-set!
    (lambda (_%$obj492495%_ _%visit492497%_)
      (let* ((_%$obj492510%_
              (let ((_%val492507%_ _%$obj492495%_))
                (if (##structure-direct-instance-of?
                     _%val492507%_
                     'gerbil/interpreter#::interpreter-calls::t)
                    _%val492507%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/interpreter
                         '(::interpreter-calls? val)
                         _%val492507%_))
                      '#!void))))
             (_%visit492518%_
              (let ((_%val492515%_ _%visit492497%_))
                (if (procedure? _%val492515%_)
                    _%val492515%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/interpreter
                         '(procedure? val)
                         _%val492515%_))
                      '#!void)))))
        (gerbil/interpreter#__::interpreter-calls-visit-set!
         _%$obj492510%_
         _%visit492518%_))))
  (define gerbil/interpreter#::interpreter-calls-bind-methods!
    (let ((__tmp493060
           (lambda ()
             (force gxc#::collect-proof-bindings-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#module
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#begin-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#define-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#begin-annotation
                gerbil/interpreter#record-return%))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#call
                gerbil/interpreter#record-call%))
             (let ()
               (##fast-call
                __seal-class!
                gerbil/interpreter#::interpreter-calls::t)))))
      (##fast-call make-atomic-promise __tmp493060)))
  (define gerbil/interpreter#__collect-interpreter-calls__%
    (lambda (_%@@keywords492420%_
             _%$%visit492415492421%_
             _%$%record492416492422%_
             _%$%guards492417492423%_
             _%stx492424%_)
      (let* ((_%visit492426%_
              (if (eq? _%$%visit492415492421%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit492415492421%_))
             (_%record492428%_
              (if (eq? _%$%record492416492422%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record492416492422%_))
             (_%guards492430%_
              (if (eq? _%$%guards492417492423%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards492417492423%_))
             (_%visit492442%_ _%visit492426%_))
        (force gerbil/interpreter#::interpreter-calls-bind-methods!)
        (let* ((_%self492476%_
                (let* ((_%visit492454%_ _%visit492442%_)
                       (_%record492457%_ _%record492428%_)
                       (_%guards492460%_ _%guards492430%_)
                       (_%visit492467%_
                        (let ((_%val492464%_ _%visit492454%_)) _%val492464%_)))
                  (gerbil/interpreter#__make-::interpreter-calls__%
                   '#f
                   _%visit492467%_
                   _%record492457%_
                   _%guards492460%_)))
               (__tmp493061
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self492476%_
                     _%stx492424%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp493061
           gxc#current-compile-method
           _%self492476%_)))))
  (define gerbil/interpreter#__collect-interpreter-calls__@
    (letrec ((_g493065_
              (lambda (_g493066_
                       #!optional
                       (_g493068_ '#!missing-argument)
                       #!rest
                       _g493067_)
                (if (##vector? _g493066_)
                    (let _g493069_ ((_g493071_ _g493068_) (_g493072_ #f))
                      (cond ((##not (##pair? _g493071_))
                             (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g493068_))
                            ((##keyword? (##car _g493071_))
                             (let _g493070_ ((_g493071_ _g493071_)
                                             (_g493062_ absent-value)
                                             (_g493063_ absent-value)
                                             (_g493064_ absent-value))
                               (if (##pair? _g493071_)
                                   (let ((_g493073_ (##car _g493071_))
                                         (_g493074_ (##cdr _g493071_)))
                                     (cond ((##not (##pair? _g493074_))
                                            (##apply keyword-dispatch
                                                     _g493066_
                                                     _g493065_
                                                     _g493068_))
                                           ((and (##eq? _g493073_ 'visit:)
                                                 (##eq? _g493062_
                                                        absent-value))
                                            (_g493070_
                                             (##cdr _g493074_)
                                             (##car _g493074_)
                                             _g493063_
                                             _g493064_))
                                           ((and (##eq? _g493073_ 'record:)
                                                 (##eq? _g493063_
                                                        absent-value))
                                            (_g493070_
                                             (##cdr _g493074_)
                                             _g493062_
                                             (##car _g493074_)
                                             _g493064_))
                                           ((and (##eq? _g493073_ 'guards:)
                                                 (##eq? _g493064_
                                                        absent-value))
                                            (_g493070_
                                             (##cdr _g493074_)
                                             _g493062_
                                             _g493063_
                                             (##car _g493074_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493066_
                                                     _g493065_
                                                     _g493068_))))
                                   (if _g493072_
                                       (begin
                                         (##set-cdr! _g493072_ '())
                                         (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                                  #f
                                                  _g493062_
                                                  _g493063_
                                                  _g493064_
                                                  _g493068_))
                                       (gerbil/interpreter#__collect-interpreter-calls__%
                                        #f
                                        _g493062_
                                        _g493063_
                                        _g493064_)))))
                            ((or (##eq? (##car _g493071_) '#!key)
                                 (##eq? (##car _g493071_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493066_
                                      _g493065_
                                      _g493068_))
                            (else (_g493069_ (##cdr _g493071_) _g493071_))))
                    (##apply gerbil/interpreter#__collect-interpreter-calls__%
                             _g493066_
                             (symbolic-table-ref
                              _g493066_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g493066_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g493066_
                              'guards:
                              absent-value)
                             (if (##eq? _g493068_ '#!missing-argument)
                                 _g493067_
                                 (##cons _g493068_ _g493067_)))))))
      _g493065_))
  (define gerbil/interpreter#__collect-interpreter-calls
    (lambda _%$%args492418492491%_
      (gerbil/interpreter#__collect-interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args492418492491%_)))
  (define gerbil/interpreter#collect-interpreter-calls__%
    (lambda (_%@@keywords492363%_
             _%$%visit492358492364%_
             _%$%record492359492365%_
             _%$%guards492360492366%_
             _%stx492367%_)
      (let* ((_%visit492370%_
              (if (eq? _%$%visit492358492364%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit492358492364%_))
             (_%record492372%_
              (if (eq? _%$%record492359492365%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record492359492365%_))
             (_%guards492374%_
              (if (eq? _%$%guards492360492366%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards492360492366%_))
             (_%visit492389%_
              (let ((_%val492386%_ _%visit492370%_))
                (if (procedure? _%val492386%_)
                    _%val492386%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/interpreter
                         '(procedure? val)
                         _%val492386%_))
                      '#!void)))))
        (gerbil/interpreter#__collect-interpreter-calls__%
         '#f
         _%visit492389%_
         _%record492372%_
         _%guards492374%_
         _%stx492367%_))))
  (define gerbil/interpreter#collect-interpreter-calls__@
    (letrec ((_g493078_
              (lambda (_g493079_
                       #!optional
                       (_g493081_ '#!missing-argument)
                       #!rest
                       _g493080_)
                (if (##vector? _g493079_)
                    (let _g493082_ ((_g493084_ _g493081_) (_g493085_ #f))
                      (cond ((##not (##pair? _g493084_))
                             (##apply gerbil/interpreter#collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g493081_))
                            ((##keyword? (##car _g493084_))
                             (let _g493083_ ((_g493084_ _g493084_)
                                             (_g493075_ absent-value)
                                             (_g493076_ absent-value)
                                             (_g493077_ absent-value))
                               (if (##pair? _g493084_)
                                   (let ((_g493086_ (##car _g493084_))
                                         (_g493087_ (##cdr _g493084_)))
                                     (cond ((##not (##pair? _g493087_))
                                            (##apply keyword-dispatch
                                                     _g493079_
                                                     _g493078_
                                                     _g493081_))
                                           ((and (##eq? _g493086_ 'visit:)
                                                 (##eq? _g493075_
                                                        absent-value))
                                            (_g493083_
                                             (##cdr _g493087_)
                                             (##car _g493087_)
                                             _g493076_
                                             _g493077_))
                                           ((and (##eq? _g493086_ 'record:)
                                                 (##eq? _g493076_
                                                        absent-value))
                                            (_g493083_
                                             (##cdr _g493087_)
                                             _g493075_
                                             (##car _g493087_)
                                             _g493077_))
                                           ((and (##eq? _g493086_ 'guards:)
                                                 (##eq? _g493077_
                                                        absent-value))
                                            (_g493083_
                                             (##cdr _g493087_)
                                             _g493075_
                                             _g493076_
                                             (##car _g493087_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493079_
                                                     _g493078_
                                                     _g493081_))))
                                   (if _g493085_
                                       (begin
                                         (##set-cdr! _g493085_ '())
                                         (##apply gerbil/interpreter#collect-interpreter-calls__%
                                                  #f
                                                  _g493075_
                                                  _g493076_
                                                  _g493077_
                                                  _g493081_))
                                       (gerbil/interpreter#collect-interpreter-calls__%
                                        #f
                                        _g493075_
                                        _g493076_
                                        _g493077_)))))
                            ((or (##eq? (##car _g493084_) '#!key)
                                 (##eq? (##car _g493084_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493079_
                                      _g493078_
                                      _g493081_))
                            (else (_g493082_ (##cdr _g493084_) _g493084_))))
                    (##apply gerbil/interpreter#collect-interpreter-calls__%
                             _g493079_
                             (symbolic-table-ref
                              _g493079_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g493079_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g493079_
                              'guards:
                              absent-value)
                             (if (##eq? _g493081_ '#!missing-argument)
                                 _g493080_
                                 (##cons _g493081_ _g493080_)))))))
      _g493078_))
  (define gerbil/interpreter#collect-interpreter-calls
    (lambda _%$%args492361492411%_
      (gerbil/interpreter#collect-interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args492361492411%_)))
  (define gerbil/interpreter#__record-call%
    (lambda (_%self492335%_ _%stx492336%_)
      (let ((_%self492345%_ _%self492335%_))
        ((##unchecked-structure-ref _%self492345%_ '2 '#f '#f) _%stx492336%_)
        (let ()
          (##fast-call gxc#apply-operands _%self492345%_ _%stx492336%_)))))
  (define gerbil/interpreter#record-call%
    (lambda (_%self492313%_ _%stx492314%_)
      (let ((_%self492323%_ _%self492313%_))
        (gerbil/interpreter#__record-call% _%self492323%_ _%stx492314%_))))
  (define gerbil/interpreter#__record-return%
    (lambda (_%self492173%_ _%stx492174%_)
      (let ((_%self492183%_ _%self492173%_))
        (let* ((_%__stx492670492671%_ _%stx492174%_)
               (_%$%g492196492218%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx492670492671%_)))))
          (let ((_%__kont492672492673%_
                 (lambda (_%$%g492198492270%_)
                   (let ((_%$%meta492288492290%_
                          (let () (##fast-call gx#stx-e _%$%g492198492270%_))))
                     (if _%$%meta492288492290%_
                         (let* ((_%meta492292%_ _%$%meta492288492290%_)
                                (_%$%_492293492295%_
                                 (let ()
                                   (##fast-call object? _%meta492292%_))))
                           (if _%$%_492293492295%_
                               (let* ((_%_492297%_ _%$%_492293492295%_)
                                      (_%$%contract492298492300%_
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%meta492292%_
                                          ':return-contract))))
                                 (if _%$%contract492298492300%_
                                     (let* ((_%contract492302%_
                                             _%$%contract492298492300%_)
                                            (_%$%check492303492305%_
                                             (let ()
                                               (declare (not safe))
                                               (_%contract492302%_
                                                _%meta492292%_))))
                                       (if _%$%check492303492305%_
                                           (let ((_%check492307%_
                                                  _%$%check492303492305%_))
                                             (let ((__tmp493089
                                                    (##unchecked-structure-ref
                                                     _%self492183%_
                                                     '3
                                                     '#f
                                                     '#f))
                                                   (__tmp493088
                                                    (cons _%meta492292%_
                                                          _%check492307%_)))
                                               (##fast-call
                                                hash-put!
                                                __tmp493089
                                                _%stx492174%_
                                                __tmp493088)))
                                           '#f))
                                     '#f))
                               '#f))
                         '#f))))
                (_%__kont492674492675%_ (lambda () '#!void)))
            (if (let () (##fast-call gx#stx-pair? _%__stx492670492671%_))
                (let ((_%$%e492199492230%_
                       (let () (##fast-call gx#stx-e _%__stx492670492671%_))))
                  (let ((_%$%tl492201492235%_ (##cdr _%$%e492199492230%_))
                        (_%$%hd492200492233%_ (##car _%$%e492199492230%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl492201492235%_))
                        (let ((_%$%e492202492238%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl492201492235%_))))
                          (let ((_%$%tl492204492243%_
                                 (##cdr _%$%e492202492238%_))
                                (_%$%hd492203492241%_
                                 (##car _%$%e492202492238%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd492203492241%_))
                                (let ((_%$%e492205492246%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd492203492241%_))))
                                  (let ((_%$%tl492207492251%_
                                         (##cdr _%$%e492205492246%_))
                                        (_%$%hd492206492249%_
                                         (##car _%$%e492205492246%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd492206492249%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@return
                                               _%$%hd492206492249%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl492207492251%_))
                                                (let ((_%$%e492208492254%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl492207492251%_))))
                                                  (let ((_%$%tl492210492259%_
                                                         (##cdr _%$%e492208492254%_))
                                                        (_%$%hd492209492257%_
                                                         (##car _%$%e492208492254%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl492210492259%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl492204492243%_))
                                                            (let ((_%$%e492211492262%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl492204492243%_))))
                      (let ((_%$%tl492213492267%_ (##cdr _%$%e492211492262%_))
                            (_%$%hd492212492265%_ (##car _%$%e492211492262%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl492213492267%_))
                            (_%__kont492672492673%_ _%$%hd492209492257%_)
                            (_%__kont492674492675%_))))
                    (_%__kont492674492675%_))
                (_%__kont492674492675%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont492674492675%_))
                                            (_%__kont492674492675%_))
                                        (_%__kont492674492675%_))))
                                (_%__kont492674492675%_))))
                        (_%__kont492674492675%_))))
                (_%__kont492674492675%_))))
        (let ()
          (##fast-call
           gxc#apply-begin-annotation%
           _%self492183%_
           _%stx492174%_)))))
  (define gerbil/interpreter#record-return%
    (lambda (_%self492151%_ _%stx492152%_)
      (let ((_%self492161%_ _%self492151%_))
        (gerbil/interpreter#__record-return% _%self492161%_ _%stx492152%_))))
  (define gerbil/interpreter#::interpreter-guards::t
    (let ((__tmp493091 (list gxc#::component-guards::t))
          (__tmp493090 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-guards::t
       '::interpreter-guards
       __tmp493091
       '(result)
       __tmp493090
       '#f)))
  (define gerbil/interpreter#::interpreter-guards?
    (let ()
      (##fast-call
       __make-class-predicate
       gerbil/interpreter#::interpreter-guards::t)))
  (define gerbil/interpreter#::interpreter-guards-result
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#::interpreter-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#::interpreter-guards-result-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#::interpreter-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-guards-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#&::interpreter-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-guards-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#&::interpreter-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#__make-::interpreter-guards__%
    (lambda (_%@@keywords492107%_
             _%$%guards492103492108%_
             _%$%result492104492110%_)
      (let* ((_%guards492113%_
              (if (eq? _%$%guards492103492108%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards492103492108%_))
             (_%result492115%_
              (if (eq? _%$%result492104492110%_ absent-value)
                  '#f
                  _%$%result492104492110%_))
             (_%guards492126%_ _%guards492113%_))
        (##structure
         gerbil/interpreter#::interpreter-guards::t
         _%guards492126%_
         _%result492115%_))))
  (define gerbil/interpreter#__make-::interpreter-guards__@
    (letrec ((_g493094_
              (lambda (_g493095_
                       #!optional
                       (_g493097_ '#!missing-argument)
                       #!rest
                       _g493096_)
                (if (##vector? _g493095_)
                    (let _g493098_ ((_g493100_ _g493097_) (_g493101_ #f))
                      (cond ((##not (##pair? _g493100_))
                             (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g493097_))
                            ((##keyword? (##car _g493100_))
                             (let _g493099_ ((_g493100_ _g493100_)
                                             (_g493092_ absent-value)
                                             (_g493093_ absent-value))
                               (if (##pair? _g493100_)
                                   (let ((_g493102_ (##car _g493100_))
                                         (_g493103_ (##cdr _g493100_)))
                                     (cond ((##not (##pair? _g493103_))
                                            (##apply keyword-dispatch
                                                     _g493095_
                                                     _g493094_
                                                     _g493097_))
                                           ((and (##eq? _g493102_ 'guards:)
                                                 (##eq? _g493092_
                                                        absent-value))
                                            (_g493099_
                                             (##cdr _g493103_)
                                             (##car _g493103_)
                                             _g493093_))
                                           ((and (##eq? _g493102_ 'result:)
                                                 (##eq? _g493093_
                                                        absent-value))
                                            (_g493099_
                                             (##cdr _g493103_)
                                             _g493092_
                                             (##car _g493103_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493095_
                                                     _g493094_
                                                     _g493097_))))
                                   (if _g493101_
                                       (begin
                                         (##set-cdr! _g493101_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                                  #f
                                                  _g493092_
                                                  _g493093_
                                                  _g493097_))
                                       (gerbil/interpreter#__make-::interpreter-guards__%
                                        #f
                                        _g493092_
                                        _g493093_)))))
                            ((or (##eq? (##car _g493100_) '#!key)
                                 (##eq? (##car _g493100_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493095_
                                      _g493094_
                                      _g493097_))
                            (else (_g493098_ (##cdr _g493100_) _g493100_))))
                    (##apply gerbil/interpreter#__make-::interpreter-guards__%
                             _g493095_
                             (symbolic-table-ref
                              _g493095_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g493095_
                              'result:
                              absent-value)
                             (if (##eq? _g493097_ '#!missing-argument)
                                 _g493096_
                                 (##cons _g493097_ _g493096_)))))))
      _g493094_))
  (define gerbil/interpreter#__make-::interpreter-guards
    (lambda _%$%args492105492148%_
      (gerbil/interpreter#__make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args492105492148%_)))
  (define gerbil/interpreter#make-::interpreter-guards__%
    (lambda (_%@@keywords492057%_
             _%$%guards492053492058%_
             _%$%result492054492060%_)
      (let* ((_%guards492063%_
              (if (eq? _%$%guards492053492058%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards492053492058%_))
             (_%result492065%_
              (if (eq? _%$%result492054492060%_ absent-value)
                  '#f
                  _%$%result492054492060%_))
             (_%guards492077%_
              (let ((_g493027_ _%guards492063%_))
                (if (##structure-direct-instance-of? _g493027_ 'HashTable::t)
                    _g493027_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g493027_))))))
        (gerbil/interpreter#__make-::interpreter-guards__%
         '#f
         _%guards492077%_
         _%result492065%_))))
  (define gerbil/interpreter#make-::interpreter-guards__@
    (letrec ((_g493106_
              (lambda (_g493107_
                       #!optional
                       (_g493109_ '#!missing-argument)
                       #!rest
                       _g493108_)
                (if (##vector? _g493107_)
                    (let _g493110_ ((_g493112_ _g493109_) (_g493113_ #f))
                      (cond ((##not (##pair? _g493112_))
                             (##apply gerbil/interpreter#make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g493109_))
                            ((##keyword? (##car _g493112_))
                             (let _g493111_ ((_g493112_ _g493112_)
                                             (_g493104_ absent-value)
                                             (_g493105_ absent-value))
                               (if (##pair? _g493112_)
                                   (let ((_g493114_ (##car _g493112_))
                                         (_g493115_ (##cdr _g493112_)))
                                     (cond ((##not (##pair? _g493115_))
                                            (##apply keyword-dispatch
                                                     _g493107_
                                                     _g493106_
                                                     _g493109_))
                                           ((and (##eq? _g493114_ 'guards:)
                                                 (##eq? _g493104_
                                                        absent-value))
                                            (_g493111_
                                             (##cdr _g493115_)
                                             (##car _g493115_)
                                             _g493105_))
                                           ((and (##eq? _g493114_ 'result:)
                                                 (##eq? _g493105_
                                                        absent-value))
                                            (_g493111_
                                             (##cdr _g493115_)
                                             _g493104_
                                             (##car _g493115_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493107_
                                                     _g493106_
                                                     _g493109_))))
                                   (if _g493113_
                                       (begin
                                         (##set-cdr! _g493113_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-guards__%
                                                  #f
                                                  _g493104_
                                                  _g493105_
                                                  _g493109_))
                                       (gerbil/interpreter#make-::interpreter-guards__%
                                        #f
                                        _g493104_
                                        _g493105_)))))
                            ((or (##eq? (##car _g493112_) '#!key)
                                 (##eq? (##car _g493112_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493107_
                                      _g493106_
                                      _g493109_))
                            (else (_g493110_ (##cdr _g493112_) _g493112_))))
                    (##apply gerbil/interpreter#make-::interpreter-guards__%
                             _g493107_
                             (symbolic-table-ref
                              _g493107_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g493107_
                              'result:
                              absent-value)
                             (if (##eq? _g493109_ '#!missing-argument)
                                 _g493108_
                                 (##cons _g493109_ _g493108_)))))))
      _g493106_))
  (define gerbil/interpreter#make-::interpreter-guards
    (lambda _%$%args492055492099%_
      (gerbil/interpreter#make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args492055492099%_)))
  (define gerbil/interpreter#__::interpreter-guards-guards-set!
    (lambda (_%$obj492027%_ _%guards492028%_)
      (let* ((_%$obj492037%_ _%$obj492027%_)
             (_%guards492042%_ _%guards492028%_))
        (##unchecked-structure-set!
         _%$obj492037%_
         _%guards492042%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-guards-guards-set!
    (lambda (_%$obj491997%_ _%guards491999%_)
      (let* ((_%$obj492012%_
              (let ((_%val492009%_ _%$obj491997%_))
                (if (##structure-direct-instance-of?
                     _%val492009%_
                     'gerbil/interpreter#::interpreter-guards::t)
                    _%val492009%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/interpreter
                         '(::interpreter-guards? val)
                         _%val492009%_))
                      '#!void))))
             (_%guards492017%_
              (let ((_g493028_ _%guards491999%_))
                (if (##structure-direct-instance-of? _g493028_ 'HashTable::t)
                    _g493028_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g493028_))))))
        (gerbil/interpreter#__::interpreter-guards-guards-set!
         _%$obj492012%_
         _%guards492017%_))))
  (define gerbil/interpreter#::interpreter-guards-bind-methods!
    (let ((__tmp493116
           (lambda ()
             (force gxc#::component-guards-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#module
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#begin-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#define-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#begin-annotation
                gerbil/interpreter#guard-return%))
             (let ()
               (##fast-call
                __seal-class!
                gerbil/interpreter#::interpreter-guards::t)))))
      (##fast-call make-atomic-promise __tmp493116)))
  (define gerbil/interpreter#__guard-interpreter-calls__%
    (lambda (_%@@keywords491933%_
             _%$%guards491929491934%_
             _%$%result491930491935%_
             _%stx491936%_)
      (let* ((_%guards491938%_
              (if (eq? _%$%guards491929491934%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards491929491934%_))
             (_%result491940%_
              (if (eq? _%$%result491930491935%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result491930491935%_))
             (_%guards491951%_ _%guards491938%_))
        (force gerbil/interpreter#::interpreter-guards-bind-methods!)
        (let* ((_%self491978%_
                (let* ((_%guards491963%_ _%guards491951%_)
                       (_%result491966%_ _%result491940%_)
                       (_%guards491970%_ _%guards491963%_))
                  (gerbil/interpreter#__make-::interpreter-guards__%
                   '#f
                   _%guards491970%_
                   _%result491966%_)))
               (__tmp493117
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self491978%_
                     _%stx491936%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp493117
           gxc#current-compile-method
           _%self491978%_)))))
  (define gerbil/interpreter#__guard-interpreter-calls__@
    (letrec ((_g493120_
              (lambda (_g493121_
                       #!optional
                       (_g493123_ '#!missing-argument)
                       #!rest
                       _g493122_)
                (if (##vector? _g493121_)
                    (let _g493124_ ((_g493126_ _g493123_) (_g493127_ #f))
                      (cond ((##not (##pair? _g493126_))
                             (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g493123_))
                            ((##keyword? (##car _g493126_))
                             (let _g493125_ ((_g493126_ _g493126_)
                                             (_g493118_ absent-value)
                                             (_g493119_ absent-value))
                               (if (##pair? _g493126_)
                                   (let ((_g493128_ (##car _g493126_))
                                         (_g493129_ (##cdr _g493126_)))
                                     (cond ((##not (##pair? _g493129_))
                                            (##apply keyword-dispatch
                                                     _g493121_
                                                     _g493120_
                                                     _g493123_))
                                           ((and (##eq? _g493128_ 'guards:)
                                                 (##eq? _g493118_
                                                        absent-value))
                                            (_g493125_
                                             (##cdr _g493129_)
                                             (##car _g493129_)
                                             _g493119_))
                                           ((and (##eq? _g493128_ 'result:)
                                                 (##eq? _g493119_
                                                        absent-value))
                                            (_g493125_
                                             (##cdr _g493129_)
                                             _g493118_
                                             (##car _g493129_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493121_
                                                     _g493120_
                                                     _g493123_))))
                                   (if _g493127_
                                       (begin
                                         (##set-cdr! _g493127_ '())
                                         (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                                  #f
                                                  _g493118_
                                                  _g493119_
                                                  _g493123_))
                                       (gerbil/interpreter#__guard-interpreter-calls__%
                                        #f
                                        _g493118_
                                        _g493119_)))))
                            ((or (##eq? (##car _g493126_) '#!key)
                                 (##eq? (##car _g493126_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493121_
                                      _g493120_
                                      _g493123_))
                            (else (_g493124_ (##cdr _g493126_) _g493126_))))
                    (##apply gerbil/interpreter#__guard-interpreter-calls__%
                             _g493121_
                             (symbolic-table-ref
                              _g493121_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g493121_
                              'result:
                              absent-value)
                             (if (##eq? _g493123_ '#!missing-argument)
                                 _g493122_
                                 (##cons _g493123_ _g493122_)))))))
      _g493120_))
  (define gerbil/interpreter#__guard-interpreter-calls
    (lambda _%$%args491931491993%_
      (gerbil/interpreter#__guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args491931491993%_)))
  (define gerbil/interpreter#guard-interpreter-calls__%
    (lambda (_%@@keywords491884%_
             _%$%guards491880491885%_
             _%$%result491881491886%_
             _%stx491887%_)
      (let* ((_%guards491890%_
              (if (eq? _%$%guards491880491885%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards491880491885%_))
             (_%result491892%_
              (if (eq? _%$%result491881491886%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result491881491886%_))
             (_%guards491903%_
              (let ((_g493029_ _%guards491890%_))
                (if (##structure-direct-instance-of? _g493029_ 'HashTable::t)
                    _g493029_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g493029_))))))
        (gerbil/interpreter#__guard-interpreter-calls__%
         '#f
         _%guards491903%_
         _%result491892%_
         _%stx491887%_))))
  (define gerbil/interpreter#guard-interpreter-calls__@
    (letrec ((_g493132_
              (lambda (_g493133_
                       #!optional
                       (_g493135_ '#!missing-argument)
                       #!rest
                       _g493134_)
                (if (##vector? _g493133_)
                    (let _g493136_ ((_g493138_ _g493135_) (_g493139_ #f))
                      (cond ((##not (##pair? _g493138_))
                             (##apply gerbil/interpreter#guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g493135_))
                            ((##keyword? (##car _g493138_))
                             (let _g493137_ ((_g493138_ _g493138_)
                                             (_g493130_ absent-value)
                                             (_g493131_ absent-value))
                               (if (##pair? _g493138_)
                                   (let ((_g493140_ (##car _g493138_))
                                         (_g493141_ (##cdr _g493138_)))
                                     (cond ((##not (##pair? _g493141_))
                                            (##apply keyword-dispatch
                                                     _g493133_
                                                     _g493132_
                                                     _g493135_))
                                           ((and (##eq? _g493140_ 'guards:)
                                                 (##eq? _g493130_
                                                        absent-value))
                                            (_g493137_
                                             (##cdr _g493141_)
                                             (##car _g493141_)
                                             _g493131_))
                                           ((and (##eq? _g493140_ 'result:)
                                                 (##eq? _g493131_
                                                        absent-value))
                                            (_g493137_
                                             (##cdr _g493141_)
                                             _g493130_
                                             (##car _g493141_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g493133_
                                                     _g493132_
                                                     _g493135_))))
                                   (if _g493139_
                                       (begin
                                         (##set-cdr! _g493139_ '())
                                         (##apply gerbil/interpreter#guard-interpreter-calls__%
                                                  #f
                                                  _g493130_
                                                  _g493131_
                                                  _g493135_))
                                       (gerbil/interpreter#guard-interpreter-calls__%
                                        #f
                                        _g493130_
                                        _g493131_)))))
                            ((or (##eq? (##car _g493138_) '#!key)
                                 (##eq? (##car _g493138_) '#!rest))
                             (##apply keyword-dispatch
                                      _g493133_
                                      _g493132_
                                      _g493135_))
                            (else (_g493136_ (##cdr _g493138_) _g493138_))))
                    (##apply gerbil/interpreter#guard-interpreter-calls__%
                             _g493133_
                             (symbolic-table-ref
                              _g493133_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g493133_
                              'result:
                              absent-value)
                             (if (##eq? _g493135_ '#!missing-argument)
                                 _g493134_
                                 (##cons _g493135_ _g493134_)))))))
      _g493132_))
  (define gerbil/interpreter#guard-interpreter-calls
    (lambda _%$%args491882491925%_
      (gerbil/interpreter#guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args491882491925%_)))
  (define gerbil/interpreter#__guard-return%
    (lambda (_%self491222%_ _%stx491223%_)
      (let ((_%self491232%_ _%self491222%_))
        (letrec ((_%rewrite491244%_
                  (lambda (_%expr491877%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self491232%_
                       _%expr491877%_))))
                 (_%guard491245%_
                  (lambda (_%meta491318%_ _%check491319%_ _%body491320%_)
                    (letrec ((_%matches?491322%_
                              (lambda (_%other491872%_)
                                (if _%other491872%_
                                    (let ((_%$e491874%_
                                           (eq? _%meta491318%_
                                                _%other491872%_)))
                                      (if _%$e491874%_
                                          _%$e491874%_
                                          (let ((__method493030
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%meta491318%_
                                                    ':same-type?))))
                                            (if __method493030
                                                (let ()
                                                  (declare (not safe))
                                                  (__method493030
                                                   _%meta491318%_
                                                   _%other491872%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%meta491318%_
                                                           ':same-type?))
                                                  '#!void)))))
                                    '#f))))
                      (let _%tail491324%_ ((_%expr491326%_ _%body491320%_))
                        (let* ((_%__stx492716492717%_ _%expr491326%_)
                               (_%$%g491333491429%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx492716492717%_)))))
                          (let ((_%__kont492718492719%_
                                 (lambda (_%$%g491335491850%_
                                          _%$%g491336491851%_
                                          _%$%g491337491852%_)
                                   (let ((__tmp493142
                                          (cons '%#if
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (_%rewrite491244%_
                                                         _%$%g491337491852%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail491324%_
                                                               _%$%g491336491851%_))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (_%tail491324%_ _%$%g491335491850%_))
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp493142
                                      _%expr491326%_))))
                                (_%__kont492720492721%_
                                 (lambda (_%$%g491350491789%_
                                          _%$%g491351491790%_)
                                   (let ((__tmp493143
                                          (cons '%#begin
                                                (append (map _%rewrite491244%_
                                                             (let ((__tmp493144
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g491805491808%_ _%$%g491806491810%_)
                              (cons _%$%g491805491808%_ _%$%g491806491810%_))))
                       (##fast-call
                        foldr__0
                        __tmp493144
                        '()
                        _%$%g491351491790%_)))
                (cons (let ()
                        (declare (not safe))
                        (_%tail491324%_ _%$%g491350491789%_))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp493143
                                      _%expr491326%_))))
                                (_%__kont492724492725%_
                                 (lambda (_%$%g491367491618%_
                                          _%$%g491368491619%_
                                          _%$%g491369491620%_
                                          _%$%g491370491621%_)
                                   (let* ((_%$%g491641491664%_
                                           (lambda (_%$%g491642491661%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g491642491661%_))))
                                          (_%$%g491640491736%_
                                           (lambda (_%$%g491642491667%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g491642491667%_))
                                                 (let ((_%$%e491645491669%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%g491642491667%_))))
                                                   (let ((_%$%hd491646491672%_
                                                          (##car _%$%e491645491669%_))
                                                         (_%$%tl491647491674%_
                                                          (##cdr _%$%e491645491669%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd491646491672%_))
                                                         (let ((_g493145_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd491646491672%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target491648491677%_
                            (##values-ref _g493145_ 0))
                           (_%$%tl491650491679%_ (##values-ref _g493145_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl491650491679%_))
                           (letrec ((_%$%loop491651491682%_
                                     (lambda (_%$%hd491649491685%_
                                              _%$%rhs491655491687%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd491649491685%_))
                                           (let ((_%$%e491652491689%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%hd491649491685%_))))
                                             (let ((_%$%lp-hd491653491692%_
                                                    (##car _%$%e491652491689%_))
                                                   (_%$%lp-tl491654491694%_
                                                    (##cdr _%$%e491652491689%_)))
                                               (let ((__tmp493146
                                                      (cons _%$%lp-hd491653491692%_
                                                            _%$%rhs491655491687%_)))
                                                 (declare (not safe))
                                                 (_%$%loop491651491682%_
                                                  _%$%lp-tl491654491694%_
                                                  __tmp493146))))
                                           (let ((_%$%rhs491656491697%_
                                                  (reverse _%$%rhs491655491687%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl491647491674%_))
                                                 (let ((_%$%e491657491699%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%tl491647491674%_))))
                                                   (let ((_%$%hd491658491702%_
                                                          (##car _%$%e491657491699%_))
                                                         (_%$%tl491659491704%_
                                                          (##cdr _%$%e491657491699%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl491659491704%_))
                                                         (let ((__tmp493147
                                                                (cons _%$%g491370491621%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%rhs491656491697%_
                                         _%$%g491369491620%_))
                                      (let ((__tmp493148
                                             (lambda (_%$%g491725491729%_
                                                      _%$%g491726491731%_
                                                      _%$%g491727491733%_)
                                               (cons (cons _%$%g491726491731%_
                                                           (cons _%$%g491725491729%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g491727491733%_))))
                                        (##fast-call
                                         foldr__1
                                         __tmp493148
                                         '()
                                         _%$%rhs491656491697%_
                                         _%$%g491369491620%_)))
                                    (cons _%$%hd491658491702%_ '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp493147
                    _%expr491326%_))
                 (let ()
                   (declare (not safe))
                   (_%$%g491641491664%_ _%$%g491642491667%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g491641491664%_
                                                    _%$%g491642491667%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop491651491682%_
                                _%$%target491648491677%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g491641491664%_ _%$%g491642491667%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g491641491664%_ _%$%g491642491667%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g491641491664%_
                                                    _%$%g491642491667%_)))))
                                          (__tmp493149
                                           (list (map _%rewrite491244%_
                                                      (let ((__tmp493150
                                                             (lambda (_%$%g491738491741%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g491739491743%_)
                       (cons _%$%g491738491741%_ _%$%g491739491743%_))))
                (##fast-call foldr__0 __tmp493150 '() _%$%g491368491619%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tail491324%_
                                                    _%$%g491367491618%_)))))
                                     (declare (not safe))
                                     (_%$%g491640491736%_ __tmp493149))))
                                (_%__kont492728492729%_
                                 (lambda (_%$%g491397491530%_
                                          _%$%g491398491531%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%rewrite491244%_ _%expr491326%_))))
                                (_%__kont492730492731%_
                                 (lambda (_%$%g491414491465%_
                                          _%$%g491415491466%_)
                                   (let ((__tmp493151
                                          (cons '%#begin-annotation
                                                (cons _%$%g491415491466%_
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail491324%_
                                                               _%$%g491414491465%_))
                                                            '())))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp493151
                                      _%expr491326%_))))
                                (_%__kont492732492733%_
                                 (lambda ()
                                   (if (let ((__tmp493152
                                              ((##unchecked-structure-ref
                                                _%self491232%_
                                                '2
                                                '#f
                                                '#f)
                                               _%expr491326%_)))
                                         (declare (not safe))
                                         (_%matches?491322%_ __tmp493152))
                                       (let ()
                                         (declare (not safe))
                                         (_%rewrite491244%_ _%expr491326%_))
                                       (let ((__tmp493153
                                              (let ((__tmp493154
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%rewrite491244%_
                                                        _%expr491326%_))))
                                                (##fast-call
                                                 gxc#apply-value-check
                                                 _%check491319%_
                                                 __tmp493154))))
                                         (##fast-call
                                          gxc#xform-wrap-source
                                          __tmp493153
                                          _%expr491326%_))))))
                            (let* ((_%__match492863492864%_
                                    (lambda (_%$%e491416491441%_
                                             _%$%hd491417491444%_
                                             _%$%tl491418491446%_
                                             _%$%e491419491449%_
                                             _%$%hd491420491452%_
                                             _%$%tl491421491454%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl491421491454%_))
                                          (let ((_%$%e491422491457%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl491421491454%_))))
                                            (let ((_%$%tl491424491462%_
                                                   (##cdr _%$%e491422491457%_))
                                                  (_%$%hd491423491460%_
                                                   (##car _%$%e491422491457%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl491424491462%_))
                                                  (_%__kont492730492731%_
                                                   _%$%hd491423491460%_
                                                   _%$%hd491420491452%_)
                                                  (_%__kont492732492733%_))))
                                          (_%__kont492732492733%_))))
                                   (_%__match492847492848%_
                                    (lambda (_%$%e491399491490%_
                                             _%$%hd491400491493%_
                                             _%$%tl491401491495%_
                                             _%$%e491402491498%_
                                             _%$%hd491403491501%_
                                             _%$%tl491404491503%_
                                             _%$%e491405491506%_
                                             _%$%hd491406491509%_
                                             _%$%tl491407491511%_
                                             _%$%e491408491514%_
                                             _%$%hd491409491517%_
                                             _%$%tl491410491519%_
                                             _%$%e491411491522%_
                                             _%$%hd491412491525%_
                                             _%$%tl491413491527%_)
                                      (let ((_%$%g491397491530%_
                                             _%$%hd491409491517%_)
                                            (_%$%g491398491531%_
                                             _%$%hd491406491509%_))
                                        (if (and (memq (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%g491398491531%_))
                                                       '(@type @return))
                                                 (let ((__tmp493155
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g491397491530%_))))
                                                   (declare (not safe))
                                                   (_%matches?491322%_
                                                    __tmp493155)))
                                            (_%__kont492728492729%_
                                             _%$%g491397491530%_
                                             _%$%g491398491531%_)
                                            (_%__kont492730492731%_
                                             _%$%hd491412491525%_
                                             _%$%hd491403491501%_)))))
                                   (_%__match492815492816%_
                                    (lambda (_%$%e491399491490%_
                                             _%$%hd491400491493%_
                                             _%$%tl491401491495%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd491400491493%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd491400491493%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl491401491495%_))
                                                  (let ((_%$%e491402491498%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl491401491495%_))))
                                                    (let ((_%$%tl491404491503%_
                                                           (##cdr _%$%e491402491498%_))
                                                          (_%$%hd491403491501%_
                                                           (##car _%$%e491402491498%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd491403491501%_))
                                                          (let ((_%$%e491405491506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd491403491501%_))))
                    (let ((_%$%tl491407491511%_ (##cdr _%$%e491405491506%_))
                          (_%$%hd491406491509%_ (##car _%$%e491405491506%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl491407491511%_))
                          (let ((_%$%e491408491514%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl491407491511%_))))
                            (let ((_%$%tl491410491519%_
                                   (##cdr _%$%e491408491514%_))
                                  (_%$%hd491409491517%_
                                   (##car _%$%e491408491514%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl491410491519%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl491404491503%_))
                                      (let ((_%$%e491411491522%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl491404491503%_))))
                                        (let ((_%$%tl491413491527%_
                                               (##cdr _%$%e491411491522%_))
                                              (_%$%hd491412491525%_
                                               (##car _%$%e491411491522%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl491413491527%_))
                                              (_%__match492847492848%_
                                               _%$%e491399491490%_
                                               _%$%hd491400491493%_
                                               _%$%tl491401491495%_
                                               _%$%e491402491498%_
                                               _%$%hd491403491501%_
                                               _%$%tl491404491503%_
                                               _%$%e491405491506%_
                                               _%$%hd491406491509%_
                                               _%$%tl491407491511%_
                                               _%$%e491408491514%_
                                               _%$%hd491409491517%_
                                               _%$%tl491410491519%_
                                               _%$%e491411491522%_
                                               _%$%hd491412491525%_
                                               _%$%tl491413491527%_)
                                              (_%__kont492732492733%_))))
                                      (_%__kont492732492733%_))
                                  (_%__match492863492864%_
                                   _%$%e491399491490%_
                                   _%$%hd491400491493%_
                                   _%$%tl491401491495%_
                                   _%$%e491402491498%_
                                   _%$%hd491403491501%_
                                   _%$%tl491404491503%_))))
                          (_%__match492863492864%_
                           _%$%e491399491490%_
                           _%$%hd491400491493%_
                           _%$%tl491401491495%_
                           _%$%e491402491498%_
                           _%$%hd491403491501%_
                           _%$%tl491404491503%_))))
                  (_%__match492863492864%_
                   _%$%e491399491490%_
                   _%$%hd491400491493%_
                   _%$%tl491401491495%_
                   _%$%e491402491498%_
                   _%$%hd491403491501%_
                   _%$%tl491404491503%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont492732492733%_))
                                              (_%__kont492732492733%_))
                                          (_%__kont492732492733%_))))
                                   (_%__match492809492810%_
                                    (lambda (_%$%e491371491554%_
                                             _%$%hd491372491557%_
                                             _%$%tl491373491559%_
                                             _%$%e491374491562%_
                                             _%$%hd491375491565%_
                                             _%$%tl491376491567%_
                                             _%__splice492726492727%_
                                             _%$%target491377491570%_
                                             _%$%tl491379491572%_)
                                      (letrec ((_%$%loop491380491575%_
                                                (lambda (_%$%hd491378491578%_
                                                         _%$%rhs491384491580%_
                                                         _%$%hd491385491581%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd491378491578%_))
                                                      (let ((_%$%e491381491583%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd491378491578%_))))
                                                        (let ((_%$%lp-tl491383491588%_
                                                               (##cdr _%$%e491381491583%_))
                                                              (_%$%lp-hd491382491586%_
                                                               (##car _%$%e491381491583%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd491382491586%_))
                      (let ((_%$%e491388491591%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd491382491586%_))))
                        (let ((_%$%tl491390491596%_
                               (##cdr _%$%e491388491591%_))
                              (_%$%hd491389491594%_
                               (##car _%$%e491388491591%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl491390491596%_))
                              (let ((_%$%e491391491599%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl491390491596%_))))
                                (let ((_%$%tl491393491604%_
                                       (##cdr _%$%e491391491599%_))
                                      (_%$%hd491392491602%_
                                       (##car _%$%e491391491599%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl491393491604%_))
                                      (let ((__tmp493157
                                             (cons _%$%hd491392491602%_
                                                   _%$%rhs491384491580%_))
                                            (__tmp493156
                                             (cons _%$%hd491389491594%_
                                                   _%$%hd491385491581%_)))
                                        (declare (not safe))
                                        (_%$%loop491380491575%_
                                         _%$%lp-tl491383491588%_
                                         __tmp493157
                                         __tmp493156))
                                      (_%__match492815492816%_
                                       _%$%e491371491554%_
                                       _%$%hd491372491557%_
                                       _%$%tl491373491559%_))))
                              (_%__match492815492816%_
                               _%$%e491371491554%_
                               _%$%hd491372491557%_
                               _%$%tl491373491559%_))))
                      (_%__match492815492816%_
                       _%$%e491371491554%_
                       _%$%hd491372491557%_
                       _%$%tl491373491559%_))))
              (let ((_%$%hd491387491608%_ (reverse _%$%hd491385491581%_))
                    (_%$%rhs491386491607%_ (reverse _%$%rhs491384491580%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl491376491567%_))
                    (let ((_%$%e491394491610%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl491376491567%_))))
                      (let ((_%$%tl491396491615%_ (##cdr _%$%e491394491610%_))
                            (_%$%hd491395491613%_ (##car _%$%e491394491610%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl491396491615%_))
                            (let ((_%$%g491367491618%_ _%$%hd491395491613%_)
                                  (_%$%g491368491619%_ _%$%rhs491386491607%_)
                                  (_%$%g491369491620%_ _%$%hd491387491608%_)
                                  (_%$%g491370491621%_ _%$%hd491372491557%_))
                              (if (memq (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g491370491621%_))
                                        '(%#let-values
                                          %#letrec-values
                                          %#letrec*-values))
                                  (_%__kont492724492725%_
                                   _%$%g491367491618%_
                                   _%$%g491368491619%_
                                   _%$%g491369491620%_
                                   _%$%g491370491621%_)
                                  (_%__match492815492816%_
                                   _%$%e491371491554%_
                                   _%$%hd491372491557%_
                                   _%$%tl491373491559%_)))
                            (_%__match492815492816%_
                             _%$%e491371491554%_
                             _%$%hd491372491557%_
                             _%$%tl491373491559%_))))
                    (_%__match492815492816%_
                     _%$%e491371491554%_
                     _%$%hd491372491557%_
                     _%$%tl491373491559%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop491380491575%_
                                           _%$%target491377491570%_
                                           '()
                                           '())))))
                                   (_%__match492801492802%_
                                    (lambda (_%$%e491371491554%_
                                             _%$%hd491372491557%_
                                             _%$%tl491373491559%_
                                             _%$%e491374491562%_
                                             _%$%hd491375491565%_
                                             _%$%tl491376491567%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair/null?
                                             _%$%hd491375491565%_))
                                          (let ((_%__splice492726492727%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-split-splice->vector
                                                    _%$%hd491375491565%_
                                                    '0))))
                                            (let ((_%$%tl491379491572%_
                                                   (##vector-ref
                                                    _%__splice492726492727%_
                                                    '1))
                                                  (_%$%target491377491570%_
                                                   (##vector-ref
                                                    _%__splice492726492727%_
                                                    '0)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl491379491572%_))
                                                  (_%__match492809492810%_
                                                   _%$%e491371491554%_
                                                   _%$%hd491372491557%_
                                                   _%$%tl491373491559%_
                                                   _%$%e491374491562%_
                                                   _%$%hd491375491565%_
                                                   _%$%tl491376491567%_
                                                   _%__splice492726492727%_
                                                   _%$%target491377491570%_
                                                   _%$%tl491379491572%_)
                                                  (_%__match492815492816%_
                                                   _%$%e491371491554%_
                                                   _%$%hd491372491557%_
                                                   _%$%tl491373491559%_))))
                                          (_%__match492815492816%_
                                           _%$%e491371491554%_
                                           _%$%hd491372491557%_
                                           _%$%tl491373491559%_))))
                                   (_%__match492795492796%_
                                    (lambda (_%$%e491371491554%_
                                             _%$%hd491372491557%_
                                             _%$%tl491373491559%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl491373491559%_))
                                          (let ((_%$%e491374491562%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl491373491559%_))))
                                            (let ((_%$%tl491376491567%_
                                                   (##cdr _%$%e491374491562%_))
                                                  (_%$%hd491375491565%_
                                                   (##car _%$%e491374491562%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd491375491565%_))
                                                  (let ((_%__splice492726492727%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd491375491565%_
                                                            '0))))
                                                    (let ((_%$%tl491379491572%_
                                                           (##vector-ref
                                                            _%__splice492726492727%_
                                                            '1))
                                                          (_%$%target491377491570%_
                                                           (##vector-ref
                                                            _%__splice492726492727%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl491379491572%_))
                                                          (_%__match492809492810%_
                                                           _%$%e491371491554%_
                                                           _%$%hd491372491557%_
                                                           _%$%tl491373491559%_
                                                           _%$%e491374491562%_
                                                           _%$%hd491375491565%_
                                                           _%$%tl491376491567%_
                                                           _%__splice492726492727%_
                                                           _%$%target491377491570%_
                                                           _%$%tl491379491572%_)
                                                          (_%__match492815492816%_
                                                           _%$%e491371491554%_
                                                           _%$%hd491372491557%_
                                                           _%$%tl491373491559%_))))
                                                  (_%__match492815492816%_
                                                   _%$%e491371491554%_
                                                   _%$%hd491372491557%_
                                                   _%$%tl491373491559%_))))
                                          (_%__match492815492816%_
                                           _%$%e491371491554%_
                                           _%$%hd491372491557%_
                                           _%$%tl491373491559%_))))
                                   (_%__match492789492790%_
                                    (lambda (_%$%e491352491751%_
                                             _%$%hd491353491754%_
                                             _%$%tl491354491756%_
                                             _%__splice492722492723%_
                                             _%$%target491355491759%_
                                             _%$%tl491357491761%_
                                             _%$%e491364491764%_
                                             _%$%hd491365491767%_
                                             _%$%tl491366491769%_)
                                      (letrec ((_%$%loop491358491772%_
                                                (lambda (_%$%hd491356491775%_
                                                         _%$%step491362491777%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd491356491775%_))
                                                      (let ((_%$%e491359491779%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd491356491775%_))))
                                                        (let ((_%$%lp-tl491361491784%_
                                                               (##cdr _%$%e491359491779%_))
                                                              (_%$%lp-hd491360491782%_
                                                               (##car _%$%e491359491779%_)))
                                                          (let ((__tmp493158
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd491360491782%_
                               _%$%step491362491777%_)))
                    (declare (not safe))
                    (_%$%loop491358491772%_
                     _%$%lp-tl491361491784%_
                     __tmp493158))))
              (let ((_%$%step491363491787%_ (reverse _%$%step491362491777%_)))
                (_%__kont492720492721%_
                 _%$%hd491365491767%_
                 _%$%step491363491787%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop491358491772%_
                                           _%$%target491355491759%_
                                           '())))))
                                   (_%__match492771492772%_
                                    (lambda (_%$%e491352491751%_
                                             _%$%hd491353491754%_
                                             _%$%tl491354491756%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin
                                             _%$%hd491353491754%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%tl491354491756%_))
                                              (if (fx>= (let ()
                                                          (##fast-call
                                                           gx#stx-length
                                                           _%$%tl491354491756%_))
                                                        '1)
                                                  (let ((_%__splice492722492723%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl491354491756%_
                                                            '1))))
                                                    (let ((_%$%tl491357491761%_
                                                           (##vector-ref
                                                            _%__splice492722492723%_
                                                            '1))
                                                          (_%$%target491355491759%_
                                                           (##vector-ref
                                                            _%__splice492722492723%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl491357491761%_))
                                                          (let ((_%$%e491364491764%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl491357491761%_))))
                    (let ((_%$%tl491366491769%_ (##cdr _%$%e491364491764%_))
                          (_%$%hd491365491767%_ (##car _%$%e491364491764%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl491366491769%_))
                          (_%__match492789492790%_
                           _%$%e491352491751%_
                           _%$%hd491353491754%_
                           _%$%tl491354491756%_
                           _%__splice492722492723%_
                           _%$%target491355491759%_
                           _%$%tl491357491761%_
                           _%$%e491364491764%_
                           _%$%hd491365491767%_
                           _%$%tl491366491769%_)
                          (_%__match492795492796%_
                           _%$%e491352491751%_
                           _%$%hd491353491754%_
                           _%$%tl491354491756%_))))
                  (_%__match492795492796%_
                   _%$%e491352491751%_
                   _%$%hd491353491754%_
                   _%$%tl491354491756%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match492795492796%_
                                                   _%$%e491352491751%_
                                                   _%$%hd491353491754%_
                                                   _%$%tl491354491756%_))
                                              (_%__match492795492796%_
                                               _%$%e491352491751%_
                                               _%$%hd491353491754%_
                                               _%$%tl491354491756%_))
                                          (_%__match492795492796%_
                                           _%$%e491352491751%_
                                           _%$%hd491353491754%_
                                           _%$%tl491354491756%_)))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx492716492717%_))
                                  (let ((_%$%e491338491818%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx492716492717%_))))
                                    (let ((_%$%tl491340491823%_
                                           (##cdr _%$%e491338491818%_))
                                          (_%$%hd491339491821%_
                                           (##car _%$%e491338491818%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd491339491821%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd491339491821%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl491340491823%_))
                                                  (let ((_%$%e491341491826%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl491340491823%_))))
                                                    (let ((_%$%tl491343491831%_
                                                           (##cdr _%$%e491341491826%_))
                                                          (_%$%hd491342491829%_
                                                           (##car _%$%e491341491826%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl491343491831%_))
                                                          (let ((_%$%e491344491834%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl491343491831%_))))
                    (let ((_%$%tl491346491839%_ (##cdr _%$%e491344491834%_))
                          (_%$%hd491345491837%_ (##car _%$%e491344491834%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl491346491839%_))
                          (let ((_%$%e491347491842%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl491346491839%_))))
                            (let ((_%$%tl491349491847%_
                                   (##cdr _%$%e491347491842%_))
                                  (_%$%hd491348491845%_
                                   (##car _%$%e491347491842%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl491349491847%_))
                                  (_%__kont492718492719%_
                                   _%$%hd491348491845%_
                                   _%$%hd491345491837%_
                                   _%$%hd491342491829%_)
                                  (_%__match492801492802%_
                                   _%$%e491338491818%_
                                   _%$%hd491339491821%_
                                   _%$%tl491340491823%_
                                   _%$%e491341491826%_
                                   _%$%hd491342491829%_
                                   _%$%tl491343491831%_))))
                          (_%__match492801492802%_
                           _%$%e491338491818%_
                           _%$%hd491339491821%_
                           _%$%tl491340491823%_
                           _%$%e491341491826%_
                           _%$%hd491342491829%_
                           _%$%tl491343491831%_))))
                  (_%__match492801492802%_
                   _%$%e491338491818%_
                   _%$%hd491339491821%_
                   _%$%tl491340491823%_
                   _%$%e491341491826%_
                   _%$%hd491342491829%_
                   _%$%tl491343491831%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont492732492733%_))
                                              (_%__match492771492772%_
                                               _%$%e491338491818%_
                                               _%$%hd491339491821%_
                                               _%$%tl491340491823%_))
                                          (_%__match492795492796%_
                                           _%$%e491338491818%_
                                           _%$%hd491339491821%_
                                           _%$%tl491340491823%_))))
                                  (_%__kont492732492733%_))))))))))
          (let ((_%$e491247%_
                 (let ((__tmp493159
                        (##unchecked-structure-ref _%self491232%_ '1 '#f '#f)))
                   (##fast-call hash-get __tmp493159 _%stx491223%_))))
            (if _%$e491247%_
                (let* ((_%entry491250%_ _%$e491247%_)
                       (_%$%g491252491268%_
                        (lambda (_%$%g491253491265%_)
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g491253491265%_))))
                       (_%$%g491251491314%_
                        (lambda (_%$%g491253491271%_)
                          (if (let ()
                                (##fast-call gx#stx-pair? _%$%g491253491271%_))
                              (let ((_%$%e491255491273%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g491253491271%_))))
                                (let ((_%$%hd491256491276%_
                                       (##car _%$%e491255491273%_))
                                      (_%$%tl491257491278%_
                                       (##cdr _%$%e491255491273%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl491257491278%_))
                                      (let ((_%$%e491258491281%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl491257491278%_))))
                                        (let ((_%$%hd491259491284%_
                                               (##car _%$%e491258491281%_))
                                              (_%$%tl491260491286%_
                                               (##cdr _%$%e491258491281%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl491260491286%_))
                                              (let ((_%$%e491261491289%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl491260491286%_))))
                                                (let ((_%$%hd491262491292%_
                                                       (##car _%$%e491261491289%_))
                                                      (_%$%tl491263491294%_
                                                       (##cdr _%$%e491261491289%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl491263491294%_))
                                                      (let ((__tmp493161
                                                             (car _%entry491250%_))
                                                            (__tmp493160
                                                             (cdr _%entry491250%_)))
                                                        (declare (not safe))
                                                        (_%guard491245%_
                                                         __tmp493161
                                                         __tmp493160
                                                         _%$%hd491262491292%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g491252491268%_
                                                         _%$%g491253491271%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g491252491268%_
                                                 _%$%g491253491271%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g491252491268%_
                                         _%$%g491253491271%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g491252491268%_ _%$%g491253491271%_))))))
                  (declare (not safe))
                  (_%$%g491251491314%_ _%stx491223%_))
                (let ()
                  (##fast-call
                   gxc#xform-begin-annotation%
                   _%self491232%_
                   _%stx491223%_))))))))
  (define gerbil/interpreter#guard-return%
    (lambda (_%self491200%_ _%stx491201%_)
      (let ((_%self491210%_ _%self491200%_))
        (gerbil/interpreter#__guard-return% _%self491210%_ _%stx491201%_))))
  (define gerbil/interpreter#check-interpreted-source
    (lambda (_%stx490644%_)
      (letrec* ((_%sources490646%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%calls490649%_ '())
                (_%guards490650%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results490651%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%lookup-guard490652%_
                 (lambda (_%expr491085%_
                          _%id491086%_
                          _%args491087%_
                          _%sources491088%_
                          _%seen491089%_)
                   (letrec ((_%lookup491091%_
                             (lambda (_%meta491115%_
                                      _%project491116%_
                                      _%receiver491117%_)
                               (let ((__tmp493163
                                      (lambda (_%rule491119%_)
                                        (let* ((_%$%rule491120491139%_
                                                _%rule491119%_)
                                               (_%$%E491122491142%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%rule491120491139%_
                                                           '([op
                                                              _
                                                              arity
                                                              'component
                                                              _
                                                              pos
                                                              field
                                                              .
                                                              value])))
                                                  '#!void))
                                               (_%$%K491123491156%_
                                                (lambda (_%value491145%_
                                                         _%field491146%_
                                                         _%pos491147%_
                                                         _%arity491148%_
                                                         _%op491149%_)
                                                  (if (= _%pos491147%_
                                                         _%receiver491117%_)
                                                      (if (= _%arity491148%_
                                                             (length _%args491087%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#compile-free-identifier=?
                         _%id491086%_
                         _%op491149%_))
                      (let ((_%$%contract491150491152%_
                             (let ()
                               (##fast-call
                                method-ref
                                _%meta491115%_
                                ':component-contract))))
                        (if _%$%contract491150491152%_
                            (let ((_%contract491154%_
                                   _%$%contract491150491152%_))
                              (##fast-call
                               gxc#component-guard
                               _%contract491154%_
                               _%meta491115%_
                               _%receiver491117%_
                               _%field491146%_
                               _%value491145%_))
                            '#f))
                      '#f)
                  '#f)
              '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rule491120491139%_)
                                              (let ((_%$%hd491124491159%_
                                                     (##car _%$%rule491120491139%_))
                                                    (_%$%tl491125491161%_
                                                     (##cdr _%$%rule491120491139%_)))
                                                (let ((_%op491164%_
                                                       _%$%hd491124491159%_))
                                                  (if (pair? _%$%tl491125491161%_)
                                                      (let ((_%$%tl491127491166%_
                                                             (##cdr _%$%tl491125491161%_)))
                                                        (if (pair? _%$%tl491127491166%_)
                                                            (let ((_%$%hd491128491169%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl491127491166%_))
                          (_%$%tl491129491171%_ (##cdr _%$%tl491127491166%_)))
                      (let ((_%arity491174%_ _%$%hd491128491169%_))
                        (if (pair? _%$%tl491129491171%_)
                            (let ((_%$%hd491130491176%_
                                   (##car _%$%tl491129491171%_))
                                  (_%$%tl491131491178%_
                                   (##cdr _%$%tl491129491171%_)))
                              (if (##eq? _%$%hd491130491176%_ 'component)
                                  (if (pair? _%$%tl491131491178%_)
                                      (let ((_%$%tl491133491181%_
                                             (##cdr _%$%tl491131491178%_)))
                                        (if (pair? _%$%tl491133491181%_)
                                            (let ((_%$%hd491134491184%_
                                                   (##car _%$%tl491133491181%_))
                                                  (_%$%tl491135491186%_
                                                   (##cdr _%$%tl491133491181%_)))
                                              (let ((_%pos491189%_
                                                     _%$%hd491134491184%_))
                                                (if (pair? _%$%tl491135491186%_)
                                                    (let ((_%$%hd491136491191%_
                                                           (##car _%$%tl491135491186%_))
                                                          (_%$%tl491137491193%_
                                                           (##cdr _%$%tl491135491186%_)))
                                                      (let* ((_%field491196%_
                                                              _%$%hd491136491191%_)
                                                             (_%value491198%_
                                                              _%$%tl491137491193%_))
                                                        (declare (not safe))
                                                        (_%$%K491123491156%_
                                                         _%value491198%_
                                                         _%field491196%_
                                                         _%pos491189%_
                                                         _%arity491174%_
                                                         _%op491164%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E491122491142%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E491122491142%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E491122491142%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E491122491142%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%E491122491142%_)))))
                    (let () (declare (not safe)) (_%$%E491122491142%_))))
              (let () (declare (not safe)) (_%$%E491122491142%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E491122491142%_))))))
                                     (__tmp493162
                                      (_%project491116%_ _%meta491115%_)))
                                 (##fast-call
                                  ormap__0
                                  __tmp493163
                                  __tmp493162)))))
                     (let _%lp491093%_ ((_%rest491095%_ _%args491087%_)
                                        (_%i491096%_ '0))
                       (if (pair? _%rest491095%_)
                           (let ((_%$e491109%_
                                  (let ((_%$%meta491097491099%_
                                         (let ((__tmp493164
                                                (##car _%rest491095%_)))
                                           (declare (not safe))
                                           (_%query490653%_
                                            __tmp493164
                                            _%seen491089%_))))
                                    (if _%$%meta491097491099%_
                                        (let* ((_%meta491101%_
                                                _%$%meta491097491099%_)
                                               (_%$%project491102491104%_
                                                (let ()
                                                  (##fast-call
                                                   method-ref
                                                   _%meta491101%_
                                                   ':type-operation-rules))))
                                          (if _%$%project491102491104%_
                                              (let ((_%project491106%_
                                                     _%$%project491102491104%_))
                                                (declare (not safe))
                                                (_%lookup491091%_
                                                 _%meta491101%_
                                                 _%project491106%_
                                                 _%i491096%_))
                                              '#f))
                                        '#f))))
                             (if _%$e491109%_
                                 (let ((_%guard491112%_ _%$e491109%_))
                                   (let ()
                                     (##fast-call
                                      hash-put!
                                      _%guards490650%_
                                      _%expr491085%_
                                      _%guard491112%_))
                                   _%guard491112%_)
                                 (let ((__tmp493166 (##cdr _%rest491095%_))
                                       (__tmp493165 (fx+ _%i491096%_ '1)))
                                   (declare (not safe))
                                   (_%lp491093%_ __tmp493166 __tmp493165))))
                           '#f)))))
                (_%query490653%_
                 (lambda (_%expr491055%_ _%seen491056%_)
                   (let* ((_%stx491058%_ _%expr491055%_)
                          (_%sources491061%_ _%sources490646%_)
                          (_%seen491064%_ _%seen491056%_)
                          (_%lookup491067%_ _%lookup-guard490652%_)
                          (_%results491070%_ _%results490651%_)
                          (_%sources491074%_ _%sources491061%_))
                     (##fast-call
                      gxc#__query-declared-type__%
                      '#f
                      _%sources491074%_
                      _%seen491064%_
                      _%lookup491067%_
                      _%results491070%_
                      _%stx491058%_))))
                (_%result490654%_
                 (lambda (_%expr490754%_)
                   (letrec ((_%declared490756%_
                             (lambda (_%id491045%_)
                               (let ((_%$%binding491046491048%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-resolve-identifier
                                         _%id491045%_))))
                                 (if _%$%binding491046491048%_
                                     (let ((_%binding491052%_
                                            _%$%binding491046491048%_))
                                       (if (##structure-instance-of?
                                            _%binding491052%_
                                            'gx#runtime-binding::t)
                                           (##unchecked-structure-ref
                                            _%binding491052%_
                                            '5
                                            '#f
                                            '#f)
                                           '#f))
                                     '#f)))))
                     (let* ((_%__stx492948492949%_ _%expr490754%_)
                            (_%$%g490760490786%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx492948492949%_)))))
                       (let ((_%__kont492950492951%_
                              (lambda (_%$%g490762490865%_)
                                (let ((_%$e491023%_
                                       (let ((_%$%rhs490879490881%_
                                              (let ((__tmp493167
                                                     (let ()
                                                       (##fast-call
                                                        gxc#identifier-symbol
                                                        _%$%g490762490865%_))))
                                                (##fast-call
                                                 hash-get
                                                 _%sources490646%_
                                                 __tmp493167))))
                                         (if _%$%rhs490879490881%_
                                             (let* ((_%rhs490883%_
                                                     _%$%rhs490879490881%_)
                                                    (_%__stx492874492875%_
                                                     _%rhs490883%_)
                                                    (_%$%g490886490917%_
                                                     (lambda ()
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%__stx492874492875%_)))))
                                               (let ((_%__kont492876492877%_
                                                      (lambda (_%$%g490888490993%_)
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g490888490993%_))))
                                                     (_%__kont492878492879%_
                                                      (lambda () '#f)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%__stx492874492875%_))
                                                     (let ((_%$%e490889490929%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%__stx492874492875%_))))
                                                       (let ((_%$%tl490891490934%_
                                                              (##cdr _%$%e490889490929%_))
                                                             (_%$%hd490890490932%_
                                                              (##car _%$%e490889490929%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd490890490932%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#lambda
                            _%$%hd490890490932%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl490891490934%_))
                             (let ((_%$%e490892490937%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl490891490934%_))))
                               (let ((_%$%tl490894490942%_
                                      (##cdr _%$%e490892490937%_))
                                     (_%$%hd490893490940%_
                                      (##car _%$%e490892490937%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl490894490942%_))
                                     (let ((_%$%e490895490945%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl490894490942%_))))
                                       (let ((_%$%tl490897490950%_
                                              (##cdr _%$%e490895490945%_))
                                             (_%$%hd490896490948%_
                                              (##car _%$%e490895490945%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd490896490948%_))
                                             (let ((_%$%e490898490953%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd490896490948%_))))
                                               (let ((_%$%tl490900490958%_
                                                      (##cdr _%$%e490898490953%_))
                                                     (_%$%hd490899490956%_
                                                      (##car _%$%e490898490953%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd490899490956%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#begin-annotation
                                                            _%$%hd490899490956%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl490900490958%_))
                                                             (let ((_%$%e490901490961%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl490900490958%_))))
                       (let ((_%$%tl490903490966%_ (##cdr _%$%e490901490961%_))
                             (_%$%hd490902490964%_
                              (##car _%$%e490901490961%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd490902490964%_))
                             (let ((_%$%e490904490969%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd490902490964%_))))
                               (let ((_%$%tl490906490974%_
                                      (##cdr _%$%e490904490969%_))
                                     (_%$%hd490905490972%_
                                      (##car _%$%e490904490969%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd490905490972%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '@return
                                            _%$%hd490905490972%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl490906490974%_))
                                             (let ((_%$%e490907490977%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl490906490974%_))))
                                               (let ((_%$%tl490909490982%_
                                                      (##cdr _%$%e490907490977%_))
                                                     (_%$%hd490908490980%_
                                                      (##car _%$%e490907490977%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl490909490982%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl490903490966%_))
                                                         (let ((_%$%e490910490985%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl490903490966%_))))
                   (let ((_%$%tl490912490990%_ (##cdr _%$%e490910490985%_))
                         (_%$%hd490911490988%_ (##car _%$%e490910490985%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl490912490990%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl490897490950%_))
                             (_%__kont492876492877%_ _%$%hd490908490980%_)
                             (_%__kont492878492879%_))
                         (_%__kont492878492879%_))))
                 (_%__kont492878492879%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont492878492879%_))))
                                             (_%__kont492878492879%_))
                                         (_%__kont492878492879%_))
                                     (_%__kont492878492879%_))))
                             (_%__kont492878492879%_))))
                     (_%__kont492878492879%_))
                 (_%__kont492878492879%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont492878492879%_))))
                                             (_%__kont492878492879%_))))
                                     (_%__kont492878492879%_))))
                             (_%__kont492878492879%_))
                         (_%__kont492878492879%_))
                     (_%__kont492878492879%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont492878492879%_))))
                                             '#f))))
                                  (if _%$e491023%_
                                      _%$e491023%_
                                      (let ((_%$%type491025491027%_
                                             (let ()
                                               (##fast-call
                                                hash-get
                                                _%results490651%_
                                                _%expr490754%_))))
                                        (if _%$%type491025491027%_
                                            (let* ((_%type491029%_
                                                    _%$%type491025491027%_)
                                                   (_%$%proc491030491032%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%declared490756%_
                                                       _%$%g490762490865%_))))
                                              (if _%$%proc491030491032%_
                                                  (let* ((_%proc491034%_
                                                          _%$%proc491030491032%_)
                                                         (_%$%returns491035491037%_
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%proc491034%_
                                                             ':declared-results))))
                                                    (if _%$%returns491035491037%_
                                                        (let ((_%returns491039%_
                                                               _%$%returns491035491037%_))
                                                          (if (memq _%type491029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (declare (not safe))
                              (_%returns491039%_ _%proc491034%_)))
                      _%type491029%_
                      '#f))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))))))
                             (_%__kont492952492953%_
                              (lambda (_%$%g490775490814%_)
                                (let ()
                                  (declare (not safe))
                                  (_%declared490756%_ _%$%g490775490814%_))))
                             (_%__kont492954492955%_ (lambda () '#f)))
                         (let ((_%__match492997492998%_
                                (lambda (_%$%e490776490798%_
                                         _%$%hd490777490801%_
                                         _%$%tl490778490803%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd490777490801%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl490778490803%_))
                                          (let ((_%$%e490779490806%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl490778490803%_))))
                                            (let ((_%$%tl490781490811%_
                                                   (##cdr _%$%e490779490806%_))
                                                  (_%$%hd490780490809%_
                                                   (##car _%$%e490779490806%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl490781490811%_))
                                                  (_%__kont492952492953%_
                                                   _%$%hd490780490809%_)
                                                  (_%__kont492954492955%_))))
                                          (_%__kont492954492955%_))
                                      (_%__kont492954492955%_)))))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%__stx492948492949%_))
                               (let ((_%$%e490763490833%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%__stx492948492949%_))))
                                 (let ((_%$%tl490765490838%_
                                        (##cdr _%$%e490763490833%_))
                                       (_%$%hd490764490836%_
                                        (##car _%$%e490763490833%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd490764490836%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#call
                                              _%$%hd490764490836%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl490765490838%_))
                                               (let ((_%$%e490766490841%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl490765490838%_))))
                                                 (let ((_%$%tl490768490846%_
                                                        (##cdr _%$%e490766490841%_))
                                                       (_%$%hd490767490844%_
                                                        (##car _%$%e490766490841%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd490767490844%_))
                                                       (let ((_%$%e490769490849%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd490767490844%_))))
                 (let ((_%$%tl490771490854%_ (##cdr _%$%e490769490849%_))
                       (_%$%hd490770490852%_ (##car _%$%e490769490849%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd490770490852%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#ref
                              _%$%hd490770490852%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl490771490854%_))
                               (let ((_%$%e490772490857%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl490771490854%_))))
                                 (let ((_%$%tl490774490862%_
                                        (##cdr _%$%e490772490857%_))
                                       (_%$%hd490773490860%_
                                        (##car _%$%e490772490857%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl490774490862%_))
                                       (_%__kont492950492951%_
                                        _%$%hd490773490860%_)
                                       (_%__kont492954492955%_))))
                               (_%__kont492954492955%_))
                           (_%__kont492954492955%_))
                       (_%__kont492954492955%_))))
               (_%__kont492954492955%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont492954492955%_))
                                           (_%__match492997492998%_
                                            _%$%e490763490833%_
                                            _%$%hd490764490836%_
                                            _%$%tl490765490838%_))
                                       (_%__kont492954492955%_))))
                               (_%__kont492954492955%_))))))))
                (_%visit490655%_
                 (lambda (_%hd490706%_ _%rhs490707%_)
                   (let* ((_%__stx493010493011%_ _%hd490706%_)
                          (_%$%g490710490720%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx493010493011%_)))))
                     (let ((_%__kont493012493013%_
                            (lambda (_%$%g490712490740%_)
                              (if (and (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g490712490740%_))
                                       (not (let ()
                                              (##fast-call
                                               gxc#mutable-binding?
                                               _%$%g490712490740%_))))
                                  (let ((__tmp493168
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g490712490740%_))))
                                    (##fast-call
                                     hash-put!
                                     _%sources490646%_
                                     __tmp493168
                                     _%rhs490707%_))
                                  '#!void)))
                           (_%__kont493014493015%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx493010493011%_))
                           (let ((_%$%e490713490732%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx493010493011%_))))
                             (let ((_%$%tl490715490737%_
                                    (##cdr _%$%e490713490732%_))
                                   (_%$%hd490714490735%_
                                    (##car _%$%e490713490732%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl490715490737%_))
                                   (_%__kont493012493013%_
                                    _%$%hd490714490735%_)
                                   (_%__kont493014493015%_))))
                           (_%__kont493014493015%_)))))))
        (let* ((_%stx490657%_ _%stx490644%_)
               (_%visit490660%_ _%visit490655%_)
               (_%guards490663%_ _%guards490650%_)
               (_%record490668%_
                (lambda (_%expr490666%_)
                  (set! _%calls490649%_
                        (cons _%expr490666%_ _%calls490649%_))))
               (_%visit490675%_
                (let ((_%val490672%_ _%visit490660%_)) _%val490672%_)))
          (gerbil/interpreter#__collect-interpreter-calls__%
           '#f
           _%visit490675%_
           _%record490668%_
           _%guards490663%_
           _%stx490657%_))
        (for-each
         (lambda (_%$%g490683490685%_)
           (let ()
             (declare (not safe))
             (_%query490653%_ _%$%g490683490685%_ '())))
         _%calls490649%_)
        (if (##fxzero? (let () (##fast-call hash-length _%guards490650%_)))
            _%stx490644%_
            (let* ((_%stx490688%_ _%stx490644%_)
                   (_%guards490691%_ _%guards490650%_)
                   (_%result490694%_ _%result490654%_)
                   (_%guards490698%_ _%guards490691%_))
              (gerbil/interpreter#__guard-interpreter-calls__%
               '#f
               _%guards490698%_
               _%result490694%_
               _%stx490688%_))))))
  (define gerbil/interpreter#interpreter-compile
    (lambda (_%stx490641%_)
      (let ((__tmp493170
             (lambda ()
               (let ((__tmp493171
                      (gerbil/interpreter#check-interpreted-source
                       _%stx490641%_)))
                 (##fast-call bootstrap-compile __tmp493171))))
            (__tmp493169
             (let ((__obj493031
                    (##structure gxc#symbol-table::t '#f '#f '#f '#f)))
               (let () (##fast-call gxc#symbol-table:::init! __obj493031))
               __obj493031)))
        (##fast-call
         call-with-parameters__1
         __tmp493170
         gxc#current-compile-symbol-table
         __tmp493169)))))
