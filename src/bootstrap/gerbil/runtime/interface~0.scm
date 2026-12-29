(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define CastError::t
    (let ((__tmp208800 (list Error::t)))
      (##fast-call
       make-class-type
       'CastError::t
       'CastError
       __tmp208800
       '()
       '()
       ':init!)))
  (define CastError?
    (let () (##fast-call __make-class-predicate CastError::t)))
  (define make-CastError
    (lambda _%$args208780%_
      (##apply make-instance CastError::t _%$args208780%_)))
  (define CastError-continuation
    (let ()
      (##fast-call __make-class-slot-accessor CastError::t 'continuation)))
  (define CastError-message
    (let () (##fast-call __make-class-slot-accessor CastError::t 'message)))
  (define CastError-irritants
    (let () (##fast-call __make-class-slot-accessor CastError::t 'irritants)))
  (define CastError-where
    (let () (##fast-call __make-class-slot-accessor CastError::t 'where)))
  (define CastError-continuation-set!
    (let ()
      (##fast-call __make-class-slot-mutator CastError::t 'continuation)))
  (define CastError-message-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'message)))
  (define CastError-irritants-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'irritants)))
  (define CastError-where-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'where)))
  (define &CastError-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'continuation)))
  (define &CastError-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'message)))
  (define &CastError-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'irritants)))
  (define &CastError-where
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor CastError::t 'where)))
  (define &CastError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       CastError::t
       'continuation)))
  (define &CastError-message-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator CastError::t 'message)))
  (define &CastError-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       CastError::t
       'irritants)))
  (define &CastError-where-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator CastError::t 'where)))
  (define CastError:::init! Error:::init!)
  (let ()
    (##fast-call bind-method!__% CastError::t ':init! CastError:::init! '#f))
  (define raise-cast-error
    (lambda (_%where208654%_ _%message208655%_ . _%irritants208656%_)
      (let ((__tmp208801
             (let ((__obj208793 (##structure CastError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (CastError:::init!
                  __obj208793
                  _%message208655%_
                  'where:
                  _%where208654%_
                  'irritants:
                  _%irritants208656%_))
               __obj208793)))
        (##fast-call raise __tmp208801))))
  (define interface-cast-error? CastError?)
  (define interface-instance::t
    (let ((__tmp208803 (list))
          (__tmp208802 (cons (cons 'struct: '#t) '((print: object)))))
      (##fast-call
       make-class-type
       'interface-instance::t
       'interface-instance
       __tmp208803
       '(object)
       __tmp208802
       '#f)))
  (define interface-instance?
    (let () (##fast-call __make-class-predicate interface-instance::t)))
  (define make-interface-instance
    (lambda _%$args208651%_
      (##apply make-instance interface-instance::t _%$args208651%_)))
  (define interface-instance-object
    (let ()
      (##fast-call __make-class-slot-accessor interface-instance::t 'object)))
  (define interface-instance-object-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-instance::t 'object)))
  (define &interface-instance-object
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-instance::t
       'object)))
  (define &interface-instance-object-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-instance::t
       'object)))
  (define interface-descriptor::t
    (let ((__tmp208805 (list))
          (__tmp208804
           (cons (cons 'struct: '#t)
                 (cons (cons 'final: '#t) '((print: type index))))))
      (##fast-call
       make-class-type
       'interface-descriptor::t
       'interface-descriptor
       __tmp208805
       '(type methods index)
       __tmp208804
       ':init!)))
  (define interface-descriptor?
    (let () (##fast-call __make-class-predicate interface-descriptor::t)))
  (define make-interface-descriptor
    (lambda _%$args208648%_
      (##apply make-instance interface-descriptor::t _%$args208648%_)))
  (define interface-descriptor-type
    (let ()
      (##fast-call __make-class-slot-accessor interface-descriptor::t 'type)))
  (define interface-descriptor-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       interface-descriptor::t
       'methods)))
  (define interface-descriptor-index
    (let ()
      (##fast-call __make-class-slot-accessor interface-descriptor::t 'index)))
  (define interface-descriptor-type-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-descriptor::t 'type)))
  (define interface-descriptor-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       interface-descriptor::t
       'methods)))
  (define interface-descriptor-unchecked-index-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-descriptor::t 'index)))
  (define &interface-descriptor-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'type)))
  (define &interface-descriptor-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'methods)))
  (define &interface-descriptor-index
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'index)))
  (define &interface-descriptor-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'type)))
  (define &interface-descriptor-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'methods)))
  (define &interface-descriptor-unchecked-index-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'index)))
  (define __interface-descriptor-index-set!
    (lambda (_%$obj208623%_ _%index208624%_)
      (let* ((_%$obj208633%_ _%$obj208623%_) (_%index208638%_ _%index208624%_))
        (##unchecked-structure-set!
         _%$obj208633%_
         _%index208638%_
         '3
         '#f
         '#f))))
  (define interface-descriptor-index-set!
    (lambda (_%$obj208590%_ _%index208592%_)
      (let* ((_%$obj208605%_
              (let ((_%val208602%_ _%$obj208590%_))
                (if (##structure-direct-instance-of?
                     _%val208602%_
                     'interface-descriptor::t)
                    _%val208602%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/interface
                         '(interface-descriptor? val)
                         _%val208602%_))
                      '#!void))))
             (_%index208613%_
              (let ((_%val208610%_ _%index208592%_))
                (if (fixnum? _%val208610%_)
                    _%val208610%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/interface
                         '(fixnum? val)
                         _%val208610%_))
                      '#!void)))))
        (__interface-descriptor-index-set! _%$obj208605%_ _%index208613%_))))
  (define __next-interface-index (let ((_%val208587%_ '0)) _%val208587%_))
  (define __next-interface-index-lock (vector '0 '#f))
  (define __get-next-interface-index
    (lambda ()
      (let ()
        (declare (not interrupts-enabled))
        (let _%again208560%_ ((_%spin208563%_ '0))
          (if (##fx= (##vector-cas! __next-interface-index-lock '0 '1 '0) '0)
              (##vector-set! __next-interface-index-lock '1 (current-thread))
              (if (##fx< _%spin208563%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp208806 (##fx+ _%spin208563%_ '1)))
                      (declare (not safe))
                      (_%again208560%_ __tmp208806)))
                  (let ((_%owner208569%_
                         (##vector-ref __next-interface-index-lock '1)))
                    (if (eq? _%owner208569%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner208569%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again208560%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r208582%_
             (let ((_%index208575%_ __next-interface-index))
               (set! __next-interface-index
                     (let ((_%val208579%_
                            (let ((_g208785_ _%index208575%_) (_g208786_ '1))
                              (let ((_g208787_ (##fx+? _g208785_ _g208786_)))
                                (if _g208787_
                                    _g208787_
                                    (fx+ _g208785_ _g208786_))))))
                       _%val208579%_))
               _%index208575%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __next-interface-index-lock '1 '#f)
            (##vector-cas! __next-interface-index-lock '0 '0 '1)))
        _%$r208582%_)))
  (define interface-descriptor:::init!
    (lambda (_%self208507%_ _%type208508%_ _%methods208509%_)
      (let ((_%self208519%_ _%self208507%_))
        (##unchecked-structure-set! _%self208519%_ _%type208508%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self208519%_
         _%methods208509%_
         '2
         '#f
         '#f)
        (let* ((_%$obj208532%_ _%self208519%_)
               (_%index208535%_ (__get-next-interface-index))
               (_%$obj208542%_
                (let ((_%val208539%_ _%$obj208532%_)) _%val208539%_))
               (_%index208553%_
                (let ((_%val208550%_ _%index208535%_)) _%val208550%_)))
          (##unchecked-structure-set!
           _%$obj208542%_
           _%index208553%_
           '3
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     interface-descriptor::t
     ':init!
     interface-descriptor:::init!
     '#f))
  (define prototype-table::t
    (let ((__tmp208808 (list))
          (__tmp208807
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'prototype-table::t
       'prototype-table
       __tmp208808
       '(lock table)
       __tmp208807
       ':init!)))
  (define prototype-table?
    (let () (##fast-call __make-class-predicate prototype-table::t)))
  (define make-prototype-table
    (lambda _%$args208382%_
      (##apply make-instance prototype-table::t _%$args208382%_)))
  (define prototype-table-lock
    (let () (##fast-call __make-class-slot-accessor prototype-table::t 'lock)))
  (define prototype-table-table
    (let ()
      (##fast-call __make-class-slot-accessor prototype-table::t 'table)))
  (define prototype-table-lock-set!
    (let () (##fast-call __make-class-slot-mutator prototype-table::t 'lock)))
  (define prototype-table-table-set!
    (let () (##fast-call __make-class-slot-mutator prototype-table::t 'table)))
  (define &prototype-table-lock
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       prototype-table::t
       'lock)))
  (define &prototype-table-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       prototype-table::t
       'table)))
  (define &prototype-table-lock-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       prototype-table::t
       'lock)))
  (define &prototype-table-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       prototype-table::t
       'table)))
  (define prototype-table:::init!
    (lambda (_%self208359%_)
      (let ((_%self208369%_ _%self208359%_))
        (##unchecked-structure-set! _%self208369%_ (vector '0 '#f) '1 '#f '#f)
        (##unchecked-structure-set!
         _%self208369%_
         (##make-vector __next-interface-index '#f)
         '2
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     prototype-table::t
     ':init!
     prototype-table:::init!
     '#f))
  (define ____prototype-table-get
    (lambda (_%prototable208205%_ _%descriptor208206%_)
      (let* ((_%prototable208215%_ _%prototable208205%_)
             (_%descriptor208220%_ _%descriptor208206%_))
        (declare (not safe) (not interrupts-enabled))
        (let ((_%tab208231%_
               (##unchecked-structure-ref _%prototable208215%_ '2 '#f '#f))
              (_%index208232%_
               (##unchecked-structure-ref _%descriptor208220%_ '3 '#f '#f)))
          (if (##fx< _%index208232%_ (vector-length _%tab208231%_))
              (if (##fx<= '0 _%index208232%_)
                  (##vector-ref _%tab208231%_ _%index208232%_)
                  (vector-ref _%tab208231%_ _%index208232%_))
              '#f)))))
  (define __prototype-table-get
    (lambda (_%prototable208180%_ _%descriptor208181%_)
      (let* ((_%prototable208190%_ _%prototable208180%_)
             (_%descriptor208195%_ _%descriptor208181%_))
        (____prototype-table-get _%prototable208190%_ _%descriptor208195%_))))
  (define ____prototype-table-set!
    (lambda (_%prototable208117%_ _%descriptor208118%_ _%prototype208119%_)
      (let* ((_%prototable208128%_ _%prototable208117%_)
             (_%descriptor208133%_ _%descriptor208118%_))
        (declare (not safe))
        (let ((_%lock208144%_
               (##unchecked-structure-ref _%prototable208128%_ '1 '#f '#f))
              (_%index208145%_
               (##unchecked-structure-ref _%descriptor208133%_ '3 '#f '#f)))
          (let ()
            (declare (not interrupts-enabled))
            (let _%again208152%_ ((_%spin208155%_ '0))
              (if (##fx= (##vector-cas! _%lock208144%_ '0 '1 '0) '0)
                  (##vector-set! _%lock208144%_ '1 (current-thread))
                  (if (##fx< _%spin208155%_ '10)
                      (let ()
                        (##thread-yield!)
                        (_%again208152%_ (##fx+ _%spin208155%_ '1)))
                      (let ((_%owner208161%_ (##vector-ref _%lock208144%_ '1)))
                        (if (eq? _%owner208161%_ (macro-current-thread))
                            (##thread-deadlock-action!)
                            (if (macro-thread-end-condvar _%owner208161%_)
                                (let () (##thread-yield!) (_%again208152%_ '0))
                                (##thread-deadlock-action!))))))))
          (let ((_%$r208175%_
                 (let ((_%tab208167%_
                        (##unchecked-structure-ref
                         _%prototable208128%_
                         '2
                         '#f
                         '#f)))
                   (if (##fx< _%index208145%_ (vector-length _%tab208167%_))
                       (vector-set!
                        _%tab208167%_
                        _%index208145%_
                        _%prototype208119%_)
                       (let ((_%new-size208169%_ __next-interface-index))
                         (if (##fx< _%index208145%_ _%new-size208169%_)
                             (let ((_%new-tab208173%_
                                    (##make-vector _%new-size208169%_ '#f)))
                               (subvector-move!
                                _%tab208167%_
                                '0
                                (vector-length _%tab208167%_)
                                _%new-tab208173%_
                                '0)
                               (if (##fx<= '0 _%index208145%_)
                                   (begin
                                     (##vector-set!
                                      _%new-tab208173%_
                                      _%index208145%_
                                      _%prototype208119%_)
                                     '#!void)
                                   (vector-set!
                                    _%new-tab208173%_
                                    _%index208145%_
                                    _%prototype208119%_))
                               (##unchecked-structure-set!
                                _%prototable208128%_
                                _%new-tab208173%_
                                '2
                                '#f
                                '#f))
                             (error '"interface index out of range"
                                    'interface:
                                    _%descriptor208133%_
                                    'index:
                                    _%index208145%_
                                    'max-index:
                                    _%new-size208169%_)))))))
            (let ()
              (declare (not interrupts-enabled))
              (begin
                (##vector-set! _%lock208144%_ '1 '#f)
                (##vector-cas! _%lock208144%_ '0 '0 '1)))
            _%$r208175%_)))))
  (define __prototype-table-set!
    (lambda (_%prototable208091%_ _%descriptor208092%_ _%prototype208093%_)
      (let* ((_%prototable208102%_ _%prototable208091%_)
             (_%descriptor208107%_ _%descriptor208092%_))
        (____prototype-table-set!
         _%prototable208102%_
         _%descriptor208107%_
         _%prototype208093%_))))
  (define interface-subclass?
    (lambda (_%klass208084%_)
      (let ((_%$%super208085208087%_ (##type-super _%klass208084%_)))
        (if _%$%super208085208087%_
            (let ((_%super208089%_ _%$%super208085208087%_))
              (##fast-call __substruct? _%super208089%_ interface-instance::t))
            '#f))))
  (define class-type-interface-table
    (lambda (_%klass208072%_)
      (let ((_%$e208074%_
             (##unchecked-structure-ref _%klass208072%_ '13 '#f '#f)))
        (if _%$e208074%_
            _%$e208074%_
            (let ((_%tab208078%_
                   (let ((__obj208797
                          (##structure prototype-table::t '#f '#f)))
                     (prototype-table:::init! __obj208797)
                     __obj208797)))
              (##unchecked-structure-set!
               _%klass208072%_
               _%tab208078%_
               '13
               '#f
               '#f)
              _%tab208078%_)))))
  (define create-prototype
    (lambda (_%descriptor207772%_ _%klass207773%_ _%obj-klass207774%_)
      (let ((_%method-table207790%_
             (let* ((_%klass207776%_ _%obj-klass207774%_)
                    (_%klass207783%_
                     (let ((_%val207780%_ _%klass207776%_))
                       (if (##structure-instance-of? _%val207780%_ 'class)
                           _%val207780%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/runtime/interface
                                '(class-type? val)
                                _%val207780%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass207783%_))))
        (let _%loop207793%_ ((_%count207796%_ '0)
                             (_%rest207798%_
                              (##unchecked-structure-ref
                               _%descriptor207772%_
                               '2
                               '#f
                               '#f))
                             (_%methods207800%_ '()))
          (let* ((_%count207812%_ _%count207796%_)
                 (_%$%rest207823207831%_ _%rest207798%_)
                 (_%$%else207825207938%_
                  (lambda ()
                    (let ((_%prototype207839%_
                           (let ((__obj208798
                                  (##make-structure
                                   _%klass207773%_
                                   (##fx+ _%count207812%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj208798 '#f))
                             __obj208798)))
                      (let _%loop207847%_ ((_%off207849%_
                                            (##fx+ _%count207812%_ '1))
                                           (_%rest207851%_ _%methods207800%_))
                        (let* ((_%off207861%_ _%off207849%_)
                               (_%$%rest207872207880%_ _%rest207851%_)
                               (_%$%else207874207919%_
                                (lambda ()
                                  (let ((_%tab207888%_
                                         (class-type-interface-table
                                          _%obj-klass207774%_)))
                                    (let* ((_%prototable207891%_ _%tab207888%_)
                                           (_%descriptor207894%_
                                            _%descriptor207772%_)
                                           (_%prototype207897%_
                                            _%prototype207839%_)
                                           (_%prototable207901%_
                                            _%prototable207891%_)
                                           (_%descriptor207913%_
                                            _%descriptor207894%_))
                                      (____prototype-table-set!
                                       _%prototable207901%_
                                       _%descriptor207913%_
                                       _%prototype207897%_))
                                    _%prototype207839%_)))
                               (_%$%K207876207926%_
                                (lambda (_%rest207922%_ _%method207923%_)
                                  (##unchecked-structure-set!
                                   _%prototype207839%_
                                   _%method207923%_
                                   _%off207861%_
                                   _%klass207773%_
                                   '#f)
                                  (let ((__tmp208809 (##fx- _%off207861%_ '1)))
                                    (declare (not safe))
                                    (_%loop207847%_
                                     __tmp208809
                                     _%rest207922%_)))))
                          (if (pair? _%$%rest207872207880%_)
                              (let ((_%$%hd207877207929%_
                                     (##car _%$%rest207872207880%_))
                                    (_%$%tl207878207931%_
                                     (##cdr _%$%rest207872207880%_)))
                                (let* ((_%method207934%_ _%$%hd207877207929%_)
                                       (_%rest207936%_ _%$%tl207878207931%_))
                                  (declare (not safe))
                                  (_%$%K207876207926%_
                                   _%rest207936%_
                                   _%method207934%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else207874207919%_))))))))
                 (_%$%K207827208060%_
                  (lambda (_%rest207941%_ _%method-spec207942%_)
                    (if (pair? _%method-spec207942%_)
                        (let _%loop-inner207946%_ ((_%methods-rest207949%_
                                                    _%method-spec207942%_))
                          (let* ((_%$%methods-rest207951207959%_
                                  _%methods-rest207949%_)
                                 (_%$%else207953208001%_
                                  (lambda ()
                                    (let ((_%tab207967%_
                                           (class-type-interface-table
                                            _%obj-klass207774%_)))
                                      (let* ((_%prototable207969%_
                                              _%tab207967%_)
                                             (_%descriptor207972%_
                                              _%descriptor207772%_)
                                             (_%prototype207975%_ '#!void)
                                             (_%prototable207979%_
                                              _%prototable207969%_)
                                             (_%descriptor207995%_
                                              _%descriptor207972%_))
                                        (____prototype-table-set!
                                         _%prototable207979%_
                                         _%descriptor207995%_
                                         _%prototype207975%_))
                                      (let ()
                                        (raise-cast-error
                                         'create-prototype
                                         '"cannot create interface prototype; missing method"
                                         'interface:
                                         _%descriptor207772%_
                                         'class:
                                         _%obj-klass207774%_
                                         'method:
                                         _%method-spec207942%_)
                                        '#!void))))
                                 (_%$%K207955208014%_
                                  (lambda (_%methods-rest208004%_
                                           _%method-name208005%_)
                                    (let ((_%$e208008%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table207790%_
                                              _%method-name208005%_
                                              '#f))))
                                      (if _%$e208008%_
                                          (let ((_%method208011%_
                                                 _%$e208008%_))
                                            (let ((__tmp208811
                                                   (##fx+ _%count207812%_ '1))
                                                  (__tmp208810
                                                   (cons _%method208011%_
                                                         _%methods207800%_)))
                                              (declare (not safe))
                                              (_%loop207793%_
                                               __tmp208811
                                               _%rest207941%_
                                               __tmp208810)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner207946%_
                                             _%methods-rest208004%_)))))))
                            (if (pair? _%$%methods-rest207951207959%_)
                                (let ((_%$%hd207956208017%_
                                       (##car _%$%methods-rest207951207959%_))
                                      (_%$%tl207957208019%_
                                       (##cdr _%$%methods-rest207951207959%_)))
                                  (let* ((_%method-name208022%_
                                          _%$%hd207956208017%_)
                                         (_%methods-rest208024%_
                                          _%$%tl207957208019%_))
                                    (declare (not safe))
                                    (_%$%K207955208014%_
                                     _%methods-rest208024%_
                                     _%method-name208022%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else207953208001%_)))))
                        (let ((_%$e208026%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table207790%_
                                  _%method-spec207942%_
                                  '#f))))
                          (if _%$e208026%_
                              (let ((_%method208029%_ _%$e208026%_))
                                (let ((__tmp208813 (##fx+ _%count207812%_ '1))
                                      (__tmp208812
                                       (cons _%method208029%_
                                             _%methods207800%_)))
                                  (declare (not safe))
                                  (_%loop207793%_
                                   __tmp208813
                                   _%rest207941%_
                                   __tmp208812)))
                              (let ((_%tab208032%_
                                     (class-type-interface-table
                                      _%obj-klass207774%_)))
                                (let* ((_%prototable208034%_ _%tab208032%_)
                                       (_%descriptor208037%_
                                        _%descriptor207772%_)
                                       (_%prototype208040%_ '#!void)
                                       (_%prototable208044%_
                                        _%prototable208034%_)
                                       (_%descriptor208054%_
                                        _%descriptor208037%_))
                                  (____prototype-table-set!
                                   _%prototable208044%_
                                   _%descriptor208054%_
                                   _%prototype208040%_))
                                (let ()
                                  (raise-cast-error
                                   'create-prototype
                                   '"cannot create interface prototype; missing method"
                                   'interface:
                                   _%descriptor207772%_
                                   'class:
                                   _%obj-klass207774%_
                                   'method:
                                   _%method-spec207942%_)
                                  '#!void))))))))
            (if (pair? _%$%rest207823207831%_)
                (let ((_%$%hd207828208063%_ (##car _%$%rest207823207831%_))
                      (_%$%tl207829208065%_ (##cdr _%$%rest207823207831%_)))
                  (let* ((_%method-spec208068%_ _%$%hd207828208063%_)
                         (_%rest208070%_ _%$%tl207829208065%_))
                    (declare (not safe))
                    (_%$%K207827208060%_
                     _%rest208070%_
                     _%method-spec208068%_)))
                (let () (declare (not safe)) (_%$%else207825207938%_))))))))
  (define try-create-prototype
    (lambda (_%descriptor207472%_ _%klass207473%_ _%obj-klass207474%_)
      (let ((_%method-table207490%_
             (let* ((_%klass207476%_ _%obj-klass207474%_)
                    (_%klass207483%_
                     (let ((_%val207480%_ _%klass207476%_))
                       (if (##structure-instance-of? _%val207480%_ 'class)
                           _%val207480%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/runtime/interface
                                '(class-type? val)
                                _%val207480%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass207483%_))))
        (let _%loop207493%_ ((_%count207496%_ '0)
                             (_%rest207498%_
                              (##unchecked-structure-ref
                               _%descriptor207472%_
                               '2
                               '#f
                               '#f))
                             (_%methods207500%_ '()))
          (let* ((_%count207512%_ _%count207496%_)
                 (_%$%rest207523207531%_ _%rest207498%_)
                 (_%$%else207525207638%_
                  (lambda ()
                    (let ((_%prototype207539%_
                           (let ((__obj208799
                                  (##make-structure
                                   _%klass207473%_
                                   (##fx+ _%count207512%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj208799 '#f))
                             __obj208799)))
                      (let _%loop207547%_ ((_%off207549%_
                                            (##fx+ _%count207512%_ '1))
                                           (_%rest207551%_ _%methods207500%_))
                        (let* ((_%off207561%_ _%off207549%_)
                               (_%$%rest207572207580%_ _%rest207551%_)
                               (_%$%else207574207619%_
                                (lambda ()
                                  (let ((_%tab207588%_
                                         (class-type-interface-table
                                          _%obj-klass207474%_)))
                                    (let* ((_%prototable207591%_ _%tab207588%_)
                                           (_%descriptor207594%_
                                            _%descriptor207472%_)
                                           (_%prototype207597%_
                                            _%prototype207539%_)
                                           (_%prototable207601%_
                                            _%prototable207591%_)
                                           (_%descriptor207613%_
                                            _%descriptor207594%_))
                                      (____prototype-table-set!
                                       _%prototable207601%_
                                       _%descriptor207613%_
                                       _%prototype207597%_))
                                    _%prototype207539%_)))
                               (_%$%K207576207626%_
                                (lambda (_%rest207622%_ _%method207623%_)
                                  (##unchecked-structure-set!
                                   _%prototype207539%_
                                   _%method207623%_
                                   _%off207561%_
                                   _%klass207473%_
                                   '#f)
                                  (let ((__tmp208814 (##fx- _%off207561%_ '1)))
                                    (declare (not safe))
                                    (_%loop207547%_
                                     __tmp208814
                                     _%rest207622%_)))))
                          (if (pair? _%$%rest207572207580%_)
                              (let ((_%$%hd207577207629%_
                                     (##car _%$%rest207572207580%_))
                                    (_%$%tl207578207631%_
                                     (##cdr _%$%rest207572207580%_)))
                                (let* ((_%method207634%_ _%$%hd207577207629%_)
                                       (_%rest207636%_ _%$%tl207578207631%_))
                                  (declare (not safe))
                                  (_%$%K207576207626%_
                                   _%rest207636%_
                                   _%method207634%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else207574207619%_))))))))
                 (_%$%K207527207760%_
                  (lambda (_%rest207641%_ _%method-spec207642%_)
                    (if (pair? _%method-spec207642%_)
                        (let _%loop-inner207646%_ ((_%methods-rest207649%_
                                                    _%method-spec207642%_))
                          (let* ((_%$%methods-rest207651207659%_
                                  _%methods-rest207649%_)
                                 (_%$%else207653207701%_
                                  (lambda ()
                                    (let ((_%tab207667%_
                                           (class-type-interface-table
                                            _%obj-klass207474%_)))
                                      (let* ((_%prototable207669%_
                                              _%tab207667%_)
                                             (_%descriptor207672%_
                                              _%descriptor207472%_)
                                             (_%prototype207675%_ '#!void)
                                             (_%prototable207679%_
                                              _%prototable207669%_)
                                             (_%descriptor207695%_
                                              _%descriptor207672%_))
                                        (____prototype-table-set!
                                         _%prototable207679%_
                                         _%descriptor207695%_
                                         _%prototype207675%_))
                                      '#f)))
                                 (_%$%K207655207714%_
                                  (lambda (_%methods-rest207704%_
                                           _%method-name207705%_)
                                    (let ((_%$e207708%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table207490%_
                                              _%method-name207705%_
                                              '#f))))
                                      (if _%$e207708%_
                                          (let ((_%method207711%_
                                                 _%$e207708%_))
                                            (let ((__tmp208816
                                                   (##fx+ _%count207512%_ '1))
                                                  (__tmp208815
                                                   (cons _%method207711%_
                                                         _%methods207500%_)))
                                              (declare (not safe))
                                              (_%loop207493%_
                                               __tmp208816
                                               _%rest207641%_
                                               __tmp208815)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner207646%_
                                             _%methods-rest207704%_)))))))
                            (if (pair? _%$%methods-rest207651207659%_)
                                (let ((_%$%hd207656207717%_
                                       (##car _%$%methods-rest207651207659%_))
                                      (_%$%tl207657207719%_
                                       (##cdr _%$%methods-rest207651207659%_)))
                                  (let* ((_%method-name207722%_
                                          _%$%hd207656207717%_)
                                         (_%methods-rest207724%_
                                          _%$%tl207657207719%_))
                                    (declare (not safe))
                                    (_%$%K207655207714%_
                                     _%methods-rest207724%_
                                     _%method-name207722%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else207653207701%_)))))
                        (let ((_%$e207726%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table207490%_
                                  _%method-spec207642%_
                                  '#f))))
                          (if _%$e207726%_
                              (let ((_%method207729%_ _%$e207726%_))
                                (let ((__tmp208818 (##fx+ _%count207512%_ '1))
                                      (__tmp208817
                                       (cons _%method207729%_
                                             _%methods207500%_)))
                                  (declare (not safe))
                                  (_%loop207493%_
                                   __tmp208818
                                   _%rest207641%_
                                   __tmp208817)))
                              (let ((_%tab207732%_
                                     (class-type-interface-table
                                      _%obj-klass207474%_)))
                                (let* ((_%prototable207734%_ _%tab207732%_)
                                       (_%descriptor207737%_
                                        _%descriptor207472%_)
                                       (_%prototype207740%_ '#!void)
                                       (_%prototable207744%_
                                        _%prototable207734%_)
                                       (_%descriptor207754%_
                                        _%descriptor207737%_))
                                  (____prototype-table-set!
                                   _%prototable207744%_
                                   _%descriptor207754%_
                                   _%prototype207740%_))
                                '#f)))))))
            (if (pair? _%$%rest207523207531%_)
                (let ((_%$%hd207528207763%_ (##car _%$%rest207523207531%_))
                      (_%$%tl207529207765%_ (##cdr _%$%rest207523207531%_)))
                  (let* ((_%method-spec207768%_ _%$%hd207528207763%_)
                         (_%rest207770%_ _%$%tl207529207765%_))
                    (declare (not safe))
                    (_%$%K207527207760%_
                     _%rest207770%_
                     _%method-spec207768%_)))
                (let () (declare (not safe)) (_%$%else207525207638%_))))))))
  (define cast
    (lambda (_%descriptor207468%_ _%obj207469%_)
      (declare (not interrupts-enabled))
      (if (##structure-direct-instance-of?
           _%obj207469%_
           (##type-id
            (##unchecked-structure-ref _%descriptor207468%_ '1 '#f '#f)))
          _%obj207469%_
          (cast-adapt _%descriptor207468%_ _%obj207469%_))))
  (define __cast-to
    (lambda (_%exemplar207439%_ _%obj207440%_)
      (let* ((_%exemplar207449%_ _%exemplar207439%_)
             (_%klass207461%_
              (let () (##fast-call class-of _%exemplar207449%_)))
             (_%descriptor207465%_
              (let ((__tmp208819
                     (##unchecked-structure-ref _%klass207461%_ '9 '#f '#f)))
                (##fast-call agetq__0 'interface-descriptor: __tmp208819))))
        (if (and (##structure-direct-instance-of?
                  _%descriptor207465%_
                  'interface-descriptor::t)
                 (eq? (##unchecked-structure-ref
                       _%descriptor207465%_
                       '1
                       '#f
                       '#f)
                      _%klass207461%_))
            (let ()
              (declare (not safe))
              (cast _%descriptor207465%_ _%obj207440%_))
            (raise-cast-error
             'cast-to
             '"expected a concrete interface instance"
             'exemplar:
             _%exemplar207449%_)))))
  (define cast-to
    (lambda (_%exemplar207414%_ _%obj207415%_)
      (let ((_%exemplar207427%_
             (let ((_%val207424%_ _%exemplar207414%_))
               (if (##structure-instance-of?
                    _%val207424%_
                    'interface-instance::t)
                   _%val207424%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/interface.ss\"@223.16-223.24"
                        '(interface-instance? val)
                        _%val207424%_))
                     '#!void)))))
        (__cast-to _%exemplar207427%_ _%obj207415%_))))
  (define cast-adapt
    (lambda (_%descriptor207248%_ _%obj207249%_)
      (declare (not interrupts-enabled))
      (let ((_%klass207252%_
             (##unchecked-structure-ref _%descriptor207248%_ '1 '#f '#f))
            (_%obj-klass207253%_
             (let () (##fast-call class-of _%obj207249%_))))
        (if (let* ((_%klass207258%_ _%klass207252%_)
                   (_%val207271%_
                    (let ((_%klass207265%_
                           (let ((_%val207262%_ _%klass207258%_))
                             (if (##structure-instance-of?
                                  _%val207262%_
                                  'class)
                                 _%val207262%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/runtime/interface
                                      '(class-type? val)
                                      _%val207262%_))
                                   '#!void)))))
                      (##fx= (##fxand (##type-flags _%klass207265%_)
                                      type-flag-concrete)
                             '0))))
              _%val207271%_)
            (if (let* ((_%klass207274%_ _%klass207252%_)
                       (_%obj207277%_ _%obj207249%_)
                       (_%klass207284%_
                        (let ((_%val207281%_ _%klass207274%_))
                          (if (##structure-instance-of? _%val207281%_ 'class)
                              _%val207281%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/interface
                                   '(class-type? val)
                                   _%val207281%_))
                                '#!void)))))
                  (##fast-call
                   __struct-instance?
                   _%klass207284%_
                   _%obj207277%_))
                _%obj207249%_
                (raise-cast-error
                 'cast
                 '"expected an instance of the abstract interface"
                 _%klass207252%_
                 _%obj207249%_))
            (if (##structure-instance-of? _%obj207249%_ 'interface-instance::t)
                (let _%loop-interface207292%_ ((_%iface-klass207295%_
                                                _%obj-klass207253%_))
                  (if _%iface-klass207295%_
                      (let* ((_%tab207298%_
                              (class-type-interface-table
                               _%iface-klass207295%_))
                             (_%$e207322%_
                              (let* ((_%prototable207301%_ _%tab207298%_)
                                     (_%descriptor207304%_
                                      _%descriptor207248%_)
                                     (_%prototable207308%_
                                      _%prototable207301%_)
                                     (_%descriptor207318%_
                                      _%descriptor207304%_))
                                (____prototype-table-get
                                 _%prototable207308%_
                                 _%descriptor207318%_))))
                        (if _%$e207322%_
                            (let ((_%prototype207325%_ _%$e207322%_))
                              (if (eq? _%prototype207325%_ '#!void)
                                  (let ((__tmp208820
                                         (##type-super _%iface-klass207295%_)))
                                    (declare (not safe))
                                    (_%loop-interface207292%_ __tmp208820))
                                  (let ((_%instance207335%_
                                         (##structure-copy
                                          (let ((_%$e207332%_
                                                 _%prototype207325%_))
                                            (if _%$e207332%_
                                                _%$e207332%_
                                                (create-prototype
                                                 _%descriptor207248%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor207248%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj207249%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance207335%_
                                     _%obj207249%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance207335%_)))
                            (let ((_%$e207337%_
                                   (try-create-prototype
                                    _%descriptor207248%_
                                    _%klass207252%_
                                    _%iface-klass207295%_)))
                              (if _%$e207337%_
                                  (let* ((_%prototype207340%_ _%$e207337%_)
                                         (_%instance207349%_
                                          (##structure-copy
                                           (let ((_%$e207346%_
                                                  _%prototype207340%_))
                                             (if _%$e207346%_
                                                 _%$e207346%_
                                                 (create-prototype
                                                  _%descriptor207248%_
                                                  (##unchecked-structure-ref
                                                   _%descriptor207248%_
                                                   '1
                                                   '#f
                                                   '#f)
                                                  (let ()
                                                    (##fast-call
                                                     class-of
                                                     _%obj207249%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance207349%_
                                     _%obj207249%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance207349%_)
                                  (let ((__tmp208821
                                         (##type-super _%iface-klass207295%_)))
                                    (declare (not safe))
                                    (_%loop-interface207292%_ __tmp208821))))))
                      (let ((_%inner207352%_
                             (##unchecked-structure-ref
                              _%obj207249%_
                              '1
                              '#f
                              '#f)))
                        (if (##structure-direct-instance-of?
                             _%inner207352%_
                             (##type-id
                              (##unchecked-structure-ref
                               _%descriptor207248%_
                               '1
                               '#f
                               '#f)))
                            _%inner207352%_
                            (cast-adapt
                             _%descriptor207248%_
                             _%inner207352%_)))))
                (let* ((_%tab207355%_
                        (class-type-interface-table _%obj-klass207253%_))
                       (_%$e207376%_
                        (let* ((_%prototable207357%_ _%tab207355%_)
                               (_%descriptor207360%_ _%descriptor207248%_)
                               (_%prototable207364%_ _%prototable207357%_)
                               (_%descriptor207372%_ _%descriptor207360%_))
                          (____prototype-table-get
                           _%prototable207364%_
                           _%descriptor207372%_))))
                  (if _%$e207376%_
                      (let* ((_%prototype207379%_ _%$e207376%_)
                             (_%prototype207382%_
                              (if (eq? _%prototype207379%_ '#!void)
                                  '#f
                                  _%prototype207379%_))
                             (_%instance207388%_
                              (##structure-copy
                               (let ((_%$e207385%_ _%prototype207382%_))
                                 (if _%$e207385%_
                                     _%$e207385%_
                                     (create-prototype
                                      _%descriptor207248%_
                                      (##unchecked-structure-ref
                                       _%descriptor207248%_
                                       '1
                                       '#f
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         class-of
                                         _%obj207249%_))))))))
                        (##unchecked-structure-set!
                         _%instance207388%_
                         _%obj207249%_
                         '1
                         '#f
                         'cast)
                        _%instance207388%_)
                      (let ((_%$e207390%_
                             (create-prototype
                              _%descriptor207248%_
                              _%klass207252%_
                              _%obj-klass207253%_)))
                        (if _%$e207390%_
                            (let* ((_%prototype207393%_ _%$e207390%_)
                                   (_%instance207402%_
                                    (##structure-copy
                                     (let ((_%$e207399%_ _%prototype207393%_))
                                       (if _%$e207399%_
                                           _%$e207399%_
                                           (create-prototype
                                            _%descriptor207248%_
                                            (##unchecked-structure-ref
                                             _%descriptor207248%_
                                             '1
                                             '#f
                                             '#f)
                                            (let ()
                                              (##fast-call
                                               class-of
                                               _%obj207249%_))))))))
                              (##unchecked-structure-set!
                               _%instance207402%_
                               _%obj207249%_
                               '1
                               '#f
                               'cast)
                              _%instance207402%_)
                            (let ((_%instance207412%_
                                   (##structure-copy
                                    (let ((_%$e207409%_ '#f))
                                      (create-prototype
                                       _%descriptor207248%_
                                       (##unchecked-structure-ref
                                        _%descriptor207248%_
                                        '1
                                        '#f
                                        '#f)
                                       (let ()
                                         (##fast-call
                                          class-of
                                          _%obj207249%_)))))))
                              (##unchecked-structure-set!
                               _%instance207412%_
                               _%obj207249%_
                               '1
                               '#f
                               'cast)
                              _%instance207412%_))))))))))
  (define try-cast
    (lambda (_%descriptor207090%_ _%obj207091%_)
      (declare (not interrupts-enabled))
      (let ((_%klass207094%_
             (##unchecked-structure-ref _%descriptor207090%_ '1 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%obj207091%_
             (##type-id _%klass207094%_))
            _%obj207091%_
            (if (let* ((_%klass207097%_ _%klass207094%_)
                       (_%val207113%_
                        (let ((_%klass207104%_
                               (let ((_%val207101%_ _%klass207097%_))
                                 (if (##structure-instance-of?
                                      _%val207101%_
                                      'class)
                                     _%val207101%_
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (__raise-contract-violation
                                          'gerbil/runtime/interface
                                          '(class-type? val)
                                          _%val207101%_))
                                       '#!void)))))
                          (##fx= (##fxand (##type-flags _%klass207104%_)
                                          type-flag-concrete)
                                 '0))))
                  _%val207113%_)
                (if (let* ((_%klass207117%_ _%klass207094%_)
                           (_%obj207120%_ _%obj207091%_)
                           (_%klass207127%_
                            (let ((_%val207124%_ _%klass207117%_))
                              (if (##structure-instance-of?
                                   _%val207124%_
                                   'class)
                                  _%val207124%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (__raise-contract-violation
                                       'gerbil/runtime/interface
                                       '(class-type? val)
                                       _%val207124%_))
                                    '#!void)))))
                      (##fast-call
                       __struct-instance?
                       _%klass207127%_
                       _%obj207120%_))
                    _%obj207091%_
                    '#f)
                (let ((_%obj-klass207136%_
                       (let () (##fast-call class-of _%obj207091%_))))
                  (if (##structure-instance-of?
                       _%obj207091%_
                       'interface-instance::t)
                      (let _%loop-interface207141%_ ((_%iface-klass207144%_
                                                      _%obj-klass207136%_))
                        (if _%iface-klass207144%_
                            (let* ((_%tab207147%_
                                    (class-type-interface-table
                                     _%iface-klass207144%_))
                                   (_%$e207171%_
                                    (let* ((_%prototable207150%_ _%tab207147%_)
                                           (_%descriptor207153%_
                                            _%descriptor207090%_)
                                           (_%prototable207157%_
                                            _%prototable207150%_)
                                           (_%descriptor207167%_
                                            _%descriptor207153%_))
                                      (____prototype-table-get
                                       _%prototable207157%_
                                       _%descriptor207167%_))))
                              (if _%$e207171%_
                                  (let ((_%prototype207174%_ _%$e207171%_))
                                    (if (eq? _%prototype207174%_ '#!void)
                                        (let ((__tmp208822
                                               (##type-super
                                                _%iface-klass207144%_)))
                                          (declare (not safe))
                                          (_%loop-interface207141%_
                                           __tmp208822))
                                        (if _%prototype207174%_
                                            (let ((_%instance207181%_
                                                   (##structure-copy
                                                    _%prototype207174%_)))
                                              (##unchecked-structure-set!
                                               _%instance207181%_
                                               _%obj207091%_
                                               '1
                                               '#f
                                               'cast)
                                              _%instance207181%_)
                                            '#f)))
                                  (let ((_%$e207183%_
                                         (try-create-prototype
                                          _%descriptor207090%_
                                          _%klass207094%_
                                          _%iface-klass207144%_)))
                                    (if _%$e207183%_
                                        (let ((_%prototype207186%_
                                               _%$e207183%_))
                                          (if _%prototype207186%_
                                              (let ((_%instance207192%_
                                                     (##structure-copy
                                                      _%prototype207186%_)))
                                                (##unchecked-structure-set!
                                                 _%instance207192%_
                                                 _%obj207091%_
                                                 '1
                                                 '#f
                                                 'cast)
                                                _%instance207192%_)
                                              '#f))
                                        (let ((__tmp208823
                                               (##type-super
                                                _%iface-klass207144%_)))
                                          (declare (not safe))
                                          (_%loop-interface207141%_
                                           __tmp208823))))))
                            (let ((_%inner207195%_
                                   (##unchecked-structure-ref
                                    _%obj207091%_
                                    '1
                                    '#f
                                    '#f)))
                              (try-cast
                               _%descriptor207090%_
                               _%inner207195%_))))
                      (let* ((_%tab207198%_
                              (class-type-interface-table _%obj-klass207136%_))
                             (_%$e207219%_
                              (let* ((_%prototable207200%_ _%tab207198%_)
                                     (_%descriptor207203%_
                                      _%descriptor207090%_)
                                     (_%prototable207207%_
                                      _%prototable207200%_)
                                     (_%descriptor207215%_
                                      _%descriptor207203%_))
                                (____prototype-table-get
                                 _%prototable207207%_
                                 _%descriptor207215%_))))
                        (if _%$e207219%_
                            (let* ((_%prototype207222%_ _%$e207219%_)
                                   (_%prototype207225%_
                                    (if (eq? _%prototype207222%_ '#!void)
                                        '#f
                                        _%prototype207222%_)))
                              (if _%prototype207225%_
                                  (let ((_%instance207228%_
                                         (##structure-copy
                                          _%prototype207225%_)))
                                    (##unchecked-structure-set!
                                     _%instance207228%_
                                     _%obj207091%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance207228%_)
                                  '#f))
                            (let ((_%$e207230%_
                                   (try-create-prototype
                                    _%descriptor207090%_
                                    _%klass207094%_
                                    _%obj-klass207136%_)))
                              (if _%$e207230%_
                                  (let ((_%prototype207233%_ _%$e207230%_))
                                    (if _%prototype207233%_
                                        (let ((_%instance207239%_
                                               (##structure-copy
                                                _%prototype207233%_)))
                                          (##unchecked-structure-set!
                                           _%instance207239%_
                                           _%obj207091%_
                                           '1
                                           '#f
                                           'cast)
                                          _%instance207239%_)
                                        '#f))
                                  '#f)))))))))))
  (define satisfies?
    (lambda (_%descriptor206963%_ _%obj206965%_)
      (let* ((_%klass206968%_
              (##unchecked-structure-ref _%descriptor206963%_ '1 '#f '#f))
             (_%klass-id206971%_ (##type-id _%klass206968%_)))
        (let _%loop206975%_ ((_%obj206978%_ _%obj206965%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass206981%_
                 (let () (##fast-call class-of _%obj206978%_))))
            (if (##eq? _%klass-id206971%_ (##type-id _%obj-klass206981%_))
                '#t
                (if (##structure-instance-of?
                     _%obj206978%_
                     'interface-instance::t)
                    (let _%loop-interface206995%_ ((_%iface-klass206998%_
                                                    _%obj-klass206981%_))
                      (if _%iface-klass206998%_
                          (let* ((_%tab207001%_
                                  (class-type-interface-table
                                   _%iface-klass206998%_))
                                 (_%$e207025%_
                                  (let* ((_%prototable207004%_ _%tab207001%_)
                                         (_%descriptor207007%_
                                          _%descriptor206963%_)
                                         (_%prototable207011%_
                                          _%prototable207004%_)
                                         (_%descriptor207021%_
                                          _%descriptor207007%_))
                                    (____prototype-table-get
                                     _%prototable207011%_
                                     _%descriptor207021%_))))
                            (if _%$e207025%_
                                (let ((_%prototype207028%_ _%$e207025%_))
                                  (if (eq? _%prototype207028%_ '#!void)
                                      (let ((__tmp208824
                                             (##type-super
                                              _%iface-klass206998%_)))
                                        (declare (not safe))
                                        (_%loop-interface206995%_ __tmp208824))
                                      (if _%prototype207028%_ '#t '#f)))
                                (let ((_%$e207035%_
                                       (try-create-prototype
                                        _%descriptor206963%_
                                        _%klass206968%_
                                        _%iface-klass206998%_)))
                                  (if _%$e207035%_
                                      (let ((_%prototype207038%_ _%$e207035%_))
                                        (if _%prototype207038%_ '#t '#f))
                                      (let ((__tmp208825
                                             (##type-super
                                              _%iface-klass206998%_)))
                                        (declare (not safe))
                                        (_%loop-interface206995%_
                                         __tmp208825))))))
                          (let ((__tmp208826
                                 (##unchecked-structure-ref
                                  _%obj206978%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop206975%_ __tmp208826))))
                    (let* ((_%tab207046%_
                            (class-type-interface-table _%obj-klass206981%_))
                           (_%$e207067%_
                            (let* ((_%prototable207048%_ _%tab207046%_)
                                   (_%descriptor207051%_ _%descriptor206963%_)
                                   (_%prototable207055%_ _%prototable207048%_)
                                   (_%descriptor207063%_ _%descriptor207051%_))
                              (____prototype-table-get
                               _%prototable207055%_
                               _%descriptor207063%_))))
                      (if _%$e207067%_
                          (let* ((_%prototype207070%_ _%$e207067%_)
                                 (_%prototype207073%_
                                  (if (eq? _%prototype207070%_ '#!void)
                                      '#f
                                      _%prototype207070%_)))
                            (if _%prototype207073%_ '#t '#f))
                          (let ((_%$e207076%_
                                 (try-create-prototype
                                  _%descriptor206963%_
                                  _%klass206968%_
                                  _%obj-klass206981%_)))
                            (if _%$e207076%_
                                (let ((_%prototype207079%_ _%$e207076%_))
                                  (if _%prototype207079%_ '#t '#f))
                                '#f)))))))))))
  (define __with-prototype
    (lambda (_%descriptor206798%_
             _%obj206799%_
             _%with-prototype+receiver206800%_
             _%with-receiver206801%_)
      (let* ((_%descriptor206810%_ _%descriptor206798%_)
             (_%with-prototype+receiver206815%_
              _%with-prototype+receiver206800%_)
             (_%with-receiver206818%_ _%with-receiver206801%_)
             (_%klass206828%_
              (##unchecked-structure-ref _%descriptor206810%_ '1 '#f '#f))
             (_%klass-id206831%_ (##type-id _%klass206828%_)))
        (let _%loop206835%_ ((_%obj206838%_ _%obj206799%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass206841%_
                 (let () (##fast-call class-of _%obj206838%_))))
            (if (##eq? _%klass-id206831%_ (##type-id _%obj-klass206841%_))
                (let ()
                  (declare (not safe))
                  (_%with-receiver206818%_ _%obj206838%_))
                (if (##structure-instance-of?
                     _%obj206838%_
                     'interface-instance::t)
                    (let _%loop-interface206853%_ ((_%iface-klass206856%_
                                                    _%obj-klass206841%_))
                      (if _%iface-klass206856%_
                          (let* ((_%tab206859%_
                                  (class-type-interface-table
                                   _%iface-klass206856%_))
                                 (_%$e206883%_
                                  (let* ((_%prototable206862%_ _%tab206859%_)
                                         (_%descriptor206865%_
                                          _%descriptor206810%_)
                                         (_%prototable206869%_
                                          _%prototable206862%_)
                                         (_%descriptor206879%_
                                          _%descriptor206865%_))
                                    (____prototype-table-get
                                     _%prototable206869%_
                                     _%descriptor206879%_))))
                            (if _%$e206883%_
                                (let ((_%prototype206886%_ _%$e206883%_))
                                  (if (eq? _%prototype206886%_ '#!void)
                                      (let ((__tmp208827
                                             (##type-super
                                              _%iface-klass206856%_)))
                                        (declare (not safe))
                                        (_%loop-interface206853%_ __tmp208827))
                                      (let ((__tmp208828
                                             (let ((_%$e206893%_
                                                    _%prototype206886%_))
                                               (if _%$e206893%_
                                                   _%$e206893%_
                                                   (create-prototype
                                                    _%descriptor206810%_
                                                    (##unchecked-structure-ref
                                                     _%descriptor206810%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    (let ()
                                                      (##fast-call
                                                       class-of
                                                       _%obj206838%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver206815%_
                                         _%descriptor206810%_
                                         __tmp208828
                                         _%obj206838%_))))
                                (let ((_%$e206896%_
                                       (try-create-prototype
                                        _%descriptor206810%_
                                        _%klass206828%_
                                        _%iface-klass206856%_)))
                                  (if _%$e206896%_
                                      (let* ((_%prototype206899%_ _%$e206896%_)
                                             (__tmp208829
                                              (let ((_%$e206905%_
                                                     _%prototype206899%_))
                                                (if _%$e206905%_
                                                    _%$e206905%_
                                                    (create-prototype
                                                     _%descriptor206810%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor206810%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj206838%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver206815%_
                                         _%descriptor206810%_
                                         __tmp208829
                                         _%obj206838%_))
                                      (let ((__tmp208830
                                             (##type-super
                                              _%iface-klass206856%_)))
                                        (declare (not safe))
                                        (_%loop-interface206853%_
                                         __tmp208830))))))
                          (let ((__tmp208831
                                 (##unchecked-structure-ref
                                  _%obj206838%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop206835%_ __tmp208831))))
                    (let* ((_%tab206910%_
                            (class-type-interface-table _%obj-klass206841%_))
                           (_%$e206931%_
                            (let* ((_%prototable206912%_ _%tab206910%_)
                                   (_%descriptor206915%_ _%descriptor206810%_)
                                   (_%prototable206919%_ _%prototable206912%_)
                                   (_%descriptor206927%_ _%descriptor206915%_))
                              (____prototype-table-get
                               _%prototable206919%_
                               _%descriptor206927%_))))
                      (if _%$e206931%_
                          (let* ((_%prototype206934%_ _%$e206931%_)
                                 (_%prototype206937%_
                                  (if (eq? _%prototype206934%_ '#!void)
                                      '#f
                                      _%prototype206934%_))
                                 (__tmp208832
                                  (let ((_%$e206940%_ _%prototype206937%_))
                                    (if _%$e206940%_
                                        _%$e206940%_
                                        (create-prototype
                                         _%descriptor206810%_
                                         (##unchecked-structure-ref
                                          _%descriptor206810%_
                                          '1
                                          '#f
                                          '#f)
                                         (let ()
                                           (##fast-call
                                            class-of
                                            _%obj206838%_)))))))
                            (declare (not safe))
                            (_%with-prototype+receiver206815%_
                             _%descriptor206810%_
                             __tmp208832
                             _%obj206838%_))
                          (let ((_%$e206943%_
                                 (create-prototype
                                  _%descriptor206810%_
                                  _%klass206828%_
                                  _%obj-klass206841%_)))
                            (if _%$e206943%_
                                (let* ((_%prototype206946%_ _%$e206943%_)
                                       (__tmp208833
                                        (let ((_%$e206952%_
                                               _%prototype206946%_))
                                          (if _%$e206952%_
                                              _%$e206952%_
                                              (create-prototype
                                               _%descriptor206810%_
                                               (##unchecked-structure-ref
                                                _%descriptor206810%_
                                                '1
                                                '#f
                                                '#f)
                                               (let ()
                                                 (##fast-call
                                                  class-of
                                                  _%obj206838%_)))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver206815%_
                                   _%descriptor206810%_
                                   __tmp208833
                                   _%obj206838%_))
                                (let ((__tmp208834
                                       (let ((_%$e206960%_ '#f))
                                         (create-prototype
                                          _%descriptor206810%_
                                          (##unchecked-structure-ref
                                           _%descriptor206810%_
                                           '1
                                           '#f
                                           '#f)
                                          (let ()
                                            (##fast-call
                                             class-of
                                             _%obj206838%_))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver206815%_
                                   _%descriptor206810%_
                                   __tmp208834
                                   _%obj206838%_)))))))))))))
  (define with-prototype
    (lambda (_%descriptor206759%_
             _%obj206760%_
             _%with-prototype+receiver206761%_
             _%with-receiver206762%_)
      (let* ((_%descriptor206774%_
              (let ((_%val206771%_ _%descriptor206759%_))
                (if (##structure-direct-instance-of?
                     _%val206771%_
                     'interface-descriptor::t)
                    _%val206771%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/interface.ss\"@270.23-270.33"
                         '(interface-descriptor? val)
                         _%val206771%_))
                      '#!void))))
             (_%with-prototype+receiver206782%_
              (let ((_%val206779%_ _%with-prototype+receiver206761%_))
                (if (procedure? _%val206779%_)
                    _%val206779%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/interface.ss\"@271.9-271.32"
                         '(procedure? val)
                         _%val206779%_))
                      '#!void))))
             (_%with-receiver206788%_
              (let ((_%val206785%_ _%with-receiver206762%_))
                (if (procedure? _%val206785%_)
                    _%val206785%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/interface.ss\"@272.9-272.22"
                         '(procedure? val)
                         _%val206785%_))
                      '#!void)))))
        (__with-prototype
         _%descriptor206774%_
         _%obj206760%_
         _%with-prototype+receiver206782%_
         _%with-receiver206788%_))))
  (define resolve-interface-prototype
    (lambda (_%descriptor206617%_ _%obj206619%_)
      (let* ((_%klass206622%_
              (##unchecked-structure-ref _%descriptor206617%_ '1 '#f '#f))
             (_%klass-id206625%_ (##type-id _%klass206622%_)))
        (let _%loop206629%_ ((_%obj206632%_ _%obj206619%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass206635%_
                 (let () (##fast-call class-of _%obj206632%_))))
            (if (##eq? _%klass-id206625%_ (##type-id _%obj-klass206635%_))
                (values _%obj206632%_
                        (##unchecked-structure-ref _%obj206632%_ '1 '#f '#f))
                (if (##structure-instance-of?
                     _%obj206632%_
                     'interface-instance::t)
                    (let _%loop-interface206649%_ ((_%iface-klass206652%_
                                                    _%obj-klass206635%_))
                      (if _%iface-klass206652%_
                          (let* ((_%tab206655%_
                                  (class-type-interface-table
                                   _%iface-klass206652%_))
                                 (_%$e206679%_
                                  (let* ((_%prototable206658%_ _%tab206655%_)
                                         (_%descriptor206661%_
                                          _%descriptor206617%_)
                                         (_%prototable206665%_
                                          _%prototable206658%_)
                                         (_%descriptor206675%_
                                          _%descriptor206661%_))
                                    (____prototype-table-get
                                     _%prototable206665%_
                                     _%descriptor206675%_))))
                            (if _%$e206679%_
                                (let ((_%prototype206682%_ _%$e206679%_))
                                  (if (eq? _%prototype206682%_ '#!void)
                                      (let ((__tmp208835
                                             (##type-super
                                              _%iface-klass206652%_)))
                                        (declare (not safe))
                                        (_%loop-interface206649%_ __tmp208835))
                                      (values (let ((_%$e206689%_
                                                     _%prototype206682%_))
                                                (if _%$e206689%_
                                                    _%$e206689%_
                                                    (create-prototype
                                                     _%descriptor206617%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor206617%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj206632%_)))))
                                              _%obj206632%_)))
                                (let ((_%$e206692%_
                                       (try-create-prototype
                                        _%descriptor206617%_
                                        _%klass206622%_
                                        _%iface-klass206652%_)))
                                  (if _%$e206692%_
                                      (let ((_%prototype206695%_ _%$e206692%_))
                                        (values (let ((_%$e206701%_
                                                       _%prototype206695%_))
                                                  (if _%$e206701%_
                                                      _%$e206701%_
                                                      (create-prototype
                                                       _%descriptor206617%_
                                                       (##unchecked-structure-ref
                                                        _%descriptor206617%_
                                                        '1
                                                        '#f
                                                        '#f)
                                                       (let ()
                                                         (##fast-call
                                                          class-of
                                                          _%obj206632%_)))))
                                                _%obj206632%_))
                                      (let ((__tmp208836
                                             (##type-super
                                              _%iface-klass206652%_)))
                                        (declare (not safe))
                                        (_%loop-interface206649%_
                                         __tmp208836))))))
                          (let ((__tmp208837
                                 (##unchecked-structure-ref
                                  _%obj206632%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop206629%_ __tmp208837))))
                    (let* ((_%tab206706%_
                            (class-type-interface-table _%obj-klass206635%_))
                           (_%$e206727%_
                            (let* ((_%prototable206708%_ _%tab206706%_)
                                   (_%descriptor206711%_ _%descriptor206617%_)
                                   (_%prototable206715%_ _%prototable206708%_)
                                   (_%descriptor206723%_ _%descriptor206711%_))
                              (____prototype-table-get
                               _%prototable206715%_
                               _%descriptor206723%_))))
                      (if _%$e206727%_
                          (let* ((_%prototype206730%_ _%$e206727%_)
                                 (_%prototype206733%_
                                  (if (eq? _%prototype206730%_ '#!void)
                                      '#f
                                      _%prototype206730%_)))
                            (values (let ((_%$e206736%_ _%prototype206733%_))
                                      (if _%$e206736%_
                                          _%$e206736%_
                                          (create-prototype
                                           _%descriptor206617%_
                                           (##unchecked-structure-ref
                                            _%descriptor206617%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj206632%_)))))
                                    _%obj206632%_))
                          (let ((_%$e206739%_
                                 (create-prototype
                                  _%descriptor206617%_
                                  _%klass206622%_
                                  _%obj-klass206635%_)))
                            (if _%$e206739%_
                                (let ((_%prototype206742%_ _%$e206739%_))
                                  (values (let ((_%$e206748%_
                                                 _%prototype206742%_))
                                            (if _%$e206748%_
                                                _%$e206748%_
                                                (create-prototype
                                                 _%descriptor206617%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor206617%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj206632%_)))))
                                          _%obj206632%_))
                                (values (let ((_%$e206756%_ '#f))
                                          (create-prototype
                                           _%descriptor206617%_
                                           (##unchecked-structure-ref
                                            _%descriptor206617%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj206632%_))))
                                        _%obj206632%_)))))))))))))
