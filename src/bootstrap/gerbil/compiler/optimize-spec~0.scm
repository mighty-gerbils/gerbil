(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::generate-method-specializers::t
    (let ((__tmp353444 (list gxc#::identity::t))
          (__tmp353443 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-method-specializers::t
       '::generate-method-specializers
       __tmp353444
       '()
       __tmp353443
       '#f)))
  (define gxc#::generate-method-specializers?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#::generate-method-specializers::t)))
  (define gxc#make-::generate-method-specializers
    (lambda _%$args352145%_
      (##apply make-instance
               gxc#::generate-method-specializers::t
               _%$args352145%_)))
  (define gxc#::generate-method-specializers-bind-methods!
    (let ((__tmp353445
           (lambda ()
             (force gxc#::identity-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#begin-syntax
                gxc#xform-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#module
                gxc#xform-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#define-values
                gxc#generate-method-specializers-define-values%))
             (let ()
               (##fast-call
                __seal-class!
                gxc#::generate-method-specializers::t)))))
      (##fast-call make-atomic-promise __tmp353445)))
  (define gxc#apply-generate-method-specializers
    (lambda (_%stx352135%_)
      (force gxc#::generate-method-specializers-bind-methods!)
      (let* ((_%self352138%_
              (let ((__obj353423
                     (##structure gxc#::generate-method-specializers::t)))
                __obj353423))
             (__tmp353446
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self352138%_
                   _%stx352135%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp353446
         gxc#current-compile-method
         _%self352138%_))))
  (define gxc#::extract-receiver::t
    (let ((__tmp353448 (list gxc#::false::t))
          (__tmp353447 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::extract-receiver::t
       '::extract-receiver
       __tmp353448
       '()
       __tmp353447
       '#f)))
  (define gxc#::extract-receiver?
    (let () (##fast-call __make-class-predicate gxc#::extract-receiver::t)))
  (define gxc#make-::extract-receiver
    (lambda _%$args352132%_
      (##apply make-instance gxc#::extract-receiver::t _%$args352132%_)))
  (define gxc#::extract-receiver-bind-methods!
    (let ((__tmp353449
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#begin-annotation
                gxc#extract-receiver-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#let-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#if
                gxc#extract-receiver-if%))
             (let () (##fast-call __seal-class! gxc#::extract-receiver::t)))))
      (##fast-call make-atomic-promise __tmp353449)))
  (define gxc#apply-extract-receiver
    (lambda (_%stx352122%_)
      (force gxc#::extract-receiver-bind-methods!)
      (let* ((_%self352125%_
              (let ((__obj353425 (##structure gxc#::extract-receiver::t)))
                __obj353425))
             (__tmp353450
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self352125%_
                   _%stx352122%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp353450
         gxc#current-compile-method
         _%self352125%_))))
  (define gxc#::collect-object-refs::t
    (let ((__tmp353452 (list gxc#::void::t))
          (__tmp353451 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-object-refs::t
       '::collect-object-refs
       __tmp353452
       '(receiver methods slots)
       __tmp353451
       '#f)))
  (define gxc#::collect-object-refs?
    (let () (##fast-call __make-class-predicate gxc#::collect-object-refs::t)))
  (define gxc#::collect-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#::collect-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#::collect-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#::collect-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#::collect-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#::collect-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#&::collect-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#&::collect-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#&::collect-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#&::collect-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#&::collect-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#&::collect-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#__make-::collect-object-refs__%
    (lambda (_%@@keywords352070%_
             _%$%receiver352065352071%_
             _%$%methods352066352073%_
             _%$%slots352067352075%_)
      (let* ((_%receiver352078%_
              (if (eq? _%$%receiver352065352071%_ absent-value)
                  '#f
                  _%$%receiver352065352071%_))
             (_%methods352080%_
              (if (eq? _%$%methods352066352073%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods352066352073%_))
             (_%slots352082%_
              (if (eq? _%$%slots352067352075%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots352067352075%_))
             (_%methods352094%_ _%methods352080%_)
             (_%slots352099%_ _%slots352082%_))
        (##structure
         gxc#::collect-object-refs::t
         _%receiver352078%_
         _%methods352094%_
         _%slots352099%_))))
  (define gxc#__make-::collect-object-refs__@
    (letrec ((_g353456_
              (lambda (_g353457_
                       #!optional
                       (_g353459_ '#!missing-argument)
                       #!rest
                       _g353458_)
                (if (##vector? _g353457_)
                    (let _g353460_ ((_g353462_ _g353459_) (_g353463_ #f))
                      (cond ((##not (##pair? _g353462_))
                             (##apply gxc#__make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353459_))
                            ((##keyword? (##car _g353462_))
                             (let _g353461_ ((_g353462_ _g353462_)
                                             (_g353453_ absent-value)
                                             (_g353454_ absent-value)
                                             (_g353455_ absent-value))
                               (if (##pair? _g353462_)
                                   (let ((_g353464_ (##car _g353462_))
                                         (_g353465_ (##cdr _g353462_)))
                                     (cond ((##not (##pair? _g353465_))
                                            (##apply keyword-dispatch
                                                     _g353457_
                                                     _g353456_
                                                     _g353459_))
                                           ((and (##eq? _g353464_ 'receiver:)
                                                 (##eq? _g353453_
                                                        absent-value))
                                            (_g353461_
                                             (##cdr _g353465_)
                                             (##car _g353465_)
                                             _g353454_
                                             _g353455_))
                                           ((and (##eq? _g353464_ 'methods:)
                                                 (##eq? _g353454_
                                                        absent-value))
                                            (_g353461_
                                             (##cdr _g353465_)
                                             _g353453_
                                             (##car _g353465_)
                                             _g353455_))
                                           ((and (##eq? _g353464_ 'slots:)
                                                 (##eq? _g353455_
                                                        absent-value))
                                            (_g353461_
                                             (##cdr _g353465_)
                                             _g353453_
                                             _g353454_
                                             (##car _g353465_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353457_
                                                     _g353456_
                                                     _g353459_))))
                                   (if _g353463_
                                       (begin
                                         (##set-cdr! _g353463_ '())
                                         (##apply gxc#__make-::collect-object-refs__%
                                                  #f
                                                  _g353453_
                                                  _g353454_
                                                  _g353455_
                                                  _g353459_))
                                       (gxc#__make-::collect-object-refs__%
                                        #f
                                        _g353453_
                                        _g353454_
                                        _g353455_)))))
                            ((or (##eq? (##car _g353462_) '#!key)
                                 (##eq? (##car _g353462_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353457_
                                      _g353456_
                                      _g353459_))
                            (else (_g353460_ (##cdr _g353462_) _g353462_))))
                    (##apply gxc#__make-::collect-object-refs__%
                             _g353457_
                             (symbolic-table-ref
                              _g353457_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353457_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353457_
                              'slots:
                              absent-value)
                             (if (##eq? _g353459_ '#!missing-argument)
                                 _g353458_
                                 (##cons _g353459_ _g353458_)))))))
      _g353456_))
  (define gxc#__make-::collect-object-refs
    (lambda _%$%args352068352119%_
      (gxc#__make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args352068352119%_)))
  (define gxc#make-::collect-object-refs__%
    (lambda (_%@@keywords352011%_
             _%$%receiver352006352012%_
             _%$%methods352007352014%_
             _%$%slots352008352016%_)
      (let* ((_%receiver352019%_
              (if (eq? _%$%receiver352006352012%_ absent-value)
                  '#f
                  _%$%receiver352006352012%_))
             (_%methods352022%_
              (if (eq? _%$%methods352007352014%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods352007352014%_))
             (_%slots352024%_
              (if (eq? _%$%slots352008352016%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots352008352016%_))
             (_%methods352036%_
              (let ((_g353427_ _%methods352022%_))
                (if (##structure-direct-instance-of? _g353427_ 'HashTable::t)
                    _g353427_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353427_)))))
             (_%slots352041%_
              (let ((_g353428_ _%slots352024%_))
                (if (##structure-direct-instance-of? _g353428_ 'HashTable::t)
                    _g353428_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353428_))))))
        (gxc#__make-::collect-object-refs__%
         '#f
         _%receiver352019%_
         _%methods352036%_
         _%slots352041%_))))
  (define gxc#make-::collect-object-refs__@
    (letrec ((_g353469_
              (lambda (_g353470_
                       #!optional
                       (_g353472_ '#!missing-argument)
                       #!rest
                       _g353471_)
                (if (##vector? _g353470_)
                    (let _g353473_ ((_g353475_ _g353472_) (_g353476_ #f))
                      (cond ((##not (##pair? _g353475_))
                             (##apply gxc#make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353472_))
                            ((##keyword? (##car _g353475_))
                             (let _g353474_ ((_g353475_ _g353475_)
                                             (_g353466_ absent-value)
                                             (_g353467_ absent-value)
                                             (_g353468_ absent-value))
                               (if (##pair? _g353475_)
                                   (let ((_g353477_ (##car _g353475_))
                                         (_g353478_ (##cdr _g353475_)))
                                     (cond ((##not (##pair? _g353478_))
                                            (##apply keyword-dispatch
                                                     _g353470_
                                                     _g353469_
                                                     _g353472_))
                                           ((and (##eq? _g353477_ 'receiver:)
                                                 (##eq? _g353466_
                                                        absent-value))
                                            (_g353474_
                                             (##cdr _g353478_)
                                             (##car _g353478_)
                                             _g353467_
                                             _g353468_))
                                           ((and (##eq? _g353477_ 'methods:)
                                                 (##eq? _g353467_
                                                        absent-value))
                                            (_g353474_
                                             (##cdr _g353478_)
                                             _g353466_
                                             (##car _g353478_)
                                             _g353468_))
                                           ((and (##eq? _g353477_ 'slots:)
                                                 (##eq? _g353468_
                                                        absent-value))
                                            (_g353474_
                                             (##cdr _g353478_)
                                             _g353466_
                                             _g353467_
                                             (##car _g353478_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353470_
                                                     _g353469_
                                                     _g353472_))))
                                   (if _g353476_
                                       (begin
                                         (##set-cdr! _g353476_ '())
                                         (##apply gxc#make-::collect-object-refs__%
                                                  #f
                                                  _g353466_
                                                  _g353467_
                                                  _g353468_
                                                  _g353472_))
                                       (gxc#make-::collect-object-refs__%
                                        #f
                                        _g353466_
                                        _g353467_
                                        _g353468_)))))
                            ((or (##eq? (##car _g353475_) '#!key)
                                 (##eq? (##car _g353475_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353470_
                                      _g353469_
                                      _g353472_))
                            (else (_g353473_ (##cdr _g353475_) _g353475_))))
                    (##apply gxc#make-::collect-object-refs__%
                             _g353470_
                             (symbolic-table-ref
                              _g353470_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353470_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353470_
                              'slots:
                              absent-value)
                             (if (##eq? _g353472_ '#!missing-argument)
                                 _g353471_
                                 (##cons _g353472_ _g353471_)))))))
      _g353469_))
  (define gxc#make-::collect-object-refs
    (lambda _%$%args352009352061%_
      (gxc#make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args352009352061%_)))
  (define gxc#__::collect-object-refs-methods-set!
    (lambda (_%$obj351980%_ _%methods351981%_)
      (let* ((_%$obj351990%_ _%$obj351980%_)
             (_%methods351995%_ _%methods351981%_))
        (##unchecked-structure-set!
         _%$obj351990%_
         _%methods351995%_
         '2
         '#f
         '#f))))
  (define gxc#::collect-object-refs-methods-set!
    (lambda (_%$obj351951%_ _%methods351952%_)
      (let* ((_%$obj351965%_
              (let ((_%val351962%_ _%$obj351951%_))
                (if (##structure-direct-instance-of?
                     _%val351962%_
                     'gxc#::collect-object-refs::t)
                    _%val351962%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-spec
                         '(::collect-object-refs? val)
                         _%val351962%_))
                      '#!void))))
             (_%methods351970%_
              (let ((_g353429_ _%methods351952%_))
                (if (##structure-direct-instance-of? _g353429_ 'HashTable::t)
                    _g353429_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353429_))))))
        (gxc#__::collect-object-refs-methods-set!
         _%$obj351965%_
         _%methods351970%_))))
  (define gxc#__::collect-object-refs-slots-set!
    (lambda (_%$obj351926%_ _%slots351927%_)
      (let* ((_%$obj351936%_ _%$obj351926%_) (_%slots351941%_ _%slots351927%_))
        (##unchecked-structure-set!
         _%$obj351936%_
         _%slots351941%_
         '3
         '#f
         '#f))))
  (define gxc#::collect-object-refs-slots-set!
    (lambda (_%$obj351896%_ _%slots351898%_)
      (let* ((_%$obj351911%_
              (let ((_%val351908%_ _%$obj351896%_))
                (if (##structure-direct-instance-of?
                     _%val351908%_
                     'gxc#::collect-object-refs::t)
                    _%val351908%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-spec
                         '(::collect-object-refs? val)
                         _%val351908%_))
                      '#!void))))
             (_%slots351916%_
              (let ((_g353430_ _%slots351898%_))
                (if (##structure-direct-instance-of? _g353430_ 'HashTable::t)
                    _g353430_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353430_))))))
        (gxc#__::collect-object-refs-slots-set!
         _%$obj351911%_
         _%slots351916%_))))
  (define gxc#::collect-object-refs-bind-methods!
    (let ((__tmp353479
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#case-lambda
                gxc#apply-body-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#let-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#letrec-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#letrec*-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#call
                gxc#collect-object-refs-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#if
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-direct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-direct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-unchecked-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-unchecked-set!
                gxc#apply-operands))
             (let ()
               (##fast-call __seal-class! gxc#::collect-object-refs::t)))))
      (##fast-call make-atomic-promise __tmp353479)))
  (define gxc#__apply-collect-object-refs__%
    (lambda (_%@@keywords351818%_
             _%$%receiver351813351819%_
             _%$%methods351814351820%_
             _%$%slots351815351821%_
             _%stx351822%_)
      (let* ((_%receiver351824%_
              (if (eq? _%$%receiver351813351819%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver351813351819%_))
             (_%methods351826%_
              (if (eq? _%$%methods351814351820%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods351814351820%_))
             (_%slots351828%_
              (if (eq? _%$%slots351815351821%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots351815351821%_))
             (_%methods351840%_ _%methods351826%_)
             (_%slots351845%_ _%slots351828%_))
        (force gxc#::collect-object-refs-bind-methods!)
        (let* ((_%self351877%_
                (let* ((_%receiver351855%_ _%receiver351824%_)
                       (_%methods351858%_ _%methods351840%_)
                       (_%slots351861%_ _%slots351845%_)
                       (_%methods351865%_ _%methods351858%_)
                       (_%slots351873%_ _%slots351861%_))
                  (gxc#__make-::collect-object-refs__%
                   '#f
                   _%receiver351855%_
                   _%methods351865%_
                   _%slots351873%_)))
               (__tmp353480
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self351877%_
                     _%stx351822%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp353480
           gxc#current-compile-method
           _%self351877%_)))))
  (define gxc#__apply-collect-object-refs__@
    (letrec ((_g353484_
              (lambda (_g353485_
                       #!optional
                       (_g353487_ '#!missing-argument)
                       #!rest
                       _g353486_)
                (if (##vector? _g353485_)
                    (let _g353488_ ((_g353490_ _g353487_) (_g353491_ #f))
                      (cond ((##not (##pair? _g353490_))
                             (##apply gxc#__apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353487_))
                            ((##keyword? (##car _g353490_))
                             (let _g353489_ ((_g353490_ _g353490_)
                                             (_g353481_ absent-value)
                                             (_g353482_ absent-value)
                                             (_g353483_ absent-value))
                               (if (##pair? _g353490_)
                                   (let ((_g353492_ (##car _g353490_))
                                         (_g353493_ (##cdr _g353490_)))
                                     (cond ((##not (##pair? _g353493_))
                                            (##apply keyword-dispatch
                                                     _g353485_
                                                     _g353484_
                                                     _g353487_))
                                           ((and (##eq? _g353492_ 'receiver:)
                                                 (##eq? _g353481_
                                                        absent-value))
                                            (_g353489_
                                             (##cdr _g353493_)
                                             (##car _g353493_)
                                             _g353482_
                                             _g353483_))
                                           ((and (##eq? _g353492_ 'methods:)
                                                 (##eq? _g353482_
                                                        absent-value))
                                            (_g353489_
                                             (##cdr _g353493_)
                                             _g353481_
                                             (##car _g353493_)
                                             _g353483_))
                                           ((and (##eq? _g353492_ 'slots:)
                                                 (##eq? _g353483_
                                                        absent-value))
                                            (_g353489_
                                             (##cdr _g353493_)
                                             _g353481_
                                             _g353482_
                                             (##car _g353493_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353485_
                                                     _g353484_
                                                     _g353487_))))
                                   (if _g353491_
                                       (begin
                                         (##set-cdr! _g353491_ '())
                                         (##apply gxc#__apply-collect-object-refs__%
                                                  #f
                                                  _g353481_
                                                  _g353482_
                                                  _g353483_
                                                  _g353487_))
                                       (gxc#__apply-collect-object-refs__%
                                        #f
                                        _g353481_
                                        _g353482_
                                        _g353483_)))))
                            ((or (##eq? (##car _g353490_) '#!key)
                                 (##eq? (##car _g353490_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353485_
                                      _g353484_
                                      _g353487_))
                            (else (_g353488_ (##cdr _g353490_) _g353490_))))
                    (##apply gxc#__apply-collect-object-refs__%
                             _g353485_
                             (symbolic-table-ref
                              _g353485_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353485_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353485_
                              'slots:
                              absent-value)
                             (if (##eq? _g353487_ '#!missing-argument)
                                 _g353486_
                                 (##cons _g353487_ _g353486_)))))))
      _g353484_))
  (define gxc#__apply-collect-object-refs
    (lambda _%$%args351816351892%_
      (gxc#__apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args351816351892%_)))
  (define gxc#apply-collect-object-refs__%
    (lambda (_%@@keywords351761%_
             _%$%receiver351756351762%_
             _%$%methods351757351763%_
             _%$%slots351758351764%_
             _%stx351765%_)
      (let* ((_%receiver351768%_
              (if (eq? _%$%receiver351756351762%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver351756351762%_))
             (_%methods351770%_
              (if (eq? _%$%methods351757351763%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods351757351763%_))
             (_%slots351772%_
              (if (eq? _%$%slots351758351764%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots351758351764%_))
             (_%methods351784%_
              (let ((_g353431_ _%methods351770%_))
                (if (##structure-direct-instance-of? _g353431_ 'HashTable::t)
                    _g353431_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353431_)))))
             (_%slots351789%_
              (let ((_g353432_ _%slots351772%_))
                (if (##structure-direct-instance-of? _g353432_ 'HashTable::t)
                    _g353432_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353432_))))))
        (gxc#__apply-collect-object-refs__%
         '#f
         _%receiver351768%_
         _%methods351784%_
         _%slots351789%_
         _%stx351765%_))))
  (define gxc#apply-collect-object-refs__@
    (letrec ((_g353497_
              (lambda (_g353498_
                       #!optional
                       (_g353500_ '#!missing-argument)
                       #!rest
                       _g353499_)
                (if (##vector? _g353498_)
                    (let _g353501_ ((_g353503_ _g353500_) (_g353504_ #f))
                      (cond ((##not (##pair? _g353503_))
                             (##apply gxc#apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353500_))
                            ((##keyword? (##car _g353503_))
                             (let _g353502_ ((_g353503_ _g353503_)
                                             (_g353494_ absent-value)
                                             (_g353495_ absent-value)
                                             (_g353496_ absent-value))
                               (if (##pair? _g353503_)
                                   (let ((_g353505_ (##car _g353503_))
                                         (_g353506_ (##cdr _g353503_)))
                                     (cond ((##not (##pair? _g353506_))
                                            (##apply keyword-dispatch
                                                     _g353498_
                                                     _g353497_
                                                     _g353500_))
                                           ((and (##eq? _g353505_ 'receiver:)
                                                 (##eq? _g353494_
                                                        absent-value))
                                            (_g353502_
                                             (##cdr _g353506_)
                                             (##car _g353506_)
                                             _g353495_
                                             _g353496_))
                                           ((and (##eq? _g353505_ 'methods:)
                                                 (##eq? _g353495_
                                                        absent-value))
                                            (_g353502_
                                             (##cdr _g353506_)
                                             _g353494_
                                             (##car _g353506_)
                                             _g353496_))
                                           ((and (##eq? _g353505_ 'slots:)
                                                 (##eq? _g353496_
                                                        absent-value))
                                            (_g353502_
                                             (##cdr _g353506_)
                                             _g353494_
                                             _g353495_
                                             (##car _g353506_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353498_
                                                     _g353497_
                                                     _g353500_))))
                                   (if _g353504_
                                       (begin
                                         (##set-cdr! _g353504_ '())
                                         (##apply gxc#apply-collect-object-refs__%
                                                  #f
                                                  _g353494_
                                                  _g353495_
                                                  _g353496_
                                                  _g353500_))
                                       (gxc#apply-collect-object-refs__%
                                        #f
                                        _g353494_
                                        _g353495_
                                        _g353496_)))))
                            ((or (##eq? (##car _g353503_) '#!key)
                                 (##eq? (##car _g353503_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353498_
                                      _g353497_
                                      _g353500_))
                            (else (_g353501_ (##cdr _g353503_) _g353503_))))
                    (##apply gxc#apply-collect-object-refs__%
                             _g353498_
                             (symbolic-table-ref
                              _g353498_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353498_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353498_
                              'slots:
                              absent-value)
                             (if (##eq? _g353500_ '#!missing-argument)
                                 _g353499_
                                 (##cons _g353500_ _g353499_)))))))
      _g353497_))
  (define gxc#apply-collect-object-refs
    (lambda _%$%args351759351809%_
      (gxc#apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args351759351809%_)))
  (define gxc#::subst-object-refs::t
    (let ((__tmp353508 (list gxc#::basic-xform-expression::t))
          (__tmp353507 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::subst-object-refs::t
       '::subst-object-refs
       __tmp353508
       '(receiver klass methods slots classes)
       __tmp353507
       '#f)))
  (define gxc#::subst-object-refs?
    (let () (##fast-call __make-class-predicate gxc#::subst-object-refs::t)))
  (define gxc#::subst-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#::subst-object-refs-klass
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#::subst-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#::subst-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#::subst-object-refs-classes
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#::subst-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#::subst-object-refs-klass-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#::subst-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#::subst-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#::subst-object-refs-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#&::subst-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#&::subst-object-refs-klass
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#&::subst-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#&::subst-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#&::subst-object-refs-classes
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#&::subst-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#&::subst-object-refs-klass-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#&::subst-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#&::subst-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#&::subst-object-refs-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#__make-::subst-object-refs__%
    (lambda (_%@@keywords351690%_
             _%$%receiver351683351691%_
             _%$%klass351684351693%_
             _%$%methods351685351695%_
             _%$%slots351686351697%_
             _%$%classes351687351699%_)
      (let* ((_%receiver351702%_
              (if (eq? _%$%receiver351683351691%_ absent-value)
                  '#f
                  _%$%receiver351683351691%_))
             (_%klass351704%_
              (if (eq? _%$%klass351684351693%_ absent-value)
                  '#f
                  _%$%klass351684351693%_))
             (_%methods351706%_
              (if (eq? _%$%methods351685351695%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods351685351695%_))
             (_%slots351708%_
              (if (eq? _%$%slots351686351697%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots351686351697%_))
             (_%classes351710%_
              (if (eq? _%$%classes351687351699%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes351687351699%_))
             (_%methods351724%_ _%methods351706%_)
             (_%slots351729%_ _%slots351708%_)
             (_%classes351732%_ _%classes351710%_))
        (##structure
         gxc#::subst-object-refs::t
         _%receiver351702%_
         _%klass351704%_
         _%methods351724%_
         _%slots351729%_
         _%classes351732%_))))
  (define gxc#__make-::subst-object-refs__@
    (letrec ((_g353514_
              (lambda (_g353515_
                       #!optional
                       (_g353517_ '#!missing-argument)
                       #!rest
                       _g353516_)
                (if (##vector? _g353515_)
                    (let _g353518_ ((_g353520_ _g353517_) (_g353521_ #f))
                      (cond ((##not (##pair? _g353520_))
                             (##apply gxc#__make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353517_))
                            ((##keyword? (##car _g353520_))
                             (let _g353519_ ((_g353520_ _g353520_)
                                             (_g353509_ absent-value)
                                             (_g353510_ absent-value)
                                             (_g353511_ absent-value)
                                             (_g353512_ absent-value)
                                             (_g353513_ absent-value))
                               (if (##pair? _g353520_)
                                   (let ((_g353522_ (##car _g353520_))
                                         (_g353523_ (##cdr _g353520_)))
                                     (cond ((##not (##pair? _g353523_))
                                            (##apply keyword-dispatch
                                                     _g353515_
                                                     _g353514_
                                                     _g353517_))
                                           ((and (##eq? _g353522_ 'receiver:)
                                                 (##eq? _g353509_
                                                        absent-value))
                                            (_g353519_
                                             (##cdr _g353523_)
                                             (##car _g353523_)
                                             _g353510_
                                             _g353511_
                                             _g353512_
                                             _g353513_))
                                           ((and (##eq? _g353522_ 'klass:)
                                                 (##eq? _g353510_
                                                        absent-value))
                                            (_g353519_
                                             (##cdr _g353523_)
                                             _g353509_
                                             (##car _g353523_)
                                             _g353511_
                                             _g353512_
                                             _g353513_))
                                           ((and (##eq? _g353522_ 'methods:)
                                                 (##eq? _g353511_
                                                        absent-value))
                                            (_g353519_
                                             (##cdr _g353523_)
                                             _g353509_
                                             _g353510_
                                             (##car _g353523_)
                                             _g353512_
                                             _g353513_))
                                           ((and (##eq? _g353522_ 'slots:)
                                                 (##eq? _g353512_
                                                        absent-value))
                                            (_g353519_
                                             (##cdr _g353523_)
                                             _g353509_
                                             _g353510_
                                             _g353511_
                                             (##car _g353523_)
                                             _g353513_))
                                           ((and (##eq? _g353522_ 'classes:)
                                                 (##eq? _g353513_
                                                        absent-value))
                                            (_g353519_
                                             (##cdr _g353523_)
                                             _g353509_
                                             _g353510_
                                             _g353511_
                                             _g353512_
                                             (##car _g353523_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353515_
                                                     _g353514_
                                                     _g353517_))))
                                   (if _g353521_
                                       (begin
                                         (##set-cdr! _g353521_ '())
                                         (##apply gxc#__make-::subst-object-refs__%
                                                  #f
                                                  _g353509_
                                                  _g353510_
                                                  _g353511_
                                                  _g353512_
                                                  _g353513_
                                                  _g353517_))
                                       (gxc#__make-::subst-object-refs__%
                                        #f
                                        _g353509_
                                        _g353510_
                                        _g353511_
                                        _g353512_
                                        _g353513_)))))
                            ((or (##eq? (##car _g353520_) '#!key)
                                 (##eq? (##car _g353520_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353515_
                                      _g353514_
                                      _g353517_))
                            (else (_g353518_ (##cdr _g353520_) _g353520_))))
                    (##apply gxc#__make-::subst-object-refs__%
                             _g353515_
                             (symbolic-table-ref
                              _g353515_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353515_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g353515_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353515_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g353515_
                              'classes:
                              absent-value)
                             (if (##eq? _g353517_ '#!missing-argument)
                                 _g353516_
                                 (##cons _g353517_ _g353516_)))))))
      _g353514_))
  (define gxc#__make-::subst-object-refs
    (lambda _%$%args351688351752%_
      (gxc#__make-::subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args351688351752%_)))
  (define gxc#make-::subst-object-refs__%
    (lambda (_%@@keywords351615%_
             _%$%receiver351608351616%_
             _%$%klass351609351618%_
             _%$%methods351610351620%_
             _%$%slots351611351622%_
             _%$%classes351612351624%_)
      (let* ((_%receiver351627%_
              (if (eq? _%$%receiver351608351616%_ absent-value)
                  '#f
                  _%$%receiver351608351616%_))
             (_%klass351630%_
              (if (eq? _%$%klass351609351618%_ absent-value)
                  '#f
                  _%$%klass351609351618%_))
             (_%methods351633%_
              (if (eq? _%$%methods351610351620%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods351610351620%_))
             (_%slots351635%_
              (if (eq? _%$%slots351611351622%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots351611351622%_))
             (_%classes351637%_
              (if (eq? _%$%classes351612351624%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes351612351624%_))
             (_%methods351651%_
              (let ((_g353434_ _%methods351633%_))
                (if (##structure-direct-instance-of? _g353434_ 'HashTable::t)
                    _g353434_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353434_)))))
             (_%slots351656%_
              (let ((_g353435_ _%slots351635%_))
                (if (##structure-direct-instance-of? _g353435_ 'HashTable::t)
                    _g353435_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353435_)))))
             (_%classes351659%_
              (let ((_g353436_ _%classes351637%_))
                (if (##structure-direct-instance-of? _g353436_ 'HashTable::t)
                    _g353436_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353436_))))))
        (gxc#__make-::subst-object-refs__%
         '#f
         _%receiver351627%_
         _%klass351630%_
         _%methods351651%_
         _%slots351656%_
         _%classes351659%_))))
  (define gxc#make-::subst-object-refs__@
    (letrec ((_g353529_
              (lambda (_g353530_
                       #!optional
                       (_g353532_ '#!missing-argument)
                       #!rest
                       _g353531_)
                (if (##vector? _g353530_)
                    (let _g353533_ ((_g353535_ _g353532_) (_g353536_ #f))
                      (cond ((##not (##pair? _g353535_))
                             (##apply gxc#make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353532_))
                            ((##keyword? (##car _g353535_))
                             (let _g353534_ ((_g353535_ _g353535_)
                                             (_g353524_ absent-value)
                                             (_g353525_ absent-value)
                                             (_g353526_ absent-value)
                                             (_g353527_ absent-value)
                                             (_g353528_ absent-value))
                               (if (##pair? _g353535_)
                                   (let ((_g353537_ (##car _g353535_))
                                         (_g353538_ (##cdr _g353535_)))
                                     (cond ((##not (##pair? _g353538_))
                                            (##apply keyword-dispatch
                                                     _g353530_
                                                     _g353529_
                                                     _g353532_))
                                           ((and (##eq? _g353537_ 'receiver:)
                                                 (##eq? _g353524_
                                                        absent-value))
                                            (_g353534_
                                             (##cdr _g353538_)
                                             (##car _g353538_)
                                             _g353525_
                                             _g353526_
                                             _g353527_
                                             _g353528_))
                                           ((and (##eq? _g353537_ 'klass:)
                                                 (##eq? _g353525_
                                                        absent-value))
                                            (_g353534_
                                             (##cdr _g353538_)
                                             _g353524_
                                             (##car _g353538_)
                                             _g353526_
                                             _g353527_
                                             _g353528_))
                                           ((and (##eq? _g353537_ 'methods:)
                                                 (##eq? _g353526_
                                                        absent-value))
                                            (_g353534_
                                             (##cdr _g353538_)
                                             _g353524_
                                             _g353525_
                                             (##car _g353538_)
                                             _g353527_
                                             _g353528_))
                                           ((and (##eq? _g353537_ 'slots:)
                                                 (##eq? _g353527_
                                                        absent-value))
                                            (_g353534_
                                             (##cdr _g353538_)
                                             _g353524_
                                             _g353525_
                                             _g353526_
                                             (##car _g353538_)
                                             _g353528_))
                                           ((and (##eq? _g353537_ 'classes:)
                                                 (##eq? _g353528_
                                                        absent-value))
                                            (_g353534_
                                             (##cdr _g353538_)
                                             _g353524_
                                             _g353525_
                                             _g353526_
                                             _g353527_
                                             (##car _g353538_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353530_
                                                     _g353529_
                                                     _g353532_))))
                                   (if _g353536_
                                       (begin
                                         (##set-cdr! _g353536_ '())
                                         (##apply gxc#make-::subst-object-refs__%
                                                  #f
                                                  _g353524_
                                                  _g353525_
                                                  _g353526_
                                                  _g353527_
                                                  _g353528_
                                                  _g353532_))
                                       (gxc#make-::subst-object-refs__%
                                        #f
                                        _g353524_
                                        _g353525_
                                        _g353526_
                                        _g353527_
                                        _g353528_)))))
                            ((or (##eq? (##car _g353535_) '#!key)
                                 (##eq? (##car _g353535_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353530_
                                      _g353529_
                                      _g353532_))
                            (else (_g353533_ (##cdr _g353535_) _g353535_))))
                    (##apply gxc#make-::subst-object-refs__%
                             _g353530_
                             (symbolic-table-ref
                              _g353530_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353530_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g353530_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353530_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g353530_
                              'classes:
                              absent-value)
                             (if (##eq? _g353532_ '#!missing-argument)
                                 _g353531_
                                 (##cons _g353532_ _g353531_)))))))
      _g353529_))
  (define gxc#make-::subst-object-refs
    (lambda _%$%args351613351679%_
      (gxc#make-::subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args351613351679%_)))
  (define gxc#__::subst-object-refs-methods-set!
    (lambda (_%$obj351582%_ _%methods351583%_)
      (let* ((_%$obj351592%_ _%$obj351582%_)
             (_%methods351597%_ _%methods351583%_))
        (##unchecked-structure-set!
         _%$obj351592%_
         _%methods351597%_
         '3
         '#f
         '#f))))
  (define gxc#::subst-object-refs-methods-set!
    (lambda (_%$obj351553%_ _%methods351554%_)
      (let* ((_%$obj351567%_
              (let ((_%val351564%_ _%$obj351553%_))
                (if (##structure-direct-instance-of?
                     _%val351564%_
                     'gxc#::subst-object-refs::t)
                    _%val351564%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-spec
                         '(::subst-object-refs? val)
                         _%val351564%_))
                      '#!void))))
             (_%methods351572%_
              (let ((_g353437_ _%methods351554%_))
                (if (##structure-direct-instance-of? _g353437_ 'HashTable::t)
                    _g353437_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353437_))))))
        (gxc#__::subst-object-refs-methods-set!
         _%$obj351567%_
         _%methods351572%_))))
  (define gxc#__::subst-object-refs-slots-set!
    (lambda (_%$obj351528%_ _%slots351529%_)
      (let* ((_%$obj351538%_ _%$obj351528%_) (_%slots351543%_ _%slots351529%_))
        (##unchecked-structure-set!
         _%$obj351538%_
         _%slots351543%_
         '4
         '#f
         '#f))))
  (define gxc#::subst-object-refs-slots-set!
    (lambda (_%$obj351499%_ _%slots351500%_)
      (let* ((_%$obj351513%_
              (let ((_%val351510%_ _%$obj351499%_))
                (if (##structure-direct-instance-of?
                     _%val351510%_
                     'gxc#::subst-object-refs::t)
                    _%val351510%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-spec
                         '(::subst-object-refs? val)
                         _%val351510%_))
                      '#!void))))
             (_%slots351518%_
              (let ((_g353438_ _%slots351500%_))
                (if (##structure-direct-instance-of? _g353438_ 'HashTable::t)
                    _g353438_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353438_))))))
        (gxc#__::subst-object-refs-slots-set!
         _%$obj351513%_
         _%slots351518%_))))
  (define gxc#__::subst-object-refs-classes-set!
    (lambda (_%$obj351474%_ _%classes351475%_)
      (let* ((_%$obj351484%_ _%$obj351474%_)
             (_%classes351489%_ _%classes351475%_))
        (##unchecked-structure-set!
         _%$obj351484%_
         _%classes351489%_
         '5
         '#f
         '#f))))
  (define gxc#::subst-object-refs-classes-set!
    (lambda (_%$obj351444%_ _%classes351446%_)
      (let* ((_%$obj351459%_
              (let ((_%val351456%_ _%$obj351444%_))
                (if (##structure-direct-instance-of?
                     _%val351456%_
                     'gxc#::subst-object-refs::t)
                    _%val351456%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-spec
                         '(::subst-object-refs? val)
                         _%val351456%_))
                      '#!void))))
             (_%classes351464%_
              (let ((_g353439_ _%classes351446%_))
                (if (##structure-direct-instance-of? _g353439_ 'HashTable::t)
                    _g353439_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353439_))))))
        (gxc#__::subst-object-refs-classes-set!
         _%$obj351459%_
         _%classes351464%_))))
  (define gxc#::subst-object-refs-bind-methods!
    (let ((__tmp353539
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#begin-annotation
                gxc#subst-object-refs-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#call
                gxc#subst-object-refs-call%))
             (let () (##fast-call __seal-class! gxc#::subst-object-refs::t)))))
      (##fast-call make-atomic-promise __tmp353539)))
  (define gxc#__apply-subst-object-refs__%
    (lambda (_%@@keywords351344%_
             _%$%receiver351337351345%_
             _%$%klass351338351346%_
             _%$%methods351339351347%_
             _%$%slots351340351348%_
             _%$%classes351341351349%_
             _%stx351350%_)
      (let* ((_%receiver351352%_
              (if (eq? _%$%receiver351337351345%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver351337351345%_))
             (_%klass351354%_
              (if (eq? _%$%klass351338351346%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass351338351346%_))
             (_%methods351356%_
              (if (eq? _%$%methods351339351347%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods351339351347%_))
             (_%slots351358%_
              (if (eq? _%$%slots351340351348%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots351340351348%_))
             (_%classes351360%_
              (if (eq? _%$%classes351341351349%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes351341351349%_))
             (_%methods351374%_ _%methods351356%_)
             (_%slots351379%_ _%slots351358%_)
             (_%classes351382%_ _%classes351360%_))
        (force gxc#::subst-object-refs-bind-methods!)
        (let* ((_%self351425%_
                (let* ((_%receiver351392%_ _%receiver351352%_)
                       (_%klass351395%_ _%klass351354%_)
                       (_%methods351398%_ _%methods351374%_)
                       (_%slots351401%_ _%slots351379%_)
                       (_%classes351404%_ _%classes351382%_)
                       (_%methods351408%_ _%methods351398%_)
                       (_%slots351418%_ _%slots351401%_)
                       (_%classes351421%_ _%classes351404%_))
                  (gxc#__make-::subst-object-refs__%
                   '#f
                   _%receiver351392%_
                   _%klass351395%_
                   _%methods351408%_
                   _%slots351418%_
                   _%classes351421%_)))
               (__tmp353540
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self351425%_
                     _%stx351350%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp353540
           gxc#current-compile-method
           _%self351425%_)))))
  (define gxc#__apply-subst-object-refs__@
    (letrec ((_g353546_
              (lambda (_g353547_
                       #!optional
                       (_g353549_ '#!missing-argument)
                       #!rest
                       _g353548_)
                (if (##vector? _g353547_)
                    (let _g353550_ ((_g353552_ _g353549_) (_g353553_ #f))
                      (cond ((##not (##pair? _g353552_))
                             (##apply gxc#__apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353549_))
                            ((##keyword? (##car _g353552_))
                             (let _g353551_ ((_g353552_ _g353552_)
                                             (_g353541_ absent-value)
                                             (_g353542_ absent-value)
                                             (_g353543_ absent-value)
                                             (_g353544_ absent-value)
                                             (_g353545_ absent-value))
                               (if (##pair? _g353552_)
                                   (let ((_g353554_ (##car _g353552_))
                                         (_g353555_ (##cdr _g353552_)))
                                     (cond ((##not (##pair? _g353555_))
                                            (##apply keyword-dispatch
                                                     _g353547_
                                                     _g353546_
                                                     _g353549_))
                                           ((and (##eq? _g353554_ 'receiver:)
                                                 (##eq? _g353541_
                                                        absent-value))
                                            (_g353551_
                                             (##cdr _g353555_)
                                             (##car _g353555_)
                                             _g353542_
                                             _g353543_
                                             _g353544_
                                             _g353545_))
                                           ((and (##eq? _g353554_ 'klass:)
                                                 (##eq? _g353542_
                                                        absent-value))
                                            (_g353551_
                                             (##cdr _g353555_)
                                             _g353541_
                                             (##car _g353555_)
                                             _g353543_
                                             _g353544_
                                             _g353545_))
                                           ((and (##eq? _g353554_ 'methods:)
                                                 (##eq? _g353543_
                                                        absent-value))
                                            (_g353551_
                                             (##cdr _g353555_)
                                             _g353541_
                                             _g353542_
                                             (##car _g353555_)
                                             _g353544_
                                             _g353545_))
                                           ((and (##eq? _g353554_ 'slots:)
                                                 (##eq? _g353544_
                                                        absent-value))
                                            (_g353551_
                                             (##cdr _g353555_)
                                             _g353541_
                                             _g353542_
                                             _g353543_
                                             (##car _g353555_)
                                             _g353545_))
                                           ((and (##eq? _g353554_ 'classes:)
                                                 (##eq? _g353545_
                                                        absent-value))
                                            (_g353551_
                                             (##cdr _g353555_)
                                             _g353541_
                                             _g353542_
                                             _g353543_
                                             _g353544_
                                             (##car _g353555_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353547_
                                                     _g353546_
                                                     _g353549_))))
                                   (if _g353553_
                                       (begin
                                         (##set-cdr! _g353553_ '())
                                         (##apply gxc#__apply-subst-object-refs__%
                                                  #f
                                                  _g353541_
                                                  _g353542_
                                                  _g353543_
                                                  _g353544_
                                                  _g353545_
                                                  _g353549_))
                                       (gxc#__apply-subst-object-refs__%
                                        #f
                                        _g353541_
                                        _g353542_
                                        _g353543_
                                        _g353544_
                                        _g353545_)))))
                            ((or (##eq? (##car _g353552_) '#!key)
                                 (##eq? (##car _g353552_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353547_
                                      _g353546_
                                      _g353549_))
                            (else (_g353550_ (##cdr _g353552_) _g353552_))))
                    (##apply gxc#__apply-subst-object-refs__%
                             _g353547_
                             (symbolic-table-ref
                              _g353547_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353547_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g353547_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353547_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g353547_
                              'classes:
                              absent-value)
                             (if (##eq? _g353549_ '#!missing-argument)
                                 _g353548_
                                 (##cons _g353549_ _g353548_)))))))
      _g353546_))
  (define gxc#__apply-subst-object-refs
    (lambda _%$%args351342351440%_
      (gxc#__apply-subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args351342351440%_)))
  (define gxc#apply-subst-object-refs__%
    (lambda (_%@@keywords351274%_
             _%$%receiver351267351275%_
             _%$%klass351268351276%_
             _%$%methods351269351277%_
             _%$%slots351270351278%_
             _%$%classes351271351279%_
             _%stx351280%_)
      (let* ((_%receiver351283%_
              (if (eq? _%$%receiver351267351275%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver351267351275%_))
             (_%klass351285%_
              (if (eq? _%$%klass351268351276%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass351268351276%_))
             (_%methods351287%_
              (if (eq? _%$%methods351269351277%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods351269351277%_))
             (_%slots351289%_
              (if (eq? _%$%slots351270351278%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots351270351278%_))
             (_%classes351291%_
              (if (eq? _%$%classes351271351279%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes351271351279%_))
             (_%methods351305%_
              (let ((_g353440_ _%methods351287%_))
                (if (##structure-direct-instance-of? _g353440_ 'HashTable::t)
                    _g353440_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353440_)))))
             (_%slots351310%_
              (let ((_g353441_ _%slots351289%_))
                (if (##structure-direct-instance-of? _g353441_ 'HashTable::t)
                    _g353441_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353441_)))))
             (_%classes351313%_
              (let ((_g353442_ _%classes351291%_))
                (if (##structure-direct-instance-of? _g353442_ 'HashTable::t)
                    _g353442_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g353442_))))))
        (gxc#__apply-subst-object-refs__%
         '#f
         _%receiver351283%_
         _%klass351285%_
         _%methods351305%_
         _%slots351310%_
         _%classes351313%_
         _%stx351280%_))))
  (define gxc#apply-subst-object-refs__@
    (letrec ((_g353561_
              (lambda (_g353562_
                       #!optional
                       (_g353564_ '#!missing-argument)
                       #!rest
                       _g353563_)
                (if (##vector? _g353562_)
                    (let _g353565_ ((_g353567_ _g353564_) (_g353568_ #f))
                      (cond ((##not (##pair? _g353567_))
                             (##apply gxc#apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g353564_))
                            ((##keyword? (##car _g353567_))
                             (let _g353566_ ((_g353567_ _g353567_)
                                             (_g353556_ absent-value)
                                             (_g353557_ absent-value)
                                             (_g353558_ absent-value)
                                             (_g353559_ absent-value)
                                             (_g353560_ absent-value))
                               (if (##pair? _g353567_)
                                   (let ((_g353569_ (##car _g353567_))
                                         (_g353570_ (##cdr _g353567_)))
                                     (cond ((##not (##pair? _g353570_))
                                            (##apply keyword-dispatch
                                                     _g353562_
                                                     _g353561_
                                                     _g353564_))
                                           ((and (##eq? _g353569_ 'receiver:)
                                                 (##eq? _g353556_
                                                        absent-value))
                                            (_g353566_
                                             (##cdr _g353570_)
                                             (##car _g353570_)
                                             _g353557_
                                             _g353558_
                                             _g353559_
                                             _g353560_))
                                           ((and (##eq? _g353569_ 'klass:)
                                                 (##eq? _g353557_
                                                        absent-value))
                                            (_g353566_
                                             (##cdr _g353570_)
                                             _g353556_
                                             (##car _g353570_)
                                             _g353558_
                                             _g353559_
                                             _g353560_))
                                           ((and (##eq? _g353569_ 'methods:)
                                                 (##eq? _g353558_
                                                        absent-value))
                                            (_g353566_
                                             (##cdr _g353570_)
                                             _g353556_
                                             _g353557_
                                             (##car _g353570_)
                                             _g353559_
                                             _g353560_))
                                           ((and (##eq? _g353569_ 'slots:)
                                                 (##eq? _g353559_
                                                        absent-value))
                                            (_g353566_
                                             (##cdr _g353570_)
                                             _g353556_
                                             _g353557_
                                             _g353558_
                                             (##car _g353570_)
                                             _g353560_))
                                           ((and (##eq? _g353569_ 'classes:)
                                                 (##eq? _g353560_
                                                        absent-value))
                                            (_g353566_
                                             (##cdr _g353570_)
                                             _g353556_
                                             _g353557_
                                             _g353558_
                                             _g353559_
                                             (##car _g353570_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g353562_
                                                     _g353561_
                                                     _g353564_))))
                                   (if _g353568_
                                       (begin
                                         (##set-cdr! _g353568_ '())
                                         (##apply gxc#apply-subst-object-refs__%
                                                  #f
                                                  _g353556_
                                                  _g353557_
                                                  _g353558_
                                                  _g353559_
                                                  _g353560_
                                                  _g353564_))
                                       (gxc#apply-subst-object-refs__%
                                        #f
                                        _g353556_
                                        _g353557_
                                        _g353558_
                                        _g353559_
                                        _g353560_)))))
                            ((or (##eq? (##car _g353567_) '#!key)
                                 (##eq? (##car _g353567_) '#!rest))
                             (##apply keyword-dispatch
                                      _g353562_
                                      _g353561_
                                      _g353564_))
                            (else (_g353565_ (##cdr _g353567_) _g353567_))))
                    (##apply gxc#apply-subst-object-refs__%
                             _g353562_
                             (symbolic-table-ref
                              _g353562_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g353562_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g353562_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g353562_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g353562_
                              'classes:
                              absent-value)
                             (if (##eq? _g353564_ '#!missing-argument)
                                 _g353563_
                                 (##cons _g353564_ _g353563_)))))))
      _g353561_))
  (define gxc#apply-subst-object-refs
    (lambda _%$%args351272351333%_
      (gxc#apply-subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args351272351333%_)))
  (define gxc#generate-method-specializers-define-values%
    (lambda (_%self347388%_ _%stx347389%_)
      (letrec ((_%rich-lambda-body347391%_
                (lambda (_%expr351193%_)
                  (let* ((_%__stx352157352158%_ _%expr351193%_)
                         (_%$%g351196351212%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx352157352158%_)))))
                    (let ((_%__kont352159352160%_
                           (lambda (_%$%g351198351248%_) _%$%g351198351248%_))
                          (_%__kont352161352162%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx352157352158%_))
                          (let ((_%$%e351199351224%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx352157352158%_))))
                            (let ((_%$%tl351201351229%_
                                   (##cdr _%$%e351199351224%_))
                                  (_%$%hd351200351227%_
                                   (##car _%$%e351199351224%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd351200351227%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd351200351227%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl351201351229%_))
                                          (let ((_%$%e351202351232%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl351201351229%_))))
                                            (let ((_%$%tl351204351237%_
                                                   (##cdr _%$%e351202351232%_))
                                                  (_%$%hd351203351235%_
                                                   (##car _%$%e351202351232%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd351203351235%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '@rich-lambda
                                                         _%$%hd351203351235%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl351204351237%_))
                                                          (let ((_%$%e351205351240%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl351204351237%_))))
                    (let ((_%$%tl351207351245%_ (##cdr _%$%e351205351240%_))
                          (_%$%hd351206351243%_ (##car _%$%e351205351240%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl351207351245%_))
                          (_%__kont352159352160%_ _%$%hd351206351243%_)
                          (_%__kont352161352162%_))))
                  (_%__kont352161352162%_))
              (_%__kont352161352162%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont352161352162%_))))
                                          (_%__kont352161352162%_))
                                      (_%__kont352161352162%_))
                                  (_%__kont352161352162%_))))
                          (_%__kont352161352162%_))))))
               (_%wrap-rich-lambda347392%_
                (lambda (_%expr351191%_)
                  (let ((__tmp353571
                         (cons '%#begin-annotation
                               (cons '@rich-lambda
                                     (cons _%expr351191%_ '())))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp353571
                     _%stx347389%_))))
               (_%generate-method-bind347393%_
                (lambda (_%$klass351184%_
                         _%$method-table351185%_
                         _%id351186%_
                         _%$id351187%_)
                  (let ((_%$tmp351189%_
                         (let ((__tmp353572 (##gensym '__method)))
                           (##fast-call make-symbol__0 __tmp353572))))
                    (cons (cons _%$id351187%_ '())
                          (cons (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons 'make-promise '()))
                                            (cons (cons '%#lambda
                                                        (cons '()
                                                              (cons (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons (cons (cons _%$tmp351189%_ '())
                                                    (cons (cons '%#call
                                                                (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons 'symbolic-table-ref '()))
                              (cons (cons '%#ref
                                          (cons _%$method-table351185%_ '()))
                                    (cons (cons '%#quote
                                                (cons _%id351186%_ '()))
                                          (cons (cons '%#quote (cons '#f '()))
                                                '())))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())
                                        (cons (cons '%#if
                                                    (cons (cons '%#ref
                                                                (cons _%$tmp351189%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (cons (cons '%#ref (cons _%$tmp351189%_ '()))
                        (cons (cons '%#call
                                    (cons (cons '%#ref (cons 'error '()))
                                          (cons (cons '%#quote
                                                      (cons '"Missing method"
                                                            '()))
                                                (cons (cons '%#quote
                                                            (cons _%id351186%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-slot-bind347394%_
                (lambda (_%$klass351178%_ _%id351179%_ _%$id351180%_)
                  (let ((_%$tmp351182%_
                         (let ((__tmp353573 (##gensym '__slot)))
                           (##fast-call make-symbol__0 __tmp353573))))
                    (cons (cons _%$id351180%_ '())
                          (cons (cons '%#let-values
                                      (cons (cons (cons (cons _%$tmp351182%_
                                                              '())
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'class-slot-offset '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass351178%_ '()))
                                        (cons (cons '%#quote
                                                    (cons _%id351179%_ '()))
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())
                                            (cons (cons '%#if
                                                        (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tmp351182%_ '()))
                      (cons (cons '%#ref (cons _%$tmp351182%_ '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref (cons 'error '()))
                                              (cons (cons '%#quote
                                                          (cons '"Unknown slot"
                                                                '()))
                                                    (cons (cons '%#quote
                                                                (cons _%id351179%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-specializer-def347395%_
                (lambda (_%id351174%_
                         _%specializer-id351175%_
                         _%specializer-impl351176%_)
                  (let ((__tmp353574
                         (cons '%#begin
                               (cons _%stx347389%_
                                     (cons (let ((__tmp353575
                                                  (cons '%#define-values
                                                        (cons (cons _%specializer-id351175%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons _%specializer-impl351176%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#xform-wrap-source
                                              __tmp353575
                                              _%stx347389%_))
                                           (cons (let ((__tmp353576
                                                        (cons '%#call
                                                              (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons 'bind-specializer! '()))
                            (cons (cons '%#ref (cons _%id351174%_ '()))
                                  (cons (cons '%#ref
                                              (cons _%specializer-id351175%_
                                                    '()))
                                        '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp353576
                                                    _%stx347389%_))
                                                 '()))))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp353574
                     _%stx347389%_)))))
        (let* ((_%__stx352279352280%_ _%stx347389%_)
               (_%$%g347398347418%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx352279352280%_)))))
          (let ((_%__kont352281352282%_
                 (lambda (_%$%g347400347462%_ _%$%g347401347463%_)
                   (let ((_%rich-body347482%_
                          (let ()
                            (declare (not safe))
                            (_%rich-lambda-body347391%_ _%$%g347400347462%_)))
                         (_%method-calls347483%_
                          (let ()
                            (declare (not safe))
                            (make-hash-table-eq 'seed: '0)))
                         (_%slot-refs347484%_
                          (let ()
                            (declare (not safe))
                            (make-hash-table-eq 'seed: '0)))
                         (_%required-classes347485%_
                          (let ()
                            (declare (not safe))
                            (make-hash-table-eq 'seed: '0))))
                     (letrec ((_%specialize-body347487%_
                               (lambda (_%body351125%_
                                        _%receiver351126%_
                                        _%klass351127%_)
                                 (map (lambda (_%$%g351128351130%_)
                                        (let* ((_%stx351133%_
                                                _%$%g351128351130%_)
                                               (_%receiver351136%_
                                                _%receiver351126%_)
                                               (_%klass351139%_
                                                _%klass351127%_)
                                               (_%methods351142%_
                                                _%method-calls347483%_)
                                               (_%slots351145%_
                                                _%slot-refs347484%_)
                                               (_%classes351148%_
                                                _%required-classes347485%_)
                                               (_%methods351152%_
                                                _%methods351142%_)
                                               (_%slots351164%_
                                                _%slots351145%_)
                                               (_%classes351167%_
                                                _%classes351148%_))
                                          (gxc#__apply-subst-object-refs__%
                                           '#f
                                           _%receiver351136%_
                                           _%klass351139%_
                                           _%methods351152%_
                                           _%slots351164%_
                                           _%classes351167%_
                                           _%stx351133%_)))
                                      _%body351125%_)))
                              (_%generate-specializer-impl347488%_
                               (lambda (_%$klass351096%_
                                        _%$method-table351097%_
                                        _%methods-bind351098%_
                                        _%slots-bind351099%_
                                        _%impl351100%_)
                                 (let* ((_%body351123%_
                                         (let ((__tmp353579
                                                (lambda (_%owner351102%_
                                                         _%next351103%_)
                                                  (cons '%#if
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'subclass? '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass351096%_ '()))
                                        (cons (cons '%#ref
                                                    (cons _%owner351102%_ '()))
                                              '()))))
                      (cons _%next351103%_
                            (cons (cons '%#ref (cons _%$%g347401347463%_ '()))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp353578
                                                (cons '%#let-values
                                                      (cons (append _%methods-bind351098%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%slots-bind351099%_)
                    (cons _%impl351100%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp353577
                                                (let ((_%h351111%_
                                                       _%required-classes347485%_))
                                                  (##fast-call
                                                   __hash-keys
                                                   _%h351111%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp353579
                                            __tmp353578
                                            __tmp353577)))
                                        (__tmp353580
                                         (cons '%#lambda
                                               (cons (cons _%$klass351096%_
                                                           (cons _%$method-table351097%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body351123%_
                                                           '())))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp353580
                                    _%stx347389%_))))
                              (_%no-specializer?347489%_
                               (lambda ()
                                 (if (##fxzero?
                                      (let ((_%h351067%_
                                             _%method-calls347483%_))
                                        (##fast-call
                                         __hash-length
                                         _%h351067%_)))
                                     (##fxzero?
                                      (let ((_%h351084%_ _%slot-refs347484%_))
                                        (##fast-call
                                         __hash-length
                                         _%h351084%_)))
                                     '#f))))
                       (if (let ()
                             (##fast-call
                              gxc#lambda-expr?
                              _%$%g347400347462%_))
                           (let* ((_%__stx352193352194%_ _%$%g347400347462%_)
                                  (_%$%g347873347891%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx352193352194%_)))))
                             (let ((_%__kont352195352196%_
                                    (lambda (_%$%g347875347927%_
                                             _%$%g347876347928%_
                                             _%$%g347877347929%_)
                                      (let ((_%receiver347949%_
                                             (let ((_%$e347946%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%g347875347927%_))))
                                               (if _%$e347946%_
                                                   _%$e347946%_
                                                   _%$%g347877347929%_))))
                                        (for-each
                                         (lambda (_%$%g347950347952%_)
                                           (let* ((_%stx347955%_
                                                   _%$%g347950347952%_)
                                                  (_%receiver347958%_
                                                   _%receiver347949%_)
                                                  (_%methods347961%_
                                                   _%method-calls347483%_)
                                                  (_%slots347964%_
                                                   _%slot-refs347484%_)
                                                  (_%methods347968%_
                                                   _%methods347961%_)
                                                  (_%slots347979%_
                                                   _%slots347964%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver347958%_
                                              _%methods347968%_
                                              _%slots347979%_
                                              _%stx347955%_)))
                                         _%$%g347875347927%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (_%no-specializer?347489%_))
                                            _%stx347389%_
                                            (let* ((_%specializer-id347989%_
                                                    (let* ((_%id347983%_
                                                            (let ((__tmp353581
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%g347401347463%_))))
                      (declare (not safe))
                      (make-symbol__1 __tmp353581 '"::specialize")))
                   (_%specializer-id347986%_
                    (let ((__tmp353582
                           (let () (##fast-call gx#stx-source _%stx347389%_))))
                      (##fast-call
                       gx#core-quote-syntax__1
                       _%id347983%_
                       __tmp353582))))
              (let ()
                (##fast-call
                 gxc#compile-bind-runtime!
                 _%specializer-id347986%_))
              _%specializer-id347986%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$klass347991%_
                                                    (let ((__tmp353583
                                                           (##gensym
                                                            '__klass)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp353583)))
                                                   (_%$method-table347993%_
                                                    (let ((__tmp353584
                                                           (##gensym
                                                            '__method-table)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp353584)))
                                                   (_%methods348015%_
                                                    (let ((_%h348003%_
                                                           _%method-calls347483%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h348003%_)))
                                                   (_%$methods348019%_
                                                    (map (lambda (_%id348017%_)
                                                           (let ((__tmp353585
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id348017%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp353585)))
                 _%methods348015%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_348076%_
                                                    (for-each
                                                     (lambda (_%$%g348020348023%_
                                                              _%$%g348021348025%_)
                                                       (let* ((_%h348036%_
                                                               _%method-calls347483%_)
                                                              (_%key348039%_
                                                               _%$%g348020348023%_)
                                                              (_%value348042%_
                                                               _%$%g348021348025%_)
                                                              (_%key348064%_
                                                               (let ((_%owner348056%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h348036%_)
                             (_%candidate348058%_ _%key348039%_))
                         _%candidate348058%_))
                      (_%value348074%_
                       (let ((_%owner348066%_ _%h348036%_)
                             (_%candidate348068%_ _%value348042%_))
                         _%candidate348068%_)))
                 (##fast-call
                  __hash-put!
                  _%h348036%_
                  _%key348064%_
                  _%value348074%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%methods348015%_
                                                     _%$methods348019%_))
                                                   (_%methods-bind348087%_
                                                    (map (lambda (_%$%g348079348082%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g348080348084%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-method-bind347393%_
                      _%$klass347991%_
                      _%$method-table347993%_
                      _%$%g348079348082%_
                      _%$%g348080348084%_)))
                 _%methods348015%_
                 _%$methods348019%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%slots348107%_
                                                    (let ((_%h348095%_
                                                           _%slot-refs347484%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h348095%_)))
                                                   (_%$slots348111%_
                                                    (map (lambda (_%id348109%_)
                                                           (let ((__tmp353586
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id348109%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp353586)))
                 _%slots348107%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_348168%_
                                                    (for-each
                                                     (lambda (_%$%g348112348115%_
                                                              _%$%g348113348117%_)
                                                       (let* ((_%h348128%_
                                                               _%slot-refs347484%_)
                                                              (_%key348131%_
                                                               _%$%g348112348115%_)
                                                              (_%value348134%_
                                                               _%$%g348113348117%_)
                                                              (_%key348156%_
                                                               (let ((_%owner348148%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h348128%_)
                             (_%candidate348150%_ _%key348131%_))
                         _%candidate348150%_))
                      (_%value348166%_
                       (let ((_%owner348158%_ _%h348128%_)
                             (_%candidate348160%_ _%value348134%_))
                         _%candidate348160%_)))
                 (##fast-call
                  __hash-put!
                  _%h348128%_
                  _%key348156%_
                  _%value348166%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%slots348107%_
                                                     _%$slots348111%_))
                                                   (_%slots-bind348178%_
                                                    (map (lambda (_%$%g348170348173%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g348171348175%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-slot-bind347394%_
                      _%$klass347991%_
                      _%$%g348170348173%_
                      _%$%g348171348175%_)))
                 _%slots348107%_
                 _%$slots348111%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-body348180%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%specialize-body347487%_
                                                       _%$%g347875347927%_
                                                       _%receiver347949%_
                                                       _%$klass347991%_)))
                                                   (_%specializer-impl348182%_
                                                    (let ((__tmp353587
                                                           (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons _%$%g347877347929%_ _%$%g347876347928%_)
                               _%specializer-body348180%_))))
              (##fast-call gxc#xform-wrap-source __tmp353587 _%stx347389%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-impl348184%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%generate-specializer-impl347488%_
                                                       _%$klass347991%_
                                                       _%$method-table347993%_
                                                       _%methods-bind348087%_
                                                       _%slots-bind348178%_
                                                       _%specializer-impl348182%_))))
                                              (let ((__tmp353589
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g347401347463%_)))
                                                    (__tmp353588
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%specializer-id347989%_))))
                                                (declare (not safe))
                                                (gxc#verbose
                                                 '"generate method specializer "
                                                 __tmp353589
                                                 '" => "
                                                 __tmp353588))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-specializer-def347395%_
                                                 _%$%g347401347463%_
                                                 _%specializer-id347989%_
                                                 _%specializer-impl348184%_)))))))
                                   (_%__kont352197352198%_
                                    (lambda () _%stx347389%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%__stx352193352194%_))
                                   (let ((_%$%e347878347903%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%__stx352193352194%_))))
                                     (let ((_%$%tl347880347908%_
                                            (##cdr _%$%e347878347903%_))
                                           (_%$%hd347879347906%_
                                            (##car _%$%e347878347903%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl347880347908%_))
                                           (let ((_%$%e347881347911%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl347880347908%_))))
                                             (let ((_%$%tl347883347916%_
                                                    (##cdr _%$%e347881347911%_))
                                                   (_%$%hd347882347914%_
                                                    (##car _%$%e347881347911%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd347882347914%_))
                                                   (let ((_%$%e347884347919%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd347882347914%_))))
                                                     (let ((_%$%tl347886347924%_
                                                            (##cdr _%$%e347884347919%_))
                                                           (_%$%hd347885347922%_
                                                            (##car _%$%e347884347919%_)))
                                                       (_%__kont352195352196%_
                                                        _%$%tl347883347916%_
                                                        _%$%tl347886347924%_
                                                        _%$%hd347885347922%_)))
                                                   (_%__kont352197352198%_))))
                                           (_%__kont352197352198%_))))
                                   (_%__kont352197352198%_))))
                           (if (let ()
                                 (##fast-call
                                  gxc#case-lambda-expr?
                                  _%$%g347400347462%_))
                               (let* ((_%$%g348191348210%_
                                       (lambda (_%$%g348192348207%_)
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g348192348207%_))))
                                      (_%$%g348190348656%_
                                       (lambda (_%$%g348192348213%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%g348192348213%_))
                                             (let ((_%$%e348194348215%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g348192348213%_))))
                                               (let ((_%$%hd348195348218%_
                                                      (##car _%$%e348194348215%_))
                                                     (_%$%tl348196348220%_
                                                      (##cdr _%$%e348194348215%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl348196348220%_))
                                                     (let ((_g353590_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice
                                                               _%$%tl348196348220%_
                                                               '0))))
                                                       (begin
                                                         #!void
                                                         (let ((_%$%target348197348223%_
                                                                (##values-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _g353590_
                         0))
                       (_%$%tl348199348225%_ (##values-ref _g353590_ 1)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl348199348225%_))
                       (letrec ((_%$%loop348200348228%_
                                 (lambda (_%$%hd348198348231%_
                                          _%$%clause348204348233%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd348198348231%_))
                                       (let ((_%$%e348201348235%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd348198348231%_))))
                                         (let ((_%$%lp-hd348202348238%_
                                                (##car _%$%e348201348235%_))
                                               (_%$%lp-tl348203348240%_
                                                (##cdr _%$%e348201348235%_)))
                                           (let ((__tmp353591
                                                  (cons _%$%lp-hd348202348238%_
                                                        _%$%clause348204348233%_)))
                                             (declare (not safe))
                                             (_%$%loop348200348228%_
                                              _%$%lp-tl348203348240%_
                                              __tmp353591))))
                                       (let ((_%$%clause348205348243%_
                                              (reverse _%$%clause348204348233%_)))
                                         (for-each
                                          (lambda (_%clause348259%_)
                                            (let* ((_%__stx352219352220%_
                                                    _%clause348259%_)
                                                   (_%$%g348262348277%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx352219352220%_)))))
                                              (let ((_%__kont352221352222%_
                                                     (lambda (_%$%g348264348305%_
                                                              _%$%g348265348306%_
                                                              _%$%g348266348307%_)
                                                       (let ((_%receiver348326%_
                                                              (let ((_%$e348323%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gxc#apply-extract-receiver
                              (cons (let ()
                                      (##fast-call
                                       gx#datum->syntax__0
                                       '#f
                                       '%#begin))
                                    _%$%g348264348305%_))))
                        (if _%$e348323%_ _%$e348323%_ _%$%g348266348307%_))))
                 (for-each
                  (lambda (_%$%g348327348329%_)
                    (let* ((_%stx348332%_ _%$%g348327348329%_)
                           (_%receiver348335%_ _%receiver348326%_)
                           (_%methods348338%_ _%method-calls347483%_)
                           (_%slots348341%_ _%slot-refs347484%_)
                           (_%methods348345%_ _%methods348338%_)
                           (_%slots348356%_ _%slots348341%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver348335%_
                       _%methods348345%_
                       _%slots348356%_
                       _%stx348332%_)))
                  _%$%g348264348305%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont352223352224%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx352219352220%_))
                                                    (let ((_%$%e348267348289%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx352219352220%_))))
                                                      (let ((_%$%tl348269348294%_
                                                             (##cdr _%$%e348267348289%_))
                                                            (_%$%hd348268348292%_
                                                             (##car _%$%e348267348289%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd348268348292%_))
                                                            (let ((_%$%e348270348297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd348268348292%_))))
                      (let ((_%$%tl348272348302%_ (##cdr _%$%e348270348297%_))
                            (_%$%hd348271348300%_ (##car _%$%e348270348297%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont352221352222%_
                           _%$%tl348269348294%_
                           _%$%tl348272348302%_
                           _%$%hd348271348300%_))))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))))
                                          (let ((__tmp353592
                                                 (lambda (_%$%g348362348365%_
                                                          _%$%g348363348367%_)
                                                   (cons _%$%g348362348365%_
                                                         _%$%g348363348367%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp353592
                                             '()
                                             _%$%clause348205348243%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%no-specializer?347489%_))
                                             _%stx347389%_
                                             (let* ((_%specializer-id348376%_
                                                     (let* ((_%id348370%_
                                                             (let ((__tmp353593
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%g347401347463%_))))
                       (declare (not safe))
                       (make-symbol__1 __tmp353593 '"::specialize")))
                    (_%specializer-id348373%_
                     (let ((__tmp353594
                            (let ()
                              (##fast-call gx#stx-source _%stx347389%_))))
                       (##fast-call
                        gx#core-quote-syntax__1
                        _%id348370%_
                        __tmp353594))))
               (let ()
                 (##fast-call
                  gxc#compile-bind-runtime!
                  _%specializer-id348373%_))
               _%specializer-id348373%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$klass348378%_
                                                     (let ((__tmp353595
                                                            (##gensym
                                                             '__klass)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp353595)))
                                                    (_%$method-table348380%_
                                                     (let ((__tmp353596
                                                            (##gensym
                                                             '__method-table)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp353596)))
                                                    (_%methods348402%_
                                                     (let ((_%h348390%_
                                                            _%method-calls347483%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h348390%_)))
                                                    (_%$methods348406%_
                                                     (map (lambda (_%id348404%_)
                                                            (let ((__tmp353597
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id348404%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp353597)))
                  _%methods348402%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_348463%_
                                                     (for-each
                                                      (lambda (_%$%g348407348410%_
                                                               _%$%g348408348412%_)
                                                        (let* ((_%h348423%_
                                                                _%method-calls347483%_)
                                                               (_%key348426%_
                                                                _%$%g348407348410%_)
                                                               (_%value348429%_
                                                                _%$%g348408348412%_)
                                                               (_%key348451%_
                                                                (let ((_%owner348443%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h348423%_)
                              (_%candidate348445%_ _%key348426%_))
                          _%candidate348445%_))
                       (_%value348461%_
                        (let ((_%owner348453%_ _%h348423%_)
                              (_%candidate348455%_ _%value348429%_))
                          _%candidate348455%_)))
                  (##fast-call
                   __hash-put!
                   _%h348423%_
                   _%key348451%_
                   _%value348461%_)))
              _%methods348402%_
              _%$methods348406%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%methods-bind348474%_
                                                     (map (lambda (_%$%g348466348469%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g348467348471%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-method-bind347393%_
                       _%$klass348378%_
                       _%$method-table348380%_
                       _%$%g348466348469%_
                       _%$%g348467348471%_)))
                  _%methods348402%_
                  _%$methods348406%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots348494%_
                                                     (let ((_%h348482%_
                                                            _%slot-refs347484%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h348482%_)))
                                                    (_%$slots348498%_
                                                     (map (lambda (_%id348496%_)
                                                            (let ((__tmp353598
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id348496%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp353598)))
                  _%slots348494%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_348555%_
                                                     (for-each
                                                      (lambda (_%$%g348499348502%_
                                                               _%$%g348500348504%_)
                                                        (let* ((_%h348515%_
                                                                _%slot-refs347484%_)
                                                               (_%key348518%_
                                                                _%$%g348499348502%_)
                                                               (_%value348521%_
                                                                _%$%g348500348504%_)
                                                               (_%key348543%_
                                                                (let ((_%owner348535%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h348515%_)
                              (_%candidate348537%_ _%key348518%_))
                          _%candidate348537%_))
                       (_%value348553%_
                        (let ((_%owner348545%_ _%h348515%_)
                              (_%candidate348547%_ _%value348521%_))
                          _%candidate348547%_)))
                  (##fast-call
                   __hash-put!
                   _%h348515%_
                   _%key348543%_
                   _%value348553%_)))
              _%slots348494%_
              _%$slots348498%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots-bind348565%_
                                                     (map (lambda (_%$%g348557348560%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g348558348562%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-slot-bind347394%_
                       _%$klass348378%_
                       _%$%g348557348560%_
                       _%$%g348558348562%_)))
                  _%slots348494%_
                  _%$slots348498%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-clauses348649%_
                                                     (map (lambda (_%clause348567%_)
                                                            (let* ((_%__stx352239352240%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%clause348567%_)
                           (_%$%g348570348585%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx352239352240%_)))))
                      (let ((_%__kont352241352242%_
                             (lambda (_%$%g348572348613%_
                                      _%$%g348573348614%_
                                      _%$%g348574348615%_)
                               (let* ((_%receiver348634%_
                                       (let ((_%$e348631%_
                                              (gxc#apply-extract-receiver
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#begin))
                                                     _%$%g348572348613%_))))
                                         (if _%$e348631%_
                                             _%$e348631%_
                                             _%$%g348574348615%_)))
                                      (_%body348636%_
                                       (let ()
                                         (declare (not safe))
                                         (_%specialize-body347487%_
                                          _%$%g348572348613%_
                                          _%receiver348634%_
                                          _%$klass348378%_))))
                                 (cons (cons _%$%g348574348615%_
                                             _%$%g348573348614%_)
                                       _%body348636%_))))
                            (_%__kont352243352244%_
                             (lambda () _%clause348567%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx352239352240%_))
                            (let ((_%$%e348575348597%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx352239352240%_))))
                              (let ((_%$%tl348577348602%_
                                     (##cdr _%$%e348575348597%_))
                                    (_%$%hd348576348600%_
                                     (##car _%$%e348575348597%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd348576348600%_))
                                    (let ((_%$%e348578348605%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd348576348600%_))))
                                      (let ((_%$%tl348580348610%_
                                             (##cdr _%$%e348578348605%_))
                                            (_%$%hd348579348608%_
                                             (##car _%$%e348578348605%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont352241352242%_
                                           _%$%tl348577348602%_
                                           _%$%tl348580348610%_
                                           _%$%hd348579348608%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont352243352244%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont352243352244%_))))))
                  (let ((__tmp353599
                         (lambda (_%$%g348641348644%_ _%$%g348642348646%_)
                           (cons _%$%g348641348644%_ _%$%g348642348646%_))))
                    (##fast-call
                     foldr__0
                     __tmp353599
                     '()
                     _%$%clause348205348243%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl348651%_
                                                     (let ((__tmp353600
                                                            (cons '%#case-lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%specializer-clauses348649%_)))
               (##fast-call gxc#xform-wrap-source __tmp353600 _%stx347389%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl348653%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%generate-specializer-impl347488%_
                                                        _%$klass348378%_
                                                        _%$method-table348380%_
                                                        _%methods-bind348474%_
                                                        _%slots-bind348565%_
                                                        _%specializer-impl348651%_))))
                                               (let ((__tmp353602
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g347401347463%_)))
                                                     (__tmp353601
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%specializer-id348376%_))))
                                                 (declare (not safe))
                                                 (gxc#verbose
                                                  '"generate method specializer "
                                                  __tmp353602
                                                  '" => "
                                                  __tmp353601))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%generate-specializer-def347395%_
                                                  _%$%g347401347463%_
                                                  _%specializer-id348376%_
                                                  _%specializer-impl348653%_)))))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop348200348228%_
                            _%$%target348197348223%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g348191348210%_ _%$%g348192348213%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g348191348210%_
                                                        _%$%g348192348213%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g348191348210%_
                                                _%$%g348192348213%_))))))
                                 (declare (not safe))
                                 (_%$%g348190348656%_ _%$%g347400347462%_))
                               (if (and _%rich-body347482%_
                                        (let ()
                                          (##fast-call
                                           gxc#opt-lambda-expr?
                                           _%rich-body347482%_)))
                                   (let* ((_%$%g348660348690%_
                                           (lambda (_%$%g348661348687%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g348661348687%_))))
                                          (_%$%g348659349491%_
                                           (lambda (_%$%g348661348693%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g348661348693%_))
                                                 (let ((_%$%e348665348695%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g348661348693%_))))
                                                   (let ((_%$%hd348666348698%_
                                                          (##car _%$%e348665348695%_))
                                                         (_%$%tl348667348700%_
                                                          (##cdr _%$%e348665348695%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl348667348700%_))
                                                         (let ((_%$%e348668348703%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl348667348700%_))))
                   (let ((_%$%hd348669348706%_ (##car _%$%e348668348703%_))
                         (_%$%tl348670348708%_ (##cdr _%$%e348668348703%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd348669348706%_))
                         (let ((_%$%e348671348711%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd348669348706%_))))
                           (let ((_%$%hd348672348714%_
                                  (##car _%$%e348671348711%_))
                                 (_%$%tl348673348716%_
                                  (##cdr _%$%e348671348711%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd348672348714%_))
                                 (let ((_%$%e348674348719%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd348672348714%_))))
                                   (let ((_%$%hd348675348722%_
                                          (##car _%$%e348674348719%_))
                                         (_%$%tl348676348724%_
                                          (##cdr _%$%e348674348719%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd348675348722%_))
                                         (let ((_%$%e348677348727%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd348675348722%_))))
                                           (let ((_%$%hd348678348730%_
                                                  (##car _%$%e348677348727%_))
                                                 (_%$%tl348679348732%_
                                                  (##cdr _%$%e348677348727%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl348679348732%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl348676348724%_))
                                                     (let ((_%$%e348680348735%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl348676348724%_))))
                                                       (let ((_%$%hd348681348738%_
                                                              (##car _%$%e348680348735%_))
                                                             (_%$%tl348682348740%_
                                                              (##cdr _%$%e348680348735%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl348682348740%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl348673348716%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl348670348708%_))
                             (let ((_%$%e348683348743%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl348670348708%_))))
                               (let ((_%$%hd348684348746%_
                                      (##car _%$%e348683348743%_))
                                     (_%$%tl348685348748%_
                                      (##cdr _%$%e348683348743%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl348685348748%_))
                                     (let ()
                                       (let* ((_%$%g348777348795%_
                                               (lambda (_%$%g348778348792%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g348778348792%_))))
                                              (_%$%g348776348879%_
                                               (lambda (_%$%g348778348798%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g348778348798%_))
                                                     (let ((_%$%e348782348800%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g348778348798%_))))
                                                       (let ((_%$%hd348783348803%_
                                                              (##car _%$%e348782348800%_))
                                                             (_%$%tl348784348805%_
                                                              (##cdr _%$%e348782348800%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl348784348805%_))
                                                             (let ((_%$%e348785348808%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl348784348805%_))))
                       (let ((_%$%hd348786348811%_ (##car _%$%e348785348808%_))
                             (_%$%tl348787348813%_
                              (##cdr _%$%e348785348808%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd348786348811%_))
                             (let ((_%$%e348788348816%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd348786348811%_))))
                               (let ((_%$%hd348789348819%_
                                      (##car _%$%e348788348816%_))
                                     (_%$%tl348790348821%_
                                      (##cdr _%$%e348788348816%_)))
                                 (let ((_%receiver348845%_
                                        (let ((_%$e348842%_
                                               (gxc#apply-extract-receiver
                                                (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#begin))
                                                      _%$%tl348787348813%_))))
                                          (if _%$e348842%_
                                              _%$e348842%_
                                              _%$%hd348789348819%_))))
                                   (for-each
                                    (lambda (_%$%g348846348848%_)
                                      (let* ((_%stx348851%_
                                              _%$%g348846348848%_)
                                             (_%receiver348854%_
                                              _%receiver348845%_)
                                             (_%methods348857%_
                                              _%method-calls347483%_)
                                             (_%slots348860%_
                                              _%slot-refs347484%_)
                                             (_%methods348864%_
                                              _%methods348857%_)
                                             (_%slots348875%_ _%slots348860%_))
                                        (gxc#__apply-collect-object-refs__%
                                         '#f
                                         _%receiver348854%_
                                         _%methods348864%_
                                         _%slots348875%_
                                         _%stx348851%_)))
                                    _%$%tl348787348813%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%g348777348795%_ _%$%g348778348798%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g348777348795%_ _%$%g348778348798%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g348777348795%_
                                                        _%$%g348778348798%_))))))
                                         (declare (not safe))
                                         (_%$%g348776348879%_
                                          _%$%hd348681348738%_))
                                       (let* ((_%$%g348882348901%_
                                               (lambda (_%$%g348883348898%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g348883348898%_))))
                                              (_%$%g348881349051%_
                                               (lambda (_%$%g348883348904%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g348883348904%_))
                                                     (let ((_%$%e348885348906%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g348883348904%_))))
                                                       (let ((_%$%hd348886348909%_
                                                              (##car _%$%e348885348906%_))
                                                             (_%$%tl348887348911%_
                                                              (##cdr _%$%e348885348906%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl348887348911%_))
                                                             (let ((_g353603_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice
                               _%$%tl348887348911%_
                               '0))))
                       (begin
                         #!void
                         (let ((_%$%target348888348914%_
                                (##values-ref _g353603_ 0))
                               (_%$%tl348890348916%_
                                (##values-ref _g353603_ 1)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl348890348916%_))
                               (letrec ((_%$%loop348891348919%_
                                         (lambda (_%$%hd348889348922%_
                                                  _%$%clause348895348924%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd348889348922%_))
                                               (let ((_%$%e348892348926%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd348889348922%_))))
                                                 (let ((_%$%lp-hd348893348929%_
                                                        (##car _%$%e348892348926%_))
                                                       (_%$%lp-tl348894348931%_
                                                        (##cdr _%$%e348892348926%_)))
                                                   (let ((__tmp353604
                                                          (cons _%$%lp-hd348893348929%_
                                                                _%$%clause348895348924%_)))
                                                     (declare (not safe))
                                                     (_%$%loop348891348919%_
                                                      _%$%lp-tl348894348931%_
                                                      __tmp353604))))
                                               (let ((_%$%clause348896348934%_
                                                      (reverse _%$%clause348895348924%_)))
                                                 (for-each
                                                  (lambda (_%clause348949%_)
                                                    (let* ((_%$%g348951348966%_
                                                            (lambda (_%$%g348952348963%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g348952348963%_))))
                   (_%$%g348950349041%_
                    (lambda (_%$%g348952348969%_)
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%g348952348969%_))
                          (let ((_%$%e348956348971%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%g348952348969%_))))
                            (let ((_%$%hd348957348974%_
                                   (##car _%$%e348956348971%_))
                                  (_%$%tl348958348976%_
                                   (##cdr _%$%e348956348971%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd348957348974%_))
                                  (let ((_%$%e348959348979%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd348957348974%_))))
                                    (let ((_%$%hd348960348982%_
                                           (##car _%$%e348959348979%_))
                                          (_%$%tl348961348984%_
                                           (##cdr _%$%e348959348979%_)))
                                      (let ((_%receiver349007%_
                                             (let ((_%$e349004%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%tl348958348976%_))))
                                               (if _%$e349004%_
                                                   _%$e349004%_
                                                   _%$%hd348960348982%_))))
                                        (for-each
                                         (lambda (_%$%g349008349010%_)
                                           (let* ((_%stx349013%_
                                                   _%$%g349008349010%_)
                                                  (_%receiver349016%_
                                                   _%receiver349007%_)
                                                  (_%methods349019%_
                                                   _%method-calls347483%_)
                                                  (_%slots349022%_
                                                   _%slot-refs347484%_)
                                                  (_%methods349026%_
                                                   _%methods349019%_)
                                                  (_%slots349037%_
                                                   _%slots349022%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver349016%_
                                              _%methods349026%_
                                              _%slots349037%_
                                              _%stx349013%_)))
                                         _%$%tl348958348976%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g348951348966%_
                                     _%$%g348952348969%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g348951348966%_ _%$%g348952348969%_))))))
              (declare (not safe))
              (_%$%g348950349041%_ _%clause348949%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp353605
                                                         (lambda (_%$%g349043349046%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g349044349048%_)
                   (cons _%$%g349043349046%_ _%$%g349044349048%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp353605
                                                     '()
                                                     _%$%clause348896348934%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop348891348919%_
                                    _%$%target348888348914%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g348882348901%_ _%$%g348883348904%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g348882348901%_ _%$%g348883348904%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g348882348901%_
                                                        _%$%g348883348904%_))))))
                                         (declare (not safe))
                                         (_%$%g348881349051%_
                                          _%$%hd348684348746%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (_%no-specializer?347489%_))
                                           _%stx347389%_
                                           (let* ((_%specializer-id349060%_
                                                   (let* ((_%id349054%_
                                                           (let ((__tmp353606
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let () (##fast-call gx#stx-e _%$%g347401347463%_))))
                     (declare (not safe))
                     (make-symbol__1 __tmp353606 '"::specialize")))
                  (_%specializer-id349057%_
                   (let ((__tmp353607
                          (let () (##fast-call gx#stx-source _%stx347389%_))))
                     (##fast-call
                      gx#core-quote-syntax__1
                      _%id349054%_
                      __tmp353607))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-bind-runtime!
                                                        _%specializer-id349057%_))
                                                     _%specializer-id349057%_))
                                                  (_%$klass349062%_
                                                   (let ((__tmp353608
                                                          (##gensym '__klass)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp353608)))
                                                  (_%$method-table349064%_
                                                   (let ((__tmp353609
                                                          (##gensym
                                                           '__method-table)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp353609)))
                                                  (_%methods349086%_
                                                   (let ((_%h349074%_
                                                          _%method-calls347483%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h349074%_)))
                                                  (_%$methods349090%_
                                                   (map (lambda (_%id349088%_)
                                                          (let ((__tmp353610
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id349088%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp353610)))
                _%methods349086%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_349147%_
                                                   (for-each
                                                    (lambda (_%$%g349091349094%_
                                                             _%$%g349092349096%_)
                                                      (let* ((_%h349107%_
                                                              _%method-calls347483%_)
                                                             (_%key349110%_
                                                              _%$%g349091349094%_)
                                                             (_%value349113%_
                                                              _%$%g349092349096%_)
                                                             (_%key349135%_
                                                              (let ((_%owner349127%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h349107%_)
                            (_%candidate349129%_ _%key349110%_))
                        _%candidate349129%_))
                     (_%value349145%_
                      (let ((_%owner349137%_ _%h349107%_)
                            (_%candidate349139%_ _%value349113%_))
                        _%candidate349139%_)))
                (##fast-call
                 __hash-put!
                 _%h349107%_
                 _%key349135%_
                 _%value349145%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%methods349086%_
                                                    _%$methods349090%_))
                                                  (_%methods-bind349158%_
                                                   (map (lambda (_%$%g349150349153%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g349151349155%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-method-bind347393%_
                     _%$klass349062%_
                     _%$method-table349064%_
                     _%$%g349150349153%_
                     _%$%g349151349155%_)))
                _%methods349086%_
                _%$methods349090%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%slots349178%_
                                                   (let ((_%h349166%_
                                                          _%slot-refs347484%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h349166%_)))
                                                  (_%$slots349182%_
                                                   (map (lambda (_%id349180%_)
                                                          (let ((__tmp353611
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id349180%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp353611)))
                _%slots349178%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_349239%_
                                                   (for-each
                                                    (lambda (_%$%g349183349186%_
                                                             _%$%g349184349188%_)
                                                      (let* ((_%h349199%_
                                                              _%slot-refs347484%_)
                                                             (_%key349202%_
                                                              _%$%g349183349186%_)
                                                             (_%value349205%_
                                                              _%$%g349184349188%_)
                                                             (_%key349227%_
                                                              (let ((_%owner349219%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h349199%_)
                            (_%candidate349221%_ _%key349202%_))
                        _%candidate349221%_))
                     (_%value349237%_
                      (let ((_%owner349229%_ _%h349199%_)
                            (_%candidate349231%_ _%value349205%_))
                        _%candidate349231%_)))
                (##fast-call
                 __hash-put!
                 _%h349199%_
                 _%key349227%_
                 _%value349237%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%slots349178%_
                                                    _%$slots349182%_))
                                                  (_%slots-bind349249%_
                                                   (map (lambda (_%$%g349241349244%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g349242349246%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-slot-bind347394%_
                     _%$klass349062%_
                     _%$%g349241349244%_
                     _%$%g349242349246%_)))
                _%slots349178%_
                _%$slots349182%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%specializer-lambda-expr349327%_
                                                   (let* ((_%$%g349251349269%_
                                                           (lambda (_%$%g349252349266%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g349252349266%_))))
                  (_%$%g349250349324%_
                   (lambda (_%$%g349252349272%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g349252349272%_))
                         (let ((_%$%e349256349274%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g349252349272%_))))
                           (let ((_%$%hd349257349277%_
                                  (##car _%$%e349256349274%_))
                                 (_%$%tl349258349279%_
                                  (##cdr _%$%e349256349274%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl349258349279%_))
                                 (let ((_%$%e349259349282%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl349258349279%_))))
                                   (let ((_%$%hd349260349285%_
                                          (##car _%$%e349259349282%_))
                                         (_%$%tl349261349287%_
                                          (##cdr _%$%e349259349282%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd349260349285%_))
                                         (let ((_%$%e349262349290%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd349260349285%_))))
                                           (let ((_%$%hd349263349293%_
                                                  (##car _%$%e349262349290%_))
                                                 (_%$%tl349264349295%_
                                                  (##cdr _%$%e349262349290%_)))
                                             (let* ((_%receiver349319%_
                                                     (let ((_%$e349316%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%tl349261349287%_))))
               (if _%$e349316%_ _%$e349316%_ _%$%hd349263349293%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body349321%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body347487%_
                                                        _%$%tl349261349287%_
                                                        _%receiver349319%_
                                                        _%$klass349062%_)))
                                                    (__tmp353612
                                                     (cons '%#lambda
                                                           (cons (cons _%$%hd349263349293%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tl349264349295%_)
                         _%body349321%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#xform-wrap-source
                                                __tmp353612
                                                _%$%hd348681348738%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g349251349269%_
                                            _%$%g349252349272%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g349251349269%_
                                    _%$%g349252349272%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g349251349269%_ _%$%g349252349272%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g349250349324%_
                                                      _%$%hd348681348738%_)))
                                                  (_%specializer-case-lambda-expr349484%_
                                                   (let* ((_%$%g349329349348%_
                                                           (lambda (_%$%g349330349345%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g349330349345%_))))
                  (_%$%g349328349481%_
                   (lambda (_%$%g349330349351%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g349330349351%_))
                         (let ((_%$%e349332349353%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g349330349351%_))))
                           (let ((_%$%hd349333349356%_
                                  (##car _%$%e349332349353%_))
                                 (_%$%tl349334349358%_
                                  (##cdr _%$%e349332349353%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair/null?
                                    _%$%tl349334349358%_))
                                 (let ((_g353613_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-split-splice
                                           _%$%tl349334349358%_
                                           '0))))
                                   (begin
                                     #!void
                                     (let ((_%$%target349335349361%_
                                            (##values-ref _g353613_ 0))
                                           (_%$%tl349337349363%_
                                            (##values-ref _g353613_ 1)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl349337349363%_))
                                           (letrec ((_%$%loop349338349366%_
                                                     (lambda (_%$%hd349336349369%_
                                                              _%$%clause349342349371%_)
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd349336349369%_))
                                                           (let ((_%$%e349339349373%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd349336349369%_))))
                     (let ((_%$%lp-hd349340349376%_
                            (##car _%$%e349339349373%_))
                           (_%$%lp-tl349341349378%_
                            (##cdr _%$%e349339349373%_)))
                       (let ((__tmp353614
                              (cons _%$%lp-hd349340349376%_
                                    _%$%clause349342349371%_)))
                         (declare (not safe))
                         (_%$%loop349338349366%_
                          _%$%lp-tl349341349378%_
                          __tmp353614))))
                   (let* ((_%$%clause349343349381%_
                           (reverse _%$%clause349342349371%_))
                          (_%clauses349479%_
                           (map (lambda (_%clause349397%_)
                                  (let* ((_%__stx352259352260%_
                                          _%clause349397%_)
                                         (_%$%g349400349415%_
                                          (lambda ()
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx352259352260%_)))))
                                    (let ((_%__kont352261352262%_
                                           (lambda (_%$%g349402349443%_
                                                    _%$%g349403349444%_
                                                    _%$%g349404349445%_)
                                             (let* ((_%receiver349464%_
                                                     (let ((_%$e349461%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%g349402349443%_))))
               (if _%$e349461%_ _%$e349461%_ _%$%g349404349445%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body349466%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body347487%_
                                                        _%$%g349402349443%_
                                                        _%receiver349464%_
                                                        _%$klass349062%_))))
                                               (cons (cons _%$%g349404349445%_
                                                           _%$%g349403349444%_)
                                                     _%body349466%_))))
                                          (_%__kont352263352264%_
                                           (lambda () _%clause349397%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%__stx352259352260%_))
                                          (let ((_%$%e349405349427%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%__stx352259352260%_))))
                                            (let ((_%$%tl349407349432%_
                                                   (##cdr _%$%e349405349427%_))
                                                  (_%$%hd349406349430%_
                                                   (##car _%$%e349405349427%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd349406349430%_))
                                                  (let ((_%$%e349408349435%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd349406349430%_))))
                                                    (let ((_%$%tl349410349440%_
                                                           (##cdr _%$%e349408349435%_))
                                                          (_%$%hd349409349438%_
                                                           (##car _%$%e349408349435%_)))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont352261352262%_
                                                         _%$%tl349407349432%_
                                                         _%$%tl349410349440%_
                                                         _%$%hd349409349438%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont352263352264%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont352263352264%_))))))
                                (let ((__tmp353615
                                       (lambda (_%$%g349471349474%_
                                                _%$%g349472349476%_)
                                         (cons _%$%g349471349474%_
                                               _%$%g349472349476%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp353615
                                   '()
                                   _%$%clause349343349381%_))))
                          (__tmp353616
                           (cons '%#case-lambda _%clauses349479%_)))
                     (##fast-call
                      gxc#xform-wrap-source
                      __tmp353616
                      _%$%hd348684348746%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop349338349366%_
                                                _%$%target349335349361%_
                                                '())))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g349329349348%_
                                              _%$%g349330349351%_))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g349329349348%_
                                    _%$%g349330349351%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g349329349348%_ _%$%g349330349351%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g349328349481%_
                                                      _%$%hd348684348746%_)))
                                                  (_%specializer-impl349486%_
                                                   (let ((__tmp353617
                                                          (cons '%#let-values
                                                                (cons (cons (cons (cons _%$%hd348678348730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                '())
                                          (cons _%specializer-lambda-expr349327%_
                                                '()))
                                    '())
                              (cons _%specializer-case-lambda-expr349484%_
                                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      gxc#xform-wrap-source
                                                      __tmp353617
                                                      _%stx347389%_)))
                                                  (_%specializer-impl349488%_
                                                   (let ((__tmp353618
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%wrap-rich-lambda347392%_
                                                             _%specializer-impl349486%_))))
                                                     (declare (not safe))
                                                     (_%generate-specializer-impl347488%_
                                                      _%$klass349062%_
                                                      _%$method-table349064%_
                                                      _%methods-bind349158%_
                                                      _%slots-bind349249%_
                                                      __tmp353618))))
                                             (let ((__tmp353620
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g347401347463%_)))
                                                   (__tmp353619
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%specializer-id349060%_))))
                                               (declare (not safe))
                                               (gxc#verbose
                                                '"generate method specializer "
                                                __tmp353620
                                                '" => "
                                                __tmp353619))
                                             (let ()
                                               (declare (not safe))
                                               (_%generate-specializer-def347395%_
                                                _%$%g347401347463%_
                                                _%specializer-id349060%_
                                                _%specializer-impl349488%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g348660348690%_
                                        _%$%g348661348693%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g348660348690%_ _%$%g348661348693%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g348660348690%_ _%$%g348661348693%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g348660348690%_ _%$%g348661348693%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g348660348690%_
                                                        _%$%g348661348693%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g348660348690%_
                                                    _%$%g348661348693%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g348660348690%_
                                            _%$%g348661348693%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g348660348690%_
                                    _%$%g348661348693%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g348660348690%_ _%$%g348661348693%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g348660348690%_ _%$%g348661348693%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g348660348690%_
                                                    _%$%g348661348693%_))))))
                                     (declare (not safe))
                                     (_%$%g348659349491%_ _%rich-body347482%_))
                                   (if (and _%rich-body347482%_
                                            (let ()
                                              (##fast-call
                                               gxc#kw-lambda-expr?
                                               _%rich-body347482%_)))
                                       (let* ((_%$%g349495349548%_
                                               (lambda (_%$%g349496349545%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g349496349545%_))))
                                              (_%$%g349494351056%_
                                               (lambda (_%$%g349496349551%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g349496349551%_))
                                                     (let ((_%$%e349502349553%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g349496349551%_))))
                                                       (let ((_%$%hd349503349556%_
                                                              (##car _%$%e349502349553%_))
                                                             (_%$%tl349504349558%_
                                                              (##cdr _%$%e349502349553%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd349503349556%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#let-values
                            _%$%hd349503349556%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl349504349558%_))
                             (let ((_%$%e349505349561%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl349504349558%_))))
                               (let ((_%$%hd349506349564%_
                                      (##car _%$%e349505349561%_))
                                     (_%$%tl349507349566%_
                                      (##cdr _%$%e349505349561%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd349506349564%_))
                                     (let ((_%$%e349508349569%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd349506349564%_))))
                                       (let ((_%$%hd349509349572%_
                                              (##car _%$%e349508349569%_))
                                             (_%$%tl349510349574%_
                                              (##cdr _%$%e349508349569%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd349509349572%_))
                                             (let ((_%$%e349511349577%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd349509349572%_))))
                                               (let ((_%$%hd349512349580%_
                                                      (##car _%$%e349511349577%_))
                                                     (_%$%tl349513349582%_
                                                      (##cdr _%$%e349511349577%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd349512349580%_))
                                                     (let ((_%$%e349514349585%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd349512349580%_))))
                                                       (let ((_%$%hd349515349588%_
                                                              (##car _%$%e349514349585%_))
                                                             (_%$%tl349516349590%_
                                                              (##cdr _%$%e349514349585%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl349516349590%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl349513349582%_))
                         (let ((_%$%e349517349593%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl349513349582%_))))
                           (let ((_%$%hd349518349596%_
                                  (##car _%$%e349517349593%_))
                                 (_%$%tl349519349598%_
                                  (##cdr _%$%e349517349593%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd349518349596%_))
                                 (let ((_%$%e349520349601%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd349518349596%_))))
                                   (let ((_%$%hd349521349604%_
                                          (##car _%$%e349520349601%_))
                                         (_%$%tl349522349606%_
                                          (##cdr _%$%e349520349601%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd349521349604%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#let-values
                                                _%$%hd349521349604%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl349522349606%_))
                                                 (let ((_%$%e349523349609%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl349522349606%_))))
                                                   (let ((_%$%hd349524349612%_
                                                          (##car _%$%e349523349609%_))
                                                         (_%$%tl349525349614%_
                                                          (##cdr _%$%e349523349609%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd349524349612%_))
                                                         (let ((_%$%e349526349617%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd349524349612%_))))
                   (let ((_%$%hd349527349620%_ (##car _%$%e349526349617%_))
                         (_%$%tl349528349622%_ (##cdr _%$%e349526349617%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd349527349620%_))
                         (let ((_%$%e349529349625%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd349527349620%_))))
                           (let ((_%$%hd349530349628%_
                                  (##car _%$%e349529349625%_))
                                 (_%$%tl349531349630%_
                                  (##cdr _%$%e349529349625%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd349530349628%_))
                                 (let ((_%$%e349532349633%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd349530349628%_))))
                                   (let ((_%$%hd349533349636%_
                                          (##car _%$%e349532349633%_))
                                         (_%$%tl349534349638%_
                                          (##cdr _%$%e349532349633%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl349534349638%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl349531349630%_))
                                             (let ((_%$%e349535349641%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl349531349630%_))))
                                               (let ((_%$%hd349536349644%_
                                                      (##car _%$%e349535349641%_))
                                                     (_%$%tl349537349646%_
                                                      (##cdr _%$%e349535349641%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl349537349646%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl349528349622%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl349525349614%_))
                                                             (let ((_%$%e349538349649%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl349525349614%_))))
                       (let ((_%$%hd349539349652%_ (##car _%$%e349538349649%_))
                             (_%$%tl349540349654%_
                              (##cdr _%$%e349538349649%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl349540349654%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl349519349598%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl349510349574%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl349507349566%_))
                                         (let ((_%$%e349541349657%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl349507349566%_))))
                                           (let ((_%$%hd349542349660%_
                                                  (##car _%$%e349541349657%_))
                                                 (_%$%tl349543349662%_
                                                  (##cdr _%$%e349541349657%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl349543349662%_))
                                                 (let* ((_%$%g349709349771%_
                                                         (lambda (_%$%g349710349768%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g349710349768%_))))
                                                        (_%$%g349708351053%_
                                                         (lambda (_%$%g349710349774%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g349710349774%_))
                       (let ((_%$%e349716349776%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g349710349774%_))))
                         (let ((_%$%hd349717349779%_
                                (##car _%$%e349716349776%_))
                               (_%$%tl349718349781%_
                                (##cdr _%$%e349716349776%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd349717349779%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#lambda
                                      _%$%hd349717349779%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl349718349781%_))
                                       (let ((_%$%e349719349784%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl349718349781%_))))
                                         (let ((_%$%hd349720349787%_
                                                (##car _%$%e349719349784%_))
                                               (_%$%tl349721349789%_
                                                (##cdr _%$%e349719349784%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl349721349789%_))
                                               (let ((_%$%e349722349792%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl349721349789%_))))
                                                 (let ((_%$%hd349723349795%_
                                                        (##car _%$%e349722349792%_))
                                                       (_%$%tl349724349797%_
                                                        (##cdr _%$%e349722349792%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd349723349795%_))
                                                       (let ((_%$%e349725349800%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd349723349795%_))))
                 (let ((_%$%hd349726349803%_ (##car _%$%e349725349800%_))
                       (_%$%tl349727349805%_ (##cdr _%$%e349725349800%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd349726349803%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#call
                              _%$%hd349726349803%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl349727349805%_))
                               (let ((_%$%e349728349808%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl349727349805%_))))
                                 (let ((_%$%hd349729349811%_
                                        (##car _%$%e349728349808%_))
                                       (_%$%tl349730349813%_
                                        (##cdr _%$%e349728349808%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd349729349811%_))
                                       (let ((_%$%e349731349816%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd349729349811%_))))
                                         (let ((_%$%hd349732349819%_
                                                (##car _%$%e349731349816%_))
                                               (_%$%tl349733349821%_
                                                (##cdr _%$%e349731349816%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd349732349819%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#ref
                                                      _%$%hd349732349819%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl349733349821%_))
                                                       (let ((_%$%e349734349824%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl349733349821%_))))
                 (let ((_%$%hd349735349827%_ (##car _%$%e349734349824%_))
                       (_%$%tl349736349829%_ (##cdr _%$%e349734349824%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl349736349829%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl349730349813%_))
                           (let ((_%$%e349737349832%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl349730349813%_))))
                             (let ((_%$%hd349738349835%_
                                    (##car _%$%e349737349832%_))
                                   (_%$%tl349739349837%_
                                    (##cdr _%$%e349737349832%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd349738349835%_))
                                   (let ((_%$%e349740349840%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd349738349835%_))))
                                     (let ((_%$%hd349741349843%_
                                            (##car _%$%e349740349840%_))
                                           (_%$%tl349742349845%_
                                            (##cdr _%$%e349740349840%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd349741349843%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#ref
                                                  _%$%hd349741349843%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl349742349845%_))
                                                   (let ((_%$%e349743349848%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl349742349845%_))))
                                                     (let ((_%$%hd349744349851%_
                                                            (##car _%$%e349743349848%_))
                                                           (_%$%tl349745349853%_
                                                            (##cdr _%$%e349743349848%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl349745349853%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl349739349837%_))
                       (let ((_%$%e349746349856%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl349739349837%_))))
                         (let ((_%$%hd349747349859%_
                                (##car _%$%e349746349856%_))
                               (_%$%tl349748349861%_
                                (##cdr _%$%e349746349856%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd349747349859%_))
                               (let ((_%$%e349749349864%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd349747349859%_))))
                                 (let ((_%$%hd349750349867%_
                                        (##car _%$%e349749349864%_))
                                       (_%$%tl349751349869%_
                                        (##cdr _%$%e349749349864%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd349750349867%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd349750349867%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl349751349869%_))
                                               (let ((_%$%e349752349872%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl349751349869%_))))
                                                 (let ((_%$%hd349753349875%_
                                                        (##car _%$%e349752349872%_))
                                                       (_%$%tl349754349877%_
                                                        (##cdr _%$%e349752349872%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl349754349877%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl349748349861%_))
                                                           (if (fx>= (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gx#stx-length
                                _%$%tl349748349861%_))
                             '1)
                       (let ((_g353621_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice
                                 _%$%tl349748349861%_
                                 '1))))
                         (begin
                           #!void
                           (let ((_%$%target349755349880%_
                                  (##values-ref _g353621_ 0))
                                 (_%$%tl349757349882%_
                                  (##values-ref _g353621_ 1)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl349757349882%_))
                                 (let ((_%$%e349764349885%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl349757349882%_))))
                                   (let ((_%$%hd349765349888%_
                                          (##car _%$%e349764349885%_))
                                         (_%$%tl349766349890%_
                                          (##cdr _%$%e349764349885%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl349766349890%_))
                                         (letrec ((_%$%loop349758349893%_
                                                   (lambda (_%$%hd349756349896%_
                                                            _%$%kw-ref349762349898%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd349756349896%_))
                                                         (let ((_%$%e349759349900%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd349756349896%_))))
                   (let ((_%$%lp-hd349760349903%_ (##car _%$%e349759349900%_))
                         (_%$%lp-tl349761349905%_ (##cdr _%$%e349759349900%_)))
                     (let ((__tmp353622
                            (cons _%$%lp-hd349760349903%_
                                  _%$%kw-ref349762349898%_)))
                       (declare (not safe))
                       (_%$%loop349758349893%_
                        _%$%lp-tl349761349905%_
                        __tmp353622))))
                 (let ((_%$%kw-ref349763349908%_
                        (reverse _%$%kw-ref349762349898%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl349724349797%_))
                       (let* ((_%kw-count349965%_
                               (length (let ((__tmp353623
                                              (lambda (_%$%g349957349960%_
                                                       _%$%g349958349962%_)
                                                (cons _%$%g349957349960%_
                                                      _%$%g349958349962%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp353623
                                          '()
                                          _%$%kw-ref349763349908%_))))
                              (_%self-index349967%_
                               (fx+ _%kw-count349965%_ '1))
                              (_%rich-main349969%_
                               (let ()
                                 (declare (not safe))
                                 (_%rich-lambda-body347391%_
                                  _%$%hd349536349644%_))))
                         (if (let ()
                               (##fast-call
                                gxc#lambda-expr?
                                _%$%hd349536349644%_))
                             (let* ((_%$%g349973349987%_
                                     (lambda (_%$%g349974349984%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g349974349984%_))))
                                    (_%$%g349972350273%_
                                     (lambda (_%$%g349974349990%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g349974349990%_))
                                           (let ((_%$%e349977349992%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g349974349990%_))))
                                             (let ((_%$%hd349978349995%_
                                                    (##car _%$%e349977349992%_))
                                                   (_%$%tl349979349997%_
                                                    (##cdr _%$%e349977349992%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl349979349997%_))
                                                   (let ((_%$%e349980350000%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl349979349997%_))))
                                                     (let ((_%$%hd349981350003%_
                                                            (##car _%$%e349980350000%_))
                                                           (_%$%tl349982350005%_
                                                            (##cdr _%$%e349980350000%_)))
                                                       (let* ((_%self350027%_
                                                               (list-ref
                                                                _%$%hd349981350003%_
                                                                _%self-index349967%_))
                                                              (_%receiver350032%_
                                                               (let ((_%$e350029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gxc#apply-extract-receiver
                               (cons (let ()
                                       (##fast-call
                                        gx#datum->syntax__0
                                        '#f
                                        '%#begin))
                                     _%$%tl349982350005%_))))
                         (if _%$e350029%_ _%$e350029%_ _%self350027%_))))
                 (for-each
                  (lambda (_%$%g350034350036%_)
                    (let* ((_%stx350039%_ _%$%g350034350036%_)
                           (_%receiver350042%_ _%receiver350032%_)
                           (_%methods350045%_ _%method-calls347483%_)
                           (_%slots350048%_ _%slot-refs347484%_)
                           (_%methods350052%_ _%methods350045%_)
                           (_%slots350065%_ _%slots350048%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver350042%_
                       _%methods350052%_
                       _%slots350065%_
                       _%stx350039%_)))
                  _%$%tl349982350005%_)
                 (if (let () (declare (not safe)) (_%no-specializer?347489%_))
                     _%stx347389%_
                     (let* ((_%specializer-id350075%_
                             (let* ((_%id350069%_
                                     (let ((__tmp353624
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%g347401347463%_))))
                                       (declare (not safe))
                                       (make-symbol__1
                                        __tmp353624
                                        '"::specialize")))
                                    (_%specializer-id350072%_
                                     (let ((__tmp353625
                                            (let ()
                                              (##fast-call
                                               gx#stx-source
                                               _%stx347389%_))))
                                       (##fast-call
                                        gx#core-quote-syntax__1
                                        _%id350069%_
                                        __tmp353625))))
                               (let ()
                                 (##fast-call
                                  gxc#compile-bind-runtime!
                                  _%specializer-id350072%_))
                               _%specializer-id350072%_))
                            (_%$klass350077%_
                             (let ((__tmp353626 (##gensym '__klass)))
                               (##fast-call make-symbol__0 __tmp353626)))
                            (_%$method-table350079%_
                             (let ((__tmp353627 (##gensym '__method-table)))
                               (##fast-call make-symbol__0 __tmp353627)))
                            (_%methods350101%_
                             (let ((_%h350089%_ _%method-calls347483%_))
                               (##fast-call __hash-keys _%h350089%_)))
                            (_%$methods350105%_
                             (map (lambda (_%id350103%_)
                                    (let ((__tmp353628 (gensym _%id350103%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp353628)))
                                  _%methods350101%_))
                            (_%_350162%_
                             (for-each
                              (lambda (_%$%g350106350109%_ _%$%g350107350111%_)
                                (let* ((_%h350122%_ _%method-calls347483%_)
                                       (_%key350125%_ _%$%g350106350109%_)
                                       (_%value350128%_ _%$%g350107350111%_)
                                       (_%key350150%_
                                        (let ((_%owner350142%_ _%h350122%_)
                                              (_%candidate350144%_
                                               _%key350125%_))
                                          _%candidate350144%_))
                                       (_%value350160%_
                                        (let ((_%owner350152%_ _%h350122%_)
                                              (_%candidate350154%_
                                               _%value350128%_))
                                          _%candidate350154%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h350122%_
                                   _%key350150%_
                                   _%value350160%_)))
                              _%methods350101%_
                              _%$methods350105%_))
                            (_%methods-bind350173%_
                             (map (lambda (_%$%g350165350168%_
                                           _%$%g350166350170%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-method-bind347393%_
                                       _%$klass350077%_
                                       _%$method-table350079%_
                                       _%$%g350165350168%_
                                       _%$%g350166350170%_)))
                                  _%methods350101%_
                                  _%$methods350105%_))
                            (_%slots350193%_
                             (let ((_%h350181%_ _%slot-refs347484%_))
                               (##fast-call __hash-keys _%h350181%_)))
                            (_%$slots350197%_
                             (map (lambda (_%id350195%_)
                                    (let ((__tmp353629 (gensym _%id350195%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp353629)))
                                  _%slots350193%_))
                            (_%_350254%_
                             (for-each
                              (lambda (_%$%g350198350201%_ _%$%g350199350203%_)
                                (let* ((_%h350214%_ _%slot-refs347484%_)
                                       (_%key350217%_ _%$%g350198350201%_)
                                       (_%value350220%_ _%$%g350199350203%_)
                                       (_%key350242%_
                                        (let ((_%owner350234%_ _%h350214%_)
                                              (_%candidate350236%_
                                               _%key350217%_))
                                          _%candidate350236%_))
                                       (_%value350252%_
                                        (let ((_%owner350244%_ _%h350214%_)
                                              (_%candidate350246%_
                                               _%value350220%_))
                                          _%candidate350246%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h350214%_
                                   _%key350242%_
                                   _%value350252%_)))
                              _%slots350193%_
                              _%$slots350197%_))
                            (_%slots-bind350264%_
                             (map (lambda (_%$%g350256350259%_
                                           _%$%g350257350261%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-slot-bind347394%_
                                       _%$klass350077%_
                                       _%$%g350256350259%_
                                       _%$%g350257350261%_)))
                                  _%slots350193%_
                                  _%$slots350197%_))
                            (_%specializer-impl350268%_
                             (let* ((_%specializer-body350266%_
                                     (let ()
                                       (declare (not safe))
                                       (_%specialize-body347487%_
                                        _%$%tl349982350005%_
                                        _%receiver350032%_
                                        _%$klass350077%_)))
                                    (__tmp353630
                                     (cons '%#let-values
                                           (cons (cons (cons (cons _%$%hd349515349588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     (cons (cons '%#let-values
                                 (cons (cons (cons (cons _%$%hd349533349636%_
                                                         '())
                                                   (cons (let ((__tmp353631
                                                                (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd349981350003%_
                                    _%specializer-body350266%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp353631
                    _%$%hd349536349644%_))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd349539349652%_ '())))
                           '()))
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%hd349542349660%_
                                                       '())))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp353630
                                _%stx347389%_)))
                            (_%specializer-impl350270%_
                             (let ((__tmp353632
                                    (let ()
                                      (declare (not safe))
                                      (_%wrap-rich-lambda347392%_
                                       _%specializer-impl350268%_))))
                               (declare (not safe))
                               (_%generate-specializer-impl347488%_
                                _%$klass350077%_
                                _%$method-table350079%_
                                _%methods-bind350173%_
                                _%slots-bind350264%_
                                __tmp353632))))
                       (let ((__tmp353634
                              (let ()
                                (##fast-call gx#stx-e _%$%g347401347463%_)))
                             (__tmp353633
                              (let ()
                                (##fast-call
                                 gx#stx-e
                                 _%specializer-id350075%_))))
                         (declare (not safe))
                         (gxc#verbose
                          '"generate method specializer "
                          __tmp353634
                          '" => "
                          __tmp353633))
                       (let ()
                         (declare (not safe))
                         (_%generate-specializer-def347395%_
                          _%$%g347401347463%_
                          _%specializer-id350075%_
                          _%specializer-impl350270%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g349973349987%_
                                                      _%$%g349974349990%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g349973349987%_
                                              _%$%g349974349990%_))))))
                               (declare (not safe))
                               (_%$%g349972350273%_ _%$%hd349536349644%_))
                             (if (and _%rich-main349969%_
                                      (let ()
                                        (##fast-call
                                         gxc#opt-lambda-expr?
                                         _%rich-main349969%_)))
                                 (let* ((_%$%g350277350307%_
                                         (lambda (_%$%g350278350304%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g350278350304%_))))
                                        (_%$%g350276351049%_
                                         (lambda (_%$%g350278350310%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%g350278350310%_))
                                               (let ((_%$%e350282350312%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g350278350310%_))))
                                                 (let ((_%$%hd350283350315%_
                                                        (##car _%$%e350282350312%_))
                                                       (_%$%tl350284350317%_
                                                        (##cdr _%$%e350282350312%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl350284350317%_))
                                                       (let ((_%$%e350285350320%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl350284350317%_))))
                 (let ((_%$%hd350286350323%_ (##car _%$%e350285350320%_))
                       (_%$%tl350287350325%_ (##cdr _%$%e350285350320%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd350286350323%_))
                       (let ((_%$%e350288350328%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd350286350323%_))))
                         (let ((_%$%hd350289350331%_
                                (##car _%$%e350288350328%_))
                               (_%$%tl350290350333%_
                                (##cdr _%$%e350288350328%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd350289350331%_))
                               (let ((_%$%e350291350336%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd350289350331%_))))
                                 (let ((_%$%hd350292350339%_
                                        (##car _%$%e350291350336%_))
                                       (_%$%tl350293350341%_
                                        (##cdr _%$%e350291350336%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd350292350339%_))
                                       (let ((_%$%e350294350344%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd350292350339%_))))
                                         (let ((_%$%hd350295350347%_
                                                (##car _%$%e350294350344%_))
                                               (_%$%tl350296350349%_
                                                (##cdr _%$%e350294350344%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl350296350349%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl350293350341%_))
                                                   (let ((_%$%e350297350352%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl350293350341%_))))
                                                     (let ((_%$%hd350298350355%_
                                                            (##car _%$%e350297350352%_))
                                                           (_%$%tl350299350357%_
                                                            (##cdr _%$%e350297350352%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl350299350357%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl350290350333%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl350287350325%_))
                           (let ((_%$%e350300350360%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl350287350325%_))))
                             (let ((_%$%hd350301350363%_
                                    (##car _%$%e350300350360%_))
                                   (_%$%tl350302350365%_
                                    (##cdr _%$%e350300350360%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl350302350365%_))
                                   (let ()
                                     (let* ((_%$%g350394350408%_
                                             (lambda (_%$%g350395350405%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g350395350405%_))))
                                            (_%$%g350393350485%_
                                             (lambda (_%$%g350395350411%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g350395350411%_))
                                                   (let ((_%$%e350398350413%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g350395350411%_))))
                                                     (let ((_%$%hd350399350416%_
                                                            (##car _%$%e350398350413%_))
                                                           (_%$%tl350400350418%_
                                                            (##cdr _%$%e350398350413%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl350400350418%_))
                                                           (let ((_%$%e350401350421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl350400350418%_))))
                     (let ((_%$%hd350402350424%_ (##car _%$%e350401350421%_))
                           (_%$%tl350403350426%_ (##cdr _%$%e350401350421%_)))
                       (let* ((_%self350443%_
                               (list-ref
                                _%$%hd350402350424%_
                                _%self-index349967%_))
                              (_%receiver350448%_
                               (let ((_%$e350445%_
                                      (gxc#apply-extract-receiver
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '%#begin))
                                             _%$%tl350403350426%_))))
                                 (if _%$e350445%_
                                     _%$e350445%_
                                     _%self350443%_))))
                         (for-each
                          (lambda (_%$%g350450350452%_)
                            (let* ((_%stx350455%_ _%$%g350450350452%_)
                                   (_%receiver350458%_ _%receiver350448%_)
                                   (_%methods350461%_ _%method-calls347483%_)
                                   (_%slots350464%_ _%slot-refs347484%_)
                                   (_%methods350468%_ _%methods350461%_)
                                   (_%slots350481%_ _%slots350464%_))
                              (gxc#__apply-collect-object-refs__%
                               '#f
                               _%receiver350458%_
                               _%methods350468%_
                               _%slots350481%_
                               _%stx350455%_)))
                          _%$%tl350403350426%_))))
                   (let ()
                     (declare (not safe))
                     (_%$%g350394350408%_ _%$%g350395350411%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g350394350408%_
                                                      _%$%g350395350411%_))))))
                                       (declare (not safe))
                                       (_%$%g350393350485%_
                                        _%$%hd350298350355%_))
                                     (let* ((_%$%g350488350507%_
                                             (lambda (_%$%g350489350504%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g350489350504%_))))
                                            (_%$%g350487350646%_
                                             (lambda (_%$%g350489350510%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g350489350510%_))
                                                   (let ((_%$%e350491350512%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g350489350510%_))))
                                                     (let ((_%$%hd350492350515%_
                                                            (##car _%$%e350491350512%_))
                                                           (_%$%tl350493350517%_
                                                            (##cdr _%$%e350491350512%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl350493350517%_))
                                                           (let ((_g353635_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%tl350493350517%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target350494350520%_
                              (##values-ref _g353635_ 0))
                             (_%$%tl350496350522%_ (##values-ref _g353635_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl350496350522%_))
                             (letrec ((_%$%loop350497350525%_
                                       (lambda (_%$%hd350495350528%_
                                                _%$%clause350501350530%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd350495350528%_))
                                             (let ((_%$%e350498350532%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd350495350528%_))))
                                               (let ((_%$%lp-hd350499350535%_
                                                      (##car _%$%e350498350532%_))
                                                     (_%$%lp-tl350500350537%_
                                                      (##cdr _%$%e350498350532%_)))
                                                 (let ((__tmp353636
                                                        (cons _%$%lp-hd350499350535%_
                                                              _%$%clause350501350530%_)))
                                                   (declare (not safe))
                                                   (_%$%loop350497350525%_
                                                    _%$%lp-tl350500350537%_
                                                    __tmp353636))))
                                             (let ((_%$%clause350502350540%_
                                                    (reverse _%$%clause350501350530%_)))
                                               (for-each
                                                (lambda (_%clause350555%_)
                                                  (let* ((_%$%g350557350568%_
                                                          (lambda (_%$%g350558350565%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g350558350565%_))))
                                                         (_%$%g350556350636%_
                                                          (lambda (_%$%g350558350571%_)
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%g350558350571%_))
                        (let ((_%$%e350561350573%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%g350558350571%_))))
                          (let ((_%$%hd350562350576%_
                                 (##car _%$%e350561350573%_))
                                (_%$%tl350563350578%_
                                 (##cdr _%$%e350561350573%_)))
                            (let* ((_%self350594%_
                                    (list-ref
                                     _%$%hd350562350576%_
                                     _%self-index349967%_))
                                   (_%receiver350599%_
                                    (let ((_%$e350596%_
                                           (gxc#apply-extract-receiver
                                            (cons (let ()
                                                    (##fast-call
                                                     gx#datum->syntax__0
                                                     '#f
                                                     '%#begin))
                                                  _%$%tl350563350578%_))))
                                      (if _%$e350596%_
                                          _%$e350596%_
                                          _%self350594%_))))
                              (for-each
                               (lambda (_%$%g350601350603%_)
                                 (let* ((_%stx350606%_ _%$%g350601350603%_)
                                        (_%receiver350609%_ _%receiver350599%_)
                                        (_%methods350612%_
                                         _%method-calls347483%_)
                                        (_%slots350615%_ _%slot-refs347484%_)
                                        (_%methods350619%_ _%methods350612%_)
                                        (_%slots350632%_ _%slots350615%_))
                                   (gxc#__apply-collect-object-refs__%
                                    '#f
                                    _%receiver350609%_
                                    _%methods350619%_
                                    _%slots350632%_
                                    _%stx350606%_)))
                               _%$%tl350563350578%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%g350557350568%_ _%$%g350558350571%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g350556350636%_
                                                     _%clause350555%_)))
                                                (let ((__tmp353637
                                                       (lambda (_%$%g350638350641%_
                                                                _%$%g350639350643%_)
                                                         (cons _%$%g350638350641%_
                                                               _%$%g350639350643%_))))
                                                  (##fast-call
                                                   foldr__0
                                                   __tmp353637
                                                   '()
                                                   _%$%clause350502350540%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop350497350525%_
                                  _%$%target350494350520%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g350488350507%_ _%$%g350489350510%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g350488350507%_ _%$%g350489350510%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g350488350507%_
                                                      _%$%g350489350510%_))))))
                                       (declare (not safe))
                                       (_%$%g350487350646%_
                                        _%$%hd350301350363%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (_%no-specializer?347489%_))
                                         _%stx347389%_
                                         (let* ((_%specializer-id350655%_
                                                 (let* ((_%id350649%_
                                                         (let ((__tmp353638
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%g347401347463%_))))
                   (declare (not safe))
                   (make-symbol__1 __tmp353638 '"::specialize")))
                (_%specializer-id350652%_
                 (let ((__tmp353639
                        (let () (##fast-call gx#stx-source _%stx347389%_))))
                   (##fast-call
                    gx#core-quote-syntax__1
                    _%id350649%_
                    __tmp353639))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-bind-runtime!
                                                      _%specializer-id350652%_))
                                                   _%specializer-id350652%_))
                                                (_%$klass350657%_
                                                 (let ((__tmp353640
                                                        (##gensym '__klass)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp353640)))
                                                (_%$method-table350659%_
                                                 (let ((__tmp353641
                                                        (##gensym
                                                         '__method-table)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp353641)))
                                                (_%methods350681%_
                                                 (let ((_%h350669%_
                                                        _%method-calls347483%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h350669%_)))
                                                (_%$methods350685%_
                                                 (map (lambda (_%id350683%_)
                                                        (let ((__tmp353642
                                                               (gensym _%id350683%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp353642)))
                                                      _%methods350681%_))
                                                (_%_350742%_
                                                 (for-each
                                                  (lambda (_%$%g350686350689%_
                                                           _%$%g350687350691%_)
                                                    (let* ((_%h350702%_
                                                            _%method-calls347483%_)
                                                           (_%key350705%_
                                                            _%$%g350686350689%_)
                                                           (_%value350708%_
                                                            _%$%g350687350691%_)
                                                           (_%key350730%_
                                                            (let ((_%owner350722%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h350702%_)
                          (_%candidate350724%_ _%key350705%_))
                      _%candidate350724%_))
                   (_%value350740%_
                    (let ((_%owner350732%_ _%h350702%_)
                          (_%candidate350734%_ _%value350708%_))
                      _%candidate350734%_)))
              (##fast-call
               __hash-put!
               _%h350702%_
               _%key350730%_
               _%value350740%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%methods350681%_
                                                  _%$methods350685%_))
                                                (_%methods-bind350753%_
                                                 (map (lambda (_%$%g350745350748%_
                                                               _%$%g350746350750%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-method-bind347393%_
                                                           _%$klass350657%_
                                                           _%$method-table350659%_
                                                           _%$%g350745350748%_
                                                           _%$%g350746350750%_)))
                                                      _%methods350681%_
                                                      _%$methods350685%_))
                                                (_%slots350773%_
                                                 (let ((_%h350761%_
                                                        _%slot-refs347484%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h350761%_)))
                                                (_%$slots350777%_
                                                 (map (lambda (_%id350775%_)
                                                        (let ((__tmp353643
                                                               (gensym _%id350775%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp353643)))
                                                      _%slots350773%_))
                                                (_%_350834%_
                                                 (for-each
                                                  (lambda (_%$%g350778350781%_
                                                           _%$%g350779350783%_)
                                                    (let* ((_%h350794%_
                                                            _%slot-refs347484%_)
                                                           (_%key350797%_
                                                            _%$%g350778350781%_)
                                                           (_%value350800%_
                                                            _%$%g350779350783%_)
                                                           (_%key350822%_
                                                            (let ((_%owner350814%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h350794%_)
                          (_%candidate350816%_ _%key350797%_))
                      _%candidate350816%_))
                   (_%value350832%_
                    (let ((_%owner350824%_ _%h350794%_)
                          (_%candidate350826%_ _%value350800%_))
                      _%candidate350826%_)))
              (##fast-call
               __hash-put!
               _%h350794%_
               _%key350822%_
               _%value350832%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%slots350773%_
                                                  _%$slots350777%_))
                                                (_%slots-bind350844%_
                                                 (map (lambda (_%$%g350836350839%_
                                                               _%$%g350837350841%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-slot-bind347394%_
                                                           _%$klass350657%_
                                                           _%$%g350836350839%_
                                                           _%$%g350837350841%_)))
                                                      _%slots350773%_
                                                      _%$slots350777%_))
                                                (_%specializer-lambda-expr350908%_
                                                 (let* ((_%$%g350846350860%_
                                                         (lambda (_%$%g350847350857%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g350847350857%_))))
                                                        (_%$%g350845350905%_
                                                         (lambda (_%$%g350847350863%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g350847350863%_))
                       (let ((_%$%e350850350865%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g350847350863%_))))
                         (let ((_%$%hd350851350868%_
                                (##car _%$%e350850350865%_))
                               (_%$%tl350852350870%_
                                (##cdr _%$%e350850350865%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl350852350870%_))
                               (let ((_%$%e350853350873%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl350852350870%_))))
                                 (let ((_%$%hd350854350876%_
                                        (##car _%$%e350853350873%_))
                                       (_%$%tl350855350878%_
                                        (##cdr _%$%e350853350873%_)))
                                   (let* ((_%self350895%_
                                           (list-ref
                                            _%$%hd350854350876%_
                                            _%self-index349967%_))
                                          (_%receiver350900%_
                                           (let ((_%$e350897%_
                                                  (gxc#apply-extract-receiver
                                                   (cons (let ()
                                                           (##fast-call
                                                            gx#datum->syntax__0
                                                            '#f
                                                            '%#begin))
                                                         _%$%tl350855350878%_))))
                                             (if _%$e350897%_
                                                 _%$e350897%_
                                                 _%self350895%_)))
                                          (_%body350902%_
                                           (let ()
                                             (declare (not safe))
                                             (_%specialize-body347487%_
                                              _%$%tl350855350878%_
                                              _%receiver350900%_
                                              _%$klass350657%_)))
                                          (__tmp353644
                                           (cons '%#lambda
                                                 (cons _%$%hd350854350876%_
                                                       _%body350902%_))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp353644
                                      _%$%hd350298350355%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g350846350860%_ _%$%g350847350863%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g350846350860%_ _%$%g350847350863%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g350845350905%_
                                                    _%$%hd350298350355%_)))
                                                (_%specializer-case-lambda-expr351042%_
                                                 (let* ((_%$%g350910350929%_
                                                         (lambda (_%$%g350911350926%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g350911350926%_))))
                                                        (_%$%g350909351039%_
                                                         (lambda (_%$%g350911350932%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g350911350932%_))
                       (let ((_%$%e350913350934%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g350911350932%_))))
                         (let ((_%$%hd350914350937%_
                                (##car _%$%e350913350934%_))
                               (_%$%tl350915350939%_
                                (##cdr _%$%e350913350934%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl350915350939%_))
                               (let ((_g353645_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice
                                         _%$%tl350915350939%_
                                         '0))))
                                 (begin
                                   #!void
                                   (let ((_%$%target350916350942%_
                                          (##values-ref _g353645_ 0))
                                         (_%$%tl350918350944%_
                                          (##values-ref _g353645_ 1)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl350918350944%_))
                                         (letrec ((_%$%loop350919350947%_
                                                   (lambda (_%$%hd350917350950%_
                                                            _%$%clause350923350952%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd350917350950%_))
                                                         (let ((_%$%e350920350954%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd350917350950%_))))
                   (let ((_%$%lp-hd350921350957%_ (##car _%$%e350920350954%_))
                         (_%$%lp-tl350922350959%_ (##cdr _%$%e350920350954%_)))
                     (let ((__tmp353646
                            (cons _%$%lp-hd350921350957%_
                                  _%$%clause350923350952%_)))
                       (declare (not safe))
                       (_%$%loop350919350947%_
                        _%$%lp-tl350922350959%_
                        __tmp353646))))
                 (let* ((_%$%clause350924350962%_
                         (reverse _%$%clause350923350952%_))
                        (_%clauses351037%_
                         (map (lambda (_%clause350978%_)
                                (let* ((_%$%g350980350991%_
                                        (lambda (_%$%g350981350988%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g350981350988%_))))
                                       (_%$%g350979351027%_
                                        (lambda (_%$%g350981350994%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%g350981350994%_))
                                              (let ((_%$%e350984350996%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g350981350994%_))))
                                                (let ((_%$%hd350985350999%_
                                                       (##car _%$%e350984350996%_))
                                                      (_%$%tl350986351001%_
                                                       (##cdr _%$%e350984350996%_)))
                                                  (let* ((_%self351017%_
                                                          (list-ref
                                                           _%$%hd350985350999%_
                                                           _%self-index349967%_))
                                                         (_%receiver351022%_
                                                          (let ((_%$e351019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#apply-extract-receiver
                          (cons (let ()
                                  (##fast-call
                                   gx#datum->syntax__0
                                   '#f
                                   '%#begin))
                                _%$%tl350986351001%_))))
                    (if _%$e351019%_ _%$e351019%_ _%self351017%_)))
                 (_%body351024%_
                  (let ()
                    (declare (not safe))
                    (_%specialize-body347487%_
                     _%$%tl350986351001%_
                     _%receiver351022%_
                     _%$klass350657%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd350985350999%_
                                                          _%body351024%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g350980350991%_
                                                 _%$%g350981350994%_))))))
                                  (declare (not safe))
                                  (_%$%g350979351027%_ _%clause350978%_)))
                              (let ((__tmp353647
                                     (lambda (_%$%g351029351032%_
                                              _%$%g351030351034%_)
                                       (cons _%$%g351029351032%_
                                             _%$%g351030351034%_))))
                                (##fast-call
                                 foldr__0
                                 __tmp353647
                                 '()
                                 _%$%clause350924350962%_))))
                        (__tmp353648 (cons '%#case-lambda _%clauses351037%_)))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp353648
                    _%$%hd350301350363%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop350919350947%_
                                              _%$%target350916350942%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g350910350929%_
                                            _%$%g350911350932%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g350910350929%_ _%$%g350911350932%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g350910350929%_ _%$%g350911350932%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g350909351039%_
                                                    _%$%hd350301350363%_)))
                                                (_%specializer-impl351044%_
                                                 (let ((__tmp353649
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd349515349588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons (cons '%#let-values
                                                    (cons (cons (cons (cons _%$%hd349533349636%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '())
                              (cons (let ((__tmp353650
                                           (cons '%#let-values
                                                 (cons (cons (cons (cons _%$%hd350295350347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons _%specializer-lambda-expr350908%_ '()))
                     '())
               (cons _%specializer-case-lambda-expr351042%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%wrap-rich-lambda347392%_ __tmp353650))
                                    '()))
                        '())
                  (cons _%$%hd349539349652%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())
                            (cons _%$%hd349542349660%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp353649
                                                    _%stx347389%_)))
                                                (_%specializer-impl351046%_
                                                 (let ((__tmp353651
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%wrap-rich-lambda347392%_
                                                           _%specializer-impl351044%_))))
                                                   (declare (not safe))
                                                   (_%generate-specializer-impl347488%_
                                                    _%$klass350657%_
                                                    _%$method-table350659%_
                                                    _%methods-bind350753%_
                                                    _%slots-bind350844%_
                                                    __tmp353651))))
                                           (let ((__tmp353653
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g347401347463%_)))
                                                 (__tmp353652
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%specializer-id350655%_))))
                                             (declare (not safe))
                                             (gxc#verbose
                                              '"generate method specializer "
                                              __tmp353653
                                              '" => "
                                              __tmp353652))
                                           (let ()
                                             (declare (not safe))
                                             (_%generate-specializer-def347395%_
                                              _%$%g347401347463%_
                                              _%specializer-id350655%_
                                              _%specializer-impl351046%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g350277350307%_
                                      _%$%g350278350310%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g350277350307%_ _%$%g350278350310%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g350277350307%_ _%$%g350278350310%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g350277350307%_ _%$%g350278350310%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g350277350307%_
                                                      _%$%g350278350310%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g350277350307%_
                                                  _%$%g350278350310%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g350277350307%_
                                          _%$%g350278350310%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g350277350307%_ _%$%g350278350310%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g350277350307%_ _%$%g350278350310%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g350277350307%_ _%$%g350278350310%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g350277350307%_
                                                  _%$%g350278350310%_))))))
                                   (declare (not safe))
                                   (_%$%g350276351049%_ _%rich-main349969%_))
                                 _%stx347389%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g349709349771%_ _%$%g349710349774%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop349758349893%_
                                              _%$%target349755349880%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g349709349771%_
                                            _%$%g349710349774%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g349709349771%_
                                    _%$%g349710349774%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g349709349771%_ _%$%g349710349774%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g349709349771%_ _%$%g349710349774%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g349709349771%_ _%$%g349710349774%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g349709349771%_
                                                  _%$%g349710349774%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g349709349771%_
                                              _%$%g349710349774%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g349709349771%_
                                          _%$%g349710349774%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g349709349771%_ _%$%g349710349774%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g349709349771%_ _%$%g349710349774%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g349709349771%_ _%$%g349710349774%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g349709349771%_
                                                      _%$%g349710349774%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g349709349771%_
                                                  _%$%g349710349774%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g349709349771%_
                                              _%$%g349710349774%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g349709349771%_
                                      _%$%g349710349774%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g349709349771%_ _%$%g349710349774%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g349709349771%_ _%$%g349710349774%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g349709349771%_ _%$%g349710349774%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g349709349771%_
                                                      _%$%g349710349774%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g349709349771%_
                                                  _%$%g349710349774%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g349709349771%_
                                          _%$%g349710349774%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g349709349771%_ _%$%g349710349774%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g349709349771%_ _%$%g349710349774%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g349709349771%_ _%$%g349710349774%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g349709349771%_ _%$%g349710349774%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g349709349771%_
                                                  _%$%g349710349774%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g349709349771%_
                                          _%$%g349710349774%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g349709349771%_
                                      _%$%g349710349774%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g349709349771%_ _%$%g349710349774%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g349709349771%_ _%$%g349710349774%_)))))
                (__tmp353654
                 (let ()
                   (##fast-call gxc#keyword-entry-body _%$%hd349539349652%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g349708351053%_
                                                    __tmp353654))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g349495349548%_
                                                    _%$%g349496349551%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g349495349548%_
                                            _%$%g349496349551%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g349495349548%_
                                        _%$%g349496349551%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g349495349548%_ _%$%g349496349551%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g349495349548%_ _%$%g349496349551%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g349495349548%_ _%$%g349496349551%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g349495349548%_ _%$%g349496349551%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g349495349548%_
                                                        _%$%g349496349551%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g349495349548%_
                                                _%$%g349496349551%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g349495349548%_
                                            _%$%g349496349551%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g349495349548%_
                                    _%$%g349496349551%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g349495349548%_ _%$%g349496349551%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g349495349548%_ _%$%g349496349551%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g349495349548%_
                                                    _%$%g349496349551%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g349495349548%_
                                                _%$%g349496349551%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g349495349548%_
                                            _%$%g349496349551%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g349495349548%_
                                    _%$%g349496349551%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g349495349548%_ _%$%g349496349551%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g349495349548%_ _%$%g349496349551%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g349495349548%_
                                                        _%$%g349496349551%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g349495349548%_
                                                _%$%g349496349551%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g349495349548%_
                                        _%$%g349496349551%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g349495349548%_ _%$%g349496349551%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g349495349548%_ _%$%g349496349551%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g349495349548%_ _%$%g349496349551%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g349495349548%_
                                                        _%$%g349496349551%_))))))
                                         (declare (not safe))
                                         (_%$%g349494351056%_
                                          _%rich-body347482%_))
                                       _%stx347389%_))))))))
                (_%__kont352283352284%_ (lambda () _%stx347389%_)))
            (let ((_%__match352312352313%_
                   (lambda (_%$%e347402347430%_
                            _%$%hd347403347433%_
                            _%$%tl347404347435%_
                            _%$%e347405347438%_
                            _%$%hd347406347441%_
                            _%$%tl347407347443%_
                            _%$%e347408347446%_
                            _%$%hd347409347449%_
                            _%$%tl347410347451%_
                            _%$%e347411347454%_
                            _%$%hd347412347457%_
                            _%$%tl347413347459%_)
                     (let ((_%$%g347400347462%_ _%$%hd347412347457%_)
                           (_%$%g347401347463%_ _%$%hd347409347449%_))
                       (if (let ((__tmp353655
                                  (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%$%g347401347463%_))))
                             (##fast-call
                              gxc#optimizer-top-level-method?
                              __tmp353655))
                           (_%__kont352281352282%_
                            _%$%g347400347462%_
                            _%$%g347401347463%_)
                           (_%__kont352283352284%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx352279352280%_))
                  (let ((_%$%e347402347430%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx352279352280%_))))
                    (let ((_%$%tl347404347435%_ (##cdr _%$%e347402347430%_))
                          (_%$%hd347403347433%_ (##car _%$%e347402347430%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl347404347435%_))
                          (let ((_%$%e347405347438%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl347404347435%_))))
                            (let ((_%$%tl347407347443%_
                                   (##cdr _%$%e347405347438%_))
                                  (_%$%hd347406347441%_
                                   (##car _%$%e347405347438%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd347406347441%_))
                                  (let ((_%$%e347408347446%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd347406347441%_))))
                                    (let ((_%$%tl347410347451%_
                                           (##cdr _%$%e347408347446%_))
                                          (_%$%hd347409347449%_
                                           (##car _%$%e347408347446%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl347410347451%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl347407347443%_))
                                              (let ((_%$%e347411347454%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl347407347443%_))))
                                                (let ((_%$%tl347413347459%_
                                                       (##cdr _%$%e347411347454%_))
                                                      (_%$%hd347412347457%_
                                                       (##car _%$%e347411347454%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl347413347459%_))
                                                      (_%__match352312352313%_
                                                       _%$%e347402347430%_
                                                       _%$%hd347403347433%_
                                                       _%$%tl347404347435%_
                                                       _%$%e347405347438%_
                                                       _%$%hd347406347441%_
                                                       _%$%tl347407347443%_
                                                       _%$%e347408347446%_
                                                       _%$%hd347409347449%_
                                                       _%$%tl347410347451%_
                                                       _%$%e347411347454%_
                                                       _%$%hd347412347457%_
                                                       _%$%tl347413347459%_)
                                                      (_%__kont352283352284%_))))
                                              (_%__kont352283352284%_))
                                          (_%__kont352283352284%_))))
                                  (_%__kont352283352284%_))))
                          (_%__kont352283352284%_))))
                  (_%__kont352283352284%_))))))))
  (define gxc#extract-receiver-begin-annotation%
    (lambda (_%self347241%_ _%stx347242%_)
      (let* ((_%__stx352315352316%_ _%stx347242%_)
             (_%$%g347245347278%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx352315352316%_)))))
        (let ((_%__kont352317352318%_
               (lambda (_%$%g347247347368%_) _%$%g347247347368%_))
              (_%__kont352319352320%_
               (lambda (_%$%g347263347307%_ _%$%g347264347308%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self347241%_
                    _%$%g347263347307%_)))))
          (let ((_%__match352370352371%_
                 (lambda (_%$%e347265347283%_
                          _%$%hd347266347286%_
                          _%$%tl347267347288%_
                          _%$%e347268347291%_
                          _%$%hd347269347294%_
                          _%$%tl347270347296%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl347270347296%_))
                       (let ((_%$%e347271347299%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl347270347296%_))))
                         (let ((_%$%tl347273347304%_
                                (##cdr _%$%e347271347299%_))
                               (_%$%hd347272347302%_
                                (##car _%$%e347271347299%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl347273347304%_))
                               (_%__kont352319352320%_
                                _%$%hd347272347302%_
                                _%$%hd347269347294%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g347245347278%_)))))
                       (let () (declare (not safe)) (_%$%g347245347278%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx352315352316%_))
                (let ((_%$%e347248347328%_
                       (let () (##fast-call gx#stx-e _%__stx352315352316%_))))
                  (let ((_%$%tl347250347333%_ (##cdr _%$%e347248347328%_))
                        (_%$%hd347249347331%_ (##car _%$%e347248347328%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl347250347333%_))
                        (let ((_%$%e347251347336%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl347250347333%_))))
                          (let ((_%$%tl347253347341%_
                                 (##cdr _%$%e347251347336%_))
                                (_%$%hd347252347339%_
                                 (##car _%$%e347251347336%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd347252347339%_))
                                (let ((_%$%e347254347344%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd347252347339%_))))
                                  (let ((_%$%tl347256347349%_
                                         (##cdr _%$%e347254347344%_))
                                        (_%$%hd347255347347%_
                                         (##car _%$%e347254347344%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd347255347347%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@receiver
                                               _%$%hd347255347347%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl347256347349%_))
                                                (let ((_%$%e347257347352%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl347256347349%_))))
                                                  (let ((_%$%tl347259347357%_
                                                         (##cdr _%$%e347257347352%_))
                                                        (_%$%hd347258347355%_
                                                         (##car _%$%e347257347352%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl347259347357%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl347253347341%_))
                                                            (let ((_%$%e347260347360%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl347253347341%_))))
                      (let ((_%$%tl347262347365%_ (##cdr _%$%e347260347360%_))
                            (_%$%hd347261347363%_ (##car _%$%e347260347360%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl347262347365%_))
                            (_%__kont352317352318%_ _%$%hd347258347355%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g347245347278%_)))))
                    (let () (declare (not safe)) (_%$%g347245347278%_)))
                (_%__match352370352371%_
                 _%$%e347248347328%_
                 _%$%hd347249347331%_
                 _%$%tl347250347333%_
                 _%$%e347251347336%_
                 _%$%hd347252347339%_
                 _%$%tl347253347341%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match352370352371%_
                                                 _%$%e347248347328%_
                                                 _%$%hd347249347331%_
                                                 _%$%tl347250347333%_
                                                 _%$%e347251347336%_
                                                 _%$%hd347252347339%_
                                                 _%$%tl347253347341%_))
                                            (_%__match352370352371%_
                                             _%$%e347248347328%_
                                             _%$%hd347249347331%_
                                             _%$%tl347250347333%_
                                             _%$%e347251347336%_
                                             _%$%hd347252347339%_
                                             _%$%tl347253347341%_))
                                        (_%__match352370352371%_
                                         _%$%e347248347328%_
                                         _%$%hd347249347331%_
                                         _%$%tl347250347333%_
                                         _%$%e347251347336%_
                                         _%$%hd347252347339%_
                                         _%$%tl347253347341%_))))
                                (_%__match352370352371%_
                                 _%$%e347248347328%_
                                 _%$%hd347249347331%_
                                 _%$%tl347250347333%_
                                 _%$%e347251347336%_
                                 _%$%hd347252347339%_
                                 _%$%tl347253347341%_))))
                        (let () (declare (not safe)) (_%$%g347245347278%_)))))
                (let () (declare (not safe)) (_%$%g347245347278%_))))))))
  (define gxc#extract-receiver-if%
    (lambda (_%self347157%_ _%stx347158%_)
      (let* ((_%$%g347160347181%_
              (lambda (_%$%g347161347178%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g347161347178%_))))
             (_%$%g347159347238%_
              (lambda (_%$%g347161347184%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g347161347184%_))
                    (let ((_%$%e347165347186%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g347161347184%_))))
                      (let ((_%$%hd347166347189%_ (##car _%$%e347165347186%_))
                            (_%$%tl347167347191%_ (##cdr _%$%e347165347186%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl347167347191%_))
                            (let ((_%$%e347168347194%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl347167347191%_))))
                              (let ((_%$%hd347169347197%_
                                     (##car _%$%e347168347194%_))
                                    (_%$%tl347170347199%_
                                     (##cdr _%$%e347168347194%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl347170347199%_))
                                    (let ((_%$%e347171347202%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl347170347199%_))))
                                      (let ((_%$%hd347172347205%_
                                             (##car _%$%e347171347202%_))
                                            (_%$%tl347173347207%_
                                             (##cdr _%$%e347171347202%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl347173347207%_))
                                            (let ((_%$%e347174347210%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl347173347207%_))))
                                              (let ((_%$%hd347175347213%_
                                                     (##car _%$%e347174347210%_))
                                                    (_%$%tl347176347215%_
                                                     (##cdr _%$%e347174347210%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl347176347215%_))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self347157%_
                                                       _%$%hd347172347205%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g347160347181%_
                                                       _%$%g347161347184%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g347160347181%_
                                               _%$%g347161347184%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g347160347181%_
                                       _%$%g347161347184%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g347160347181%_ _%$%g347161347184%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g347160347181%_ _%$%g347161347184%_))))))
        (declare (not safe))
        (_%$%g347159347238%_ _%stx347158%_))))
  (define gxc#__collect-object-refs-call%
    (lambda (_%self345819%_ _%stx345820%_)
      (let* ((_%self345829%_ _%self345819%_)
             (_%__stx352381352382%_ _%stx345820%_)
             (_%$%g345847346069%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx352381352382%_)))))
        (let ((_%__kont352383352384%_
               (lambda (_%$%g345849347060%_
                        _%$%g345850347061%_
                        _%$%g345851347062%_
                        _%$%g345852347063%_)
                 (let* ((_%h347103%_
                         (##unchecked-structure-ref _%self345829%_ '2 '#f '#f))
                        (_%key347106%_
                         (let () (##fast-call gx#stx-e _%$%g345850347061%_)))
                        (_%value347109%_ '#t)
                        (_%key347131%_
                         (let ((_%owner347123%_ _%h347103%_)
                               (_%candidate347125%_ _%key347106%_))
                           _%candidate347125%_))
                        (_%value347141%_
                         (let ((_%owner347133%_ _%h347103%_)
                               (_%candidate347135%_ _%value347109%_))
                           _%candidate347135%_)))
                   (##fast-call
                    __hash-put!
                    _%h347103%_
                    _%key347131%_
                    _%value347141%_))
                 (for-each
                  (lambda (_%$%g347142347144%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self345829%_
                       _%$%g347142347144%_)))
                  (let ((__tmp353656
                         (lambda (_%$%g347146347149%_ _%$%g347147347151%_)
                           (cons _%$%g347146347149%_ _%$%g347147347151%_))))
                    (##fast-call
                     foldr__0
                     __tmp353656
                     '()
                     _%$%g345849347060%_)))))
              (_%__kont352387352388%_
               (lambda (_%$%g345892346851%_
                        _%$%g345893346852%_
                        _%$%g345894346853%_
                        _%$%g345895346854%_
                        _%$%g345896346855%_)
                 (let* ((_%h346902%_
                         (##unchecked-structure-ref _%self345829%_ '2 '#f '#f))
                        (_%key346905%_
                         (let () (##fast-call gx#stx-e _%$%g345893346852%_)))
                        (_%value346908%_ '#t)
                        (_%key346930%_
                         (let ((_%owner346922%_ _%h346902%_)
                               (_%candidate346924%_ _%key346905%_))
                           _%candidate346924%_))
                        (_%value346940%_
                         (let ((_%owner346932%_ _%h346902%_)
                               (_%candidate346934%_ _%value346908%_))
                           _%candidate346934%_)))
                   (##fast-call
                    __hash-put!
                    _%h346902%_
                    _%key346930%_
                    _%value346940%_))
                 (for-each
                  (lambda (_%$%g346941346943%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self345829%_
                       _%$%g346941346943%_)))
                  (let ((__tmp353657
                         (lambda (_%$%g346945346948%_ _%$%g346946346950%_)
                           (cons _%$%g346945346948%_ _%$%g346946346950%_))))
                    (##fast-call
                     foldr__0
                     __tmp353657
                     '()
                     _%$%g345892346851%_)))))
              (_%__kont352391352392%_
               (lambda (_%$%g345945346640%_
                        _%$%g345946346641%_
                        _%$%g345947346642%_)
                 (let* ((_%h346680%_
                         (##unchecked-structure-ref _%self345829%_ '3 '#f '#f))
                        (_%key346683%_
                         (let () (##fast-call gx#stx-e _%$%g345945346640%_)))
                        (_%value346686%_ '#t)
                        (_%key346708%_
                         (let ((_%owner346700%_ _%h346680%_)
                               (_%candidate346702%_ _%key346683%_))
                           _%candidate346702%_))
                        (_%value346718%_
                         (let ((_%owner346710%_ _%h346680%_)
                               (_%candidate346712%_ _%value346686%_))
                           _%candidate346712%_)))
                   (##fast-call
                    __hash-put!
                    _%h346680%_
                    _%key346708%_
                    _%value346718%_))))
              (_%__kont352393352394%_
               (lambda (_%$%g345978346471%_
                        _%$%g345979346472%_
                        _%$%g345980346473%_
                        _%$%g345981346474%_)
                 (let* ((_%h346515%_
                         (##unchecked-structure-ref _%self345829%_ '3 '#f '#f))
                        (_%key346518%_
                         (let () (##fast-call gx#stx-e _%$%g345979346472%_)))
                        (_%value346521%_ '#t)
                        (_%key346543%_
                         (let ((_%owner346535%_ _%h346515%_)
                               (_%candidate346537%_ _%key346518%_))
                           _%candidate346537%_))
                        (_%value346553%_
                         (let ((_%owner346545%_ _%h346515%_)
                               (_%candidate346547%_ _%value346521%_))
                           _%candidate346547%_)))
                   (##fast-call
                    __hash-put!
                    _%h346515%_
                    _%key346543%_
                    _%value346553%_))
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self345829%_
                    _%$%g345978346471%_))))
              (_%__kont352395352396%_
               (lambda (_%$%g346015346295%_ _%$%g346016346296%_)
                 (let* ((_%accessor346318%_
                         (let ((__tmp353658
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g346016346296%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp353658)))
                        (_%klass346320%_
                         (let ((__tmp353659
                                (##structure-ref
                                 _%accessor346318%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx345820%_
                            __tmp353659)))
                        (_%slot346325%_
                         (##structure-ref
                          _%accessor346318%_
                          '3
                          gxc#!accessor::t
                          '#f)))
                   (if (if (##structure-ref
                            _%accessor346318%_
                            '4
                            gxc#!accessor::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass346320%_
                                  _%slot346325%_))
                               (##unchecked-structure-ref
                                _%klass346320%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h346338%_
                               (##unchecked-structure-ref
                                _%self345829%_
                                '3
                                '#f
                                '#f))
                              (_%key346341%_
                               (##structure-ref
                                _%accessor346318%_
                                '3
                                gxc#!accessor::t
                                '#f))
                              (_%value346344%_ '#t)
                              (_%key346366%_
                               (let ((_%owner346358%_ _%h346338%_)
                                     (_%candidate346360%_ _%key346341%_))
                                 _%candidate346360%_))
                              (_%value346376%_
                               (let ((_%owner346368%_ _%h346338%_)
                                     (_%candidate346370%_ _%value346344%_))
                                 _%candidate346370%_)))
                         (##fast-call
                          __hash-put!
                          _%h346338%_
                          _%key346366%_
                          _%value346376%_))))))
              (_%__kont352397352398%_
               (lambda (_%$%g346038346145%_
                        _%$%g346039346146%_
                        _%$%g346040346147%_)
                 (let* ((_%mutator346174%_
                         (let ((__tmp353660
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g346040346147%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp353660)))
                        (_%klass346176%_
                         (let ((__tmp353661
                                (##structure-ref
                                 _%mutator346174%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx345820%_
                            __tmp353661)))
                        (_%slot346181%_
                         (##structure-ref
                          _%mutator346174%_
                          '3
                          gxc#!mutator::t
                          '#f)))
                   (if (if (##structure-ref
                            _%mutator346174%_
                            '4
                            gxc#!mutator::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass346176%_
                                  _%slot346181%_))
                               (##unchecked-structure-ref
                                _%klass346176%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h346194%_
                               (##unchecked-structure-ref
                                _%self345829%_
                                '3
                                '#f
                                '#f))
                              (_%key346197%_ _%slot346181%_)
                              (_%value346200%_ '#t)
                              (_%key346222%_
                               (let ((_%owner346214%_ _%h346194%_)
                                     (_%candidate346216%_ _%key346197%_))
                                 _%candidate346216%_))
                              (_%value346232%_
                               (let ((_%owner346224%_ _%h346194%_)
                                     (_%candidate346226%_ _%value346200%_))
                                 _%candidate346226%_)))
                         (##fast-call
                          __hash-put!
                          _%h346194%_
                          _%key346222%_
                          _%value346232%_)))
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self345829%_
                      _%$%g346038346145%_)))))
              (_%__kont352399352400%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-operands
                    _%self345829%_
                    _%stx345820%_)))))
          (let* ((_%__match352880352881%_
                  (lambda (_%$%e346041346081%_
                           _%$%hd346042346084%_
                           _%$%tl346043346086%_
                           _%$%e346044346089%_
                           _%$%hd346045346092%_
                           _%$%tl346046346094%_
                           _%$%e346047346097%_
                           _%$%hd346048346100%_
                           _%$%tl346049346102%_
                           _%$%e346050346105%_
                           _%$%hd346051346108%_
                           _%$%tl346052346110%_
                           _%$%e346053346113%_
                           _%$%hd346054346116%_
                           _%$%tl346055346118%_
                           _%$%e346056346121%_
                           _%$%hd346057346124%_
                           _%$%tl346058346126%_
                           _%$%e346059346129%_
                           _%$%hd346060346132%_
                           _%$%tl346061346134%_
                           _%$%e346062346137%_
                           _%$%hd346063346140%_
                           _%$%tl346064346142%_)
                    (let ((_%$%g346038346145%_ _%$%hd346063346140%_)
                          (_%$%g346039346146%_ _%$%hd346060346132%_)
                          (_%$%g346040346147%_ _%$%hd346051346108%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp353662
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g346040346147%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp353662))
                                'gxc#!mutator::t)
                               (let ((__tmp353663
                                      (##unchecked-structure-ref
                                       _%self345829%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g346039346146%_
                                  __tmp353663)))
                          (_%__kont352397352398%_
                           _%$%g346038346145%_
                           _%$%g346039346146%_
                           _%$%g346040346147%_)
                          (_%__kont352399352400%_)))))
                 (_%__match352878352879%_
                  (lambda (_%$%e346041346081%_
                           _%$%hd346042346084%_
                           _%$%tl346043346086%_
                           _%$%e346044346089%_
                           _%$%hd346045346092%_
                           _%$%tl346046346094%_
                           _%$%e346047346097%_
                           _%$%hd346048346100%_
                           _%$%tl346049346102%_
                           _%$%e346050346105%_
                           _%$%hd346051346108%_
                           _%$%tl346052346110%_
                           _%$%e346053346113%_
                           _%$%hd346054346116%_
                           _%$%tl346055346118%_
                           _%$%e346056346121%_
                           _%$%hd346057346124%_
                           _%$%tl346058346126%_
                           _%$%e346059346129%_
                           _%$%hd346060346132%_
                           _%$%tl346061346134%_
                           _%$%e346062346137%_
                           _%$%hd346063346140%_
                           _%$%tl346064346142%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl346064346142%_))
                        (_%__match352880352881%_
                         _%$%e346041346081%_
                         _%$%hd346042346084%_
                         _%$%tl346043346086%_
                         _%$%e346044346089%_
                         _%$%hd346045346092%_
                         _%$%tl346046346094%_
                         _%$%e346047346097%_
                         _%$%hd346048346100%_
                         _%$%tl346049346102%_
                         _%$%e346050346105%_
                         _%$%hd346051346108%_
                         _%$%tl346052346110%_
                         _%$%e346053346113%_
                         _%$%hd346054346116%_
                         _%$%tl346055346118%_
                         _%$%e346056346121%_
                         _%$%hd346057346124%_
                         _%$%tl346058346126%_
                         _%$%e346059346129%_
                         _%$%hd346060346132%_
                         _%$%tl346061346134%_
                         _%$%e346062346137%_
                         _%$%hd346063346140%_
                         _%$%tl346064346142%_)
                        (_%__kont352399352400%_))))
                 (_%__match352872352873%_
                  (lambda (_%$%e346041346081%_
                           _%$%hd346042346084%_
                           _%$%tl346043346086%_
                           _%$%e346044346089%_
                           _%$%hd346045346092%_
                           _%$%tl346046346094%_
                           _%$%e346047346097%_
                           _%$%hd346048346100%_
                           _%$%tl346049346102%_
                           _%$%e346050346105%_
                           _%$%hd346051346108%_
                           _%$%tl346052346110%_
                           _%$%e346053346113%_
                           _%$%hd346054346116%_
                           _%$%tl346055346118%_
                           _%$%e346056346121%_
                           _%$%hd346057346124%_
                           _%$%tl346058346126%_
                           _%$%e346059346129%_
                           _%$%hd346060346132%_
                           _%$%tl346061346134%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl346055346118%_))
                        (let ((_%$%e346062346137%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl346055346118%_))))
                          (let ((_%$%tl346064346142%_
                                 (##cdr _%$%e346062346137%_))
                                (_%$%hd346063346140%_
                                 (##car _%$%e346062346137%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl346064346142%_))
                                (_%__match352880352881%_
                                 _%$%e346041346081%_
                                 _%$%hd346042346084%_
                                 _%$%tl346043346086%_
                                 _%$%e346044346089%_
                                 _%$%hd346045346092%_
                                 _%$%tl346046346094%_
                                 _%$%e346047346097%_
                                 _%$%hd346048346100%_
                                 _%$%tl346049346102%_
                                 _%$%e346050346105%_
                                 _%$%hd346051346108%_
                                 _%$%tl346052346110%_
                                 _%$%e346053346113%_
                                 _%$%hd346054346116%_
                                 _%$%tl346055346118%_
                                 _%$%e346056346121%_
                                 _%$%hd346057346124%_
                                 _%$%tl346058346126%_
                                 _%$%e346059346129%_
                                 _%$%hd346060346132%_
                                 _%$%tl346061346134%_
                                 _%$%e346062346137%_
                                 _%$%hd346063346140%_
                                 _%$%tl346064346142%_)
                                (_%__kont352399352400%_))))
                        (_%__kont352399352400%_))))
                 (_%__match352818352819%_
                  (lambda (_%$%e346017346239%_
                           _%$%hd346018346242%_
                           _%$%tl346019346244%_
                           _%$%e346020346247%_
                           _%$%hd346021346250%_
                           _%$%tl346022346252%_
                           _%$%e346023346255%_
                           _%$%hd346024346258%_
                           _%$%tl346025346260%_
                           _%$%e346026346263%_
                           _%$%hd346027346266%_
                           _%$%tl346028346268%_
                           _%$%e346029346271%_
                           _%$%hd346030346274%_
                           _%$%tl346031346276%_
                           _%$%e346032346279%_
                           _%$%hd346033346282%_
                           _%$%tl346034346284%_
                           _%$%e346035346287%_
                           _%$%hd346036346290%_
                           _%$%tl346037346292%_)
                    (let ((_%$%g346015346295%_ _%$%hd346036346290%_)
                          (_%$%g346016346296%_ _%$%hd346027346266%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp353664
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g346016346296%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp353664))
                                'gxc#!accessor::t)
                               (let ((__tmp353665
                                      (##unchecked-structure-ref
                                       _%self345829%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g346015346295%_
                                  __tmp353665)))
                          (_%__kont352395352396%_
                           _%$%g346015346295%_
                           _%$%g346016346296%_)
                          (_%__kont352399352400%_)))))
                 (_%__match352816352817%_
                  (lambda (_%$%e346017346239%_
                           _%$%hd346018346242%_
                           _%$%tl346019346244%_
                           _%$%e346020346247%_
                           _%$%hd346021346250%_
                           _%$%tl346022346252%_
                           _%$%e346023346255%_
                           _%$%hd346024346258%_
                           _%$%tl346025346260%_
                           _%$%e346026346263%_
                           _%$%hd346027346266%_
                           _%$%tl346028346268%_
                           _%$%e346029346271%_
                           _%$%hd346030346274%_
                           _%$%tl346031346276%_
                           _%$%e346032346279%_
                           _%$%hd346033346282%_
                           _%$%tl346034346284%_
                           _%$%e346035346287%_
                           _%$%hd346036346290%_
                           _%$%tl346037346292%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl346031346276%_))
                        (_%__match352818352819%_
                         _%$%e346017346239%_
                         _%$%hd346018346242%_
                         _%$%tl346019346244%_
                         _%$%e346020346247%_
                         _%$%hd346021346250%_
                         _%$%tl346022346252%_
                         _%$%e346023346255%_
                         _%$%hd346024346258%_
                         _%$%tl346025346260%_
                         _%$%e346026346263%_
                         _%$%hd346027346266%_
                         _%$%tl346028346268%_
                         _%$%e346029346271%_
                         _%$%hd346030346274%_
                         _%$%tl346031346276%_
                         _%$%e346032346279%_
                         _%$%hd346033346282%_
                         _%$%tl346034346284%_
                         _%$%e346035346287%_
                         _%$%hd346036346290%_
                         _%$%tl346037346292%_)
                        (_%__match352872352873%_
                         _%$%e346017346239%_
                         _%$%hd346018346242%_
                         _%$%tl346019346244%_
                         _%$%e346020346247%_
                         _%$%hd346021346250%_
                         _%$%tl346022346252%_
                         _%$%e346023346255%_
                         _%$%hd346024346258%_
                         _%$%tl346025346260%_
                         _%$%e346026346263%_
                         _%$%hd346027346266%_
                         _%$%tl346028346268%_
                         _%$%e346029346271%_
                         _%$%hd346030346274%_
                         _%$%tl346031346276%_
                         _%$%e346032346279%_
                         _%$%hd346033346282%_
                         _%$%tl346034346284%_
                         _%$%e346035346287%_
                         _%$%hd346036346290%_
                         _%$%tl346037346292%_))))
                 (_%__match352762352763%_
                  (lambda (_%$%e345982346383%_
                           _%$%hd345983346386%_
                           _%$%tl345984346388%_
                           _%$%e345985346391%_
                           _%$%hd345986346394%_
                           _%$%tl345987346396%_
                           _%$%e345988346399%_
                           _%$%hd345989346402%_
                           _%$%tl345990346404%_
                           _%$%e345991346407%_
                           _%$%hd345992346410%_
                           _%$%tl345993346412%_
                           _%$%e345994346415%_
                           _%$%hd345995346418%_
                           _%$%tl345996346420%_
                           _%$%e345997346423%_
                           _%$%hd345998346426%_
                           _%$%tl345999346428%_
                           _%$%e346000346431%_
                           _%$%hd346001346434%_
                           _%$%tl346002346436%_
                           _%$%e346003346439%_
                           _%$%hd346004346442%_
                           _%$%tl346005346444%_
                           _%$%e346006346447%_
                           _%$%hd346007346450%_
                           _%$%tl346008346452%_
                           _%$%e346009346455%_
                           _%$%hd346010346458%_
                           _%$%tl346011346460%_
                           _%$%e346012346463%_
                           _%$%hd346013346466%_
                           _%$%tl346014346468%_)
                    (let ((_%$%g345978346471%_ _%$%hd346013346466%_)
                          (_%$%g345979346472%_ _%$%hd346010346458%_)
                          (_%$%g345980346473%_ _%$%hd346001346434%_)
                          (_%$%g345981346474%_ _%$%hd345992346410%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g345981346474%_
                                      'slot-set!))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g345981346474%_
                                      'unchecked-slot-set!)))
                               (let ((__tmp353666
                                      (##unchecked-structure-ref
                                       _%self345829%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g345980346473%_
                                  __tmp353666)))
                          (_%__kont352393352394%_
                           _%$%g345978346471%_
                           _%$%g345979346472%_
                           _%$%g345980346473%_
                           _%$%g345981346474%_)
                          (_%__kont352399352400%_)))))
                 (_%__match352754352755%_
                  (lambda (_%$%e345982346383%_
                           _%$%hd345983346386%_
                           _%$%tl345984346388%_
                           _%$%e345985346391%_
                           _%$%hd345986346394%_
                           _%$%tl345987346396%_
                           _%$%e345988346399%_
                           _%$%hd345989346402%_
                           _%$%tl345990346404%_
                           _%$%e345991346407%_
                           _%$%hd345992346410%_
                           _%$%tl345993346412%_
                           _%$%e345994346415%_
                           _%$%hd345995346418%_
                           _%$%tl345996346420%_
                           _%$%e345997346423%_
                           _%$%hd345998346426%_
                           _%$%tl345999346428%_
                           _%$%e346000346431%_
                           _%$%hd346001346434%_
                           _%$%tl346002346436%_
                           _%$%e346003346439%_
                           _%$%hd346004346442%_
                           _%$%tl346005346444%_
                           _%$%e346006346447%_
                           _%$%hd346007346450%_
                           _%$%tl346008346452%_
                           _%$%e346009346455%_
                           _%$%hd346010346458%_
                           _%$%tl346011346460%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl346005346444%_))
                        (let ((_%$%e346012346463%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl346005346444%_))))
                          (let ((_%$%tl346014346468%_
                                 (##cdr _%$%e346012346463%_))
                                (_%$%hd346013346466%_
                                 (##car _%$%e346012346463%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl346014346468%_))
                                (_%__match352762352763%_
                                 _%$%e345982346383%_
                                 _%$%hd345983346386%_
                                 _%$%tl345984346388%_
                                 _%$%e345985346391%_
                                 _%$%hd345986346394%_
                                 _%$%tl345987346396%_
                                 _%$%e345988346399%_
                                 _%$%hd345989346402%_
                                 _%$%tl345990346404%_
                                 _%$%e345991346407%_
                                 _%$%hd345992346410%_
                                 _%$%tl345993346412%_
                                 _%$%e345994346415%_
                                 _%$%hd345995346418%_
                                 _%$%tl345996346420%_
                                 _%$%e345997346423%_
                                 _%$%hd345998346426%_
                                 _%$%tl345999346428%_
                                 _%$%e346000346431%_
                                 _%$%hd346001346434%_
                                 _%$%tl346002346436%_
                                 _%$%e346003346439%_
                                 _%$%hd346004346442%_
                                 _%$%tl346005346444%_
                                 _%$%e346006346447%_
                                 _%$%hd346007346450%_
                                 _%$%tl346008346452%_
                                 _%$%e346009346455%_
                                 _%$%hd346010346458%_
                                 _%$%tl346011346460%_
                                 _%$%e346012346463%_
                                 _%$%hd346013346466%_
                                 _%$%tl346014346468%_)
                                (_%__kont352399352400%_))))
                        (_%__match352878352879%_
                         _%$%e345982346383%_
                         _%$%hd345983346386%_
                         _%$%tl345984346388%_
                         _%$%e345985346391%_
                         _%$%hd345986346394%_
                         _%$%tl345987346396%_
                         _%$%e345988346399%_
                         _%$%hd345989346402%_
                         _%$%tl345990346404%_
                         _%$%e345991346407%_
                         _%$%hd345992346410%_
                         _%$%tl345993346412%_
                         _%$%e345994346415%_
                         _%$%hd345995346418%_
                         _%$%tl345996346420%_
                         _%$%e345997346423%_
                         _%$%hd345998346426%_
                         _%$%tl345999346428%_
                         _%$%e346000346431%_
                         _%$%hd346001346434%_
                         _%$%tl346002346436%_
                         _%$%e346003346439%_
                         _%$%hd346004346442%_
                         _%$%tl346005346444%_))))
                 (_%__match352676352677%_
                  (lambda (_%$%e345948346560%_
                           _%$%hd345949346563%_
                           _%$%tl345950346565%_
                           _%$%e345951346568%_
                           _%$%hd345952346571%_
                           _%$%tl345953346573%_
                           _%$%e345954346576%_
                           _%$%hd345955346579%_
                           _%$%tl345956346581%_
                           _%$%e345957346584%_
                           _%$%hd345958346587%_
                           _%$%tl345959346589%_
                           _%$%e345960346592%_
                           _%$%hd345961346595%_
                           _%$%tl345962346597%_
                           _%$%e345963346600%_
                           _%$%hd345964346603%_
                           _%$%tl345965346605%_
                           _%$%e345966346608%_
                           _%$%hd345967346611%_
                           _%$%tl345968346613%_
                           _%$%e345969346616%_
                           _%$%hd345970346619%_
                           _%$%tl345971346621%_
                           _%$%e345972346624%_
                           _%$%hd345973346627%_
                           _%$%tl345974346629%_
                           _%$%e345975346632%_
                           _%$%hd345976346635%_
                           _%$%tl345977346637%_)
                    (let ((_%$%g345945346640%_ _%$%hd345976346635%_)
                          (_%$%g345946346641%_ _%$%hd345967346611%_)
                          (_%$%g345947346642%_ _%$%hd345958346587%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g345947346642%_
                                      'slot-ref))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g345947346642%_
                                      'unchecked-slot-ref)))
                               (let ((__tmp353667
                                      (##unchecked-structure-ref
                                       _%self345829%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g345946346641%_
                                  __tmp353667)))
                          (_%__kont352391352392%_
                           _%$%g345945346640%_
                           _%$%g345946346641%_
                           _%$%g345947346642%_)
                          (_%__match352880352881%_
                           _%$%e345948346560%_
                           _%$%hd345949346563%_
                           _%$%tl345950346565%_
                           _%$%e345951346568%_
                           _%$%hd345952346571%_
                           _%$%tl345953346573%_
                           _%$%e345954346576%_
                           _%$%hd345955346579%_
                           _%$%tl345956346581%_
                           _%$%e345957346584%_
                           _%$%hd345958346587%_
                           _%$%tl345959346589%_
                           _%$%e345960346592%_
                           _%$%hd345961346595%_
                           _%$%tl345962346597%_
                           _%$%e345963346600%_
                           _%$%hd345964346603%_
                           _%$%tl345965346605%_
                           _%$%e345966346608%_
                           _%$%hd345967346611%_
                           _%$%tl345968346613%_
                           _%$%e345969346616%_
                           _%$%hd345970346619%_
                           _%$%tl345971346621%_)))))
                 (_%__match352674352675%_
                  (lambda (_%$%e345948346560%_
                           _%$%hd345949346563%_
                           _%$%tl345950346565%_
                           _%$%e345951346568%_
                           _%$%hd345952346571%_
                           _%$%tl345953346573%_
                           _%$%e345954346576%_
                           _%$%hd345955346579%_
                           _%$%tl345956346581%_
                           _%$%e345957346584%_
                           _%$%hd345958346587%_
                           _%$%tl345959346589%_
                           _%$%e345960346592%_
                           _%$%hd345961346595%_
                           _%$%tl345962346597%_
                           _%$%e345963346600%_
                           _%$%hd345964346603%_
                           _%$%tl345965346605%_
                           _%$%e345966346608%_
                           _%$%hd345967346611%_
                           _%$%tl345968346613%_
                           _%$%e345969346616%_
                           _%$%hd345970346619%_
                           _%$%tl345971346621%_
                           _%$%e345972346624%_
                           _%$%hd345973346627%_
                           _%$%tl345974346629%_
                           _%$%e345975346632%_
                           _%$%hd345976346635%_
                           _%$%tl345977346637%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl345971346621%_))
                        (_%__match352676352677%_
                         _%$%e345948346560%_
                         _%$%hd345949346563%_
                         _%$%tl345950346565%_
                         _%$%e345951346568%_
                         _%$%hd345952346571%_
                         _%$%tl345953346573%_
                         _%$%e345954346576%_
                         _%$%hd345955346579%_
                         _%$%tl345956346581%_
                         _%$%e345957346584%_
                         _%$%hd345958346587%_
                         _%$%tl345959346589%_
                         _%$%e345960346592%_
                         _%$%hd345961346595%_
                         _%$%tl345962346597%_
                         _%$%e345963346600%_
                         _%$%hd345964346603%_
                         _%$%tl345965346605%_
                         _%$%e345966346608%_
                         _%$%hd345967346611%_
                         _%$%tl345968346613%_
                         _%$%e345969346616%_
                         _%$%hd345970346619%_
                         _%$%tl345971346621%_
                         _%$%e345972346624%_
                         _%$%hd345973346627%_
                         _%$%tl345974346629%_
                         _%$%e345975346632%_
                         _%$%hd345976346635%_
                         _%$%tl345977346637%_)
                        (_%__match352754352755%_
                         _%$%e345948346560%_
                         _%$%hd345949346563%_
                         _%$%tl345950346565%_
                         _%$%e345951346568%_
                         _%$%hd345952346571%_
                         _%$%tl345953346573%_
                         _%$%e345954346576%_
                         _%$%hd345955346579%_
                         _%$%tl345956346581%_
                         _%$%e345957346584%_
                         _%$%hd345958346587%_
                         _%$%tl345959346589%_
                         _%$%e345960346592%_
                         _%$%hd345961346595%_
                         _%$%tl345962346597%_
                         _%$%e345963346600%_
                         _%$%hd345964346603%_
                         _%$%tl345965346605%_
                         _%$%e345966346608%_
                         _%$%hd345967346611%_
                         _%$%tl345968346613%_
                         _%$%e345969346616%_
                         _%$%hd345970346619%_
                         _%$%tl345971346621%_
                         _%$%e345972346624%_
                         _%$%hd345973346627%_
                         _%$%tl345974346629%_
                         _%$%e345975346632%_
                         _%$%hd345976346635%_
                         _%$%tl345977346637%_))))
                 (_%__match352664352665%_
                  (lambda (_%$%e345948346560%_
                           _%$%hd345949346563%_
                           _%$%tl345950346565%_
                           _%$%e345951346568%_
                           _%$%hd345952346571%_
                           _%$%tl345953346573%_
                           _%$%e345954346576%_
                           _%$%hd345955346579%_
                           _%$%tl345956346581%_
                           _%$%e345957346584%_
                           _%$%hd345958346587%_
                           _%$%tl345959346589%_
                           _%$%e345960346592%_
                           _%$%hd345961346595%_
                           _%$%tl345962346597%_
                           _%$%e345963346600%_
                           _%$%hd345964346603%_
                           _%$%tl345965346605%_
                           _%$%e345966346608%_
                           _%$%hd345967346611%_
                           _%$%tl345968346613%_
                           _%$%e345969346616%_
                           _%$%hd345970346619%_
                           _%$%tl345971346621%_
                           _%$%e345972346624%_
                           _%$%hd345973346627%_
                           _%$%tl345974346629%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd345973346627%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl345974346629%_))
                            (let ((_%$%e345975346632%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl345974346629%_))))
                              (let ((_%$%tl345977346637%_
                                     (##cdr _%$%e345975346632%_))
                                    (_%$%hd345976346635%_
                                     (##car _%$%e345975346632%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl345977346637%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl345971346621%_))
                                        (_%__match352676352677%_
                                         _%$%e345948346560%_
                                         _%$%hd345949346563%_
                                         _%$%tl345950346565%_
                                         _%$%e345951346568%_
                                         _%$%hd345952346571%_
                                         _%$%tl345953346573%_
                                         _%$%e345954346576%_
                                         _%$%hd345955346579%_
                                         _%$%tl345956346581%_
                                         _%$%e345957346584%_
                                         _%$%hd345958346587%_
                                         _%$%tl345959346589%_
                                         _%$%e345960346592%_
                                         _%$%hd345961346595%_
                                         _%$%tl345962346597%_
                                         _%$%e345963346600%_
                                         _%$%hd345964346603%_
                                         _%$%tl345965346605%_
                                         _%$%e345966346608%_
                                         _%$%hd345967346611%_
                                         _%$%tl345968346613%_
                                         _%$%e345969346616%_
                                         _%$%hd345970346619%_
                                         _%$%tl345971346621%_
                                         _%$%e345972346624%_
                                         _%$%hd345973346627%_
                                         _%$%tl345974346629%_
                                         _%$%e345975346632%_
                                         _%$%hd345976346635%_
                                         _%$%tl345977346637%_)
                                        (_%__match352754352755%_
                                         _%$%e345948346560%_
                                         _%$%hd345949346563%_
                                         _%$%tl345950346565%_
                                         _%$%e345951346568%_
                                         _%$%hd345952346571%_
                                         _%$%tl345953346573%_
                                         _%$%e345954346576%_
                                         _%$%hd345955346579%_
                                         _%$%tl345956346581%_
                                         _%$%e345957346584%_
                                         _%$%hd345958346587%_
                                         _%$%tl345959346589%_
                                         _%$%e345960346592%_
                                         _%$%hd345961346595%_
                                         _%$%tl345962346597%_
                                         _%$%e345963346600%_
                                         _%$%hd345964346603%_
                                         _%$%tl345965346605%_
                                         _%$%e345966346608%_
                                         _%$%hd345967346611%_
                                         _%$%tl345968346613%_
                                         _%$%e345969346616%_
                                         _%$%hd345970346619%_
                                         _%$%tl345971346621%_
                                         _%$%e345972346624%_
                                         _%$%hd345973346627%_
                                         _%$%tl345974346629%_
                                         _%$%e345975346632%_
                                         _%$%hd345976346635%_
                                         _%$%tl345977346637%_))
                                    (_%__match352878352879%_
                                     _%$%e345948346560%_
                                     _%$%hd345949346563%_
                                     _%$%tl345950346565%_
                                     _%$%e345951346568%_
                                     _%$%hd345952346571%_
                                     _%$%tl345953346573%_
                                     _%$%e345954346576%_
                                     _%$%hd345955346579%_
                                     _%$%tl345956346581%_
                                     _%$%e345957346584%_
                                     _%$%hd345958346587%_
                                     _%$%tl345959346589%_
                                     _%$%e345960346592%_
                                     _%$%hd345961346595%_
                                     _%$%tl345962346597%_
                                     _%$%e345963346600%_
                                     _%$%hd345964346603%_
                                     _%$%tl345965346605%_
                                     _%$%e345966346608%_
                                     _%$%hd345967346611%_
                                     _%$%tl345968346613%_
                                     _%$%e345969346616%_
                                     _%$%hd345970346619%_
                                     _%$%tl345971346621%_))))
                            (_%__match352878352879%_
                             _%$%e345948346560%_
                             _%$%hd345949346563%_
                             _%$%tl345950346565%_
                             _%$%e345951346568%_
                             _%$%hd345952346571%_
                             _%$%tl345953346573%_
                             _%$%e345954346576%_
                             _%$%hd345955346579%_
                             _%$%tl345956346581%_
                             _%$%e345957346584%_
                             _%$%hd345958346587%_
                             _%$%tl345959346589%_
                             _%$%e345960346592%_
                             _%$%hd345961346595%_
                             _%$%tl345962346597%_
                             _%$%e345963346600%_
                             _%$%hd345964346603%_
                             _%$%tl345965346605%_
                             _%$%e345966346608%_
                             _%$%hd345967346611%_
                             _%$%tl345968346613%_
                             _%$%e345969346616%_
                             _%$%hd345970346619%_
                             _%$%tl345971346621%_))
                        (_%__match352878352879%_
                         _%$%e345948346560%_
                         _%$%hd345949346563%_
                         _%$%tl345950346565%_
                         _%$%e345951346568%_
                         _%$%hd345952346571%_
                         _%$%tl345953346573%_
                         _%$%e345954346576%_
                         _%$%hd345955346579%_
                         _%$%tl345956346581%_
                         _%$%e345957346584%_
                         _%$%hd345958346587%_
                         _%$%tl345959346589%_
                         _%$%e345960346592%_
                         _%$%hd345961346595%_
                         _%$%tl345962346597%_
                         _%$%e345963346600%_
                         _%$%hd345964346603%_
                         _%$%tl345965346605%_
                         _%$%e345966346608%_
                         _%$%hd345967346611%_
                         _%$%tl345968346613%_
                         _%$%e345969346616%_
                         _%$%hd345970346619%_
                         _%$%tl345971346621%_))))
                 (_%__match352596352597%_
                  (lambda (_%$%e345897346725%_
                           _%$%hd345898346728%_
                           _%$%tl345899346730%_
                           _%$%e345900346733%_
                           _%$%hd345901346736%_
                           _%$%tl345902346738%_
                           _%$%e345903346741%_
                           _%$%hd345904346744%_
                           _%$%tl345905346746%_
                           _%$%e345906346749%_
                           _%$%hd345907346752%_
                           _%$%tl345908346754%_
                           _%$%e345909346757%_
                           _%$%hd345910346760%_
                           _%$%tl345911346762%_
                           _%$%e345912346765%_
                           _%$%hd345913346768%_
                           _%$%tl345914346770%_
                           _%$%e345915346773%_
                           _%$%hd345916346776%_
                           _%$%tl345917346778%_
                           _%$%e345918346781%_
                           _%$%hd345919346784%_
                           _%$%tl345920346786%_
                           _%$%e345921346789%_
                           _%$%hd345922346792%_
                           _%$%tl345923346794%_
                           _%$%e345924346797%_
                           _%$%hd345925346800%_
                           _%$%tl345926346802%_
                           _%$%e345927346805%_
                           _%$%hd345928346808%_
                           _%$%tl345929346810%_
                           _%$%e345930346813%_
                           _%$%hd345931346816%_
                           _%$%tl345932346818%_
                           _%$%e345933346821%_
                           _%$%hd345934346824%_
                           _%$%tl345935346826%_
                           _%__splice352389352390%_
                           _%$%target345936346829%_
                           _%$%tl345938346831%_)
                    (letrec ((_%$%loop345939346834%_
                              (lambda (_%$%hd345937346837%_
                                       _%$%args345943346839%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd345937346837%_))
                                    (let ((_%$%e345940346841%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd345937346837%_))))
                                      (let ((_%$%lp-tl345942346846%_
                                             (##cdr _%$%e345940346841%_))
                                            (_%$%lp-hd345941346844%_
                                             (##car _%$%e345940346841%_)))
                                        (let ((__tmp353668
                                               (cons _%$%lp-hd345941346844%_
                                                     _%$%args345943346839%_)))
                                          (declare (not safe))
                                          (_%$%loop345939346834%_
                                           _%$%lp-tl345942346846%_
                                           __tmp353668))))
                                    (let ((_%$%args345944346849%_
                                           (reverse _%$%args345943346839%_)))
                                      (let ((_%$%g345892346851%_
                                             _%$%args345944346849%_)
                                            (_%$%g345893346852%_
                                             _%$%hd345934346824%_)
                                            (_%$%g345894346853%_
                                             _%$%hd345925346800%_)
                                            (_%$%g345895346854%_
                                             _%$%hd345916346776%_)
                                            (_%$%g345896346855%_
                                             _%$%hd345907346752%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g345896346855%_
                                                    'apply))
                                                 (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g345895346854%_
                                                    'call-method))
                                                 (let ((__tmp353669
                                                        (##unchecked-structure-ref
                                                         _%self345829%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g345894346853%_
                                                    __tmp353669)))
                                            (_%__kont352387352388%_
                                             _%$%g345892346851%_
                                             _%$%g345893346852%_
                                             _%$%g345894346853%_
                                             _%$%g345895346854%_
                                             _%$%g345896346855%_)
                                            (_%__kont352399352400%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop345939346834%_
                         _%$%target345936346829%_
                         '())))))
                 (_%__match352554352555%_
                  (lambda (_%$%e345897346725%_
                           _%$%hd345898346728%_
                           _%$%tl345899346730%_
                           _%$%e345900346733%_
                           _%$%hd345901346736%_
                           _%$%tl345902346738%_
                           _%$%e345903346741%_
                           _%$%hd345904346744%_
                           _%$%tl345905346746%_
                           _%$%e345906346749%_
                           _%$%hd345907346752%_
                           _%$%tl345908346754%_
                           _%$%e345909346757%_
                           _%$%hd345910346760%_
                           _%$%tl345911346762%_
                           _%$%e345912346765%_
                           _%$%hd345913346768%_
                           _%$%tl345914346770%_
                           _%$%e345915346773%_
                           _%$%hd345916346776%_
                           _%$%tl345917346778%_
                           _%$%e345918346781%_
                           _%$%hd345919346784%_
                           _%$%tl345920346786%_
                           _%$%e345921346789%_
                           _%$%hd345922346792%_
                           _%$%tl345923346794%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd345922346792%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl345923346794%_))
                            (let ((_%$%e345924346797%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl345923346794%_))))
                              (let ((_%$%tl345926346802%_
                                     (##cdr _%$%e345924346797%_))
                                    (_%$%hd345925346800%_
                                     (##car _%$%e345924346797%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl345926346802%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl345920346786%_))
                                        (let ((_%$%e345927346805%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl345920346786%_))))
                                          (let ((_%$%tl345929346810%_
                                                 (##cdr _%$%e345927346805%_))
                                                (_%$%hd345928346808%_
                                                 (##car _%$%e345927346805%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd345928346808%_))
                                                (let ((_%$%e345930346813%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd345928346808%_))))
                                                  (let ((_%$%tl345932346818%_
                                                         (##cdr _%$%e345930346813%_))
                                                        (_%$%hd345931346816%_
                                                         (##car _%$%e345930346813%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd345931346816%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd345931346816%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl345932346818%_))
                        (let ((_%$%e345933346821%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl345932346818%_))))
                          (let ((_%$%tl345935346826%_
                                 (##cdr _%$%e345933346821%_))
                                (_%$%hd345934346824%_
                                 (##car _%$%e345933346821%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl345935346826%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl345929346810%_))
                                    (let ((_%__splice352389352390%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl345929346810%_
                                              '0))))
                                      (let ((_%$%tl345938346831%_
                                             (##vector-ref
                                              _%__splice352389352390%_
                                              '1))
                                            (_%$%target345936346829%_
                                             (##vector-ref
                                              _%__splice352389352390%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl345938346831%_))
                                            (_%__match352596352597%_
                                             _%$%e345897346725%_
                                             _%$%hd345898346728%_
                                             _%$%tl345899346730%_
                                             _%$%e345900346733%_
                                             _%$%hd345901346736%_
                                             _%$%tl345902346738%_
                                             _%$%e345903346741%_
                                             _%$%hd345904346744%_
                                             _%$%tl345905346746%_
                                             _%$%e345906346749%_
                                             _%$%hd345907346752%_
                                             _%$%tl345908346754%_
                                             _%$%e345909346757%_
                                             _%$%hd345910346760%_
                                             _%$%tl345911346762%_
                                             _%$%e345912346765%_
                                             _%$%hd345913346768%_
                                             _%$%tl345914346770%_
                                             _%$%e345915346773%_
                                             _%$%hd345916346776%_
                                             _%$%tl345917346778%_
                                             _%$%e345918346781%_
                                             _%$%hd345919346784%_
                                             _%$%tl345920346786%_
                                             _%$%e345921346789%_
                                             _%$%hd345922346792%_
                                             _%$%tl345923346794%_
                                             _%$%e345924346797%_
                                             _%$%hd345925346800%_
                                             _%$%tl345926346802%_
                                             _%$%e345927346805%_
                                             _%$%hd345928346808%_
                                             _%$%tl345929346810%_
                                             _%$%e345930346813%_
                                             _%$%hd345931346816%_
                                             _%$%tl345932346818%_
                                             _%$%e345933346821%_
                                             _%$%hd345934346824%_
                                             _%$%tl345935346826%_
                                             _%__splice352389352390%_
                                             _%$%target345936346829%_
                                             _%$%tl345938346831%_)
                                            (_%__kont352399352400%_))))
                                    (_%__kont352399352400%_))
                                (_%__kont352399352400%_))))
                        (_%__kont352399352400%_))
                    (_%__kont352399352400%_))
                (_%__kont352399352400%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont352399352400%_))))
                                        (_%__match352878352879%_
                                         _%$%e345897346725%_
                                         _%$%hd345898346728%_
                                         _%$%tl345899346730%_
                                         _%$%e345900346733%_
                                         _%$%hd345901346736%_
                                         _%$%tl345902346738%_
                                         _%$%e345903346741%_
                                         _%$%hd345904346744%_
                                         _%$%tl345905346746%_
                                         _%$%e345906346749%_
                                         _%$%hd345907346752%_
                                         _%$%tl345908346754%_
                                         _%$%e345909346757%_
                                         _%$%hd345910346760%_
                                         _%$%tl345911346762%_
                                         _%$%e345912346765%_
                                         _%$%hd345913346768%_
                                         _%$%tl345914346770%_
                                         _%$%e345915346773%_
                                         _%$%hd345916346776%_
                                         _%$%tl345917346778%_
                                         _%$%e345918346781%_
                                         _%$%hd345919346784%_
                                         _%$%tl345920346786%_))
                                    (_%__match352878352879%_
                                     _%$%e345897346725%_
                                     _%$%hd345898346728%_
                                     _%$%tl345899346730%_
                                     _%$%e345900346733%_
                                     _%$%hd345901346736%_
                                     _%$%tl345902346738%_
                                     _%$%e345903346741%_
                                     _%$%hd345904346744%_
                                     _%$%tl345905346746%_
                                     _%$%e345906346749%_
                                     _%$%hd345907346752%_
                                     _%$%tl345908346754%_
                                     _%$%e345909346757%_
                                     _%$%hd345910346760%_
                                     _%$%tl345911346762%_
                                     _%$%e345912346765%_
                                     _%$%hd345913346768%_
                                     _%$%tl345914346770%_
                                     _%$%e345915346773%_
                                     _%$%hd345916346776%_
                                     _%$%tl345917346778%_
                                     _%$%e345918346781%_
                                     _%$%hd345919346784%_
                                     _%$%tl345920346786%_))))
                            (_%__match352878352879%_
                             _%$%e345897346725%_
                             _%$%hd345898346728%_
                             _%$%tl345899346730%_
                             _%$%e345900346733%_
                             _%$%hd345901346736%_
                             _%$%tl345902346738%_
                             _%$%e345903346741%_
                             _%$%hd345904346744%_
                             _%$%tl345905346746%_
                             _%$%e345906346749%_
                             _%$%hd345907346752%_
                             _%$%tl345908346754%_
                             _%$%e345909346757%_
                             _%$%hd345910346760%_
                             _%$%tl345911346762%_
                             _%$%e345912346765%_
                             _%$%hd345913346768%_
                             _%$%tl345914346770%_
                             _%$%e345915346773%_
                             _%$%hd345916346776%_
                             _%$%tl345917346778%_
                             _%$%e345918346781%_
                             _%$%hd345919346784%_
                             _%$%tl345920346786%_))
                        (_%__match352664352665%_
                         _%$%e345897346725%_
                         _%$%hd345898346728%_
                         _%$%tl345899346730%_
                         _%$%e345900346733%_
                         _%$%hd345901346736%_
                         _%$%tl345902346738%_
                         _%$%e345903346741%_
                         _%$%hd345904346744%_
                         _%$%tl345905346746%_
                         _%$%e345906346749%_
                         _%$%hd345907346752%_
                         _%$%tl345908346754%_
                         _%$%e345909346757%_
                         _%$%hd345910346760%_
                         _%$%tl345911346762%_
                         _%$%e345912346765%_
                         _%$%hd345913346768%_
                         _%$%tl345914346770%_
                         _%$%e345915346773%_
                         _%$%hd345916346776%_
                         _%$%tl345917346778%_
                         _%$%e345918346781%_
                         _%$%hd345919346784%_
                         _%$%tl345920346786%_
                         _%$%e345921346789%_
                         _%$%hd345922346792%_
                         _%$%tl345923346794%_))))
                 (_%__match352486352487%_
                  (lambda (_%$%e345853346958%_
                           _%$%hd345854346961%_
                           _%$%tl345855346963%_
                           _%$%e345856346966%_
                           _%$%hd345857346969%_
                           _%$%tl345858346971%_
                           _%$%e345859346974%_
                           _%$%hd345860346977%_
                           _%$%tl345861346979%_
                           _%$%e345862346982%_
                           _%$%hd345863346985%_
                           _%$%tl345864346987%_
                           _%$%e345865346990%_
                           _%$%hd345866346993%_
                           _%$%tl345867346995%_
                           _%$%e345868346998%_
                           _%$%hd345869347001%_
                           _%$%tl345870347003%_
                           _%$%e345871347006%_
                           _%$%hd345872347009%_
                           _%$%tl345873347011%_
                           _%$%e345874347014%_
                           _%$%hd345875347017%_
                           _%$%tl345876347019%_
                           _%$%e345877347022%_
                           _%$%hd345878347025%_
                           _%$%tl345879347027%_
                           _%$%e345880347030%_
                           _%$%hd345881347033%_
                           _%$%tl345882347035%_
                           _%__splice352385352386%_
                           _%$%target345883347038%_
                           _%$%tl345885347040%_)
                    (letrec ((_%$%loop345886347043%_
                              (lambda (_%$%hd345884347046%_
                                       _%$%args345890347048%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd345884347046%_))
                                    (let ((_%$%e345887347050%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd345884347046%_))))
                                      (let ((_%$%lp-tl345889347055%_
                                             (##cdr _%$%e345887347050%_))
                                            (_%$%lp-hd345888347053%_
                                             (##car _%$%e345887347050%_)))
                                        (let ((__tmp353670
                                               (cons _%$%lp-hd345888347053%_
                                                     _%$%args345890347048%_)))
                                          (declare (not safe))
                                          (_%$%loop345886347043%_
                                           _%$%lp-tl345889347055%_
                                           __tmp353670))))
                                    (let ((_%$%args345891347058%_
                                           (reverse _%$%args345890347048%_)))
                                      (let ((_%$%g345849347060%_
                                             _%$%args345891347058%_)
                                            (_%$%g345850347061%_
                                             _%$%hd345881347033%_)
                                            (_%$%g345851347062%_
                                             _%$%hd345872347009%_)
                                            (_%$%g345852347063%_
                                             _%$%hd345863346985%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g345852347063%_
                                                    'call-method))
                                                 (let ((__tmp353671
                                                        (##unchecked-structure-ref
                                                         _%self345829%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g345851347062%_
                                                    __tmp353671)))
                                            (_%__kont352383352384%_
                                             _%$%g345849347060%_
                                             _%$%g345850347061%_
                                             _%$%g345851347062%_
                                             _%$%g345852347063%_)
                                            (_%__match352674352675%_
                                             _%$%e345853346958%_
                                             _%$%hd345854346961%_
                                             _%$%tl345855346963%_
                                             _%$%e345856346966%_
                                             _%$%hd345857346969%_
                                             _%$%tl345858346971%_
                                             _%$%e345859346974%_
                                             _%$%hd345860346977%_
                                             _%$%tl345861346979%_
                                             _%$%e345862346982%_
                                             _%$%hd345863346985%_
                                             _%$%tl345864346987%_
                                             _%$%e345865346990%_
                                             _%$%hd345866346993%_
                                             _%$%tl345867346995%_
                                             _%$%e345868346998%_
                                             _%$%hd345869347001%_
                                             _%$%tl345870347003%_
                                             _%$%e345871347006%_
                                             _%$%hd345872347009%_
                                             _%$%tl345873347011%_
                                             _%$%e345874347014%_
                                             _%$%hd345875347017%_
                                             _%$%tl345876347019%_
                                             _%$%e345877347022%_
                                             _%$%hd345878347025%_
                                             _%$%tl345879347027%_
                                             _%$%e345880347030%_
                                             _%$%hd345881347033%_
                                             _%$%tl345882347035%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop345886347043%_
                         _%$%target345883347038%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx352381352382%_))
                (let ((_%$%e345853346958%_
                       (let () (##fast-call gx#stx-e _%__stx352381352382%_))))
                  (let ((_%$%tl345855346963%_ (##cdr _%$%e345853346958%_))
                        (_%$%hd345854346961%_ (##car _%$%e345853346958%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl345855346963%_))
                        (let ((_%$%e345856346966%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl345855346963%_))))
                          (let ((_%$%tl345858346971%_
                                 (##cdr _%$%e345856346966%_))
                                (_%$%hd345857346969%_
                                 (##car _%$%e345856346966%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd345857346969%_))
                                (let ((_%$%e345859346974%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd345857346969%_))))
                                  (let ((_%$%tl345861346979%_
                                         (##cdr _%$%e345859346974%_))
                                        (_%$%hd345860346977%_
                                         (##car _%$%e345859346974%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd345860346977%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd345860346977%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl345861346979%_))
                                                (let ((_%$%e345862346982%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl345861346979%_))))
                                                  (let ((_%$%tl345864346987%_
                                                         (##cdr _%$%e345862346982%_))
                                                        (_%$%hd345863346985%_
                                                         (##car _%$%e345862346982%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl345864346987%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl345858346971%_))
                                                            (let ((_%$%e345865346990%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl345858346971%_))))
                      (let ((_%$%tl345867346995%_ (##cdr _%$%e345865346990%_))
                            (_%$%hd345866346993%_ (##car _%$%e345865346990%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd345866346993%_))
                            (let ((_%$%e345868346998%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd345866346993%_))))
                              (let ((_%$%tl345870347003%_
                                     (##cdr _%$%e345868346998%_))
                                    (_%$%hd345869347001%_
                                     (##car _%$%e345868346998%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd345869347001%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd345869347001%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl345870347003%_))
                                            (let ((_%$%e345871347006%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl345870347003%_))))
                                              (let ((_%$%tl345873347011%_
                                                     (##cdr _%$%e345871347006%_))
                                                    (_%$%hd345872347009%_
                                                     (##car _%$%e345871347006%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl345873347011%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl345867346995%_))
                                                        (let ((_%$%e345874347014%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl345867346995%_))))
                  (let ((_%$%tl345876347019%_ (##cdr _%$%e345874347014%_))
                        (_%$%hd345875347017%_ (##car _%$%e345874347014%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd345875347017%_))
                        (let ((_%$%e345877347022%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd345875347017%_))))
                          (let ((_%$%tl345879347027%_
                                 (##cdr _%$%e345877347022%_))
                                (_%$%hd345878347025%_
                                 (##car _%$%e345877347022%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd345878347025%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#quote
                                       _%$%hd345878347025%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl345879347027%_))
                                        (let ((_%$%e345880347030%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl345879347027%_))))
                                          (let ((_%$%tl345882347035%_
                                                 (##cdr _%$%e345880347030%_))
                                                (_%$%hd345881347033%_
                                                 (##car _%$%e345880347030%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl345882347035%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair/null?
                                                       _%$%tl345876347019%_))
                                                    (let ((_%__splice352385352386%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#syntax-split-splice->vector
                                                              _%$%tl345876347019%_
                                                              '0))))
                                                      (let ((_%$%tl345885347040%_
                                                             (##vector-ref
                                                              _%__splice352385352386%_
                                                              '1))
                                                            (_%$%target345883347038%_
                                                             (##vector-ref
                                                              _%__splice352385352386%_
                                                              '0)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl345885347040%_))
                                                            (_%__match352486352487%_
                                                             _%$%e345853346958%_
                                                             _%$%hd345854346961%_
                                                             _%$%tl345855346963%_
                                                             _%$%e345856346966%_
                                                             _%$%hd345857346969%_
                                                             _%$%tl345858346971%_
                                                             _%$%e345859346974%_
                                                             _%$%hd345860346977%_
                                                             _%$%tl345861346979%_
                                                             _%$%e345862346982%_
                                                             _%$%hd345863346985%_
                                                             _%$%tl345864346987%_
                                                             _%$%e345865346990%_
                                                             _%$%hd345866346993%_
                                                             _%$%tl345867346995%_
                                                             _%$%e345868346998%_
                                                             _%$%hd345869347001%_
                                                             _%$%tl345870347003%_
                                                             _%$%e345871347006%_
                                                             _%$%hd345872347009%_
                                                             _%$%tl345873347011%_
                                                             _%$%e345874347014%_
                                                             _%$%hd345875347017%_
                                                             _%$%tl345876347019%_
                                                             _%$%e345877347022%_
                                                             _%$%hd345878347025%_
                                                             _%$%tl345879347027%_
                                                             _%$%e345880347030%_
                                                             _%$%hd345881347033%_
                                                             _%$%tl345882347035%_
                                                             _%__splice352385352386%_
                                                             _%$%target345883347038%_
                                                             _%$%tl345885347040%_)
                                                            (_%__match352674352675%_
                                                             _%$%e345853346958%_
                                                             _%$%hd345854346961%_
                                                             _%$%tl345855346963%_
                                                             _%$%e345856346966%_
                                                             _%$%hd345857346969%_
                                                             _%$%tl345858346971%_
                                                             _%$%e345859346974%_
                                                             _%$%hd345860346977%_
                                                             _%$%tl345861346979%_
                                                             _%$%e345862346982%_
                                                             _%$%hd345863346985%_
                                                             _%$%tl345864346987%_
                                                             _%$%e345865346990%_
                                                             _%$%hd345866346993%_
                                                             _%$%tl345867346995%_
                                                             _%$%e345868346998%_
                                                             _%$%hd345869347001%_
                                                             _%$%tl345870347003%_
                                                             _%$%e345871347006%_
                                                             _%$%hd345872347009%_
                                                             _%$%tl345873347011%_
                                                             _%$%e345874347014%_
                                                             _%$%hd345875347017%_
                                                             _%$%tl345876347019%_
                                                             _%$%e345877347022%_
                                                             _%$%hd345878347025%_
                                                             _%$%tl345879347027%_
                                                             _%$%e345880347030%_
                                                             _%$%hd345881347033%_
                                                             _%$%tl345882347035%_))))
                                                    (_%__match352674352675%_
                                                     _%$%e345853346958%_
                                                     _%$%hd345854346961%_
                                                     _%$%tl345855346963%_
                                                     _%$%e345856346966%_
                                                     _%$%hd345857346969%_
                                                     _%$%tl345858346971%_
                                                     _%$%e345859346974%_
                                                     _%$%hd345860346977%_
                                                     _%$%tl345861346979%_
                                                     _%$%e345862346982%_
                                                     _%$%hd345863346985%_
                                                     _%$%tl345864346987%_
                                                     _%$%e345865346990%_
                                                     _%$%hd345866346993%_
                                                     _%$%tl345867346995%_
                                                     _%$%e345868346998%_
                                                     _%$%hd345869347001%_
                                                     _%$%tl345870347003%_
                                                     _%$%e345871347006%_
                                                     _%$%hd345872347009%_
                                                     _%$%tl345873347011%_
                                                     _%$%e345874347014%_
                                                     _%$%hd345875347017%_
                                                     _%$%tl345876347019%_
                                                     _%$%e345877347022%_
                                                     _%$%hd345878347025%_
                                                     _%$%tl345879347027%_
                                                     _%$%e345880347030%_
                                                     _%$%hd345881347033%_
                                                     _%$%tl345882347035%_))
                                                (_%__match352878352879%_
                                                 _%$%e345853346958%_
                                                 _%$%hd345854346961%_
                                                 _%$%tl345855346963%_
                                                 _%$%e345856346966%_
                                                 _%$%hd345857346969%_
                                                 _%$%tl345858346971%_
                                                 _%$%e345859346974%_
                                                 _%$%hd345860346977%_
                                                 _%$%tl345861346979%_
                                                 _%$%e345862346982%_
                                                 _%$%hd345863346985%_
                                                 _%$%tl345864346987%_
                                                 _%$%e345865346990%_
                                                 _%$%hd345866346993%_
                                                 _%$%tl345867346995%_
                                                 _%$%e345868346998%_
                                                 _%$%hd345869347001%_
                                                 _%$%tl345870347003%_
                                                 _%$%e345871347006%_
                                                 _%$%hd345872347009%_
                                                 _%$%tl345873347011%_
                                                 _%$%e345874347014%_
                                                 _%$%hd345875347017%_
                                                 _%$%tl345876347019%_))))
                                        (_%__match352878352879%_
                                         _%$%e345853346958%_
                                         _%$%hd345854346961%_
                                         _%$%tl345855346963%_
                                         _%$%e345856346966%_
                                         _%$%hd345857346969%_
                                         _%$%tl345858346971%_
                                         _%$%e345859346974%_
                                         _%$%hd345860346977%_
                                         _%$%tl345861346979%_
                                         _%$%e345862346982%_
                                         _%$%hd345863346985%_
                                         _%$%tl345864346987%_
                                         _%$%e345865346990%_
                                         _%$%hd345866346993%_
                                         _%$%tl345867346995%_
                                         _%$%e345868346998%_
                                         _%$%hd345869347001%_
                                         _%$%tl345870347003%_
                                         _%$%e345871347006%_
                                         _%$%hd345872347009%_
                                         _%$%tl345873347011%_
                                         _%$%e345874347014%_
                                         _%$%hd345875347017%_
                                         _%$%tl345876347019%_))
                                    (_%__match352554352555%_
                                     _%$%e345853346958%_
                                     _%$%hd345854346961%_
                                     _%$%tl345855346963%_
                                     _%$%e345856346966%_
                                     _%$%hd345857346969%_
                                     _%$%tl345858346971%_
                                     _%$%e345859346974%_
                                     _%$%hd345860346977%_
                                     _%$%tl345861346979%_
                                     _%$%e345862346982%_
                                     _%$%hd345863346985%_
                                     _%$%tl345864346987%_
                                     _%$%e345865346990%_
                                     _%$%hd345866346993%_
                                     _%$%tl345867346995%_
                                     _%$%e345868346998%_
                                     _%$%hd345869347001%_
                                     _%$%tl345870347003%_
                                     _%$%e345871347006%_
                                     _%$%hd345872347009%_
                                     _%$%tl345873347011%_
                                     _%$%e345874347014%_
                                     _%$%hd345875347017%_
                                     _%$%tl345876347019%_
                                     _%$%e345877347022%_
                                     _%$%hd345878347025%_
                                     _%$%tl345879347027%_))
                                (_%__match352878352879%_
                                 _%$%e345853346958%_
                                 _%$%hd345854346961%_
                                 _%$%tl345855346963%_
                                 _%$%e345856346966%_
                                 _%$%hd345857346969%_
                                 _%$%tl345858346971%_
                                 _%$%e345859346974%_
                                 _%$%hd345860346977%_
                                 _%$%tl345861346979%_
                                 _%$%e345862346982%_
                                 _%$%hd345863346985%_
                                 _%$%tl345864346987%_
                                 _%$%e345865346990%_
                                 _%$%hd345866346993%_
                                 _%$%tl345867346995%_
                                 _%$%e345868346998%_
                                 _%$%hd345869347001%_
                                 _%$%tl345870347003%_
                                 _%$%e345871347006%_
                                 _%$%hd345872347009%_
                                 _%$%tl345873347011%_
                                 _%$%e345874347014%_
                                 _%$%hd345875347017%_
                                 _%$%tl345876347019%_))))
                        (_%__match352878352879%_
                         _%$%e345853346958%_
                         _%$%hd345854346961%_
                         _%$%tl345855346963%_
                         _%$%e345856346966%_
                         _%$%hd345857346969%_
                         _%$%tl345858346971%_
                         _%$%e345859346974%_
                         _%$%hd345860346977%_
                         _%$%tl345861346979%_
                         _%$%e345862346982%_
                         _%$%hd345863346985%_
                         _%$%tl345864346987%_
                         _%$%e345865346990%_
                         _%$%hd345866346993%_
                         _%$%tl345867346995%_
                         _%$%e345868346998%_
                         _%$%hd345869347001%_
                         _%$%tl345870347003%_
                         _%$%e345871347006%_
                         _%$%hd345872347009%_
                         _%$%tl345873347011%_
                         _%$%e345874347014%_
                         _%$%hd345875347017%_
                         _%$%tl345876347019%_))))
                (_%__match352816352817%_
                 _%$%e345853346958%_
                 _%$%hd345854346961%_
                 _%$%tl345855346963%_
                 _%$%e345856346966%_
                 _%$%hd345857346969%_
                 _%$%tl345858346971%_
                 _%$%e345859346974%_
                 _%$%hd345860346977%_
                 _%$%tl345861346979%_
                 _%$%e345862346982%_
                 _%$%hd345863346985%_
                 _%$%tl345864346987%_
                 _%$%e345865346990%_
                 _%$%hd345866346993%_
                 _%$%tl345867346995%_
                 _%$%e345868346998%_
                 _%$%hd345869347001%_
                 _%$%tl345870347003%_
                 _%$%e345871347006%_
                 _%$%hd345872347009%_
                 _%$%tl345873347011%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont352399352400%_))))
                                            (_%__kont352399352400%_))
                                        (_%__kont352399352400%_))
                                    (_%__kont352399352400%_))))
                            (_%__kont352399352400%_))))
                    (_%__kont352399352400%_))
                (_%__kont352399352400%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont352399352400%_))
                                            (_%__kont352399352400%_))
                                        (_%__kont352399352400%_))))
                                (_%__kont352399352400%_))))
                        (_%__kont352399352400%_))))
                (_%__kont352399352400%_)))))))
  (define gxc#collect-object-refs-call%
    (lambda (_%self345797%_ _%stx345798%_)
      (let ((_%self345807%_ _%self345797%_))
        (gxc#__collect-object-refs-call% _%self345807%_ _%stx345798%_))))
  (define gxc#subst-object-refs-begin-annotation%
    (lambda (_%self345710%_ _%stx345711%_)
      (let* ((_%__stx352883352884%_ _%stx345711%_)
             (_%$%g345714345733%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx352883352884%_)))))
        (let ((_%__kont352885352886%_
               (lambda (_%$%g345716345777%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self345710%_
                    _%$%g345716345777%_))))
              (_%__kont352887352888%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self345710%_
                    _%stx345711%_)))))
          (if (let () (##fast-call gx#stx-pair? _%__stx352883352884%_))
              (let ((_%$%e345717345745%_
                     (let () (##fast-call gx#stx-e _%__stx352883352884%_))))
                (let ((_%$%tl345719345750%_ (##cdr _%$%e345717345745%_))
                      (_%$%hd345718345748%_ (##car _%$%e345717345745%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl345719345750%_))
                      (let ((_%$%e345720345753%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl345719345750%_))))
                        (let ((_%$%tl345722345758%_
                               (##cdr _%$%e345720345753%_))
                              (_%$%hd345721345756%_
                               (##car _%$%e345720345753%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd345721345756%_))
                              (let ((_%$%e345723345761%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd345721345756%_))))
                                (let ((_%$%tl345725345766%_
                                       (##cdr _%$%e345723345761%_))
                                      (_%$%hd345724345764%_
                                       (##car _%$%e345723345761%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd345724345764%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '@initializer
                                             _%$%hd345724345764%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl345722345758%_))
                                              (let ((_%$%e345726345769%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl345722345758%_))))
                                                (let ((_%$%tl345728345774%_
                                                       (##cdr _%$%e345726345769%_))
                                                      (_%$%hd345727345772%_
                                                       (##car _%$%e345726345769%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl345728345774%_))
                                                      (_%__kont352885352886%_
                                                       _%$%hd345727345772%_)
                                                      (_%__kont352887352888%_))))
                                              (_%__kont352887352888%_))
                                          (_%__kont352887352888%_))
                                      (_%__kont352887352888%_))))
                              (_%__kont352887352888%_))))
                      (_%__kont352887352888%_))))
              (_%__kont352887352888%_))))))
  (define gxc#__subst-object-refs-call%
    (lambda (_%self344404%_ _%stx344405%_)
      (let ((_%self344414%_ _%self344404%_))
        (letrec ((_%field-for-slot344426%_
                  (lambda (_%slot345627%_ _%owner345628%_ _%checked?345629%_)
                    (if _%checked?345629%_
                        (let* ((_%h345637%_
                                (##unchecked-structure-ref
                                 _%self344414%_
                                 '5
                                 '#f
                                 '#f))
                               (_%key345640%_ _%owner345628%_)
                               (_%value345643%_ '#t)
                               (_%key345665%_
                                (let ((_%owner345657%_ _%h345637%_)
                                      (_%candidate345659%_ _%key345640%_))
                                  _%candidate345659%_))
                               (_%value345675%_
                                (let ((_%owner345667%_ _%h345637%_)
                                      (_%candidate345669%_ _%value345643%_))
                                  _%candidate345669%_)))
                          (##fast-call
                           __hash-put!
                           _%h345637%_
                           _%key345665%_
                           _%value345675%_))
                        '#!void)
                    (let* ((_%h345684%_
                            (##unchecked-structure-ref
                             _%self344414%_
                             '4
                             '#f
                             '#f))
                           (_%key345687%_ _%slot345627%_)
                           (_%key345708%_
                            (let ((_%owner345700%_ _%h345684%_)
                                  (_%candidate345702%_ _%key345687%_))
                              _%candidate345702%_)))
                      (##fast-call
                       __hash-ref__case0
                       _%h345684%_
                       _%key345708%_))))
                 (_%force-e344427%_
                  (lambda (_%target345625%_)
                    (cons '%#call
                          (cons (cons '%#ref (cons 'force '()))
                                (cons (cons '%#ref (cons _%target345625%_ '()))
                                      '()))))))
          (let* ((_%__stx352921352922%_ _%stx344405%_)
                 (_%$%g344435344657%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx352921352922%_)))))
            (let ((_%__kont352923352924%_
                   (lambda (_%$%g344437345536%_
                            _%$%g344438345537%_
                            _%$%g344439345538%_
                            _%$%g344440345539%_)
                     (let ((_%$method345618%_
                            (let* ((_%h345581%_
                                    (##unchecked-structure-ref
                                     _%self344414%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key345584%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g344438345537%_)))
                                   (_%key345605%_
                                    (let ((_%owner345597%_ _%h345581%_)
                                          (_%candidate345599%_ _%key345584%_))
                                      _%candidate345599%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h345581%_
                               _%key345605%_)))
                           (_%args345620%_
                            (map (lambda (_%$%g345606345608%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self344414%_
                                      _%$%g345606345608%_)))
                                 (let ((__tmp353672
                                        (lambda (_%$%g345610345613%_
                                                 _%$%g345611345615%_)
                                          (cons _%$%g345610345613%_
                                                _%$%g345611345615%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp353672
                                    '()
                                    _%$%g344437345536%_)))))
                       (let ((__tmp353673
                              (cons '%#call
                                    (cons (let ()
                                            (declare (not safe))
                                            (_%force-e344427%_
                                             _%$method345618%_))
                                          (cons (cons '%#ref
                                                      (cons (##unchecked-structure-ref
                                                             _%self344414%_
                                                             '1
                                                             '#f
                                                             '#f)
                                                            '()))
                                                _%args345620%_)))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp353673
                          _%stx344405%_)))))
                  (_%__kont352927352928%_
                   (lambda (_%$%g344480345335%_
                            _%$%g344481345336%_
                            _%$%g344482345337%_
                            _%$%g344483345338%_
                            _%$%g344484345339%_)
                     (let ((_%$method345425%_
                            (let* ((_%h345388%_
                                    (##unchecked-structure-ref
                                     _%self344414%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key345391%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g344481345336%_)))
                                   (_%key345412%_
                                    (let ((_%owner345404%_ _%h345388%_)
                                          (_%candidate345406%_ _%key345391%_))
                                      _%candidate345406%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h345388%_
                               _%key345412%_)))
                           (_%args345427%_
                            (map (lambda (_%$%g345413345415%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self344414%_
                                      _%$%g345413345415%_)))
                                 (let ((__tmp353674
                                        (lambda (_%$%g345417345420%_
                                                 _%$%g345418345422%_)
                                          (cons _%$%g345417345420%_
                                                _%$%g345418345422%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp353674
                                    '()
                                    _%$%g344480345335%_)))))
                       (let ((__tmp353675
                              (cons '%#call
                                    (cons (cons '%#ref (cons 'apply '()))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (_%force-e344427%_
                                                   _%$method345425%_))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self344414%_
                           '1
                           '#f
                           '#f)
                          '()))
              _%args345427%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp353675
                          _%stx344405%_)))))
                  (_%__kont352931352932%_
                   (lambda (_%$%g344533345133%_
                            _%$%g344534345134%_
                            _%$%g344535345135%_)
                     (let* ((_%$field345201%_
                             (let* ((_%h345175%_
                                     (##unchecked-structure-ref
                                      _%self344414%_
                                      '4
                                      '#f
                                      '#f))
                                    (_%key345178%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g344533345133%_)))
                                    (_%key345199%_
                                     (let ((_%owner345191%_ _%h345175%_)
                                           (_%candidate345193%_ _%key345178%_))
                                       _%candidate345193%_)))
                               (##fast-call
                                __hash-ref__case0
                                _%h345175%_
                                _%key345199%_)))
                            (__tmp353676
                             (cons '%#struct-unchecked-ref
                                   (cons (cons '%#ref
                                               (cons (##unchecked-structure-ref
                                                      _%self344414%_
                                                      '2
                                                      '#f
                                                      '#f)
                                                     '()))
                                         (cons (cons '%#ref
                                                     (cons _%$field345201%_
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self344414%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))))
                       (##fast-call
                        gxc#xform-wrap-source
                        __tmp353676
                        _%stx344405%_))))
                  (_%__kont352933352934%_
                   (lambda (_%$%g344566344972%_
                            _%$%g344567344973%_
                            _%$%g344568344974%_
                            _%$%g344569344975%_)
                     (let ((_%$field345044%_
                            (let* ((_%h345018%_
                                    (##unchecked-structure-ref
                                     _%self344414%_
                                     '4
                                     '#f
                                     '#f))
                                   (_%key345021%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g344567344973%_)))
                                   (_%key345042%_
                                    (let ((_%owner345034%_ _%h345018%_)
                                          (_%candidate345036%_ _%key345021%_))
                                      _%candidate345036%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h345018%_
                               _%key345042%_)))
                           (_%expr345046%_
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self344414%_
                               _%$%g344566344972%_))))
                       (let ((__tmp353677
                              (cons '%#struct-unchecked-set!
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%self344414%_
                                                       '2
                                                       '#f
                                                       '#f)
                                                      '()))
                                          (cons (cons '%#ref
                                                      (cons _%$field345044%_
                                                            '()))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self344414%_
                           '1
                           '#f
                           '#f)
                          '()))
              (cons _%expr345046%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp353677
                          _%stx344405%_)))))
                  (_%__kont352935352936%_
                   (lambda (_%$%g344603344841%_ _%$%g344604344842%_)
                     (let* ((_%accessor344864%_
                             (let ((__tmp353678
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g344604344842%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp353678)))
                            (_%klass344866%_
                             (let ((__tmp353679
                                    (##structure-ref
                                     _%accessor344864%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx344405%_
                                __tmp353679)))
                            (_%slot344871%_
                             (##structure-ref
                              _%accessor344864%_
                              '3
                              gxc#!accessor::t
                              '#f)))
                       (if (if (##structure-ref
                                _%accessor344864%_
                                '4
                                gxc#!accessor::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass344866%_
                                      _%slot344871%_))
                                   (##unchecked-structure-ref
                                    _%klass344866%_
                                    '8
                                    '#f
                                    '#f)))
                           _%stx344405%_
                           (let* ((_%$field344877%_
                                   (let ((__tmp353681
                                          (##structure-ref
                                           _%accessor344864%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp353680
                                          (##structure-ref
                                           _%accessor344864%_
                                           '4
                                           gxc#!accessor::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot344426%_
                                      _%slot344871%_
                                      __tmp353681
                                      __tmp353680)))
                                  (__tmp353682
                                   (cons '%#struct-unchecked-ref
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self344414%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field344877%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self344414%_
                                '1
                                '#f
                                '#f)
                               '()))
                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp353682
                              _%stx344405%_))))))
                  (_%__kont352937352938%_
                   (lambda (_%$%g344626344733%_
                            _%$%g344627344734%_
                            _%$%g344628344735%_)
                     (let* ((_%mutator344763%_
                             (let ((__tmp353683
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g344628344735%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp353683)))
                            (_%klass344765%_
                             (let ((__tmp353684
                                    (##structure-ref
                                     _%mutator344763%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx344405%_
                                __tmp353684)))
                            (_%slot344770%_
                             (##structure-ref
                              _%mutator344763%_
                              '3
                              gxc#!mutator::t
                              '#f))
                            (_%expr344772%_
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self344414%_
                                _%$%g344626344733%_))))
                       (if (if (##structure-ref
                                _%mutator344763%_
                                '4
                                gxc#!mutator::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass344765%_
                                      _%slot344770%_))
                                   (##unchecked-structure-ref
                                    _%klass344765%_
                                    '8
                                    '#f
                                    '#f)))
                           (let ((__tmp353685
                                  (cons '%#call
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g344628344735%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g344627344734%_
                                                                '()))
                                                    (cons _%expr344772%_
                                                          '()))))))
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp353685
                              _%stx344405%_))
                           (let* ((_%$field344778%_
                                   (let ((__tmp353687
                                          (##structure-ref
                                           _%mutator344763%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp353686
                                          (##structure-ref
                                           _%mutator344763%_
                                           '4
                                           gxc#!mutator::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot344426%_
                                      _%slot344770%_
                                      __tmp353687
                                      __tmp353686)))
                                  (__tmp353688
                                   (cons '%#struct-unchecked-set!
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self344414%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field344778%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self344414%_
                                '1
                                '#f
                                '#f)
                               '()))
                   (cons _%expr344772%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp353688
                              _%stx344405%_))))))
                  (_%__kont352939352940%_
                   (lambda ()
                     (let ()
                       (##fast-call
                        gxc#xform-operands
                        _%self344414%_
                        _%stx344405%_)))))
              (let* ((_%__match353420353421%_
                      (lambda (_%$%e344629344669%_
                               _%$%hd344630344672%_
                               _%$%tl344631344674%_
                               _%$%e344632344677%_
                               _%$%hd344633344680%_
                               _%$%tl344634344682%_
                               _%$%e344635344685%_
                               _%$%hd344636344688%_
                               _%$%tl344637344690%_
                               _%$%e344638344693%_
                               _%$%hd344639344696%_
                               _%$%tl344640344698%_
                               _%$%e344641344701%_
                               _%$%hd344642344704%_
                               _%$%tl344643344706%_
                               _%$%e344644344709%_
                               _%$%hd344645344712%_
                               _%$%tl344646344714%_
                               _%$%e344647344717%_
                               _%$%hd344648344720%_
                               _%$%tl344649344722%_
                               _%$%e344650344725%_
                               _%$%hd344651344728%_
                               _%$%tl344652344730%_)
                        (let ((_%$%g344626344733%_ _%$%hd344651344728%_)
                              (_%$%g344627344734%_ _%$%hd344648344720%_)
                              (_%$%g344628344735%_ _%$%hd344639344696%_))
                          (if (and (let ((__tmp353689
                                          (##unchecked-structure-ref
                                           _%self344414%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g344627344734%_
                                      __tmp353689))
                                   (##structure-instance-of?
                                    (let ((__tmp353690
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g344628344735%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp353690))
                                    'gxc#!mutator::t))
                              (_%__kont352937352938%_
                               _%$%g344626344733%_
                               _%$%g344627344734%_
                               _%$%g344628344735%_)
                              (_%__kont352939352940%_)))))
                     (_%__match353418353419%_
                      (lambda (_%$%e344629344669%_
                               _%$%hd344630344672%_
                               _%$%tl344631344674%_
                               _%$%e344632344677%_
                               _%$%hd344633344680%_
                               _%$%tl344634344682%_
                               _%$%e344635344685%_
                               _%$%hd344636344688%_
                               _%$%tl344637344690%_
                               _%$%e344638344693%_
                               _%$%hd344639344696%_
                               _%$%tl344640344698%_
                               _%$%e344641344701%_
                               _%$%hd344642344704%_
                               _%$%tl344643344706%_
                               _%$%e344644344709%_
                               _%$%hd344645344712%_
                               _%$%tl344646344714%_
                               _%$%e344647344717%_
                               _%$%hd344648344720%_
                               _%$%tl344649344722%_
                               _%$%e344650344725%_
                               _%$%hd344651344728%_
                               _%$%tl344652344730%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl344652344730%_))
                            (_%__match353420353421%_
                             _%$%e344629344669%_
                             _%$%hd344630344672%_
                             _%$%tl344631344674%_
                             _%$%e344632344677%_
                             _%$%hd344633344680%_
                             _%$%tl344634344682%_
                             _%$%e344635344685%_
                             _%$%hd344636344688%_
                             _%$%tl344637344690%_
                             _%$%e344638344693%_
                             _%$%hd344639344696%_
                             _%$%tl344640344698%_
                             _%$%e344641344701%_
                             _%$%hd344642344704%_
                             _%$%tl344643344706%_
                             _%$%e344644344709%_
                             _%$%hd344645344712%_
                             _%$%tl344646344714%_
                             _%$%e344647344717%_
                             _%$%hd344648344720%_
                             _%$%tl344649344722%_
                             _%$%e344650344725%_
                             _%$%hd344651344728%_
                             _%$%tl344652344730%_)
                            (_%__kont352939352940%_))))
                     (_%__match353412353413%_
                      (lambda (_%$%e344629344669%_
                               _%$%hd344630344672%_
                               _%$%tl344631344674%_
                               _%$%e344632344677%_
                               _%$%hd344633344680%_
                               _%$%tl344634344682%_
                               _%$%e344635344685%_
                               _%$%hd344636344688%_
                               _%$%tl344637344690%_
                               _%$%e344638344693%_
                               _%$%hd344639344696%_
                               _%$%tl344640344698%_
                               _%$%e344641344701%_
                               _%$%hd344642344704%_
                               _%$%tl344643344706%_
                               _%$%e344644344709%_
                               _%$%hd344645344712%_
                               _%$%tl344646344714%_
                               _%$%e344647344717%_
                               _%$%hd344648344720%_
                               _%$%tl344649344722%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl344643344706%_))
                            (let ((_%$%e344650344725%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl344643344706%_))))
                              (let ((_%$%tl344652344730%_
                                     (##cdr _%$%e344650344725%_))
                                    (_%$%hd344651344728%_
                                     (##car _%$%e344650344725%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl344652344730%_))
                                    (_%__match353420353421%_
                                     _%$%e344629344669%_
                                     _%$%hd344630344672%_
                                     _%$%tl344631344674%_
                                     _%$%e344632344677%_
                                     _%$%hd344633344680%_
                                     _%$%tl344634344682%_
                                     _%$%e344635344685%_
                                     _%$%hd344636344688%_
                                     _%$%tl344637344690%_
                                     _%$%e344638344693%_
                                     _%$%hd344639344696%_
                                     _%$%tl344640344698%_
                                     _%$%e344641344701%_
                                     _%$%hd344642344704%_
                                     _%$%tl344643344706%_
                                     _%$%e344644344709%_
                                     _%$%hd344645344712%_
                                     _%$%tl344646344714%_
                                     _%$%e344647344717%_
                                     _%$%hd344648344720%_
                                     _%$%tl344649344722%_
                                     _%$%e344650344725%_
                                     _%$%hd344651344728%_
                                     _%$%tl344652344730%_)
                                    (_%__kont352939352940%_))))
                            (_%__kont352939352940%_))))
                     (_%__match353358353359%_
                      (lambda (_%$%e344605344785%_
                               _%$%hd344606344788%_
                               _%$%tl344607344790%_
                               _%$%e344608344793%_
                               _%$%hd344609344796%_
                               _%$%tl344610344798%_
                               _%$%e344611344801%_
                               _%$%hd344612344804%_
                               _%$%tl344613344806%_
                               _%$%e344614344809%_
                               _%$%hd344615344812%_
                               _%$%tl344616344814%_
                               _%$%e344617344817%_
                               _%$%hd344618344820%_
                               _%$%tl344619344822%_
                               _%$%e344620344825%_
                               _%$%hd344621344828%_
                               _%$%tl344622344830%_
                               _%$%e344623344833%_
                               _%$%hd344624344836%_
                               _%$%tl344625344838%_)
                        (let ((_%$%g344603344841%_ _%$%hd344624344836%_)
                              (_%$%g344604344842%_ _%$%hd344615344812%_))
                          (if (and (let ((__tmp353691
                                          (##unchecked-structure-ref
                                           _%self344414%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g344603344841%_
                                      __tmp353691))
                                   (##structure-instance-of?
                                    (let ((__tmp353692
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g344604344842%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp353692))
                                    'gxc#!accessor::t))
                              (_%__kont352935352936%_
                               _%$%g344603344841%_
                               _%$%g344604344842%_)
                              (_%__kont352939352940%_)))))
                     (_%__match353356353357%_
                      (lambda (_%$%e344605344785%_
                               _%$%hd344606344788%_
                               _%$%tl344607344790%_
                               _%$%e344608344793%_
                               _%$%hd344609344796%_
                               _%$%tl344610344798%_
                               _%$%e344611344801%_
                               _%$%hd344612344804%_
                               _%$%tl344613344806%_
                               _%$%e344614344809%_
                               _%$%hd344615344812%_
                               _%$%tl344616344814%_
                               _%$%e344617344817%_
                               _%$%hd344618344820%_
                               _%$%tl344619344822%_
                               _%$%e344620344825%_
                               _%$%hd344621344828%_
                               _%$%tl344622344830%_
                               _%$%e344623344833%_
                               _%$%hd344624344836%_
                               _%$%tl344625344838%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl344619344822%_))
                            (_%__match353358353359%_
                             _%$%e344605344785%_
                             _%$%hd344606344788%_
                             _%$%tl344607344790%_
                             _%$%e344608344793%_
                             _%$%hd344609344796%_
                             _%$%tl344610344798%_
                             _%$%e344611344801%_
                             _%$%hd344612344804%_
                             _%$%tl344613344806%_
                             _%$%e344614344809%_
                             _%$%hd344615344812%_
                             _%$%tl344616344814%_
                             _%$%e344617344817%_
                             _%$%hd344618344820%_
                             _%$%tl344619344822%_
                             _%$%e344620344825%_
                             _%$%hd344621344828%_
                             _%$%tl344622344830%_
                             _%$%e344623344833%_
                             _%$%hd344624344836%_
                             _%$%tl344625344838%_)
                            (_%__match353412353413%_
                             _%$%e344605344785%_
                             _%$%hd344606344788%_
                             _%$%tl344607344790%_
                             _%$%e344608344793%_
                             _%$%hd344609344796%_
                             _%$%tl344610344798%_
                             _%$%e344611344801%_
                             _%$%hd344612344804%_
                             _%$%tl344613344806%_
                             _%$%e344614344809%_
                             _%$%hd344615344812%_
                             _%$%tl344616344814%_
                             _%$%e344617344817%_
                             _%$%hd344618344820%_
                             _%$%tl344619344822%_
                             _%$%e344620344825%_
                             _%$%hd344621344828%_
                             _%$%tl344622344830%_
                             _%$%e344623344833%_
                             _%$%hd344624344836%_
                             _%$%tl344625344838%_))))
                     (_%__match353302353303%_
                      (lambda (_%$%e344570344884%_
                               _%$%hd344571344887%_
                               _%$%tl344572344889%_
                               _%$%e344573344892%_
                               _%$%hd344574344895%_
                               _%$%tl344575344897%_
                               _%$%e344576344900%_
                               _%$%hd344577344903%_
                               _%$%tl344578344905%_
                               _%$%e344579344908%_
                               _%$%hd344580344911%_
                               _%$%tl344581344913%_
                               _%$%e344582344916%_
                               _%$%hd344583344919%_
                               _%$%tl344584344921%_
                               _%$%e344585344924%_
                               _%$%hd344586344927%_
                               _%$%tl344587344929%_
                               _%$%e344588344932%_
                               _%$%hd344589344935%_
                               _%$%tl344590344937%_
                               _%$%e344591344940%_
                               _%$%hd344592344943%_
                               _%$%tl344593344945%_
                               _%$%e344594344948%_
                               _%$%hd344595344951%_
                               _%$%tl344596344953%_
                               _%$%e344597344956%_
                               _%$%hd344598344959%_
                               _%$%tl344599344961%_
                               _%$%e344600344964%_
                               _%$%hd344601344967%_
                               _%$%tl344602344969%_)
                        (let ((_%$%g344566344972%_ _%$%hd344601344967%_)
                              (_%$%g344567344973%_ _%$%hd344598344959%_)
                              (_%$%g344568344974%_ _%$%hd344589344935%_)
                              (_%$%g344569344975%_ _%$%hd344580344911%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g344569344975%_
                                          'slot-set!))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g344569344975%_
                                          'unchecked-slot-set!)))
                                   (let ((__tmp353693
                                          (##unchecked-structure-ref
                                           _%self344414%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g344568344974%_
                                      __tmp353693)))
                              (_%__kont352933352934%_
                               _%$%g344566344972%_
                               _%$%g344567344973%_
                               _%$%g344568344974%_
                               _%$%g344569344975%_)
                              (_%__kont352939352940%_)))))
                     (_%__match353294353295%_
                      (lambda (_%$%e344570344884%_
                               _%$%hd344571344887%_
                               _%$%tl344572344889%_
                               _%$%e344573344892%_
                               _%$%hd344574344895%_
                               _%$%tl344575344897%_
                               _%$%e344576344900%_
                               _%$%hd344577344903%_
                               _%$%tl344578344905%_
                               _%$%e344579344908%_
                               _%$%hd344580344911%_
                               _%$%tl344581344913%_
                               _%$%e344582344916%_
                               _%$%hd344583344919%_
                               _%$%tl344584344921%_
                               _%$%e344585344924%_
                               _%$%hd344586344927%_
                               _%$%tl344587344929%_
                               _%$%e344588344932%_
                               _%$%hd344589344935%_
                               _%$%tl344590344937%_
                               _%$%e344591344940%_
                               _%$%hd344592344943%_
                               _%$%tl344593344945%_
                               _%$%e344594344948%_
                               _%$%hd344595344951%_
                               _%$%tl344596344953%_
                               _%$%e344597344956%_
                               _%$%hd344598344959%_
                               _%$%tl344599344961%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl344593344945%_))
                            (let ((_%$%e344600344964%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl344593344945%_))))
                              (let ((_%$%tl344602344969%_
                                     (##cdr _%$%e344600344964%_))
                                    (_%$%hd344601344967%_
                                     (##car _%$%e344600344964%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl344602344969%_))
                                    (_%__match353302353303%_
                                     _%$%e344570344884%_
                                     _%$%hd344571344887%_
                                     _%$%tl344572344889%_
                                     _%$%e344573344892%_
                                     _%$%hd344574344895%_
                                     _%$%tl344575344897%_
                                     _%$%e344576344900%_
                                     _%$%hd344577344903%_
                                     _%$%tl344578344905%_
                                     _%$%e344579344908%_
                                     _%$%hd344580344911%_
                                     _%$%tl344581344913%_
                                     _%$%e344582344916%_
                                     _%$%hd344583344919%_
                                     _%$%tl344584344921%_
                                     _%$%e344585344924%_
                                     _%$%hd344586344927%_
                                     _%$%tl344587344929%_
                                     _%$%e344588344932%_
                                     _%$%hd344589344935%_
                                     _%$%tl344590344937%_
                                     _%$%e344591344940%_
                                     _%$%hd344592344943%_
                                     _%$%tl344593344945%_
                                     _%$%e344594344948%_
                                     _%$%hd344595344951%_
                                     _%$%tl344596344953%_
                                     _%$%e344597344956%_
                                     _%$%hd344598344959%_
                                     _%$%tl344599344961%_
                                     _%$%e344600344964%_
                                     _%$%hd344601344967%_
                                     _%$%tl344602344969%_)
                                    (_%__kont352939352940%_))))
                            (_%__match353418353419%_
                             _%$%e344570344884%_
                             _%$%hd344571344887%_
                             _%$%tl344572344889%_
                             _%$%e344573344892%_
                             _%$%hd344574344895%_
                             _%$%tl344575344897%_
                             _%$%e344576344900%_
                             _%$%hd344577344903%_
                             _%$%tl344578344905%_
                             _%$%e344579344908%_
                             _%$%hd344580344911%_
                             _%$%tl344581344913%_
                             _%$%e344582344916%_
                             _%$%hd344583344919%_
                             _%$%tl344584344921%_
                             _%$%e344585344924%_
                             _%$%hd344586344927%_
                             _%$%tl344587344929%_
                             _%$%e344588344932%_
                             _%$%hd344589344935%_
                             _%$%tl344590344937%_
                             _%$%e344591344940%_
                             _%$%hd344592344943%_
                             _%$%tl344593344945%_))))
                     (_%__match353216353217%_
                      (lambda (_%$%e344536345053%_
                               _%$%hd344537345056%_
                               _%$%tl344538345058%_
                               _%$%e344539345061%_
                               _%$%hd344540345064%_
                               _%$%tl344541345066%_
                               _%$%e344542345069%_
                               _%$%hd344543345072%_
                               _%$%tl344544345074%_
                               _%$%e344545345077%_
                               _%$%hd344546345080%_
                               _%$%tl344547345082%_
                               _%$%e344548345085%_
                               _%$%hd344549345088%_
                               _%$%tl344550345090%_
                               _%$%e344551345093%_
                               _%$%hd344552345096%_
                               _%$%tl344553345098%_
                               _%$%e344554345101%_
                               _%$%hd344555345104%_
                               _%$%tl344556345106%_
                               _%$%e344557345109%_
                               _%$%hd344558345112%_
                               _%$%tl344559345114%_
                               _%$%e344560345117%_
                               _%$%hd344561345120%_
                               _%$%tl344562345122%_
                               _%$%e344563345125%_
                               _%$%hd344564345128%_
                               _%$%tl344565345130%_)
                        (let ((_%$%g344533345133%_ _%$%hd344564345128%_)
                              (_%$%g344534345134%_ _%$%hd344555345104%_)
                              (_%$%g344535345135%_ _%$%hd344546345080%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g344535345135%_
                                          'slot-ref))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g344535345135%_
                                          'unchecked-slot-ref)))
                                   (let ((__tmp353694
                                          (##unchecked-structure-ref
                                           _%self344414%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g344534345134%_
                                      __tmp353694)))
                              (_%__kont352931352932%_
                               _%$%g344533345133%_
                               _%$%g344534345134%_
                               _%$%g344535345135%_)
                              (_%__match353420353421%_
                               _%$%e344536345053%_
                               _%$%hd344537345056%_
                               _%$%tl344538345058%_
                               _%$%e344539345061%_
                               _%$%hd344540345064%_
                               _%$%tl344541345066%_
                               _%$%e344542345069%_
                               _%$%hd344543345072%_
                               _%$%tl344544345074%_
                               _%$%e344545345077%_
                               _%$%hd344546345080%_
                               _%$%tl344547345082%_
                               _%$%e344548345085%_
                               _%$%hd344549345088%_
                               _%$%tl344550345090%_
                               _%$%e344551345093%_
                               _%$%hd344552345096%_
                               _%$%tl344553345098%_
                               _%$%e344554345101%_
                               _%$%hd344555345104%_
                               _%$%tl344556345106%_
                               _%$%e344557345109%_
                               _%$%hd344558345112%_
                               _%$%tl344559345114%_)))))
                     (_%__match353214353215%_
                      (lambda (_%$%e344536345053%_
                               _%$%hd344537345056%_
                               _%$%tl344538345058%_
                               _%$%e344539345061%_
                               _%$%hd344540345064%_
                               _%$%tl344541345066%_
                               _%$%e344542345069%_
                               _%$%hd344543345072%_
                               _%$%tl344544345074%_
                               _%$%e344545345077%_
                               _%$%hd344546345080%_
                               _%$%tl344547345082%_
                               _%$%e344548345085%_
                               _%$%hd344549345088%_
                               _%$%tl344550345090%_
                               _%$%e344551345093%_
                               _%$%hd344552345096%_
                               _%$%tl344553345098%_
                               _%$%e344554345101%_
                               _%$%hd344555345104%_
                               _%$%tl344556345106%_
                               _%$%e344557345109%_
                               _%$%hd344558345112%_
                               _%$%tl344559345114%_
                               _%$%e344560345117%_
                               _%$%hd344561345120%_
                               _%$%tl344562345122%_
                               _%$%e344563345125%_
                               _%$%hd344564345128%_
                               _%$%tl344565345130%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl344559345114%_))
                            (_%__match353216353217%_
                             _%$%e344536345053%_
                             _%$%hd344537345056%_
                             _%$%tl344538345058%_
                             _%$%e344539345061%_
                             _%$%hd344540345064%_
                             _%$%tl344541345066%_
                             _%$%e344542345069%_
                             _%$%hd344543345072%_
                             _%$%tl344544345074%_
                             _%$%e344545345077%_
                             _%$%hd344546345080%_
                             _%$%tl344547345082%_
                             _%$%e344548345085%_
                             _%$%hd344549345088%_
                             _%$%tl344550345090%_
                             _%$%e344551345093%_
                             _%$%hd344552345096%_
                             _%$%tl344553345098%_
                             _%$%e344554345101%_
                             _%$%hd344555345104%_
                             _%$%tl344556345106%_
                             _%$%e344557345109%_
                             _%$%hd344558345112%_
                             _%$%tl344559345114%_
                             _%$%e344560345117%_
                             _%$%hd344561345120%_
                             _%$%tl344562345122%_
                             _%$%e344563345125%_
                             _%$%hd344564345128%_
                             _%$%tl344565345130%_)
                            (_%__match353294353295%_
                             _%$%e344536345053%_
                             _%$%hd344537345056%_
                             _%$%tl344538345058%_
                             _%$%e344539345061%_
                             _%$%hd344540345064%_
                             _%$%tl344541345066%_
                             _%$%e344542345069%_
                             _%$%hd344543345072%_
                             _%$%tl344544345074%_
                             _%$%e344545345077%_
                             _%$%hd344546345080%_
                             _%$%tl344547345082%_
                             _%$%e344548345085%_
                             _%$%hd344549345088%_
                             _%$%tl344550345090%_
                             _%$%e344551345093%_
                             _%$%hd344552345096%_
                             _%$%tl344553345098%_
                             _%$%e344554345101%_
                             _%$%hd344555345104%_
                             _%$%tl344556345106%_
                             _%$%e344557345109%_
                             _%$%hd344558345112%_
                             _%$%tl344559345114%_
                             _%$%e344560345117%_
                             _%$%hd344561345120%_
                             _%$%tl344562345122%_
                             _%$%e344563345125%_
                             _%$%hd344564345128%_
                             _%$%tl344565345130%_))))
                     (_%__match353204353205%_
                      (lambda (_%$%e344536345053%_
                               _%$%hd344537345056%_
                               _%$%tl344538345058%_
                               _%$%e344539345061%_
                               _%$%hd344540345064%_
                               _%$%tl344541345066%_
                               _%$%e344542345069%_
                               _%$%hd344543345072%_
                               _%$%tl344544345074%_
                               _%$%e344545345077%_
                               _%$%hd344546345080%_
                               _%$%tl344547345082%_
                               _%$%e344548345085%_
                               _%$%hd344549345088%_
                               _%$%tl344550345090%_
                               _%$%e344551345093%_
                               _%$%hd344552345096%_
                               _%$%tl344553345098%_
                               _%$%e344554345101%_
                               _%$%hd344555345104%_
                               _%$%tl344556345106%_
                               _%$%e344557345109%_
                               _%$%hd344558345112%_
                               _%$%tl344559345114%_
                               _%$%e344560345117%_
                               _%$%hd344561345120%_
                               _%$%tl344562345122%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#quote
                               _%$%hd344561345120%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl344562345122%_))
                                (let ((_%$%e344563345125%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl344562345122%_))))
                                  (let ((_%$%tl344565345130%_
                                         (##cdr _%$%e344563345125%_))
                                        (_%$%hd344564345128%_
                                         (##car _%$%e344563345125%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl344565345130%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl344559345114%_))
                                            (_%__match353216353217%_
                                             _%$%e344536345053%_
                                             _%$%hd344537345056%_
                                             _%$%tl344538345058%_
                                             _%$%e344539345061%_
                                             _%$%hd344540345064%_
                                             _%$%tl344541345066%_
                                             _%$%e344542345069%_
                                             _%$%hd344543345072%_
                                             _%$%tl344544345074%_
                                             _%$%e344545345077%_
                                             _%$%hd344546345080%_
                                             _%$%tl344547345082%_
                                             _%$%e344548345085%_
                                             _%$%hd344549345088%_
                                             _%$%tl344550345090%_
                                             _%$%e344551345093%_
                                             _%$%hd344552345096%_
                                             _%$%tl344553345098%_
                                             _%$%e344554345101%_
                                             _%$%hd344555345104%_
                                             _%$%tl344556345106%_
                                             _%$%e344557345109%_
                                             _%$%hd344558345112%_
                                             _%$%tl344559345114%_
                                             _%$%e344560345117%_
                                             _%$%hd344561345120%_
                                             _%$%tl344562345122%_
                                             _%$%e344563345125%_
                                             _%$%hd344564345128%_
                                             _%$%tl344565345130%_)
                                            (_%__match353294353295%_
                                             _%$%e344536345053%_
                                             _%$%hd344537345056%_
                                             _%$%tl344538345058%_
                                             _%$%e344539345061%_
                                             _%$%hd344540345064%_
                                             _%$%tl344541345066%_
                                             _%$%e344542345069%_
                                             _%$%hd344543345072%_
                                             _%$%tl344544345074%_
                                             _%$%e344545345077%_
                                             _%$%hd344546345080%_
                                             _%$%tl344547345082%_
                                             _%$%e344548345085%_
                                             _%$%hd344549345088%_
                                             _%$%tl344550345090%_
                                             _%$%e344551345093%_
                                             _%$%hd344552345096%_
                                             _%$%tl344553345098%_
                                             _%$%e344554345101%_
                                             _%$%hd344555345104%_
                                             _%$%tl344556345106%_
                                             _%$%e344557345109%_
                                             _%$%hd344558345112%_
                                             _%$%tl344559345114%_
                                             _%$%e344560345117%_
                                             _%$%hd344561345120%_
                                             _%$%tl344562345122%_
                                             _%$%e344563345125%_
                                             _%$%hd344564345128%_
                                             _%$%tl344565345130%_))
                                        (_%__match353418353419%_
                                         _%$%e344536345053%_
                                         _%$%hd344537345056%_
                                         _%$%tl344538345058%_
                                         _%$%e344539345061%_
                                         _%$%hd344540345064%_
                                         _%$%tl344541345066%_
                                         _%$%e344542345069%_
                                         _%$%hd344543345072%_
                                         _%$%tl344544345074%_
                                         _%$%e344545345077%_
                                         _%$%hd344546345080%_
                                         _%$%tl344547345082%_
                                         _%$%e344548345085%_
                                         _%$%hd344549345088%_
                                         _%$%tl344550345090%_
                                         _%$%e344551345093%_
                                         _%$%hd344552345096%_
                                         _%$%tl344553345098%_
                                         _%$%e344554345101%_
                                         _%$%hd344555345104%_
                                         _%$%tl344556345106%_
                                         _%$%e344557345109%_
                                         _%$%hd344558345112%_
                                         _%$%tl344559345114%_))))
                                (_%__match353418353419%_
                                 _%$%e344536345053%_
                                 _%$%hd344537345056%_
                                 _%$%tl344538345058%_
                                 _%$%e344539345061%_
                                 _%$%hd344540345064%_
                                 _%$%tl344541345066%_
                                 _%$%e344542345069%_
                                 _%$%hd344543345072%_
                                 _%$%tl344544345074%_
                                 _%$%e344545345077%_
                                 _%$%hd344546345080%_
                                 _%$%tl344547345082%_
                                 _%$%e344548345085%_
                                 _%$%hd344549345088%_
                                 _%$%tl344550345090%_
                                 _%$%e344551345093%_
                                 _%$%hd344552345096%_
                                 _%$%tl344553345098%_
                                 _%$%e344554345101%_
                                 _%$%hd344555345104%_
                                 _%$%tl344556345106%_
                                 _%$%e344557345109%_
                                 _%$%hd344558345112%_
                                 _%$%tl344559345114%_))
                            (_%__match353418353419%_
                             _%$%e344536345053%_
                             _%$%hd344537345056%_
                             _%$%tl344538345058%_
                             _%$%e344539345061%_
                             _%$%hd344540345064%_
                             _%$%tl344541345066%_
                             _%$%e344542345069%_
                             _%$%hd344543345072%_
                             _%$%tl344544345074%_
                             _%$%e344545345077%_
                             _%$%hd344546345080%_
                             _%$%tl344547345082%_
                             _%$%e344548345085%_
                             _%$%hd344549345088%_
                             _%$%tl344550345090%_
                             _%$%e344551345093%_
                             _%$%hd344552345096%_
                             _%$%tl344553345098%_
                             _%$%e344554345101%_
                             _%$%hd344555345104%_
                             _%$%tl344556345106%_
                             _%$%e344557345109%_
                             _%$%hd344558345112%_
                             _%$%tl344559345114%_))))
                     (_%__match353136353137%_
                      (lambda (_%$%e344485345209%_
                               _%$%hd344486345212%_
                               _%$%tl344487345214%_
                               _%$%e344488345217%_
                               _%$%hd344489345220%_
                               _%$%tl344490345222%_
                               _%$%e344491345225%_
                               _%$%hd344492345228%_
                               _%$%tl344493345230%_
                               _%$%e344494345233%_
                               _%$%hd344495345236%_
                               _%$%tl344496345238%_
                               _%$%e344497345241%_
                               _%$%hd344498345244%_
                               _%$%tl344499345246%_
                               _%$%e344500345249%_
                               _%$%hd344501345252%_
                               _%$%tl344502345254%_
                               _%$%e344503345257%_
                               _%$%hd344504345260%_
                               _%$%tl344505345262%_
                               _%$%e344506345265%_
                               _%$%hd344507345268%_
                               _%$%tl344508345270%_
                               _%$%e344509345273%_
                               _%$%hd344510345276%_
                               _%$%tl344511345278%_
                               _%$%e344512345281%_
                               _%$%hd344513345284%_
                               _%$%tl344514345286%_
                               _%$%e344515345289%_
                               _%$%hd344516345292%_
                               _%$%tl344517345294%_
                               _%$%e344518345297%_
                               _%$%hd344519345300%_
                               _%$%tl344520345302%_
                               _%$%e344521345305%_
                               _%$%hd344522345308%_
                               _%$%tl344523345310%_
                               _%__splice352929352930%_
                               _%$%target344524345313%_
                               _%$%tl344526345315%_)
                        (letrec ((_%$%loop344527345318%_
                                  (lambda (_%$%hd344525345321%_
                                           _%$%args344531345323%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd344525345321%_))
                                        (let ((_%$%e344528345325%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd344525345321%_))))
                                          (let ((_%$%lp-tl344530345330%_
                                                 (##cdr _%$%e344528345325%_))
                                                (_%$%lp-hd344529345328%_
                                                 (##car _%$%e344528345325%_)))
                                            (let ((__tmp353695
                                                   (cons _%$%lp-hd344529345328%_
                                                         _%$%args344531345323%_)))
                                              (declare (not safe))
                                              (_%$%loop344527345318%_
                                               _%$%lp-tl344530345330%_
                                               __tmp353695))))
                                        (let ((_%$%args344532345333%_
                                               (reverse _%$%args344531345323%_)))
                                          (let ((_%$%g344480345335%_
                                                 _%$%args344532345333%_)
                                                (_%$%g344481345336%_
                                                 _%$%hd344522345308%_)
                                                (_%$%g344482345337%_
                                                 _%$%hd344513345284%_)
                                                (_%$%g344483345338%_
                                                 _%$%hd344504345260%_)
                                                (_%$%g344484345339%_
                                                 _%$%hd344495345236%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g344484345339%_
                                                        'apply))
                                                     (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g344483345338%_
                                                        'call-method))
                                                     (let ((__tmp353696
                                                            (##unchecked-structure-ref
                                                             _%self344414%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g344482345337%_
                                                        __tmp353696)))
                                                (_%__kont352927352928%_
                                                 _%$%g344480345335%_
                                                 _%$%g344481345336%_
                                                 _%$%g344482345337%_
                                                 _%$%g344483345338%_
                                                 _%$%g344484345339%_)
                                                (_%__kont352939352940%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop344527345318%_
                             _%$%target344524345313%_
                             '())))))
                     (_%__match353094353095%_
                      (lambda (_%$%e344485345209%_
                               _%$%hd344486345212%_
                               _%$%tl344487345214%_
                               _%$%e344488345217%_
                               _%$%hd344489345220%_
                               _%$%tl344490345222%_
                               _%$%e344491345225%_
                               _%$%hd344492345228%_
                               _%$%tl344493345230%_
                               _%$%e344494345233%_
                               _%$%hd344495345236%_
                               _%$%tl344496345238%_
                               _%$%e344497345241%_
                               _%$%hd344498345244%_
                               _%$%tl344499345246%_
                               _%$%e344500345249%_
                               _%$%hd344501345252%_
                               _%$%tl344502345254%_
                               _%$%e344503345257%_
                               _%$%hd344504345260%_
                               _%$%tl344505345262%_
                               _%$%e344506345265%_
                               _%$%hd344507345268%_
                               _%$%tl344508345270%_
                               _%$%e344509345273%_
                               _%$%hd344510345276%_
                               _%$%tl344511345278%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd344510345276%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl344511345278%_))
                                (let ((_%$%e344512345281%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl344511345278%_))))
                                  (let ((_%$%tl344514345286%_
                                         (##cdr _%$%e344512345281%_))
                                        (_%$%hd344513345284%_
                                         (##car _%$%e344512345281%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl344514345286%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl344508345270%_))
                                            (let ((_%$%e344515345289%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl344508345270%_))))
                                              (let ((_%$%tl344517345294%_
                                                     (##cdr _%$%e344515345289%_))
                                                    (_%$%hd344516345292%_
                                                     (##car _%$%e344515345289%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd344516345292%_))
                                                    (let ((_%$%e344518345297%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd344516345292%_))))
                                                      (let ((_%$%tl344520345302%_
                                                             (##cdr _%$%e344518345297%_))
                                                            (_%$%hd344519345300%_
                                                             (##car _%$%e344518345297%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd344519345300%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd344519345300%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl344520345302%_))
                            (let ((_%$%e344521345305%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl344520345302%_))))
                              (let ((_%$%tl344523345310%_
                                     (##cdr _%$%e344521345305%_))
                                    (_%$%hd344522345308%_
                                     (##car _%$%e344521345305%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl344523345310%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl344517345294%_))
                                        (let ((_%__splice352929352930%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl344517345294%_
                                                  '0))))
                                          (let ((_%$%tl344526345315%_
                                                 (##vector-ref
                                                  _%__splice352929352930%_
                                                  '1))
                                                (_%$%target344524345313%_
                                                 (##vector-ref
                                                  _%__splice352929352930%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl344526345315%_))
                                                (_%__match353136353137%_
                                                 _%$%e344485345209%_
                                                 _%$%hd344486345212%_
                                                 _%$%tl344487345214%_
                                                 _%$%e344488345217%_
                                                 _%$%hd344489345220%_
                                                 _%$%tl344490345222%_
                                                 _%$%e344491345225%_
                                                 _%$%hd344492345228%_
                                                 _%$%tl344493345230%_
                                                 _%$%e344494345233%_
                                                 _%$%hd344495345236%_
                                                 _%$%tl344496345238%_
                                                 _%$%e344497345241%_
                                                 _%$%hd344498345244%_
                                                 _%$%tl344499345246%_
                                                 _%$%e344500345249%_
                                                 _%$%hd344501345252%_
                                                 _%$%tl344502345254%_
                                                 _%$%e344503345257%_
                                                 _%$%hd344504345260%_
                                                 _%$%tl344505345262%_
                                                 _%$%e344506345265%_
                                                 _%$%hd344507345268%_
                                                 _%$%tl344508345270%_
                                                 _%$%e344509345273%_
                                                 _%$%hd344510345276%_
                                                 _%$%tl344511345278%_
                                                 _%$%e344512345281%_
                                                 _%$%hd344513345284%_
                                                 _%$%tl344514345286%_
                                                 _%$%e344515345289%_
                                                 _%$%hd344516345292%_
                                                 _%$%tl344517345294%_
                                                 _%$%e344518345297%_
                                                 _%$%hd344519345300%_
                                                 _%$%tl344520345302%_
                                                 _%$%e344521345305%_
                                                 _%$%hd344522345308%_
                                                 _%$%tl344523345310%_
                                                 _%__splice352929352930%_
                                                 _%$%target344524345313%_
                                                 _%$%tl344526345315%_)
                                                (_%__kont352939352940%_))))
                                        (_%__kont352939352940%_))
                                    (_%__kont352939352940%_))))
                            (_%__kont352939352940%_))
                        (_%__kont352939352940%_))
                    (_%__kont352939352940%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont352939352940%_))))
                                            (_%__match353418353419%_
                                             _%$%e344485345209%_
                                             _%$%hd344486345212%_
                                             _%$%tl344487345214%_
                                             _%$%e344488345217%_
                                             _%$%hd344489345220%_
                                             _%$%tl344490345222%_
                                             _%$%e344491345225%_
                                             _%$%hd344492345228%_
                                             _%$%tl344493345230%_
                                             _%$%e344494345233%_
                                             _%$%hd344495345236%_
                                             _%$%tl344496345238%_
                                             _%$%e344497345241%_
                                             _%$%hd344498345244%_
                                             _%$%tl344499345246%_
                                             _%$%e344500345249%_
                                             _%$%hd344501345252%_
                                             _%$%tl344502345254%_
                                             _%$%e344503345257%_
                                             _%$%hd344504345260%_
                                             _%$%tl344505345262%_
                                             _%$%e344506345265%_
                                             _%$%hd344507345268%_
                                             _%$%tl344508345270%_))
                                        (_%__match353418353419%_
                                         _%$%e344485345209%_
                                         _%$%hd344486345212%_
                                         _%$%tl344487345214%_
                                         _%$%e344488345217%_
                                         _%$%hd344489345220%_
                                         _%$%tl344490345222%_
                                         _%$%e344491345225%_
                                         _%$%hd344492345228%_
                                         _%$%tl344493345230%_
                                         _%$%e344494345233%_
                                         _%$%hd344495345236%_
                                         _%$%tl344496345238%_
                                         _%$%e344497345241%_
                                         _%$%hd344498345244%_
                                         _%$%tl344499345246%_
                                         _%$%e344500345249%_
                                         _%$%hd344501345252%_
                                         _%$%tl344502345254%_
                                         _%$%e344503345257%_
                                         _%$%hd344504345260%_
                                         _%$%tl344505345262%_
                                         _%$%e344506345265%_
                                         _%$%hd344507345268%_
                                         _%$%tl344508345270%_))))
                                (_%__match353418353419%_
                                 _%$%e344485345209%_
                                 _%$%hd344486345212%_
                                 _%$%tl344487345214%_
                                 _%$%e344488345217%_
                                 _%$%hd344489345220%_
                                 _%$%tl344490345222%_
                                 _%$%e344491345225%_
                                 _%$%hd344492345228%_
                                 _%$%tl344493345230%_
                                 _%$%e344494345233%_
                                 _%$%hd344495345236%_
                                 _%$%tl344496345238%_
                                 _%$%e344497345241%_
                                 _%$%hd344498345244%_
                                 _%$%tl344499345246%_
                                 _%$%e344500345249%_
                                 _%$%hd344501345252%_
                                 _%$%tl344502345254%_
                                 _%$%e344503345257%_
                                 _%$%hd344504345260%_
                                 _%$%tl344505345262%_
                                 _%$%e344506345265%_
                                 _%$%hd344507345268%_
                                 _%$%tl344508345270%_))
                            (_%__match353204353205%_
                             _%$%e344485345209%_
                             _%$%hd344486345212%_
                             _%$%tl344487345214%_
                             _%$%e344488345217%_
                             _%$%hd344489345220%_
                             _%$%tl344490345222%_
                             _%$%e344491345225%_
                             _%$%hd344492345228%_
                             _%$%tl344493345230%_
                             _%$%e344494345233%_
                             _%$%hd344495345236%_
                             _%$%tl344496345238%_
                             _%$%e344497345241%_
                             _%$%hd344498345244%_
                             _%$%tl344499345246%_
                             _%$%e344500345249%_
                             _%$%hd344501345252%_
                             _%$%tl344502345254%_
                             _%$%e344503345257%_
                             _%$%hd344504345260%_
                             _%$%tl344505345262%_
                             _%$%e344506345265%_
                             _%$%hd344507345268%_
                             _%$%tl344508345270%_
                             _%$%e344509345273%_
                             _%$%hd344510345276%_
                             _%$%tl344511345278%_))))
                     (_%__match353026353027%_
                      (lambda (_%$%e344441345434%_
                               _%$%hd344442345437%_
                               _%$%tl344443345439%_
                               _%$%e344444345442%_
                               _%$%hd344445345445%_
                               _%$%tl344446345447%_
                               _%$%e344447345450%_
                               _%$%hd344448345453%_
                               _%$%tl344449345455%_
                               _%$%e344450345458%_
                               _%$%hd344451345461%_
                               _%$%tl344452345463%_
                               _%$%e344453345466%_
                               _%$%hd344454345469%_
                               _%$%tl344455345471%_
                               _%$%e344456345474%_
                               _%$%hd344457345477%_
                               _%$%tl344458345479%_
                               _%$%e344459345482%_
                               _%$%hd344460345485%_
                               _%$%tl344461345487%_
                               _%$%e344462345490%_
                               _%$%hd344463345493%_
                               _%$%tl344464345495%_
                               _%$%e344465345498%_
                               _%$%hd344466345501%_
                               _%$%tl344467345503%_
                               _%$%e344468345506%_
                               _%$%hd344469345509%_
                               _%$%tl344470345511%_
                               _%__splice352925352926%_
                               _%$%target344471345514%_
                               _%$%tl344473345516%_)
                        (letrec ((_%$%loop344474345519%_
                                  (lambda (_%$%hd344472345522%_
                                           _%$%args344478345524%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd344472345522%_))
                                        (let ((_%$%e344475345526%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd344472345522%_))))
                                          (let ((_%$%lp-tl344477345531%_
                                                 (##cdr _%$%e344475345526%_))
                                                (_%$%lp-hd344476345529%_
                                                 (##car _%$%e344475345526%_)))
                                            (let ((__tmp353697
                                                   (cons _%$%lp-hd344476345529%_
                                                         _%$%args344478345524%_)))
                                              (declare (not safe))
                                              (_%$%loop344474345519%_
                                               _%$%lp-tl344477345531%_
                                               __tmp353697))))
                                        (let ((_%$%args344479345534%_
                                               (reverse _%$%args344478345524%_)))
                                          (let ((_%$%g344437345536%_
                                                 _%$%args344479345534%_)
                                                (_%$%g344438345537%_
                                                 _%$%hd344469345509%_)
                                                (_%$%g344439345538%_
                                                 _%$%hd344460345485%_)
                                                (_%$%g344440345539%_
                                                 _%$%hd344451345461%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g344440345539%_
                                                        'call-method))
                                                     (let ((__tmp353698
                                                            (##unchecked-structure-ref
                                                             _%self344414%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g344439345538%_
                                                        __tmp353698)))
                                                (_%__kont352923352924%_
                                                 _%$%g344437345536%_
                                                 _%$%g344438345537%_
                                                 _%$%g344439345538%_
                                                 _%$%g344440345539%_)
                                                (_%__match353214353215%_
                                                 _%$%e344441345434%_
                                                 _%$%hd344442345437%_
                                                 _%$%tl344443345439%_
                                                 _%$%e344444345442%_
                                                 _%$%hd344445345445%_
                                                 _%$%tl344446345447%_
                                                 _%$%e344447345450%_
                                                 _%$%hd344448345453%_
                                                 _%$%tl344449345455%_
                                                 _%$%e344450345458%_
                                                 _%$%hd344451345461%_
                                                 _%$%tl344452345463%_
                                                 _%$%e344453345466%_
                                                 _%$%hd344454345469%_
                                                 _%$%tl344455345471%_
                                                 _%$%e344456345474%_
                                                 _%$%hd344457345477%_
                                                 _%$%tl344458345479%_
                                                 _%$%e344459345482%_
                                                 _%$%hd344460345485%_
                                                 _%$%tl344461345487%_
                                                 _%$%e344462345490%_
                                                 _%$%hd344463345493%_
                                                 _%$%tl344464345495%_
                                                 _%$%e344465345498%_
                                                 _%$%hd344466345501%_
                                                 _%$%tl344467345503%_
                                                 _%$%e344468345506%_
                                                 _%$%hd344469345509%_
                                                 _%$%tl344470345511%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop344474345519%_
                             _%$%target344471345514%_
                             '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx352921352922%_))
                    (let ((_%$%e344441345434%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx352921352922%_))))
                      (let ((_%$%tl344443345439%_ (##cdr _%$%e344441345434%_))
                            (_%$%hd344442345437%_ (##car _%$%e344441345434%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl344443345439%_))
                            (let ((_%$%e344444345442%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl344443345439%_))))
                              (let ((_%$%tl344446345447%_
                                     (##cdr _%$%e344444345442%_))
                                    (_%$%hd344445345445%_
                                     (##car _%$%e344444345442%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd344445345445%_))
                                    (let ((_%$%e344447345450%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd344445345445%_))))
                                      (let ((_%$%tl344449345455%_
                                             (##cdr _%$%e344447345450%_))
                                            (_%$%hd344448345453%_
                                             (##car _%$%e344447345450%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd344448345453%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd344448345453%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl344449345455%_))
                                                    (let ((_%$%e344450345458%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl344449345455%_))))
                                                      (let ((_%$%tl344452345463%_
                                                             (##cdr _%$%e344450345458%_))
                                                            (_%$%hd344451345461%_
                                                             (##car _%$%e344450345458%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl344452345463%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl344446345447%_))
                        (let ((_%$%e344453345466%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl344446345447%_))))
                          (let ((_%$%tl344455345471%_
                                 (##cdr _%$%e344453345466%_))
                                (_%$%hd344454345469%_
                                 (##car _%$%e344453345466%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd344454345469%_))
                                (let ((_%$%e344456345474%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd344454345469%_))))
                                  (let ((_%$%tl344458345479%_
                                         (##cdr _%$%e344456345474%_))
                                        (_%$%hd344457345477%_
                                         (##car _%$%e344456345474%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd344457345477%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd344457345477%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl344458345479%_))
                                                (let ((_%$%e344459345482%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl344458345479%_))))
                                                  (let ((_%$%tl344461345487%_
                                                         (##cdr _%$%e344459345482%_))
                                                        (_%$%hd344460345485%_
                                                         (##car _%$%e344459345482%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl344461345487%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl344455345471%_))
                                                            (let ((_%$%e344462345490%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl344455345471%_))))
                      (let ((_%$%tl344464345495%_ (##cdr _%$%e344462345490%_))
                            (_%$%hd344463345493%_ (##car _%$%e344462345490%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd344463345493%_))
                            (let ((_%$%e344465345498%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd344463345493%_))))
                              (let ((_%$%tl344467345503%_
                                     (##cdr _%$%e344465345498%_))
                                    (_%$%hd344466345501%_
                                     (##car _%$%e344465345498%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd344466345501%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#quote
                                           _%$%hd344466345501%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl344467345503%_))
                                            (let ((_%$%e344468345506%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl344467345503%_))))
                                              (let ((_%$%tl344470345511%_
                                                     (##cdr _%$%e344468345506%_))
                                                    (_%$%hd344469345509%_
                                                     (##car _%$%e344468345506%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl344470345511%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%tl344464345495%_))
                                                        (let ((_%__splice352925352926%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice->vector
                          _%$%tl344464345495%_
                          '0))))
                  (let ((_%$%tl344473345516%_
                         (##vector-ref _%__splice352925352926%_ '1))
                        (_%$%target344471345514%_
                         (##vector-ref _%__splice352925352926%_ '0)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl344473345516%_))
                        (_%__match353026353027%_
                         _%$%e344441345434%_
                         _%$%hd344442345437%_
                         _%$%tl344443345439%_
                         _%$%e344444345442%_
                         _%$%hd344445345445%_
                         _%$%tl344446345447%_
                         _%$%e344447345450%_
                         _%$%hd344448345453%_
                         _%$%tl344449345455%_
                         _%$%e344450345458%_
                         _%$%hd344451345461%_
                         _%$%tl344452345463%_
                         _%$%e344453345466%_
                         _%$%hd344454345469%_
                         _%$%tl344455345471%_
                         _%$%e344456345474%_
                         _%$%hd344457345477%_
                         _%$%tl344458345479%_
                         _%$%e344459345482%_
                         _%$%hd344460345485%_
                         _%$%tl344461345487%_
                         _%$%e344462345490%_
                         _%$%hd344463345493%_
                         _%$%tl344464345495%_
                         _%$%e344465345498%_
                         _%$%hd344466345501%_
                         _%$%tl344467345503%_
                         _%$%e344468345506%_
                         _%$%hd344469345509%_
                         _%$%tl344470345511%_
                         _%__splice352925352926%_
                         _%$%target344471345514%_
                         _%$%tl344473345516%_)
                        (_%__match353214353215%_
                         _%$%e344441345434%_
                         _%$%hd344442345437%_
                         _%$%tl344443345439%_
                         _%$%e344444345442%_
                         _%$%hd344445345445%_
                         _%$%tl344446345447%_
                         _%$%e344447345450%_
                         _%$%hd344448345453%_
                         _%$%tl344449345455%_
                         _%$%e344450345458%_
                         _%$%hd344451345461%_
                         _%$%tl344452345463%_
                         _%$%e344453345466%_
                         _%$%hd344454345469%_
                         _%$%tl344455345471%_
                         _%$%e344456345474%_
                         _%$%hd344457345477%_
                         _%$%tl344458345479%_
                         _%$%e344459345482%_
                         _%$%hd344460345485%_
                         _%$%tl344461345487%_
                         _%$%e344462345490%_
                         _%$%hd344463345493%_
                         _%$%tl344464345495%_
                         _%$%e344465345498%_
                         _%$%hd344466345501%_
                         _%$%tl344467345503%_
                         _%$%e344468345506%_
                         _%$%hd344469345509%_
                         _%$%tl344470345511%_))))
                (_%__match353214353215%_
                 _%$%e344441345434%_
                 _%$%hd344442345437%_
                 _%$%tl344443345439%_
                 _%$%e344444345442%_
                 _%$%hd344445345445%_
                 _%$%tl344446345447%_
                 _%$%e344447345450%_
                 _%$%hd344448345453%_
                 _%$%tl344449345455%_
                 _%$%e344450345458%_
                 _%$%hd344451345461%_
                 _%$%tl344452345463%_
                 _%$%e344453345466%_
                 _%$%hd344454345469%_
                 _%$%tl344455345471%_
                 _%$%e344456345474%_
                 _%$%hd344457345477%_
                 _%$%tl344458345479%_
                 _%$%e344459345482%_
                 _%$%hd344460345485%_
                 _%$%tl344461345487%_
                 _%$%e344462345490%_
                 _%$%hd344463345493%_
                 _%$%tl344464345495%_
                 _%$%e344465345498%_
                 _%$%hd344466345501%_
                 _%$%tl344467345503%_
                 _%$%e344468345506%_
                 _%$%hd344469345509%_
                 _%$%tl344470345511%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match353418353419%_
                                                     _%$%e344441345434%_
                                                     _%$%hd344442345437%_
                                                     _%$%tl344443345439%_
                                                     _%$%e344444345442%_
                                                     _%$%hd344445345445%_
                                                     _%$%tl344446345447%_
                                                     _%$%e344447345450%_
                                                     _%$%hd344448345453%_
                                                     _%$%tl344449345455%_
                                                     _%$%e344450345458%_
                                                     _%$%hd344451345461%_
                                                     _%$%tl344452345463%_
                                                     _%$%e344453345466%_
                                                     _%$%hd344454345469%_
                                                     _%$%tl344455345471%_
                                                     _%$%e344456345474%_
                                                     _%$%hd344457345477%_
                                                     _%$%tl344458345479%_
                                                     _%$%e344459345482%_
                                                     _%$%hd344460345485%_
                                                     _%$%tl344461345487%_
                                                     _%$%e344462345490%_
                                                     _%$%hd344463345493%_
                                                     _%$%tl344464345495%_))))
                                            (_%__match353418353419%_
                                             _%$%e344441345434%_
                                             _%$%hd344442345437%_
                                             _%$%tl344443345439%_
                                             _%$%e344444345442%_
                                             _%$%hd344445345445%_
                                             _%$%tl344446345447%_
                                             _%$%e344447345450%_
                                             _%$%hd344448345453%_
                                             _%$%tl344449345455%_
                                             _%$%e344450345458%_
                                             _%$%hd344451345461%_
                                             _%$%tl344452345463%_
                                             _%$%e344453345466%_
                                             _%$%hd344454345469%_
                                             _%$%tl344455345471%_
                                             _%$%e344456345474%_
                                             _%$%hd344457345477%_
                                             _%$%tl344458345479%_
                                             _%$%e344459345482%_
                                             _%$%hd344460345485%_
                                             _%$%tl344461345487%_
                                             _%$%e344462345490%_
                                             _%$%hd344463345493%_
                                             _%$%tl344464345495%_))
                                        (_%__match353094353095%_
                                         _%$%e344441345434%_
                                         _%$%hd344442345437%_
                                         _%$%tl344443345439%_
                                         _%$%e344444345442%_
                                         _%$%hd344445345445%_
                                         _%$%tl344446345447%_
                                         _%$%e344447345450%_
                                         _%$%hd344448345453%_
                                         _%$%tl344449345455%_
                                         _%$%e344450345458%_
                                         _%$%hd344451345461%_
                                         _%$%tl344452345463%_
                                         _%$%e344453345466%_
                                         _%$%hd344454345469%_
                                         _%$%tl344455345471%_
                                         _%$%e344456345474%_
                                         _%$%hd344457345477%_
                                         _%$%tl344458345479%_
                                         _%$%e344459345482%_
                                         _%$%hd344460345485%_
                                         _%$%tl344461345487%_
                                         _%$%e344462345490%_
                                         _%$%hd344463345493%_
                                         _%$%tl344464345495%_
                                         _%$%e344465345498%_
                                         _%$%hd344466345501%_
                                         _%$%tl344467345503%_))
                                    (_%__match353418353419%_
                                     _%$%e344441345434%_
                                     _%$%hd344442345437%_
                                     _%$%tl344443345439%_
                                     _%$%e344444345442%_
                                     _%$%hd344445345445%_
                                     _%$%tl344446345447%_
                                     _%$%e344447345450%_
                                     _%$%hd344448345453%_
                                     _%$%tl344449345455%_
                                     _%$%e344450345458%_
                                     _%$%hd344451345461%_
                                     _%$%tl344452345463%_
                                     _%$%e344453345466%_
                                     _%$%hd344454345469%_
                                     _%$%tl344455345471%_
                                     _%$%e344456345474%_
                                     _%$%hd344457345477%_
                                     _%$%tl344458345479%_
                                     _%$%e344459345482%_
                                     _%$%hd344460345485%_
                                     _%$%tl344461345487%_
                                     _%$%e344462345490%_
                                     _%$%hd344463345493%_
                                     _%$%tl344464345495%_))))
                            (_%__match353418353419%_
                             _%$%e344441345434%_
                             _%$%hd344442345437%_
                             _%$%tl344443345439%_
                             _%$%e344444345442%_
                             _%$%hd344445345445%_
                             _%$%tl344446345447%_
                             _%$%e344447345450%_
                             _%$%hd344448345453%_
                             _%$%tl344449345455%_
                             _%$%e344450345458%_
                             _%$%hd344451345461%_
                             _%$%tl344452345463%_
                             _%$%e344453345466%_
                             _%$%hd344454345469%_
                             _%$%tl344455345471%_
                             _%$%e344456345474%_
                             _%$%hd344457345477%_
                             _%$%tl344458345479%_
                             _%$%e344459345482%_
                             _%$%hd344460345485%_
                             _%$%tl344461345487%_
                             _%$%e344462345490%_
                             _%$%hd344463345493%_
                             _%$%tl344464345495%_))))
                    (_%__match353356353357%_
                     _%$%e344441345434%_
                     _%$%hd344442345437%_
                     _%$%tl344443345439%_
                     _%$%e344444345442%_
                     _%$%hd344445345445%_
                     _%$%tl344446345447%_
                     _%$%e344447345450%_
                     _%$%hd344448345453%_
                     _%$%tl344449345455%_
                     _%$%e344450345458%_
                     _%$%hd344451345461%_
                     _%$%tl344452345463%_
                     _%$%e344453345466%_
                     _%$%hd344454345469%_
                     _%$%tl344455345471%_
                     _%$%e344456345474%_
                     _%$%hd344457345477%_
                     _%$%tl344458345479%_
                     _%$%e344459345482%_
                     _%$%hd344460345485%_
                     _%$%tl344461345487%_))
                (_%__kont352939352940%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont352939352940%_))
                                            (_%__kont352939352940%_))
                                        (_%__kont352939352940%_))))
                                (_%__kont352939352940%_))))
                        (_%__kont352939352940%_))
                    (_%__kont352939352940%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont352939352940%_))
                                                (_%__kont352939352940%_))
                                            (_%__kont352939352940%_))))
                                    (_%__kont352939352940%_))))
                            (_%__kont352939352940%_))))
                    (_%__kont352939352940%_)))))))))
  (define gxc#subst-object-refs-call%
    (lambda (_%self344382%_ _%stx344383%_)
      (let ((_%self344392%_ _%self344382%_))
        (gxc#__subst-object-refs-call% _%self344392%_ _%stx344383%_)))))
