(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define __table::t.id 'gerbil#__table::t)
  (define __table::t
    (##structure
     ##type-type
     __table::t.id
     'raw-table
     '26
     '#f
     '#(table
        1
        #f
        count
        0
        #f
        free
        0
        #f
        hash
        0
        #f
        test
        0
        #f
        seed
        0
        #f
        lock
        0
        #f)))
  (define raw-table?
    (lambda (_%obj188422%_)
      (if (##structure? _%obj188422%_)
          (##structure-instance-of? _%obj188422%_ __table::t.id)
          '#f)))
  (define &raw-table-table
    (lambda (_%tab188420%_)
      (##unchecked-structure-ref
       _%tab188420%_
       '1
       __table::t
       'raw-table-table)))
  (define &raw-table-count
    (lambda (_%tab188417%_)
      (##unchecked-structure-ref
       _%tab188417%_
       '2
       __table::t
       'raw-table-count)))
  (define &raw-table-free
    (lambda (_%tab188414%_)
      (##unchecked-structure-ref _%tab188414%_ '3 __table::t 'raw-table-free)))
  (define &raw-table-hash
    (lambda (_%tab188412%_)
      (##unchecked-structure-ref _%tab188412%_ '4 __table::t 'raw-table-hash)))
  (define &raw-table-test
    (lambda (_%tab188410%_)
      (##unchecked-structure-ref _%tab188410%_ '5 __table::t 'raw-table-test)))
  (define &raw-table-seed
    (lambda (_%tab188408%_)
      (##unchecked-structure-ref _%tab188408%_ '6 __table::t 'raw-table-seed)))
  (define &raw-table-lock
    (lambda (_%tab188406%_)
      (##unchecked-structure-ref _%tab188406%_ '7 __table::t 'raw-table-lock)))
  (define &raw-table-table-set!
    (lambda (_%tab188403%_ _%val188404%_)
      (##unchecked-structure-set!
       _%tab188403%_
       _%val188404%_
       '1
       __table::t
       'raw-table-table-set!)))
  (define &raw-table-count-set!
    (lambda (_%tab188400%_ _%val188401%_)
      (##unchecked-structure-set!
       _%tab188400%_
       _%val188401%_
       '2
       __table::t
       'raw-table-count-set!)))
  (define &raw-table-free-set!
    (lambda (_%tab188397%_ _%val188398%_)
      (##unchecked-structure-set!
       _%tab188397%_
       _%val188398%_
       '3
       __table::t
       'raw-table-free-set!)))
  (define &raw-table-hash-set!
    (lambda (_%tab188394%_ _%val188395%_)
      (##unchecked-structure-set!
       _%tab188394%_
       _%val188395%_
       '4
       __table::t
       'raw-table-hash-set!)))
  (define &raw-table-test-set!
    (lambda (_%tab188391%_ _%val188392%_)
      (##unchecked-structure-set!
       _%tab188391%_
       _%val188392%_
       '5
       __table::t
       'raw-table-test-set!)))
  (define &raw-table-seed-set!
    (lambda (_%tab188388%_ _%val188389%_)
      (##unchecked-structure-set!
       _%tab188388%_
       _%val188389%_
       '6
       __table::t
       'raw-table-seed-set!)))
  (define &raw-table-lock-set!
    (lambda (_%tab188385%_ _%val188386%_)
      (##unchecked-structure-set!
       _%tab188385%_
       _%val188386%_
       '7
       __table::t
       'raw-table-lock-set!)))
  (define raw-table-size-hint->size
    (lambda (_%size-hint188383%_)
      (if (and (fixnum? _%size-hint188383%_) (##fx> _%size-hint188383%_ '0))
          (let ((_g188424_
                 (fxmax '2 (expt '2 (integer-length _%size-hint188383%_))))
                (_g188425_ '4))
            (let ((_g188426_ (##fx*? _g188424_ _g188425_)))
              (if _g188426_ _g188426_ (fx* _g188424_ _g188425_))))
          '16)))
  (define ensure-lock
    (lambda (_%lock188379%_)
      (if (eq? _%lock188379%_ '#t) (vector '0 '#f) _%lock188379%_)))
  (define make-raw-table__%
    (lambda (_%size-hint188344%_
             _%hash188345%_
             _%test188346%_
             _%seed188347%_
             _%lock188348%_)
      (let* ((_%size188350%_ (raw-table-size-hint->size _%size-hint188344%_))
             (_%table188352%_
              (##make-vector _%size188350%_ (macro-unused-obj))))
        (##structure
         __table::t
         _%table188352%_
         '0
         (##fxquotient _%size188350%_ '2)
         _%hash188345%_
         _%test188346%_
         _%seed188347%_
         (ensure-lock _%lock188348%_)))))
  (define make-raw-table__0
    (lambda (_%size-hint188358%_ _%hash188359%_ _%test188360%_)
      (let* ((_%seed188362%_ '0) (_%lock188364%_ '#f))
        (make-raw-table__%
         _%size-hint188358%_
         _%hash188359%_
         _%test188360%_
         _%seed188362%_
         _%lock188364%_))))
  (define make-raw-table__1
    (lambda (_%size-hint188366%_ _%hash188367%_ _%test188368%_ _%seed188369%_)
      (let ((_%lock188371%_ '#f))
        (make-raw-table__%
         _%size-hint188366%_
         _%hash188367%_
         _%test188368%_
         _%seed188369%_
         _%lock188371%_))))
  (define make-raw-table
    (lambda (_g189036_
             _g189037_
             _g189038_
             #!optional
             (_g189039_ '#!missing-argument)
             (_g189040_ '#!missing-argument))
      (cond ((##eq? _g189039_ '#!missing-argument)
             (make-raw-table__0 _g189036_ _g189037_ _g189038_))
            ((##eq? _g189040_ '#!missing-argument)
             (make-raw-table__1 _g189036_ _g189037_ _g189038_ _g189039_))
            (else
             (make-raw-table__%
              _g189036_
              _g189037_
              _g189038_
              _g189039_
              _g189040_)))))
  (define make-raw-table/lock__%
    (lambda (_%size-hint188324%_ _%hash188325%_ _%test188326%_ _%seed188327%_)
      (make-raw-table__%
       _%size-hint188324%_
       _%hash188325%_
       _%test188326%_
       _%seed188327%_
       '#t)))
  (define make-raw-table/lock__0
    (lambda (_%size-hint188332%_ _%hash188333%_ _%test188334%_)
      (let ((_%seed188336%_ '0))
        (make-raw-table/lock__%
         _%size-hint188332%_
         _%hash188333%_
         _%test188334%_
         _%seed188336%_))))
  (define make-raw-table/lock
    (lambda (_g189041_
             _g189042_
             _g189043_
             #!optional
             (_g189044_ '#!missing-argument))
      (cond ((##eq? _g189044_ '#!missing-argument)
             (make-raw-table/lock__0 _g189041_ _g189042_ _g189043_))
            (else
             (make-raw-table/lock__%
              _g189041_
              _g189042_
              _g189043_
              _g189044_)))))
  (define raw-table-length
    (lambda (_%tab188321%_) (&raw-table-count _%tab188321%_)))
  (define raw-table-length/lock
    (lambda (_%tab188294%_)
      (let ((_%lock188296%_ (&raw-table-lock _%tab188294%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188301%_ ((_%spin188304%_ '0))
            (if (##fx= (##vector-cas! _%lock188296%_ '0 '1 '0) '0)
                (##vector-set! _%lock188296%_ '1 (current-thread))
                (if (##fx< _%spin188304%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188301%_ (##fx+ _%spin188304%_ '1)))
                    (let ((_%owner188310%_ (##vector-ref _%lock188296%_ '1)))
                      (if (eq? _%owner188310%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188310%_)
                              (let () (##thread-yield!) (_%again188301%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188316%_ (&raw-table-count _%tab188294%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188296%_ '1 '#f)
              (##vector-cas! _%lock188296%_ '0 '0 '1)))
          _%$r188316%_))))
  (define raw-table-ref
    (lambda (_%tab188246%_ _%key188247%_ _%default188248%_)
      (let ((_%table188250%_ (&raw-table-table _%tab188246%_))
            (_%seed188251%_ (&raw-table-seed _%tab188246%_))
            (_%hash188252%_ (&raw-table-hash _%tab188246%_))
            (_%test188253%_ (&raw-table-test _%tab188246%_)))
        (let* ((_%h188255%_
                (fxxor (_%hash188252%_ _%key188247%_) _%seed188251%_))
               (_%size188258%_ (vector-length _%table188250%_))
               (_%entries188261%_ (##fxquotient _%size188258%_ '2))
               (_%start188264%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h188255%_ _%entries188261%_)
                 '1)))
          (let _%loop188268%_ ((_%probe188271%_ _%start188264%_)
                               (_%i188273%_ '1)
                               (_%deleted188275%_ '#f))
            (let ((_%k188278%_ (vector-ref _%table188250%_ _%probe188271%_)))
              (if (eq? _%k188278%_ (macro-unused-obj))
                  _%default188248%_
                  (if (eq? _%k188278%_ (macro-deleted-obj))
                      (_%loop188268%_
                       (let ((_%next-probe188283%_
                              (fx+ _%start188264%_
                                   _%i188273%_
                                   (let ((_g188428_ _%i188273%_)
                                         (_g188429_ _%i188273%_))
                                     (let ((_g188430_
                                            (##fx*? _g188428_ _g188429_)))
                                       (if _g188430_
                                           _g188430_
                                           (fx* _g188428_ _g188429_)))))))
                         (fxmodulo _%next-probe188283%_ _%size188258%_))
                       (let ((_g188431_ _%i188273%_) (_g188432_ '1))
                         (let ((_g188433_ (##fx+? _g188431_ _g188432_)))
                           (if _g188433_ _g188433_ (fx+ _g188431_ _g188432_))))
                       (let ((_%$e188286%_ _%deleted188275%_))
                         (if _%$e188286%_ _%$e188286%_ _%probe188271%_)))
                      (if (_%test188253%_ _%key188247%_ _%k188278%_)
                          (vector-ref
                           _%table188250%_
                           (let ((_g188434_ _%probe188271%_) (_g188435_ '1))
                             (let ((_g188436_ (##fx+? _g188434_ _g188435_)))
                               (if _g188436_
                                   _g188436_
                                   (fx+ _g188434_ _g188435_)))))
                          (_%loop188268%_
                           (let ((_%next-probe188291%_
                                  (fx+ _%start188264%_
                                       _%i188273%_
                                       (let ((_g188437_ _%i188273%_)
                                             (_g188438_ _%i188273%_))
                                         (let ((_g188439_
                                                (##fx*? _g188437_ _g188438_)))
                                           (if _g188439_
                                               _g188439_
                                               (fx* _g188437_ _g188438_)))))))
                             (fxmodulo _%next-probe188291%_ _%size188258%_))
                           (let ((_g188440_ _%i188273%_) (_g188441_ '1))
                             (let ((_g188442_ (##fx+? _g188440_ _g188441_)))
                               (if _g188442_
                                   _g188442_
                                   (fx+ _g188440_ _g188441_))))
                           _%deleted188275%_))))))))))
  (define raw-table-ref/lock
    (lambda (_%tab188217%_ _%key188218%_ _%default188219%_)
      (let ((_%lock188221%_ (&raw-table-lock _%tab188217%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188226%_ ((_%spin188229%_ '0))
            (if (##fx= (##vector-cas! _%lock188221%_ '0 '1 '0) '0)
                (##vector-set! _%lock188221%_ '1 (current-thread))
                (if (##fx< _%spin188229%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188226%_ (##fx+ _%spin188229%_ '1)))
                    (let ((_%owner188235%_ (##vector-ref _%lock188221%_ '1)))
                      (if (eq? _%owner188235%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188235%_)
                              (let () (##thread-yield!) (_%again188226%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188241%_
               (raw-table-ref _%tab188217%_ _%key188218%_ _%default188219%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188221%_ '1 '#f)
              (##vector-cas! _%lock188221%_ '0 '0 '1)))
          _%$r188241%_))))
  (define raw-table-set!
    (lambda (_%tab188213%_ _%key188214%_ _%value188215%_)
      (if (##fx< (&raw-table-free _%tab188213%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab188213%_))
                  '4))
          (__raw-table-rehash! _%tab188213%_)
          '#!void)
      (__raw-table-set! _%tab188213%_ _%key188214%_ _%value188215%_)))
  (define raw-table-set!/lock
    (lambda (_%tab188184%_ _%key188185%_ _%value188186%_)
      (let ((_%lock188188%_ (&raw-table-lock _%tab188184%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188193%_ ((_%spin188196%_ '0))
            (if (##fx= (##vector-cas! _%lock188188%_ '0 '1 '0) '0)
                (##vector-set! _%lock188188%_ '1 (current-thread))
                (if (##fx< _%spin188196%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188193%_ (##fx+ _%spin188196%_ '1)))
                    (let ((_%owner188202%_ (##vector-ref _%lock188188%_ '1)))
                      (if (eq? _%owner188202%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188202%_)
                              (let () (##thread-yield!) (_%again188193%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188208%_
               (raw-table-set! _%tab188184%_ _%key188185%_ _%value188186%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188188%_ '1 '#f)
              (##vector-cas! _%lock188188%_ '0 '0 '1)))
          _%$r188208%_))))
  (define raw-table-update!
    (lambda (_%tab188179%_ _%key188180%_ _%update188181%_ _%default188182%_)
      (if (##fx< (&raw-table-free _%tab188179%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab188179%_))
                  '4))
          (__raw-table-rehash! _%tab188179%_)
          '#!void)
      (__raw-table-update!
       _%tab188179%_
       _%key188180%_
       _%update188181%_
       _%default188182%_)))
  (define raw-table-update!/lock
    (lambda (_%tab188149%_ _%key188150%_ _%update188151%_ _%default188152%_)
      (let ((_%lock188154%_ (&raw-table-lock _%tab188149%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188159%_ ((_%spin188162%_ '0))
            (if (##fx= (##vector-cas! _%lock188154%_ '0 '1 '0) '0)
                (##vector-set! _%lock188154%_ '1 (current-thread))
                (if (##fx< _%spin188162%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188159%_ (##fx+ _%spin188162%_ '1)))
                    (let ((_%owner188168%_ (##vector-ref _%lock188154%_ '1)))
                      (if (eq? _%owner188168%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188168%_)
                              (let () (##thread-yield!) (_%again188159%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188174%_
               (raw-table-update!
                _%tab188149%_
                _%key188150%_
                _%update188151%_
                _%default188152%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188154%_ '1 '#f)
              (##vector-cas! _%lock188154%_ '0 '0 '1)))
          _%$r188174%_))))
  (define raw-table-delete!
    (lambda (_%tab188106%_ _%key188107%_)
      (let ((_%table188109%_ (&raw-table-table _%tab188106%_))
            (_%seed188110%_ (&raw-table-seed _%tab188106%_))
            (_%hash188111%_ (&raw-table-hash _%tab188106%_))
            (_%test188112%_ (&raw-table-test _%tab188106%_)))
        (let* ((_%h188114%_
                (fxxor (_%hash188111%_ _%key188107%_) _%seed188110%_))
               (_%size188117%_ (vector-length _%table188109%_))
               (_%entries188120%_ (##fxquotient _%size188117%_ '2))
               (_%start188123%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h188114%_ _%entries188120%_)
                 '1)))
          (let _%loop188127%_ ((_%probe188130%_ _%start188123%_)
                               (_%i188132%_ '1))
            (let ((_%k188135%_ (vector-ref _%table188109%_ _%probe188130%_)))
              (if (eq? _%k188135%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k188135%_ (macro-deleted-obj))
                      (_%loop188127%_
                       (let ((_%next-probe188140%_
                              (fx+ _%start188123%_
                                   _%i188132%_
                                   (let ((_g188446_ _%i188132%_)
                                         (_g188447_ _%i188132%_))
                                     (let ((_g188448_
                                            (##fx*? _g188446_ _g188447_)))
                                       (if _g188448_
                                           _g188448_
                                           (fx* _g188446_ _g188447_)))))))
                         (fxmodulo _%next-probe188140%_ _%size188117%_))
                       (let ((_g188449_ _%i188132%_) (_g188450_ '1))
                         (let ((_g188451_ (##fx+? _g188449_ _g188450_)))
                           (if _g188451_
                               _g188451_
                               (fx+ _g188449_ _g188450_)))))
                      (if (_%test188112%_ _%key188107%_ _%k188135%_)
                          (let ()
                            (vector-set!
                             _%table188109%_
                             _%probe188130%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table188109%_
                             (let ((_g188452_ _%probe188130%_) (_g188453_ '1))
                               (let ((_g188454_ (##fx+? _g188452_ _g188453_)))
                                 (if _g188454_
                                     _g188454_
                                     (fx+ _g188452_ _g188453_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab188106%_
                             (let ((_g188456_ (&raw-table-count _%tab188106%_))
                                   (_g188457_ '1))
                               (let ((_g188458_ (##fx-? _g188456_ _g188457_)))
                                 (if _g188458_
                                     _g188458_
                                     (fx- _g188456_ _g188457_))))))
                          (_%loop188127%_
                           (let ((_%next-probe188146%_
                                  (fx+ _%start188123%_
                                       _%i188132%_
                                       (let ((_g188459_ _%i188132%_)
                                             (_g188460_ _%i188132%_))
                                         (let ((_g188461_
                                                (##fx*? _g188459_ _g188460_)))
                                           (if _g188461_
                                               _g188461_
                                               (fx* _g188459_ _g188460_)))))))
                             (fxmodulo _%next-probe188146%_ _%size188117%_))
                           (let ((_g188462_ _%i188132%_) (_g188463_ '1))
                             (let ((_g188464_ (##fx+? _g188462_ _g188463_)))
                               (if _g188464_
                                   _g188464_
                                   (fx+ _g188462_ _g188463_))))))))))))))
  (define raw-table-delete!/lock
    (lambda (_%tab188078%_ _%key188079%_)
      (let ((_%lock188081%_ (&raw-table-lock _%tab188078%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188086%_ ((_%spin188089%_ '0))
            (if (##fx= (##vector-cas! _%lock188081%_ '0 '1 '0) '0)
                (##vector-set! _%lock188081%_ '1 (current-thread))
                (if (##fx< _%spin188089%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188086%_ (##fx+ _%spin188089%_ '1)))
                    (let ((_%owner188095%_ (##vector-ref _%lock188081%_ '1)))
                      (if (eq? _%owner188095%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188095%_)
                              (let () (##thread-yield!) (_%again188086%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188101%_ (raw-table-delete! _%tab188078%_ _%key188079%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188081%_ '1 '#f)
              (##vector-cas! _%lock188081%_ '0 '0 '1)))
          _%$r188101%_))))
  (define raw-table-for-each
    (lambda (_%tab188038%_ _%proc188039%_)
      (let* ((_%table188041%_ (&raw-table-table _%tab188038%_))
             (_%size188043%_ (vector-length _%table188041%_)))
        (let _%loop188046%_ ((_%i188048%_ '0))
          (let ((_%i188062%_ _%i188048%_))
            (if (##fx< _%i188062%_ _%size188043%_)
                (begin
                  (let ((_%key188074%_
                         (vector-ref _%table188041%_ _%i188062%_)))
                    (if (if (eq? _%key188074%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key188074%_ (macro-deleted-obj))))
                        (let ((_%value188076%_
                               (vector-ref
                                _%table188041%_
                                (##fx+ _%i188062%_ '1))))
                          (_%proc188039%_ _%key188074%_ _%value188076%_))
                        '#!void))
                  (_%loop188046%_ (##fx+ _%i188062%_ '2)))
                '#!void))))))
  (define raw-table-for-each/lock
    (lambda (_%tab188010%_ _%proc188011%_)
      (let ((_%lock188013%_ (&raw-table-lock _%tab188010%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188018%_ ((_%spin188021%_ '0))
            (if (##fx= (##vector-cas! _%lock188013%_ '0 '1 '0) '0)
                (##vector-set! _%lock188013%_ '1 (current-thread))
                (if (##fx< _%spin188021%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188018%_ (##fx+ _%spin188021%_ '1)))
                    (let ((_%owner188027%_ (##vector-ref _%lock188013%_ '1)))
                      (if (eq? _%owner188027%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188027%_)
                              (let () (##thread-yield!) (_%again188018%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188033%_ (raw-table-for-each _%tab188010%_ _%proc188011%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188013%_ '1 '#f)
              (##vector-cas! _%lock188013%_ '0 '0 '1)))
          _%$r188033%_))))
  (define raw-table-copy
    (lambda (_%tab188006%_)
      (let ((_%new-tab188008%_ (##structure-copy _%tab188006%_)))
        (&raw-table-table-set!
         _%new-tab188008%_
         (vector-copy (&raw-table-table _%tab188006%_)))
        (&raw-table-lock-set!
         _%new-tab188008%_
         (ensure-lock (if (&raw-table-lock _%tab188006%_) '#t '#f)))
        _%new-tab188008%_)))
  (define raw-table-copy/lock
    (lambda (_%tab187979%_)
      (let ((_%lock187981%_ (&raw-table-lock _%tab187979%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187986%_ ((_%spin187989%_ '0))
            (if (##fx= (##vector-cas! _%lock187981%_ '0 '1 '0) '0)
                (##vector-set! _%lock187981%_ '1 (current-thread))
                (if (##fx< _%spin187989%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187986%_ (##fx+ _%spin187989%_ '1)))
                    (let ((_%owner187995%_ (##vector-ref _%lock187981%_ '1)))
                      (if (eq? _%owner187995%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187995%_)
                              (let () (##thread-yield!) (_%again187986%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188001%_ (raw-table-copy _%tab187979%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187981%_ '1 '#f)
              (##vector-cas! _%lock187981%_ '0 '0 '1)))
          _%$r188001%_))))
  (define raw-table-new__%
    (lambda (_%tab187966%_ _%size-hint187967%_)
      (make-raw-table__%
       (if (eq? _%size-hint187967%_ '#t)
           (vector-length (&raw-table-table _%tab187966%_))
           _%size-hint187967%_)
       (&raw-table-hash _%tab187966%_)
       (&raw-table-test _%tab187966%_)
       (&raw-table-seed _%tab187966%_)
       (if (&raw-table-lock _%tab187966%_) '#t '#f))))
  (define raw-table-new__0
    (lambda (_%tab187972%_)
      (let ((_%size-hint187974%_ '#f))
        (raw-table-new__% _%tab187972%_ _%size-hint187974%_))))
  (define raw-table-new
    (lambda (_g189045_ #!optional (_g189046_ '#!missing-argument))
      (cond ((##eq? _g189046_ '#!missing-argument)
             (raw-table-new__0 _g189045_))
            (else (raw-table-new__% _g189045_ _g189046_)))))
  (define raw-table-clear!
    (lambda (_%tab187963%_)
      (vector-fill! (&raw-table-table _%tab187963%_) (macro-unused-obj))
      (&raw-table-count-set! _%tab187963%_ '0)
      (&raw-table-free-set!
       _%tab187963%_
       (##fxquotient (vector-length (&raw-table-table _%tab187963%_)) '2))))
  (define raw-table-clear!/lock
    (lambda (_%tab187936%_)
      (let ((_%lock187938%_ (&raw-table-lock _%tab187936%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187943%_ ((_%spin187946%_ '0))
            (if (##fx= (##vector-cas! _%lock187938%_ '0 '1 '0) '0)
                (##vector-set! _%lock187938%_ '1 (current-thread))
                (if (##fx< _%spin187946%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187943%_ (##fx+ _%spin187946%_ '1)))
                    (let ((_%owner187952%_ (##vector-ref _%lock187938%_ '1)))
                      (if (eq? _%owner187952%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187952%_)
                              (let () (##thread-yield!) (_%again187943%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187958%_ (raw-table-clear! _%tab187936%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187938%_ '1 '#f)
              (##vector-cas! _%lock187938%_ '0 '0 '1)))
          _%$r187958%_))))
  (define __raw-table-set!
    (lambda (_%tab187886%_ _%key187887%_ _%value187888%_)
      (let ((_%table187890%_ (&raw-table-table _%tab187886%_))
            (_%seed187891%_ (&raw-table-seed _%tab187886%_))
            (_%hash187892%_ (&raw-table-hash _%tab187886%_))
            (_%test187893%_ (&raw-table-test _%tab187886%_)))
        (let* ((_%h187895%_
                (fxxor (_%hash187892%_ _%key187887%_) _%seed187891%_))
               (_%size187898%_ (vector-length _%table187890%_))
               (_%entries187901%_ (##fxquotient _%size187898%_ '2))
               (_%start187904%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187895%_ _%entries187901%_)
                 '1)))
          (let _%loop187908%_ ((_%probe187911%_ _%start187904%_)
                               (_%i187913%_ '1)
                               (_%deleted187915%_ '#f))
            (let ((_%k187918%_ (vector-ref _%table187890%_ _%probe187911%_)))
              (if (eq? _%k187918%_ (macro-unused-obj))
                  (if _%deleted187915%_
                      (begin
                        (vector-set!
                         _%table187890%_
                         _%deleted187915%_
                         _%key187887%_)
                        (vector-set!
                         _%table187890%_
                         (fx+ _%deleted187915%_ '1)
                         _%value187888%_)
                        (&raw-table-count-set!
                         _%tab187886%_
                         (let ((_g188468_ (&raw-table-count _%tab187886%_))
                               (_g188469_ '1))
                           (let ((_g188470_ (##fx+? _g188468_ _g188469_)))
                             (if _g188470_
                                 _g188470_
                                 (fx+ _g188468_ _g188469_))))))
                      (begin
                        (vector-set!
                         _%table187890%_
                         _%probe187911%_
                         _%key187887%_)
                        (vector-set!
                         _%table187890%_
                         (let ((_g188471_ _%probe187911%_) (_g188472_ '1))
                           (let ((_g188473_ (##fx+? _g188471_ _g188472_)))
                             (if _g188473_
                                 _g188473_
                                 (fx+ _g188471_ _g188472_))))
                         _%value187888%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab187886%_
                           (let ((_g188475_ (&raw-table-free _%tab187886%_))
                                 (_g188476_ '1))
                             (let ((_g188477_ (##fx-? _g188475_ _g188476_)))
                               (if _g188477_
                                   _g188477_
                                   (fx- _g188475_ _g188476_)))))
                          (&raw-table-count-set!
                           _%tab187886%_
                           (let ((_g188479_ (&raw-table-count _%tab187886%_))
                                 (_g188480_ '1))
                             (let ((_g188481_ (##fx+? _g188479_ _g188480_)))
                               (if _g188481_
                                   _g188481_
                                   (fx+ _g188479_ _g188480_))))))))
                  (if (eq? _%k187918%_ (macro-deleted-obj))
                      (_%loop187908%_
                       (let ((_%next-probe187925%_
                              (fx+ _%start187904%_
                                   _%i187913%_
                                   (let ((_g188482_ _%i187913%_)
                                         (_g188483_ _%i187913%_))
                                     (let ((_g188484_
                                            (##fx*? _g188482_ _g188483_)))
                                       (if _g188484_
                                           _g188484_
                                           (fx* _g188482_ _g188483_)))))))
                         (fxmodulo _%next-probe187925%_ _%size187898%_))
                       (let ((_g188485_ _%i187913%_) (_g188486_ '1))
                         (let ((_g188487_ (##fx+? _g188485_ _g188486_)))
                           (if _g188487_ _g188487_ (fx+ _g188485_ _g188486_))))
                       (let ((_%$e187928%_ _%deleted187915%_))
                         (if _%$e187928%_ _%$e187928%_ _%probe187911%_)))
                      (if (_%test187893%_ _%key187887%_ _%k187918%_)
                          (let ()
                            (vector-set!
                             _%table187890%_
                             _%probe187911%_
                             _%key187887%_)
                            (vector-set!
                             _%table187890%_
                             (let ((_g188488_ _%probe187911%_) (_g188489_ '1))
                               (let ((_g188490_ (##fx+? _g188488_ _g188489_)))
                                 (if _g188490_
                                     _g188490_
                                     (fx+ _g188488_ _g188489_))))
                             _%value187888%_))
                          (_%loop187908%_
                           (let ((_%next-probe187933%_
                                  (fx+ _%start187904%_
                                       _%i187913%_
                                       (let ((_g188491_ _%i187913%_)
                                             (_g188492_ _%i187913%_))
                                         (let ((_g188493_
                                                (##fx*? _g188491_ _g188492_)))
                                           (if _g188493_
                                               _g188493_
                                               (fx* _g188491_ _g188492_)))))))
                             (fxmodulo _%next-probe187933%_ _%size187898%_))
                           (let ((_g188494_ _%i187913%_) (_g188495_ '1))
                             (let ((_g188496_ (##fx+? _g188494_ _g188495_)))
                               (if _g188496_
                                   _g188496_
                                   (fx+ _g188494_ _g188495_))))
                           _%deleted187915%_))))))))))
  (define __raw-table-update!
    (lambda (_%tab187825%_ _%key187826%_ _%update187827%_ _%default187828%_)
      (let ((_%table187830%_ (&raw-table-table _%tab187825%_))
            (_%seed187831%_ (&raw-table-seed _%tab187825%_))
            (_%hash187832%_ (&raw-table-hash _%tab187825%_))
            (_%test187833%_ (&raw-table-test _%tab187825%_)))
        (let* ((_%h187835%_
                (fxxor (_%hash187832%_ _%key187826%_) _%seed187831%_))
               (_%size187838%_ (vector-length _%table187830%_))
               (_%entries187841%_ (##fxquotient _%size187838%_ '2))
               (_%start187844%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187835%_ _%entries187841%_)
                 '1)))
          (let _%loop187848%_ ((_%probe187851%_ _%start187844%_)
                               (_%i187853%_ '1)
                               (_%deleted187855%_ '#f))
            (let ((_%k187858%_ (vector-ref _%table187830%_ _%probe187851%_)))
              (if (eq? _%k187858%_ (macro-unused-obj))
                  (let ((_%value187865%_ (_%update187827%_ _%default187828%_))
                        (_%slot187867%_
                         (let ((_%$e187862%_ _%deleted187855%_))
                           (if _%$e187862%_ _%$e187862%_ _%probe187851%_))))
                    (vector-set! _%table187830%_ _%slot187867%_ _%key187826%_)
                    (vector-set!
                     _%table187830%_
                     (fx+ _%slot187867%_ '1)
                     _%value187865%_)
                    (if _%deleted187855%_
                        (&raw-table-count-set!
                         _%tab187825%_
                         (let ((_g188499_ (&raw-table-count _%tab187825%_))
                               (_g188500_ '1))
                           (let ((_g188501_ (##fx+? _g188499_ _g188500_)))
                             (if _g188501_
                                 _g188501_
                                 (fx+ _g188499_ _g188500_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab187825%_
                           (let ((_g188503_ (&raw-table-free _%tab187825%_))
                                 (_g188504_ '1))
                             (let ((_g188505_ (##fx-? _g188503_ _g188504_)))
                               (if _g188505_
                                   _g188505_
                                   (fx- _g188503_ _g188504_)))))
                          (&raw-table-count-set!
                           _%tab187825%_
                           (let ((_g188507_ (&raw-table-count _%tab187825%_))
                                 (_g188508_ '1))
                             (let ((_g188509_ (##fx+? _g188507_ _g188508_)))
                               (if _g188509_
                                   _g188509_
                                   (fx+ _g188507_ _g188508_))))))))
                  (if (eq? _%k187858%_ (macro-deleted-obj))
                      (_%loop187848%_
                       (let ((_%next-probe187873%_
                              (fx+ _%start187844%_
                                   _%i187853%_
                                   (let ((_g188510_ _%i187853%_)
                                         (_g188511_ _%i187853%_))
                                     (let ((_g188512_
                                            (##fx*? _g188510_ _g188511_)))
                                       (if _g188512_
                                           _g188512_
                                           (fx* _g188510_ _g188511_)))))))
                         (fxmodulo _%next-probe187873%_ _%size187838%_))
                       (let ((_g188513_ _%i187853%_) (_g188514_ '1))
                         (let ((_g188515_ (##fx+? _g188513_ _g188514_)))
                           (if _g188515_ _g188515_ (fx+ _g188513_ _g188514_))))
                       (let ((_%$e187876%_ _%deleted187855%_))
                         (if _%$e187876%_ _%$e187876%_ _%probe187851%_)))
                      (if (_%test187833%_ _%key187826%_ _%k187858%_)
                          (let ((_%value187880%_
                                 (_%update187827%_
                                  (vector-ref
                                   _%table187830%_
                                   (let ((_g188516_ _%probe187851%_)
                                         (_g188517_ '1))
                                     (let ((_g188518_
                                            (##fx+? _g188516_ _g188517_)))
                                       (if _g188518_
                                           _g188518_
                                           (fx+ _g188516_ _g188517_))))))))
                            (vector-set!
                             _%table187830%_
                             _%probe187851%_
                             _%key187826%_)
                            (vector-set!
                             _%table187830%_
                             (let ((_g188519_ _%probe187851%_) (_g188520_ '1))
                               (let ((_g188521_ (##fx+? _g188519_ _g188520_)))
                                 (if _g188521_
                                     _g188521_
                                     (fx+ _g188519_ _g188520_))))
                             _%value187880%_))
                          (_%loop187848%_
                           (let ((_%next-probe187883%_
                                  (fx+ _%start187844%_
                                       _%i187853%_
                                       (let ((_g188522_ _%i187853%_)
                                             (_g188523_ _%i187853%_))
                                         (let ((_g188524_
                                                (##fx*? _g188522_ _g188523_)))
                                           (if _g188524_
                                               _g188524_
                                               (fx* _g188522_ _g188523_)))))))
                             (fxmodulo _%next-probe187883%_ _%size187838%_))
                           (let ((_g188525_ _%i187853%_) (_g188526_ '1))
                             (let ((_g188527_ (##fx+? _g188525_ _g188526_)))
                               (if _g188527_
                                   _g188527_
                                   (fx+ _g188525_ _g188526_))))
                           _%deleted187855%_))))))))))
  (define __raw-table-rehash!
    (lambda (_%tab187780%_)
      (let* ((_%old-table187782%_ (&raw-table-table _%tab187780%_))
             (_%old-size187784%_ (vector-length _%old-table187782%_))
             (_%new-size187786%_
              (if (##fx< (&raw-table-count _%tab187780%_)
                         (##fxquotient _%old-size187784%_ '4))
                  (vector-length _%old-table187782%_)
                  (let ((_g188529_ '2)
                        (_g188530_ (vector-length _%old-table187782%_)))
                    (let ((_g188531_ (##fx*? _g188529_ _g188530_)))
                      (if _g188531_ _g188531_ (fx* _g188529_ _g188530_))))))
             (_%new-table187788%_
              (##make-vector _%new-size187786%_ (macro-unused-obj))))
        (&raw-table-table-set! _%tab187780%_ _%new-table187788%_)
        (&raw-table-count-set! _%tab187780%_ '0)
        (&raw-table-free-set!
         _%tab187780%_
         (##fxquotient _%new-size187786%_ '2))
        (let _%lp187791%_ ((_%i187793%_ '0))
          (let ((_%i187809%_ _%i187793%_))
            (if (##fx< _%i187809%_ _%old-size187784%_)
                (begin
                  (let ((_%key187821%_
                         (vector-ref _%old-table187782%_ _%i187809%_)))
                    (if (if (eq? _%key187821%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key187821%_ (macro-deleted-obj))))
                        (let ((_%value187823%_
                               (vector-ref
                                _%old-table187782%_
                                (##fx+ _%i187809%_ '1))))
                          (__raw-table-set!
                           _%tab187780%_
                           _%key187821%_
                           _%value187823%_))
                        '#!void))
                  (_%lp187791%_ (##fx+ _%i187809%_ '2)))
                '#!void))))))
  (define eq-hash
    (lambda (_%obj187772%_)
      (let ((_%t187774%_ (##type _%obj187772%_)))
        (if (##fx= (fxand _%t187774%_ '1) '0)
            (fxand (##type-cast _%obj187772%_ (macro-type-fixnum))
                   (macro-max-fixnum32))
            (if (symbolic? _%obj187772%_)
                (##symbol-hash _%obj187772%_)
                (if (procedure? _%obj187772%_)
                    (procedure-hash _%obj187772%_)
                    (fxand (__object->eq-hash _%obj187772%_)
                           (macro-max-fixnum32))))))))
  (define procedure-hash
    (lambda (_%obj187768%_)
      (let ((_%h187770%_
             (if (##closure? _%obj187768%_)
                 (__object->eq-hash _%obj187768%_)
                 (##type-cast _%obj187768%_ '0))))
        (fxand _%h187770%_ (macro-max-fixnum32)))))
  (define __eq-hash (lambda (_%obj187766%_) (__object->eq-hash _%obj187766%_)))
  (define eqv-hash
    (lambda (_%obj187753%_)
      (letrec ((_%combine187755%_
                (lambda (_%a187763%_ _%b187764%_)
                  (fxand (let ((_g188533_
                                (fx+ _%a187763%_
                                     (fxarithmetic-shift-left _%b187764%_ '1)))
                               (_g188534_ '331804471))
                           (let ((_g188535_ (##fx*? _g188533_ _g188534_)))
                             (if _g188535_
                                 _g188535_
                                 (fx* _g188533_ _g188534_))))
                         (macro-max-fixnum32))))
               (_%hash187756%_
                (lambda (_%obj187758%_)
                  (macro-number-dispatch
                   _%obj187758%_
                   (eq-hash _%obj187758%_)
                   (fxand _%obj187758%_ (macro-max-fixnum32))
                   (modulo _%obj187758%_ '331804481)
                   (_%combine187755%_
                    (_%hash187756%_ (macro-ratnum-numerator _%obj187758%_))
                    (_%hash187756%_ (macro-ratnum-denominator _%obj187758%_)))
                   (##fleqv?-hash _%obj187758%_)
                   (_%combine187755%_
                    (_%hash187756%_ (macro-cpxnum-real _%obj187758%_))
                    (_%hash187756%_ (macro-cpxnum-imag _%obj187758%_)))))))
        (_%hash187756%_ _%obj187753%_))))
  (define symbolic?
    (lambda (_%obj187748%_)
      (let ((_%$e187750%_ (symbol? _%obj187748%_)))
        (if _%$e187750%_ _%$e187750%_ (keyword? _%obj187748%_)))))
  (define symbolic-hash (lambda (_%obj187746%_) (##symbol-hash _%obj187746%_)))
  (define string-hash (lambda (_%obj187744%_) (##string=?-hash _%obj187744%_)))
  (define immediate-hash
    (lambda (_%obj187741%_) (##type-cast _%obj187741%_ (macro-type-fixnum))))
  (define make-eq-table__%
    (lambda (_%size-hint187723%_ _%seed187724%_)
      (make-raw-table__1 _%size-hint187723%_ eq-hash eq? _%seed187724%_)))
  (define make-eq-table__0
    (lambda ()
      (let* ((_%size-hint187730%_ '#f) (_%seed187732%_ '0))
        (make-eq-table__% _%size-hint187730%_ _%seed187732%_))))
  (define make-eq-table__1
    (lambda (_%size-hint187734%_)
      (let ((_%seed187736%_ '0))
        (make-eq-table__% _%size-hint187734%_ _%seed187736%_))))
  (define make-eq-table
    (lambda (#!optional
             (_g189047_ '#!missing-argument)
             (_g189048_ '#!missing-argument))
      (cond ((##eq? _g189047_ '#!missing-argument) (make-eq-table__0))
            ((##eq? _g189048_ '#!missing-argument)
             (make-eq-table__1 _g189047_))
            (else (make-eq-table__% _g189047_ _g189048_)))))
  (define make-eq-table/lock__%
    (lambda (_%size-hint187703%_ _%seed187705%_)
      (make-raw-table/lock__% _%size-hint187703%_ eq-hash eq? _%seed187705%_)))
  (define make-eq-table/lock__0
    (lambda ()
      (let* ((_%size-hint187711%_ '#f) (_%seed187713%_ '0))
        (make-eq-table/lock__% _%size-hint187711%_ _%seed187713%_))))
  (define make-eq-table/lock__1
    (lambda (_%size-hint187715%_)
      (let ((_%seed187717%_ '0))
        (make-eq-table/lock__% _%size-hint187715%_ _%seed187717%_))))
  (define make-eq-table/lock
    (lambda (#!optional
             (_g189049_ '#!missing-argument)
             (_g189050_ '#!missing-argument))
      (cond ((##eq? _g189049_ '#!missing-argument) (make-eq-table/lock__0))
            ((##eq? _g189050_ '#!missing-argument)
             (make-eq-table/lock__1 _g189049_))
            (else (make-eq-table/lock__% _g189049_ _g189050_)))))
  (define eq-table-ref
    (lambda (_%tab187656%_ _%key187657%_ _%default187658%_)
      (let ((_%table187660%_ (&raw-table-table _%tab187656%_))
            (_%seed187661%_ (&raw-table-seed _%tab187656%_)))
        (let* ((_%h187663%_ (fxxor (eq-hash _%key187657%_) _%seed187661%_))
               (_%size187666%_ (vector-length _%table187660%_))
               (_%entries187669%_ (##fxquotient _%size187666%_ '2))
               (_%start187672%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187663%_ _%entries187669%_)
                 '1)))
          (let _%loop187676%_ ((_%probe187679%_ _%start187672%_)
                               (_%i187681%_ '1)
                               (_%deleted187683%_ '#f))
            (let ((_%k187686%_ (vector-ref _%table187660%_ _%probe187679%_)))
              (if (eq? _%k187686%_ (macro-unused-obj))
                  _%default187658%_
                  (if (eq? _%k187686%_ (macro-deleted-obj))
                      (_%loop187676%_
                       (let ((_%next-probe187691%_
                              (fx+ _%start187672%_
                                   _%i187681%_
                                   (let ((_g188537_ _%i187681%_)
                                         (_g188538_ _%i187681%_))
                                     (let ((_g188539_
                                            (##fx*? _g188537_ _g188538_)))
                                       (if _g188539_
                                           _g188539_
                                           (fx* _g188537_ _g188538_)))))))
                         (fxmodulo _%next-probe187691%_ _%size187666%_))
                       (let ((_g188540_ _%i187681%_) (_g188541_ '1))
                         (let ((_g188542_ (##fx+? _g188540_ _g188541_)))
                           (if _g188542_ _g188542_ (fx+ _g188540_ _g188541_))))
                       (let ((_%$e187694%_ _%deleted187683%_))
                         (if _%$e187694%_ _%$e187694%_ _%probe187679%_)))
                      (if (eq? _%key187657%_ _%k187686%_)
                          (vector-ref
                           _%table187660%_
                           (let ((_g188543_ _%probe187679%_) (_g188544_ '1))
                             (let ((_g188545_ (##fx+? _g188543_ _g188544_)))
                               (if _g188545_
                                   _g188545_
                                   (fx+ _g188543_ _g188544_)))))
                          (_%loop187676%_
                           (let ((_%next-probe187699%_
                                  (fx+ _%start187672%_
                                       _%i187681%_
                                       (let ((_g188546_ _%i187681%_)
                                             (_g188547_ _%i187681%_))
                                         (let ((_g188548_
                                                (##fx*? _g188546_ _g188547_)))
                                           (if _g188548_
                                               _g188548_
                                               (fx* _g188546_ _g188547_)))))))
                             (fxmodulo _%next-probe187699%_ _%size187666%_))
                           (let ((_g188549_ _%i187681%_) (_g188550_ '1))
                             (let ((_g188551_ (##fx+? _g188549_ _g188550_)))
                               (if _g188551_
                                   _g188551_
                                   (fx+ _g188549_ _g188550_))))
                           _%deleted187683%_))))))))))
  (define eq-table-ref/lock
    (lambda (_%tab187627%_ _%key187628%_ _%default187629%_)
      (let ((_%lock187631%_ (&raw-table-lock _%tab187627%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187636%_ ((_%spin187639%_ '0))
            (if (##fx= (##vector-cas! _%lock187631%_ '0 '1 '0) '0)
                (##vector-set! _%lock187631%_ '1 (current-thread))
                (if (##fx< _%spin187639%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187636%_ (##fx+ _%spin187639%_ '1)))
                    (let ((_%owner187645%_ (##vector-ref _%lock187631%_ '1)))
                      (if (eq? _%owner187645%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187645%_)
                              (let () (##thread-yield!) (_%again187636%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187651%_
               (eq-table-ref _%tab187627%_ _%key187628%_ _%default187629%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187631%_ '1 '#f)
              (##vector-cas! _%lock187631%_ '0 '0 '1)))
          _%$r187651%_))))
  (define __eq-table-set!
    (lambda (_%tab187579%_ _%key187580%_ _%value187581%_)
      (let ((_%table187583%_ (&raw-table-table _%tab187579%_))
            (_%seed187584%_ (&raw-table-seed _%tab187579%_)))
        (let* ((_%h187586%_ (fxxor (eq-hash _%key187580%_) _%seed187584%_))
               (_%size187589%_ (vector-length _%table187583%_))
               (_%entries187592%_ (##fxquotient _%size187589%_ '2))
               (_%start187595%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187586%_ _%entries187592%_)
                 '1)))
          (let _%loop187599%_ ((_%probe187602%_ _%start187595%_)
                               (_%i187604%_ '1)
                               (_%deleted187606%_ '#f))
            (let ((_%k187609%_ (vector-ref _%table187583%_ _%probe187602%_)))
              (if (eq? _%k187609%_ (macro-unused-obj))
                  (if _%deleted187606%_
                      (begin
                        (vector-set!
                         _%table187583%_
                         _%deleted187606%_
                         _%key187580%_)
                        (vector-set!
                         _%table187583%_
                         (fx+ _%deleted187606%_ '1)
                         _%value187581%_)
                        (&raw-table-count-set!
                         _%tab187579%_
                         (let ((_g188554_ (&raw-table-count _%tab187579%_))
                               (_g188555_ '1))
                           (let ((_g188556_ (##fx+? _g188554_ _g188555_)))
                             (if _g188556_
                                 _g188556_
                                 (fx+ _g188554_ _g188555_))))))
                      (begin
                        (vector-set!
                         _%table187583%_
                         _%probe187602%_
                         _%key187580%_)
                        (vector-set!
                         _%table187583%_
                         (let ((_g188557_ _%probe187602%_) (_g188558_ '1))
                           (let ((_g188559_ (##fx+? _g188557_ _g188558_)))
                             (if _g188559_
                                 _g188559_
                                 (fx+ _g188557_ _g188558_))))
                         _%value187581%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab187579%_
                           (let ((_g188561_ (&raw-table-free _%tab187579%_))
                                 (_g188562_ '1))
                             (let ((_g188563_ (##fx-? _g188561_ _g188562_)))
                               (if _g188563_
                                   _g188563_
                                   (fx- _g188561_ _g188562_)))))
                          (&raw-table-count-set!
                           _%tab187579%_
                           (let ((_g188565_ (&raw-table-count _%tab187579%_))
                                 (_g188566_ '1))
                             (let ((_g188567_ (##fx+? _g188565_ _g188566_)))
                               (if _g188567_
                                   _g188567_
                                   (fx+ _g188565_ _g188566_))))))))
                  (if (eq? _%k187609%_ (macro-deleted-obj))
                      (_%loop187599%_
                       (let ((_%next-probe187616%_
                              (fx+ _%start187595%_
                                   _%i187604%_
                                   (let ((_g188568_ _%i187604%_)
                                         (_g188569_ _%i187604%_))
                                     (let ((_g188570_
                                            (##fx*? _g188568_ _g188569_)))
                                       (if _g188570_
                                           _g188570_
                                           (fx* _g188568_ _g188569_)))))))
                         (fxmodulo _%next-probe187616%_ _%size187589%_))
                       (let ((_g188571_ _%i187604%_) (_g188572_ '1))
                         (let ((_g188573_ (##fx+? _g188571_ _g188572_)))
                           (if _g188573_ _g188573_ (fx+ _g188571_ _g188572_))))
                       (let ((_%$e187619%_ _%deleted187606%_))
                         (if _%$e187619%_ _%$e187619%_ _%probe187602%_)))
                      (if (eq? _%key187580%_ _%k187609%_)
                          (let ()
                            (vector-set!
                             _%table187583%_
                             _%probe187602%_
                             _%key187580%_)
                            (vector-set!
                             _%table187583%_
                             (let ((_g188574_ _%probe187602%_) (_g188575_ '1))
                               (let ((_g188576_ (##fx+? _g188574_ _g188575_)))
                                 (if _g188576_
                                     _g188576_
                                     (fx+ _g188574_ _g188575_))))
                             _%value187581%_))
                          (_%loop187599%_
                           (let ((_%next-probe187624%_
                                  (fx+ _%start187595%_
                                       _%i187604%_
                                       (let ((_g188577_ _%i187604%_)
                                             (_g188578_ _%i187604%_))
                                         (let ((_g188579_
                                                (##fx*? _g188577_ _g188578_)))
                                           (if _g188579_
                                               _g188579_
                                               (fx* _g188577_ _g188578_)))))))
                             (fxmodulo _%next-probe187624%_ _%size187589%_))
                           (let ((_g188580_ _%i187604%_) (_g188581_ '1))
                             (let ((_g188582_ (##fx+? _g188580_ _g188581_)))
                               (if _g188582_
                                   _g188582_
                                   (fx+ _g188580_ _g188581_))))
                           _%deleted187606%_))))))))))
  (define eq-table-set!
    (lambda (_%tab187575%_ _%key187576%_ _%value187577%_)
      (if (##fx< (&raw-table-free _%tab187575%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187575%_))
                  '4))
          (__raw-table-rehash! _%tab187575%_)
          '#!void)
      (__eq-table-set! _%tab187575%_ _%key187576%_ _%value187577%_)))
  (define eq-table-set!/lock
    (lambda (_%tab187545%_ _%key187546%_ _%value187547%_)
      (let ((_%lock187550%_ (&raw-table-lock _%tab187545%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187555%_ ((_%spin187558%_ '0))
            (if (##fx= (##vector-cas! _%lock187550%_ '0 '1 '0) '0)
                (##vector-set! _%lock187550%_ '1 (current-thread))
                (if (##fx< _%spin187558%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187555%_ (##fx+ _%spin187558%_ '1)))
                    (let ((_%owner187564%_ (##vector-ref _%lock187550%_ '1)))
                      (if (eq? _%owner187564%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187564%_)
                              (let () (##thread-yield!) (_%again187555%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187570%_
               (eq-table-set! _%tab187545%_ _%key187546%_ _%value187547%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187550%_ '1 '#f)
              (##vector-cas! _%lock187550%_ '0 '0 '1)))
          _%$r187570%_))))
  (define __eq-table-update!
    (lambda (_%tab187486%_
             _%key187487%_
             _%eq-table-update!187488%_
             _%default187489%_)
      (let ((_%table187491%_ (&raw-table-table _%tab187486%_))
            (_%seed187492%_ (&raw-table-seed _%tab187486%_)))
        (let* ((_%h187494%_ (fxxor (eq-hash _%key187487%_) _%seed187492%_))
               (_%size187497%_ (vector-length _%table187491%_))
               (_%entries187500%_ (##fxquotient _%size187497%_ '2))
               (_%start187503%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187494%_ _%entries187500%_)
                 '1)))
          (let _%loop187507%_ ((_%probe187510%_ _%start187503%_)
                               (_%i187512%_ '1)
                               (_%deleted187514%_ '#f))
            (let ((_%k187517%_ (vector-ref _%table187491%_ _%probe187510%_)))
              (if (eq? _%k187517%_ (macro-unused-obj))
                  (let ((_%value187524%_
                         (_%eq-table-update!187488%_ _%default187489%_))
                        (_%slot187526%_
                         (let ((_%$e187521%_ _%deleted187514%_))
                           (if _%$e187521%_ _%$e187521%_ _%probe187510%_))))
                    (vector-set! _%table187491%_ _%slot187526%_ _%key187487%_)
                    (vector-set!
                     _%table187491%_
                     (fx+ _%slot187526%_ '1)
                     _%value187524%_)
                    (if _%deleted187514%_
                        (&raw-table-count-set!
                         _%tab187486%_
                         (let ((_g188586_ (&raw-table-count _%tab187486%_))
                               (_g188587_ '1))
                           (let ((_g188588_ (##fx+? _g188586_ _g188587_)))
                             (if _g188588_
                                 _g188588_
                                 (fx+ _g188586_ _g188587_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab187486%_
                           (let ((_g188590_ (&raw-table-free _%tab187486%_))
                                 (_g188591_ '1))
                             (let ((_g188592_ (##fx-? _g188590_ _g188591_)))
                               (if _g188592_
                                   _g188592_
                                   (fx- _g188590_ _g188591_)))))
                          (&raw-table-count-set!
                           _%tab187486%_
                           (let ((_g188594_ (&raw-table-count _%tab187486%_))
                                 (_g188595_ '1))
                             (let ((_g188596_ (##fx+? _g188594_ _g188595_)))
                               (if _g188596_
                                   _g188596_
                                   (fx+ _g188594_ _g188595_))))))))
                  (if (eq? _%k187517%_ (macro-deleted-obj))
                      (_%loop187507%_
                       (let ((_%next-probe187532%_
                              (fx+ _%start187503%_
                                   _%i187512%_
                                   (let ((_g188597_ _%i187512%_)
                                         (_g188598_ _%i187512%_))
                                     (let ((_g188599_
                                            (##fx*? _g188597_ _g188598_)))
                                       (if _g188599_
                                           _g188599_
                                           (fx* _g188597_ _g188598_)))))))
                         (fxmodulo _%next-probe187532%_ _%size187497%_))
                       (let ((_g188600_ _%i187512%_) (_g188601_ '1))
                         (let ((_g188602_ (##fx+? _g188600_ _g188601_)))
                           (if _g188602_ _g188602_ (fx+ _g188600_ _g188601_))))
                       (let ((_%$e187535%_ _%deleted187514%_))
                         (if _%$e187535%_ _%$e187535%_ _%probe187510%_)))
                      (if (eq? _%key187487%_ _%k187517%_)
                          (let ((_%value187539%_
                                 (_%eq-table-update!187488%_
                                  (vector-ref
                                   _%table187491%_
                                   (let ((_g188603_ _%probe187510%_)
                                         (_g188604_ '1))
                                     (let ((_g188605_
                                            (##fx+? _g188603_ _g188604_)))
                                       (if _g188605_
                                           _g188605_
                                           (fx+ _g188603_ _g188604_))))))))
                            (vector-set!
                             _%table187491%_
                             _%probe187510%_
                             _%key187487%_)
                            (vector-set!
                             _%table187491%_
                             (let ((_g188606_ _%probe187510%_) (_g188607_ '1))
                               (let ((_g188608_ (##fx+? _g188606_ _g188607_)))
                                 (if _g188608_
                                     _g188608_
                                     (fx+ _g188606_ _g188607_))))
                             _%value187539%_))
                          (_%loop187507%_
                           (let ((_%next-probe187542%_
                                  (fx+ _%start187503%_
                                       _%i187512%_
                                       (let ((_g188609_ _%i187512%_)
                                             (_g188610_ _%i187512%_))
                                         (let ((_g188611_
                                                (##fx*? _g188609_ _g188610_)))
                                           (if _g188611_
                                               _g188611_
                                               (fx* _g188609_ _g188610_)))))))
                             (fxmodulo _%next-probe187542%_ _%size187497%_))
                           (let ((_g188612_ _%i187512%_) (_g188613_ '1))
                             (let ((_g188614_ (##fx+? _g188612_ _g188613_)))
                               (if _g188614_
                                   _g188614_
                                   (fx+ _g188612_ _g188613_))))
                           _%deleted187514%_))))))))))
  (define eq-table-update!
    (lambda (_%tab187481%_
             _%key187482%_
             _%eq-table-update!187483%_
             _%default187484%_)
      (if (##fx< (&raw-table-free _%tab187481%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187481%_))
                  '4))
          (__raw-table-rehash! _%tab187481%_)
          '#!void)
      (__eq-table-update!
       _%tab187481%_
       _%key187482%_
       _%eq-table-update!187483%_
       _%default187484%_)))
  (define eq-table-update!/lock
    (lambda (_%tab187450%_
             _%key187451%_
             _%eq-table-update!187452%_
             _%default187453%_)
      (let ((_%lock187456%_ (&raw-table-lock _%tab187450%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187461%_ ((_%spin187464%_ '0))
            (if (##fx= (##vector-cas! _%lock187456%_ '0 '1 '0) '0)
                (##vector-set! _%lock187456%_ '1 (current-thread))
                (if (##fx< _%spin187464%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187461%_ (##fx+ _%spin187464%_ '1)))
                    (let ((_%owner187470%_ (##vector-ref _%lock187456%_ '1)))
                      (if (eq? _%owner187470%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187470%_)
                              (let () (##thread-yield!) (_%again187461%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187476%_
               (_%eq-table-update!187452%_
                _%tab187450%_
                _%key187451%_
                _%eq-table-update!187452%_
                _%default187453%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187456%_ '1 '#f)
              (##vector-cas! _%lock187456%_ '0 '0 '1)))
          _%$r187476%_))))
  (define eq-table-delete!
    (lambda (_%tab187407%_ _%key187408%_)
      (let ((_%table187410%_ (&raw-table-table _%tab187407%_))
            (_%seed187412%_ (&raw-table-seed _%tab187407%_)))
        (let* ((_%h187415%_ (fxxor (eq-hash _%key187408%_) _%seed187412%_))
               (_%size187418%_ (vector-length _%table187410%_))
               (_%entries187421%_ (##fxquotient _%size187418%_ '2))
               (_%start187424%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187415%_ _%entries187421%_)
                 '1)))
          (let _%loop187428%_ ((_%probe187431%_ _%start187424%_)
                               (_%i187433%_ '1))
            (let ((_%k187436%_ (vector-ref _%table187410%_ _%probe187431%_)))
              (if (eq? _%k187436%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k187436%_ (macro-deleted-obj))
                      (_%loop187428%_
                       (let ((_%next-probe187441%_
                              (fx+ _%start187424%_
                                   _%i187433%_
                                   (let ((_g188617_ _%i187433%_)
                                         (_g188618_ _%i187433%_))
                                     (let ((_g188619_
                                            (##fx*? _g188617_ _g188618_)))
                                       (if _g188619_
                                           _g188619_
                                           (fx* _g188617_ _g188618_)))))))
                         (fxmodulo _%next-probe187441%_ _%size187418%_))
                       (let ((_g188620_ _%i187433%_) (_g188621_ '1))
                         (let ((_g188622_ (##fx+? _g188620_ _g188621_)))
                           (if _g188622_
                               _g188622_
                               (fx+ _g188620_ _g188621_)))))
                      (if (eq? _%key187408%_ _%k187436%_)
                          (let ()
                            (vector-set!
                             _%table187410%_
                             _%probe187431%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table187410%_
                             (let ((_g188623_ _%probe187431%_) (_g188624_ '1))
                               (let ((_g188625_ (##fx+? _g188623_ _g188624_)))
                                 (if _g188625_
                                     _g188625_
                                     (fx+ _g188623_ _g188624_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab187407%_
                             (let ((_g188627_ (&raw-table-count _%tab187407%_))
                                   (_g188628_ '1))
                               (let ((_g188629_ (##fx-? _g188627_ _g188628_)))
                                 (if _g188629_
                                     _g188629_
                                     (fx- _g188627_ _g188628_))))))
                          (_%loop187428%_
                           (let ((_%next-probe187447%_
                                  (fx+ _%start187424%_
                                       _%i187433%_
                                       (let ((_g188630_ _%i187433%_)
                                             (_g188631_ _%i187433%_))
                                         (let ((_g188632_
                                                (##fx*? _g188630_ _g188631_)))
                                           (if _g188632_
                                               _g188632_
                                               (fx* _g188630_ _g188631_)))))))
                             (fxmodulo _%next-probe187447%_ _%size187418%_))
                           (let ((_g188633_ _%i187433%_) (_g188634_ '1))
                             (let ((_g188635_ (##fx+? _g188633_ _g188634_)))
                               (if _g188635_
                                   _g188635_
                                   (fx+ _g188633_ _g188634_))))))))))))))
  (define eq-table-delete!/lock
    (lambda (_%tab187377%_ _%key187379%_)
      (let ((_%lock187382%_ (&raw-table-lock _%tab187377%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187387%_ ((_%spin187390%_ '0))
            (if (##fx= (##vector-cas! _%lock187382%_ '0 '1 '0) '0)
                (##vector-set! _%lock187382%_ '1 (current-thread))
                (if (##fx< _%spin187390%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187387%_ (##fx+ _%spin187390%_ '1)))
                    (let ((_%owner187396%_ (##vector-ref _%lock187382%_ '1)))
                      (if (eq? _%owner187396%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187396%_)
                              (let () (##thread-yield!) (_%again187387%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187402%_ (eq-table-delete! _%tab187377%_ _%key187379%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187382%_ '1 '#f)
              (##vector-cas! _%lock187382%_ '0 '0 '1)))
          _%$r187402%_))))
  (define make-eqv-table__%
    (lambda (_%size-hint187359%_ _%seed187360%_)
      (make-raw-table__1 _%size-hint187359%_ eqv-hash eqv? _%seed187360%_)))
  (define make-eqv-table__0
    (lambda ()
      (let* ((_%size-hint187366%_ '#f) (_%seed187368%_ '0))
        (make-eqv-table__% _%size-hint187366%_ _%seed187368%_))))
  (define make-eqv-table__1
    (lambda (_%size-hint187370%_)
      (let ((_%seed187372%_ '0))
        (make-eqv-table__% _%size-hint187370%_ _%seed187372%_))))
  (define make-eqv-table
    (lambda (#!optional
             (_g189051_ '#!missing-argument)
             (_g189052_ '#!missing-argument))
      (cond ((##eq? _g189051_ '#!missing-argument) (make-eqv-table__0))
            ((##eq? _g189052_ '#!missing-argument)
             (make-eqv-table__1 _g189051_))
            (else (make-eqv-table__% _g189051_ _g189052_)))))
  (define make-eqv-table/lock__%
    (lambda (_%size-hint187339%_ _%seed187341%_)
      (make-raw-table/lock__%
       _%size-hint187339%_
       eqv-hash
       eqv?
       _%seed187341%_)))
  (define make-eqv-table/lock__0
    (lambda ()
      (let* ((_%size-hint187347%_ '#f) (_%seed187349%_ '0))
        (make-eqv-table/lock__% _%size-hint187347%_ _%seed187349%_))))
  (define make-eqv-table/lock__1
    (lambda (_%size-hint187351%_)
      (let ((_%seed187353%_ '0))
        (make-eqv-table/lock__% _%size-hint187351%_ _%seed187353%_))))
  (define make-eqv-table/lock
    (lambda (#!optional
             (_g189053_ '#!missing-argument)
             (_g189054_ '#!missing-argument))
      (cond ((##eq? _g189053_ '#!missing-argument) (make-eqv-table/lock__0))
            ((##eq? _g189054_ '#!missing-argument)
             (make-eqv-table/lock__1 _g189053_))
            (else (make-eqv-table/lock__% _g189053_ _g189054_)))))
  (define eqv-table-ref
    (lambda (_%tab187292%_ _%key187293%_ _%default187294%_)
      (let ((_%table187296%_ (&raw-table-table _%tab187292%_))
            (_%seed187297%_ (&raw-table-seed _%tab187292%_)))
        (let* ((_%h187299%_ (fxxor (eqv-hash _%key187293%_) _%seed187297%_))
               (_%size187302%_ (vector-length _%table187296%_))
               (_%entries187305%_ (##fxquotient _%size187302%_ '2))
               (_%start187308%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187299%_ _%entries187305%_)
                 '1)))
          (let _%loop187312%_ ((_%probe187315%_ _%start187308%_)
                               (_%i187317%_ '1)
                               (_%deleted187319%_ '#f))
            (let ((_%k187322%_ (vector-ref _%table187296%_ _%probe187315%_)))
              (if (eq? _%k187322%_ (macro-unused-obj))
                  _%default187294%_
                  (if (eq? _%k187322%_ (macro-deleted-obj))
                      (_%loop187312%_
                       (let ((_%next-probe187327%_
                              (fx+ _%start187308%_
                                   _%i187317%_
                                   (let ((_g188637_ _%i187317%_)
                                         (_g188638_ _%i187317%_))
                                     (let ((_g188639_
                                            (##fx*? _g188637_ _g188638_)))
                                       (if _g188639_
                                           _g188639_
                                           (fx* _g188637_ _g188638_)))))))
                         (fxmodulo _%next-probe187327%_ _%size187302%_))
                       (let ((_g188640_ _%i187317%_) (_g188641_ '1))
                         (let ((_g188642_ (##fx+? _g188640_ _g188641_)))
                           (if _g188642_ _g188642_ (fx+ _g188640_ _g188641_))))
                       (let ((_%$e187330%_ _%deleted187319%_))
                         (if _%$e187330%_ _%$e187330%_ _%probe187315%_)))
                      (if (eqv? _%key187293%_ _%k187322%_)
                          (vector-ref
                           _%table187296%_
                           (let ((_g188643_ _%probe187315%_) (_g188644_ '1))
                             (let ((_g188645_ (##fx+? _g188643_ _g188644_)))
                               (if _g188645_
                                   _g188645_
                                   (fx+ _g188643_ _g188644_)))))
                          (_%loop187312%_
                           (let ((_%next-probe187335%_
                                  (fx+ _%start187308%_
                                       _%i187317%_
                                       (let ((_g188646_ _%i187317%_)
                                             (_g188647_ _%i187317%_))
                                         (let ((_g188648_
                                                (##fx*? _g188646_ _g188647_)))
                                           (if _g188648_
                                               _g188648_
                                               (fx* _g188646_ _g188647_)))))))
                             (fxmodulo _%next-probe187335%_ _%size187302%_))
                           (let ((_g188649_ _%i187317%_) (_g188650_ '1))
                             (let ((_g188651_ (##fx+? _g188649_ _g188650_)))
                               (if _g188651_
                                   _g188651_
                                   (fx+ _g188649_ _g188650_))))
                           _%deleted187319%_))))))))))
  (define eqv-table-ref/lock
    (lambda (_%tab187263%_ _%key187264%_ _%default187265%_)
      (let ((_%lock187267%_ (&raw-table-lock _%tab187263%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187272%_ ((_%spin187275%_ '0))
            (if (##fx= (##vector-cas! _%lock187267%_ '0 '1 '0) '0)
                (##vector-set! _%lock187267%_ '1 (current-thread))
                (if (##fx< _%spin187275%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187272%_ (##fx+ _%spin187275%_ '1)))
                    (let ((_%owner187281%_ (##vector-ref _%lock187267%_ '1)))
                      (if (eq? _%owner187281%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187281%_)
                              (let () (##thread-yield!) (_%again187272%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187287%_
               (eqv-table-ref _%tab187263%_ _%key187264%_ _%default187265%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187267%_ '1 '#f)
              (##vector-cas! _%lock187267%_ '0 '0 '1)))
          _%$r187287%_))))
  (define __eqv-table-set!
    (lambda (_%tab187215%_ _%key187216%_ _%value187217%_)
      (let ((_%table187219%_ (&raw-table-table _%tab187215%_))
            (_%seed187220%_ (&raw-table-seed _%tab187215%_)))
        (let* ((_%h187222%_ (fxxor (eqv-hash _%key187216%_) _%seed187220%_))
               (_%size187225%_ (vector-length _%table187219%_))
               (_%entries187228%_ (##fxquotient _%size187225%_ '2))
               (_%start187231%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187222%_ _%entries187228%_)
                 '1)))
          (let _%loop187235%_ ((_%probe187238%_ _%start187231%_)
                               (_%i187240%_ '1)
                               (_%deleted187242%_ '#f))
            (let ((_%k187245%_ (vector-ref _%table187219%_ _%probe187238%_)))
              (if (eq? _%k187245%_ (macro-unused-obj))
                  (if _%deleted187242%_
                      (begin
                        (vector-set!
                         _%table187219%_
                         _%deleted187242%_
                         _%key187216%_)
                        (vector-set!
                         _%table187219%_
                         (fx+ _%deleted187242%_ '1)
                         _%value187217%_)
                        (&raw-table-count-set!
                         _%tab187215%_
                         (let ((_g188654_ (&raw-table-count _%tab187215%_))
                               (_g188655_ '1))
                           (let ((_g188656_ (##fx+? _g188654_ _g188655_)))
                             (if _g188656_
                                 _g188656_
                                 (fx+ _g188654_ _g188655_))))))
                      (begin
                        (vector-set!
                         _%table187219%_
                         _%probe187238%_
                         _%key187216%_)
                        (vector-set!
                         _%table187219%_
                         (let ((_g188657_ _%probe187238%_) (_g188658_ '1))
                           (let ((_g188659_ (##fx+? _g188657_ _g188658_)))
                             (if _g188659_
                                 _g188659_
                                 (fx+ _g188657_ _g188658_))))
                         _%value187217%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab187215%_
                           (let ((_g188661_ (&raw-table-free _%tab187215%_))
                                 (_g188662_ '1))
                             (let ((_g188663_ (##fx-? _g188661_ _g188662_)))
                               (if _g188663_
                                   _g188663_
                                   (fx- _g188661_ _g188662_)))))
                          (&raw-table-count-set!
                           _%tab187215%_
                           (let ((_g188665_ (&raw-table-count _%tab187215%_))
                                 (_g188666_ '1))
                             (let ((_g188667_ (##fx+? _g188665_ _g188666_)))
                               (if _g188667_
                                   _g188667_
                                   (fx+ _g188665_ _g188666_))))))))
                  (if (eq? _%k187245%_ (macro-deleted-obj))
                      (_%loop187235%_
                       (let ((_%next-probe187252%_
                              (fx+ _%start187231%_
                                   _%i187240%_
                                   (let ((_g188668_ _%i187240%_)
                                         (_g188669_ _%i187240%_))
                                     (let ((_g188670_
                                            (##fx*? _g188668_ _g188669_)))
                                       (if _g188670_
                                           _g188670_
                                           (fx* _g188668_ _g188669_)))))))
                         (fxmodulo _%next-probe187252%_ _%size187225%_))
                       (let ((_g188671_ _%i187240%_) (_g188672_ '1))
                         (let ((_g188673_ (##fx+? _g188671_ _g188672_)))
                           (if _g188673_ _g188673_ (fx+ _g188671_ _g188672_))))
                       (let ((_%$e187255%_ _%deleted187242%_))
                         (if _%$e187255%_ _%$e187255%_ _%probe187238%_)))
                      (if (eqv? _%key187216%_ _%k187245%_)
                          (let ()
                            (vector-set!
                             _%table187219%_
                             _%probe187238%_
                             _%key187216%_)
                            (vector-set!
                             _%table187219%_
                             (let ((_g188674_ _%probe187238%_) (_g188675_ '1))
                               (let ((_g188676_ (##fx+? _g188674_ _g188675_)))
                                 (if _g188676_
                                     _g188676_
                                     (fx+ _g188674_ _g188675_))))
                             _%value187217%_))
                          (_%loop187235%_
                           (let ((_%next-probe187260%_
                                  (fx+ _%start187231%_
                                       _%i187240%_
                                       (let ((_g188677_ _%i187240%_)
                                             (_g188678_ _%i187240%_))
                                         (let ((_g188679_
                                                (##fx*? _g188677_ _g188678_)))
                                           (if _g188679_
                                               _g188679_
                                               (fx* _g188677_ _g188678_)))))))
                             (fxmodulo _%next-probe187260%_ _%size187225%_))
                           (let ((_g188680_ _%i187240%_) (_g188681_ '1))
                             (let ((_g188682_ (##fx+? _g188680_ _g188681_)))
                               (if _g188682_
                                   _g188682_
                                   (fx+ _g188680_ _g188681_))))
                           _%deleted187242%_))))))))))
  (define eqv-table-set!
    (lambda (_%tab187211%_ _%key187212%_ _%value187213%_)
      (if (##fx< (&raw-table-free _%tab187211%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187211%_))
                  '4))
          (__raw-table-rehash! _%tab187211%_)
          '#!void)
      (__eqv-table-set! _%tab187211%_ _%key187212%_ _%value187213%_)))
  (define eqv-table-set!/lock
    (lambda (_%tab187181%_ _%key187182%_ _%value187183%_)
      (let ((_%lock187186%_ (&raw-table-lock _%tab187181%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187191%_ ((_%spin187194%_ '0))
            (if (##fx= (##vector-cas! _%lock187186%_ '0 '1 '0) '0)
                (##vector-set! _%lock187186%_ '1 (current-thread))
                (if (##fx< _%spin187194%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187191%_ (##fx+ _%spin187194%_ '1)))
                    (let ((_%owner187200%_ (##vector-ref _%lock187186%_ '1)))
                      (if (eq? _%owner187200%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187200%_)
                              (let () (##thread-yield!) (_%again187191%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187206%_
               (eqv-table-set! _%tab187181%_ _%key187182%_ _%value187183%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187186%_ '1 '#f)
              (##vector-cas! _%lock187186%_ '0 '0 '1)))
          _%$r187206%_))))
  (define __eqv-table-update!
    (lambda (_%tab187122%_
             _%key187123%_
             _%eqv-table-update!187124%_
             _%default187125%_)
      (let ((_%table187127%_ (&raw-table-table _%tab187122%_))
            (_%seed187128%_ (&raw-table-seed _%tab187122%_)))
        (let* ((_%h187130%_ (fxxor (eqv-hash _%key187123%_) _%seed187128%_))
               (_%size187133%_ (vector-length _%table187127%_))
               (_%entries187136%_ (##fxquotient _%size187133%_ '2))
               (_%start187139%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187130%_ _%entries187136%_)
                 '1)))
          (let _%loop187143%_ ((_%probe187146%_ _%start187139%_)
                               (_%i187148%_ '1)
                               (_%deleted187150%_ '#f))
            (let ((_%k187153%_ (vector-ref _%table187127%_ _%probe187146%_)))
              (if (eq? _%k187153%_ (macro-unused-obj))
                  (let ((_%value187160%_
                         (_%eqv-table-update!187124%_ _%default187125%_))
                        (_%slot187162%_
                         (let ((_%$e187157%_ _%deleted187150%_))
                           (if _%$e187157%_ _%$e187157%_ _%probe187146%_))))
                    (vector-set! _%table187127%_ _%slot187162%_ _%key187123%_)
                    (vector-set!
                     _%table187127%_
                     (fx+ _%slot187162%_ '1)
                     _%value187160%_)
                    (if _%deleted187150%_
                        (&raw-table-count-set!
                         _%tab187122%_
                         (let ((_g188686_ (&raw-table-count _%tab187122%_))
                               (_g188687_ '1))
                           (let ((_g188688_ (##fx+? _g188686_ _g188687_)))
                             (if _g188688_
                                 _g188688_
                                 (fx+ _g188686_ _g188687_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab187122%_
                           (let ((_g188690_ (&raw-table-free _%tab187122%_))
                                 (_g188691_ '1))
                             (let ((_g188692_ (##fx-? _g188690_ _g188691_)))
                               (if _g188692_
                                   _g188692_
                                   (fx- _g188690_ _g188691_)))))
                          (&raw-table-count-set!
                           _%tab187122%_
                           (let ((_g188694_ (&raw-table-count _%tab187122%_))
                                 (_g188695_ '1))
                             (let ((_g188696_ (##fx+? _g188694_ _g188695_)))
                               (if _g188696_
                                   _g188696_
                                   (fx+ _g188694_ _g188695_))))))))
                  (if (eq? _%k187153%_ (macro-deleted-obj))
                      (_%loop187143%_
                       (let ((_%next-probe187168%_
                              (fx+ _%start187139%_
                                   _%i187148%_
                                   (let ((_g188697_ _%i187148%_)
                                         (_g188698_ _%i187148%_))
                                     (let ((_g188699_
                                            (##fx*? _g188697_ _g188698_)))
                                       (if _g188699_
                                           _g188699_
                                           (fx* _g188697_ _g188698_)))))))
                         (fxmodulo _%next-probe187168%_ _%size187133%_))
                       (let ((_g188700_ _%i187148%_) (_g188701_ '1))
                         (let ((_g188702_ (##fx+? _g188700_ _g188701_)))
                           (if _g188702_ _g188702_ (fx+ _g188700_ _g188701_))))
                       (let ((_%$e187171%_ _%deleted187150%_))
                         (if _%$e187171%_ _%$e187171%_ _%probe187146%_)))
                      (if (eqv? _%key187123%_ _%k187153%_)
                          (let ((_%value187175%_
                                 (_%eqv-table-update!187124%_
                                  (vector-ref
                                   _%table187127%_
                                   (let ((_g188703_ _%probe187146%_)
                                         (_g188704_ '1))
                                     (let ((_g188705_
                                            (##fx+? _g188703_ _g188704_)))
                                       (if _g188705_
                                           _g188705_
                                           (fx+ _g188703_ _g188704_))))))))
                            (vector-set!
                             _%table187127%_
                             _%probe187146%_
                             _%key187123%_)
                            (vector-set!
                             _%table187127%_
                             (let ((_g188706_ _%probe187146%_) (_g188707_ '1))
                               (let ((_g188708_ (##fx+? _g188706_ _g188707_)))
                                 (if _g188708_
                                     _g188708_
                                     (fx+ _g188706_ _g188707_))))
                             _%value187175%_))
                          (_%loop187143%_
                           (let ((_%next-probe187178%_
                                  (fx+ _%start187139%_
                                       _%i187148%_
                                       (let ((_g188709_ _%i187148%_)
                                             (_g188710_ _%i187148%_))
                                         (let ((_g188711_
                                                (##fx*? _g188709_ _g188710_)))
                                           (if _g188711_
                                               _g188711_
                                               (fx* _g188709_ _g188710_)))))))
                             (fxmodulo _%next-probe187178%_ _%size187133%_))
                           (let ((_g188712_ _%i187148%_) (_g188713_ '1))
                             (let ((_g188714_ (##fx+? _g188712_ _g188713_)))
                               (if _g188714_
                                   _g188714_
                                   (fx+ _g188712_ _g188713_))))
                           _%deleted187150%_))))))))))
  (define eqv-table-update!
    (lambda (_%tab187117%_
             _%key187118%_
             _%eqv-table-update!187119%_
             _%default187120%_)
      (if (##fx< (&raw-table-free _%tab187117%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187117%_))
                  '4))
          (__raw-table-rehash! _%tab187117%_)
          '#!void)
      (__eqv-table-update!
       _%tab187117%_
       _%key187118%_
       _%eqv-table-update!187119%_
       _%default187120%_)))
  (define eqv-table-update!/lock
    (lambda (_%tab187086%_
             _%key187087%_
             _%eqv-table-update!187088%_
             _%default187089%_)
      (let ((_%lock187092%_ (&raw-table-lock _%tab187086%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187097%_ ((_%spin187100%_ '0))
            (if (##fx= (##vector-cas! _%lock187092%_ '0 '1 '0) '0)
                (##vector-set! _%lock187092%_ '1 (current-thread))
                (if (##fx< _%spin187100%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187097%_ (##fx+ _%spin187100%_ '1)))
                    (let ((_%owner187106%_ (##vector-ref _%lock187092%_ '1)))
                      (if (eq? _%owner187106%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187106%_)
                              (let () (##thread-yield!) (_%again187097%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187112%_
               (_%eqv-table-update!187088%_
                _%tab187086%_
                _%key187087%_
                _%eqv-table-update!187088%_
                _%default187089%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187092%_ '1 '#f)
              (##vector-cas! _%lock187092%_ '0 '0 '1)))
          _%$r187112%_))))
  (define eqv-table-delete!
    (lambda (_%tab187043%_ _%key187044%_)
      (let ((_%table187046%_ (&raw-table-table _%tab187043%_))
            (_%seed187048%_ (&raw-table-seed _%tab187043%_)))
        (let* ((_%h187051%_ (fxxor (eqv-hash _%key187044%_) _%seed187048%_))
               (_%size187054%_ (vector-length _%table187046%_))
               (_%entries187057%_ (##fxquotient _%size187054%_ '2))
               (_%start187060%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187051%_ _%entries187057%_)
                 '1)))
          (let _%loop187064%_ ((_%probe187067%_ _%start187060%_)
                               (_%i187069%_ '1))
            (let ((_%k187072%_ (vector-ref _%table187046%_ _%probe187067%_)))
              (if (eq? _%k187072%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k187072%_ (macro-deleted-obj))
                      (_%loop187064%_
                       (let ((_%next-probe187077%_
                              (fx+ _%start187060%_
                                   _%i187069%_
                                   (let ((_g188717_ _%i187069%_)
                                         (_g188718_ _%i187069%_))
                                     (let ((_g188719_
                                            (##fx*? _g188717_ _g188718_)))
                                       (if _g188719_
                                           _g188719_
                                           (fx* _g188717_ _g188718_)))))))
                         (fxmodulo _%next-probe187077%_ _%size187054%_))
                       (let ((_g188720_ _%i187069%_) (_g188721_ '1))
                         (let ((_g188722_ (##fx+? _g188720_ _g188721_)))
                           (if _g188722_
                               _g188722_
                               (fx+ _g188720_ _g188721_)))))
                      (if (eqv? _%key187044%_ _%k187072%_)
                          (let ()
                            (vector-set!
                             _%table187046%_
                             _%probe187067%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table187046%_
                             (let ((_g188723_ _%probe187067%_) (_g188724_ '1))
                               (let ((_g188725_ (##fx+? _g188723_ _g188724_)))
                                 (if _g188725_
                                     _g188725_
                                     (fx+ _g188723_ _g188724_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab187043%_
                             (let ((_g188727_ (&raw-table-count _%tab187043%_))
                                   (_g188728_ '1))
                               (let ((_g188729_ (##fx-? _g188727_ _g188728_)))
                                 (if _g188729_
                                     _g188729_
                                     (fx- _g188727_ _g188728_))))))
                          (_%loop187064%_
                           (let ((_%next-probe187083%_
                                  (fx+ _%start187060%_
                                       _%i187069%_
                                       (let ((_g188730_ _%i187069%_)
                                             (_g188731_ _%i187069%_))
                                         (let ((_g188732_
                                                (##fx*? _g188730_ _g188731_)))
                                           (if _g188732_
                                               _g188732_
                                               (fx* _g188730_ _g188731_)))))))
                             (fxmodulo _%next-probe187083%_ _%size187054%_))
                           (let ((_g188733_ _%i187069%_) (_g188734_ '1))
                             (let ((_g188735_ (##fx+? _g188733_ _g188734_)))
                               (if _g188735_
                                   _g188735_
                                   (fx+ _g188733_ _g188734_))))))))))))))
  (define eqv-table-delete!/lock
    (lambda (_%tab187013%_ _%key187015%_)
      (let ((_%lock187018%_ (&raw-table-lock _%tab187013%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187023%_ ((_%spin187026%_ '0))
            (if (##fx= (##vector-cas! _%lock187018%_ '0 '1 '0) '0)
                (##vector-set! _%lock187018%_ '1 (current-thread))
                (if (##fx< _%spin187026%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187023%_ (##fx+ _%spin187026%_ '1)))
                    (let ((_%owner187032%_ (##vector-ref _%lock187018%_ '1)))
                      (if (eq? _%owner187032%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187032%_)
                              (let () (##thread-yield!) (_%again187023%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187038%_ (eqv-table-delete! _%tab187013%_ _%key187015%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187018%_ '1 '#f)
              (##vector-cas! _%lock187018%_ '0 '0 '1)))
          _%$r187038%_))))
  (define make-symbolic-table__%
    (lambda (_%size-hint186995%_ _%seed186996%_)
      (make-raw-table__1
       _%size-hint186995%_
       symbolic-hash
       eq?
       _%seed186996%_)))
  (define make-symbolic-table__0
    (lambda ()
      (let* ((_%size-hint187002%_ '#f) (_%seed187004%_ '0))
        (make-symbolic-table__% _%size-hint187002%_ _%seed187004%_))))
  (define make-symbolic-table__1
    (lambda (_%size-hint187006%_)
      (let ((_%seed187008%_ '0))
        (make-symbolic-table__% _%size-hint187006%_ _%seed187008%_))))
  (define make-symbolic-table
    (lambda (#!optional
             (_g189055_ '#!missing-argument)
             (_g189056_ '#!missing-argument))
      (cond ((##eq? _g189055_ '#!missing-argument) (make-symbolic-table__0))
            ((##eq? _g189056_ '#!missing-argument)
             (make-symbolic-table__1 _g189055_))
            (else (make-symbolic-table__% _g189055_ _g189056_)))))
  (define make-symbolic-table/lock__%
    (lambda (_%size-hint186975%_ _%seed186977%_)
      (make-raw-table/lock__%
       _%size-hint186975%_
       symbolic-hash
       eq?
       _%seed186977%_)))
  (define make-symbolic-table/lock__0
    (lambda ()
      (let* ((_%size-hint186983%_ '#f) (_%seed186985%_ '0))
        (make-symbolic-table/lock__% _%size-hint186983%_ _%seed186985%_))))
  (define make-symbolic-table/lock__1
    (lambda (_%size-hint186987%_)
      (let ((_%seed186989%_ '0))
        (make-symbolic-table/lock__% _%size-hint186987%_ _%seed186989%_))))
  (define make-symbolic-table/lock
    (lambda (#!optional
             (_g189057_ '#!missing-argument)
             (_g189058_ '#!missing-argument))
      (cond ((##eq? _g189057_ '#!missing-argument)
             (make-symbolic-table/lock__0))
            ((##eq? _g189058_ '#!missing-argument)
             (make-symbolic-table/lock__1 _g189057_))
            (else (make-symbolic-table/lock__% _g189057_ _g189058_)))))
  (define symbolic-table-ref
    (lambda (_%tab186928%_ _%key186929%_ _%default186930%_)
      (let ((_%table186932%_ (&raw-table-table _%tab186928%_))
            (_%seed186933%_ (&raw-table-seed _%tab186928%_)))
        (let* ((_%h186935%_
                (fxxor (##symbol-hash _%key186929%_) _%seed186933%_))
               (_%size186938%_ (vector-length _%table186932%_))
               (_%entries186941%_ (##fxquotient _%size186938%_ '2))
               (_%start186944%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186935%_ _%entries186941%_)
                 '1)))
          (let _%loop186948%_ ((_%probe186951%_ _%start186944%_)
                               (_%i186953%_ '1)
                               (_%deleted186955%_ '#f))
            (let ((_%k186958%_ (vector-ref _%table186932%_ _%probe186951%_)))
              (if (eq? _%k186958%_ (macro-unused-obj))
                  _%default186930%_
                  (if (eq? _%k186958%_ (macro-deleted-obj))
                      (_%loop186948%_
                       (let ((_%next-probe186963%_
                              (fx+ _%start186944%_
                                   _%i186953%_
                                   (let ((_g188737_ _%i186953%_)
                                         (_g188738_ _%i186953%_))
                                     (let ((_g188739_
                                            (##fx*? _g188737_ _g188738_)))
                                       (if _g188739_
                                           _g188739_
                                           (fx* _g188737_ _g188738_)))))))
                         (fxmodulo _%next-probe186963%_ _%size186938%_))
                       (let ((_g188740_ _%i186953%_) (_g188741_ '1))
                         (let ((_g188742_ (##fx+? _g188740_ _g188741_)))
                           (if _g188742_ _g188742_ (fx+ _g188740_ _g188741_))))
                       (let ((_%$e186966%_ _%deleted186955%_))
                         (if _%$e186966%_ _%$e186966%_ _%probe186951%_)))
                      (if (eq? _%key186929%_ _%k186958%_)
                          (vector-ref
                           _%table186932%_
                           (let ((_g188743_ _%probe186951%_) (_g188744_ '1))
                             (let ((_g188745_ (##fx+? _g188743_ _g188744_)))
                               (if _g188745_
                                   _g188745_
                                   (fx+ _g188743_ _g188744_)))))
                          (_%loop186948%_
                           (let ((_%next-probe186971%_
                                  (fx+ _%start186944%_
                                       _%i186953%_
                                       (let ((_g188746_ _%i186953%_)
                                             (_g188747_ _%i186953%_))
                                         (let ((_g188748_
                                                (##fx*? _g188746_ _g188747_)))
                                           (if _g188748_
                                               _g188748_
                                               (fx* _g188746_ _g188747_)))))))
                             (fxmodulo _%next-probe186971%_ _%size186938%_))
                           (let ((_g188749_ _%i186953%_) (_g188750_ '1))
                             (let ((_g188751_ (##fx+? _g188749_ _g188750_)))
                               (if _g188751_
                                   _g188751_
                                   (fx+ _g188749_ _g188750_))))
                           _%deleted186955%_))))))))))
  (define symbolic-table-ref/lock
    (lambda (_%tab186899%_ _%key186900%_ _%default186901%_)
      (let ((_%lock186903%_ (&raw-table-lock _%tab186899%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186908%_ ((_%spin186911%_ '0))
            (if (##fx= (##vector-cas! _%lock186903%_ '0 '1 '0) '0)
                (##vector-set! _%lock186903%_ '1 (current-thread))
                (if (##fx< _%spin186911%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186908%_ (##fx+ _%spin186911%_ '1)))
                    (let ((_%owner186917%_ (##vector-ref _%lock186903%_ '1)))
                      (if (eq? _%owner186917%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186917%_)
                              (let () (##thread-yield!) (_%again186908%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186923%_
               (symbolic-table-ref
                _%tab186899%_
                _%key186900%_
                _%default186901%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186903%_ '1 '#f)
              (##vector-cas! _%lock186903%_ '0 '0 '1)))
          _%$r186923%_))))
  (define __symbolic-table-set!
    (lambda (_%tab186851%_ _%key186852%_ _%value186853%_)
      (let ((_%table186855%_ (&raw-table-table _%tab186851%_))
            (_%seed186856%_ (&raw-table-seed _%tab186851%_)))
        (let* ((_%h186858%_
                (fxxor (##symbol-hash _%key186852%_) _%seed186856%_))
               (_%size186861%_ (vector-length _%table186855%_))
               (_%entries186864%_ (##fxquotient _%size186861%_ '2))
               (_%start186867%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186858%_ _%entries186864%_)
                 '1)))
          (let _%loop186871%_ ((_%probe186874%_ _%start186867%_)
                               (_%i186876%_ '1)
                               (_%deleted186878%_ '#f))
            (let ((_%k186881%_ (vector-ref _%table186855%_ _%probe186874%_)))
              (if (eq? _%k186881%_ (macro-unused-obj))
                  (if _%deleted186878%_
                      (begin
                        (vector-set!
                         _%table186855%_
                         _%deleted186878%_
                         _%key186852%_)
                        (vector-set!
                         _%table186855%_
                         (fx+ _%deleted186878%_ '1)
                         _%value186853%_)
                        (&raw-table-count-set!
                         _%tab186851%_
                         (let ((_g188754_ (&raw-table-count _%tab186851%_))
                               (_g188755_ '1))
                           (let ((_g188756_ (##fx+? _g188754_ _g188755_)))
                             (if _g188756_
                                 _g188756_
                                 (fx+ _g188754_ _g188755_))))))
                      (begin
                        (vector-set!
                         _%table186855%_
                         _%probe186874%_
                         _%key186852%_)
                        (vector-set!
                         _%table186855%_
                         (let ((_g188757_ _%probe186874%_) (_g188758_ '1))
                           (let ((_g188759_ (##fx+? _g188757_ _g188758_)))
                             (if _g188759_
                                 _g188759_
                                 (fx+ _g188757_ _g188758_))))
                         _%value186853%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab186851%_
                           (let ((_g188761_ (&raw-table-free _%tab186851%_))
                                 (_g188762_ '1))
                             (let ((_g188763_ (##fx-? _g188761_ _g188762_)))
                               (if _g188763_
                                   _g188763_
                                   (fx- _g188761_ _g188762_)))))
                          (&raw-table-count-set!
                           _%tab186851%_
                           (let ((_g188765_ (&raw-table-count _%tab186851%_))
                                 (_g188766_ '1))
                             (let ((_g188767_ (##fx+? _g188765_ _g188766_)))
                               (if _g188767_
                                   _g188767_
                                   (fx+ _g188765_ _g188766_))))))))
                  (if (eq? _%k186881%_ (macro-deleted-obj))
                      (_%loop186871%_
                       (let ((_%next-probe186888%_
                              (fx+ _%start186867%_
                                   _%i186876%_
                                   (let ((_g188768_ _%i186876%_)
                                         (_g188769_ _%i186876%_))
                                     (let ((_g188770_
                                            (##fx*? _g188768_ _g188769_)))
                                       (if _g188770_
                                           _g188770_
                                           (fx* _g188768_ _g188769_)))))))
                         (fxmodulo _%next-probe186888%_ _%size186861%_))
                       (let ((_g188771_ _%i186876%_) (_g188772_ '1))
                         (let ((_g188773_ (##fx+? _g188771_ _g188772_)))
                           (if _g188773_ _g188773_ (fx+ _g188771_ _g188772_))))
                       (let ((_%$e186891%_ _%deleted186878%_))
                         (if _%$e186891%_ _%$e186891%_ _%probe186874%_)))
                      (if (eq? _%key186852%_ _%k186881%_)
                          (let ()
                            (vector-set!
                             _%table186855%_
                             _%probe186874%_
                             _%key186852%_)
                            (vector-set!
                             _%table186855%_
                             (let ((_g188774_ _%probe186874%_) (_g188775_ '1))
                               (let ((_g188776_ (##fx+? _g188774_ _g188775_)))
                                 (if _g188776_
                                     _g188776_
                                     (fx+ _g188774_ _g188775_))))
                             _%value186853%_))
                          (_%loop186871%_
                           (let ((_%next-probe186896%_
                                  (fx+ _%start186867%_
                                       _%i186876%_
                                       (let ((_g188777_ _%i186876%_)
                                             (_g188778_ _%i186876%_))
                                         (let ((_g188779_
                                                (##fx*? _g188777_ _g188778_)))
                                           (if _g188779_
                                               _g188779_
                                               (fx* _g188777_ _g188778_)))))))
                             (fxmodulo _%next-probe186896%_ _%size186861%_))
                           (let ((_g188780_ _%i186876%_) (_g188781_ '1))
                             (let ((_g188782_ (##fx+? _g188780_ _g188781_)))
                               (if _g188782_
                                   _g188782_
                                   (fx+ _g188780_ _g188781_))))
                           _%deleted186878%_))))))))))
  (define symbolic-table-set!
    (lambda (_%tab186847%_ _%key186848%_ _%value186849%_)
      (if (##fx< (&raw-table-free _%tab186847%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186847%_))
                  '4))
          (__raw-table-rehash! _%tab186847%_)
          '#!void)
      (__symbolic-table-set! _%tab186847%_ _%key186848%_ _%value186849%_)))
  (define symbolic-table-set!/lock
    (lambda (_%tab186817%_ _%key186818%_ _%value186819%_)
      (let ((_%lock186822%_ (&raw-table-lock _%tab186817%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186827%_ ((_%spin186830%_ '0))
            (if (##fx= (##vector-cas! _%lock186822%_ '0 '1 '0) '0)
                (##vector-set! _%lock186822%_ '1 (current-thread))
                (if (##fx< _%spin186830%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186827%_ (##fx+ _%spin186830%_ '1)))
                    (let ((_%owner186836%_ (##vector-ref _%lock186822%_ '1)))
                      (if (eq? _%owner186836%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186836%_)
                              (let () (##thread-yield!) (_%again186827%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186842%_
               (symbolic-table-set!
                _%tab186817%_
                _%key186818%_
                _%value186819%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186822%_ '1 '#f)
              (##vector-cas! _%lock186822%_ '0 '0 '1)))
          _%$r186842%_))))
  (define __symbolic-table-update!
    (lambda (_%tab186758%_
             _%key186759%_
             _%symbolic-table-update!186760%_
             _%default186761%_)
      (let ((_%table186763%_ (&raw-table-table _%tab186758%_))
            (_%seed186764%_ (&raw-table-seed _%tab186758%_)))
        (let* ((_%h186766%_
                (fxxor (##symbol-hash _%key186759%_) _%seed186764%_))
               (_%size186769%_ (vector-length _%table186763%_))
               (_%entries186772%_ (##fxquotient _%size186769%_ '2))
               (_%start186775%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186766%_ _%entries186772%_)
                 '1)))
          (let _%loop186779%_ ((_%probe186782%_ _%start186775%_)
                               (_%i186784%_ '1)
                               (_%deleted186786%_ '#f))
            (let ((_%k186789%_ (vector-ref _%table186763%_ _%probe186782%_)))
              (if (eq? _%k186789%_ (macro-unused-obj))
                  (let ((_%value186796%_
                         (_%symbolic-table-update!186760%_ _%default186761%_))
                        (_%slot186798%_
                         (let ((_%$e186793%_ _%deleted186786%_))
                           (if _%$e186793%_ _%$e186793%_ _%probe186782%_))))
                    (vector-set! _%table186763%_ _%slot186798%_ _%key186759%_)
                    (vector-set!
                     _%table186763%_
                     (fx+ _%slot186798%_ '1)
                     _%value186796%_)
                    (if _%deleted186786%_
                        (&raw-table-count-set!
                         _%tab186758%_
                         (let ((_g188786_ (&raw-table-count _%tab186758%_))
                               (_g188787_ '1))
                           (let ((_g188788_ (##fx+? _g188786_ _g188787_)))
                             (if _g188788_
                                 _g188788_
                                 (fx+ _g188786_ _g188787_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab186758%_
                           (let ((_g188790_ (&raw-table-free _%tab186758%_))
                                 (_g188791_ '1))
                             (let ((_g188792_ (##fx-? _g188790_ _g188791_)))
                               (if _g188792_
                                   _g188792_
                                   (fx- _g188790_ _g188791_)))))
                          (&raw-table-count-set!
                           _%tab186758%_
                           (let ((_g188794_ (&raw-table-count _%tab186758%_))
                                 (_g188795_ '1))
                             (let ((_g188796_ (##fx+? _g188794_ _g188795_)))
                               (if _g188796_
                                   _g188796_
                                   (fx+ _g188794_ _g188795_))))))))
                  (if (eq? _%k186789%_ (macro-deleted-obj))
                      (_%loop186779%_
                       (let ((_%next-probe186804%_
                              (fx+ _%start186775%_
                                   _%i186784%_
                                   (let ((_g188797_ _%i186784%_)
                                         (_g188798_ _%i186784%_))
                                     (let ((_g188799_
                                            (##fx*? _g188797_ _g188798_)))
                                       (if _g188799_
                                           _g188799_
                                           (fx* _g188797_ _g188798_)))))))
                         (fxmodulo _%next-probe186804%_ _%size186769%_))
                       (let ((_g188800_ _%i186784%_) (_g188801_ '1))
                         (let ((_g188802_ (##fx+? _g188800_ _g188801_)))
                           (if _g188802_ _g188802_ (fx+ _g188800_ _g188801_))))
                       (let ((_%$e186807%_ _%deleted186786%_))
                         (if _%$e186807%_ _%$e186807%_ _%probe186782%_)))
                      (if (eq? _%key186759%_ _%k186789%_)
                          (let ((_%value186811%_
                                 (_%symbolic-table-update!186760%_
                                  (vector-ref
                                   _%table186763%_
                                   (let ((_g188803_ _%probe186782%_)
                                         (_g188804_ '1))
                                     (let ((_g188805_
                                            (##fx+? _g188803_ _g188804_)))
                                       (if _g188805_
                                           _g188805_
                                           (fx+ _g188803_ _g188804_))))))))
                            (vector-set!
                             _%table186763%_
                             _%probe186782%_
                             _%key186759%_)
                            (vector-set!
                             _%table186763%_
                             (let ((_g188806_ _%probe186782%_) (_g188807_ '1))
                               (let ((_g188808_ (##fx+? _g188806_ _g188807_)))
                                 (if _g188808_
                                     _g188808_
                                     (fx+ _g188806_ _g188807_))))
                             _%value186811%_))
                          (_%loop186779%_
                           (let ((_%next-probe186814%_
                                  (fx+ _%start186775%_
                                       _%i186784%_
                                       (let ((_g188809_ _%i186784%_)
                                             (_g188810_ _%i186784%_))
                                         (let ((_g188811_
                                                (##fx*? _g188809_ _g188810_)))
                                           (if _g188811_
                                               _g188811_
                                               (fx* _g188809_ _g188810_)))))))
                             (fxmodulo _%next-probe186814%_ _%size186769%_))
                           (let ((_g188812_ _%i186784%_) (_g188813_ '1))
                             (let ((_g188814_ (##fx+? _g188812_ _g188813_)))
                               (if _g188814_
                                   _g188814_
                                   (fx+ _g188812_ _g188813_))))
                           _%deleted186786%_))))))))))
  (define symbolic-table-update!
    (lambda (_%tab186753%_
             _%key186754%_
             _%symbolic-table-update!186755%_
             _%default186756%_)
      (if (##fx< (&raw-table-free _%tab186753%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186753%_))
                  '4))
          (__raw-table-rehash! _%tab186753%_)
          '#!void)
      (__symbolic-table-update!
       _%tab186753%_
       _%key186754%_
       _%symbolic-table-update!186755%_
       _%default186756%_)))
  (define symbolic-table-update!/lock
    (lambda (_%tab186722%_
             _%key186723%_
             _%symbolic-table-update!186724%_
             _%default186725%_)
      (let ((_%lock186728%_ (&raw-table-lock _%tab186722%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186733%_ ((_%spin186736%_ '0))
            (if (##fx= (##vector-cas! _%lock186728%_ '0 '1 '0) '0)
                (##vector-set! _%lock186728%_ '1 (current-thread))
                (if (##fx< _%spin186736%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186733%_ (##fx+ _%spin186736%_ '1)))
                    (let ((_%owner186742%_ (##vector-ref _%lock186728%_ '1)))
                      (if (eq? _%owner186742%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186742%_)
                              (let () (##thread-yield!) (_%again186733%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186748%_
               (_%symbolic-table-update!186724%_
                _%tab186722%_
                _%key186723%_
                _%symbolic-table-update!186724%_
                _%default186725%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186728%_ '1 '#f)
              (##vector-cas! _%lock186728%_ '0 '0 '1)))
          _%$r186748%_))))
  (define symbolic-table-delete!
    (lambda (_%tab186679%_ _%key186680%_)
      (let ((_%table186682%_ (&raw-table-table _%tab186679%_))
            (_%seed186684%_ (&raw-table-seed _%tab186679%_)))
        (let* ((_%h186687%_
                (fxxor (##symbol-hash _%key186680%_) _%seed186684%_))
               (_%size186690%_ (vector-length _%table186682%_))
               (_%entries186693%_ (##fxquotient _%size186690%_ '2))
               (_%start186696%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186687%_ _%entries186693%_)
                 '1)))
          (let _%loop186700%_ ((_%probe186703%_ _%start186696%_)
                               (_%i186705%_ '1))
            (let ((_%k186708%_ (vector-ref _%table186682%_ _%probe186703%_)))
              (if (eq? _%k186708%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k186708%_ (macro-deleted-obj))
                      (_%loop186700%_
                       (let ((_%next-probe186713%_
                              (fx+ _%start186696%_
                                   _%i186705%_
                                   (let ((_g188817_ _%i186705%_)
                                         (_g188818_ _%i186705%_))
                                     (let ((_g188819_
                                            (##fx*? _g188817_ _g188818_)))
                                       (if _g188819_
                                           _g188819_
                                           (fx* _g188817_ _g188818_)))))))
                         (fxmodulo _%next-probe186713%_ _%size186690%_))
                       (let ((_g188820_ _%i186705%_) (_g188821_ '1))
                         (let ((_g188822_ (##fx+? _g188820_ _g188821_)))
                           (if _g188822_
                               _g188822_
                               (fx+ _g188820_ _g188821_)))))
                      (if (eq? _%key186680%_ _%k186708%_)
                          (let ()
                            (vector-set!
                             _%table186682%_
                             _%probe186703%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table186682%_
                             (let ((_g188823_ _%probe186703%_) (_g188824_ '1))
                               (let ((_g188825_ (##fx+? _g188823_ _g188824_)))
                                 (if _g188825_
                                     _g188825_
                                     (fx+ _g188823_ _g188824_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab186679%_
                             (let ((_g188827_ (&raw-table-count _%tab186679%_))
                                   (_g188828_ '1))
                               (let ((_g188829_ (##fx-? _g188827_ _g188828_)))
                                 (if _g188829_
                                     _g188829_
                                     (fx- _g188827_ _g188828_))))))
                          (_%loop186700%_
                           (let ((_%next-probe186719%_
                                  (fx+ _%start186696%_
                                       _%i186705%_
                                       (let ((_g188830_ _%i186705%_)
                                             (_g188831_ _%i186705%_))
                                         (let ((_g188832_
                                                (##fx*? _g188830_ _g188831_)))
                                           (if _g188832_
                                               _g188832_
                                               (fx* _g188830_ _g188831_)))))))
                             (fxmodulo _%next-probe186719%_ _%size186690%_))
                           (let ((_g188833_ _%i186705%_) (_g188834_ '1))
                             (let ((_g188835_ (##fx+? _g188833_ _g188834_)))
                               (if _g188835_
                                   _g188835_
                                   (fx+ _g188833_ _g188834_))))))))))))))
  (define symbolic-table-delete!/lock
    (lambda (_%tab186649%_ _%key186651%_)
      (let ((_%lock186654%_ (&raw-table-lock _%tab186649%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186659%_ ((_%spin186662%_ '0))
            (if (##fx= (##vector-cas! _%lock186654%_ '0 '1 '0) '0)
                (##vector-set! _%lock186654%_ '1 (current-thread))
                (if (##fx< _%spin186662%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186659%_ (##fx+ _%spin186662%_ '1)))
                    (let ((_%owner186668%_ (##vector-ref _%lock186654%_ '1)))
                      (if (eq? _%owner186668%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186668%_)
                              (let () (##thread-yield!) (_%again186659%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186674%_
               (symbolic-table-delete! _%tab186649%_ _%key186651%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186654%_ '1 '#f)
              (##vector-cas! _%lock186654%_ '0 '0 '1)))
          _%$r186674%_))))
  (define make-string-table__%
    (lambda (_%size-hint186631%_ _%seed186632%_)
      (make-raw-table__1
       _%size-hint186631%_
       string-hash
       ##string=?
       _%seed186632%_)))
  (define make-string-table__0
    (lambda ()
      (let* ((_%size-hint186638%_ '#f) (_%seed186640%_ '0))
        (make-string-table__% _%size-hint186638%_ _%seed186640%_))))
  (define make-string-table__1
    (lambda (_%size-hint186642%_)
      (let ((_%seed186644%_ '0))
        (make-string-table__% _%size-hint186642%_ _%seed186644%_))))
  (define make-string-table
    (lambda (#!optional
             (_g189059_ '#!missing-argument)
             (_g189060_ '#!missing-argument))
      (cond ((##eq? _g189059_ '#!missing-argument) (make-string-table__0))
            ((##eq? _g189060_ '#!missing-argument)
             (make-string-table__1 _g189059_))
            (else (make-string-table__% _g189059_ _g189060_)))))
  (define make-string-table/lock__%
    (lambda (_%size-hint186611%_ _%seed186613%_)
      (make-raw-table/lock__%
       _%size-hint186611%_
       string-hash
       ##string=?
       _%seed186613%_)))
  (define make-string-table/lock__0
    (lambda ()
      (let* ((_%size-hint186619%_ '#f) (_%seed186621%_ '0))
        (make-string-table/lock__% _%size-hint186619%_ _%seed186621%_))))
  (define make-string-table/lock__1
    (lambda (_%size-hint186623%_)
      (let ((_%seed186625%_ '0))
        (make-string-table/lock__% _%size-hint186623%_ _%seed186625%_))))
  (define make-string-table/lock
    (lambda (#!optional
             (_g189061_ '#!missing-argument)
             (_g189062_ '#!missing-argument))
      (cond ((##eq? _g189061_ '#!missing-argument) (make-string-table/lock__0))
            ((##eq? _g189062_ '#!missing-argument)
             (make-string-table/lock__1 _g189061_))
            (else (make-string-table/lock__% _g189061_ _g189062_)))))
  (define string-table-ref
    (lambda (_%tab186564%_ _%key186565%_ _%default186566%_)
      (let ((_%table186568%_ (&raw-table-table _%tab186564%_))
            (_%seed186569%_ (&raw-table-seed _%tab186564%_)))
        (let* ((_%h186571%_
                (fxxor (##string=?-hash _%key186565%_) _%seed186569%_))
               (_%size186574%_ (vector-length _%table186568%_))
               (_%entries186577%_ (##fxquotient _%size186574%_ '2))
               (_%start186580%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186571%_ _%entries186577%_)
                 '1)))
          (let _%loop186584%_ ((_%probe186587%_ _%start186580%_)
                               (_%i186589%_ '1)
                               (_%deleted186591%_ '#f))
            (let ((_%k186594%_ (vector-ref _%table186568%_ _%probe186587%_)))
              (if (eq? _%k186594%_ (macro-unused-obj))
                  _%default186566%_
                  (if (eq? _%k186594%_ (macro-deleted-obj))
                      (_%loop186584%_
                       (let ((_%next-probe186599%_
                              (fx+ _%start186580%_
                                   _%i186589%_
                                   (let ((_g188837_ _%i186589%_)
                                         (_g188838_ _%i186589%_))
                                     (let ((_g188839_
                                            (##fx*? _g188837_ _g188838_)))
                                       (if _g188839_
                                           _g188839_
                                           (fx* _g188837_ _g188838_)))))))
                         (fxmodulo _%next-probe186599%_ _%size186574%_))
                       (let ((_g188840_ _%i186589%_) (_g188841_ '1))
                         (let ((_g188842_ (##fx+? _g188840_ _g188841_)))
                           (if _g188842_ _g188842_ (fx+ _g188840_ _g188841_))))
                       (let ((_%$e186602%_ _%deleted186591%_))
                         (if _%$e186602%_ _%$e186602%_ _%probe186587%_)))
                      (if (##string=? _%key186565%_ _%k186594%_)
                          (vector-ref
                           _%table186568%_
                           (let ((_g188843_ _%probe186587%_) (_g188844_ '1))
                             (let ((_g188845_ (##fx+? _g188843_ _g188844_)))
                               (if _g188845_
                                   _g188845_
                                   (fx+ _g188843_ _g188844_)))))
                          (_%loop186584%_
                           (let ((_%next-probe186607%_
                                  (fx+ _%start186580%_
                                       _%i186589%_
                                       (let ((_g188846_ _%i186589%_)
                                             (_g188847_ _%i186589%_))
                                         (let ((_g188848_
                                                (##fx*? _g188846_ _g188847_)))
                                           (if _g188848_
                                               _g188848_
                                               (fx* _g188846_ _g188847_)))))))
                             (fxmodulo _%next-probe186607%_ _%size186574%_))
                           (let ((_g188849_ _%i186589%_) (_g188850_ '1))
                             (let ((_g188851_ (##fx+? _g188849_ _g188850_)))
                               (if _g188851_
                                   _g188851_
                                   (fx+ _g188849_ _g188850_))))
                           _%deleted186591%_))))))))))
  (define string-table-ref/lock
    (lambda (_%tab186535%_ _%key186536%_ _%default186537%_)
      (let ((_%lock186539%_ (&raw-table-lock _%tab186535%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186544%_ ((_%spin186547%_ '0))
            (if (##fx= (##vector-cas! _%lock186539%_ '0 '1 '0) '0)
                (##vector-set! _%lock186539%_ '1 (current-thread))
                (if (##fx< _%spin186547%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186544%_ (##fx+ _%spin186547%_ '1)))
                    (let ((_%owner186553%_ (##vector-ref _%lock186539%_ '1)))
                      (if (eq? _%owner186553%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186553%_)
                              (let () (##thread-yield!) (_%again186544%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186559%_
               (string-table-ref
                _%tab186535%_
                _%key186536%_
                _%default186537%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186539%_ '1 '#f)
              (##vector-cas! _%lock186539%_ '0 '0 '1)))
          _%$r186559%_))))
  (define __string-table-set!
    (lambda (_%tab186487%_ _%key186488%_ _%value186489%_)
      (let ((_%table186491%_ (&raw-table-table _%tab186487%_))
            (_%seed186492%_ (&raw-table-seed _%tab186487%_)))
        (let* ((_%h186494%_
                (fxxor (##string=?-hash _%key186488%_) _%seed186492%_))
               (_%size186497%_ (vector-length _%table186491%_))
               (_%entries186500%_ (##fxquotient _%size186497%_ '2))
               (_%start186503%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186494%_ _%entries186500%_)
                 '1)))
          (let _%loop186507%_ ((_%probe186510%_ _%start186503%_)
                               (_%i186512%_ '1)
                               (_%deleted186514%_ '#f))
            (let ((_%k186517%_ (vector-ref _%table186491%_ _%probe186510%_)))
              (if (eq? _%k186517%_ (macro-unused-obj))
                  (if _%deleted186514%_
                      (begin
                        (vector-set!
                         _%table186491%_
                         _%deleted186514%_
                         _%key186488%_)
                        (vector-set!
                         _%table186491%_
                         (fx+ _%deleted186514%_ '1)
                         _%value186489%_)
                        (&raw-table-count-set!
                         _%tab186487%_
                         (let ((_g188854_ (&raw-table-count _%tab186487%_))
                               (_g188855_ '1))
                           (let ((_g188856_ (##fx+? _g188854_ _g188855_)))
                             (if _g188856_
                                 _g188856_
                                 (fx+ _g188854_ _g188855_))))))
                      (begin
                        (vector-set!
                         _%table186491%_
                         _%probe186510%_
                         _%key186488%_)
                        (vector-set!
                         _%table186491%_
                         (let ((_g188857_ _%probe186510%_) (_g188858_ '1))
                           (let ((_g188859_ (##fx+? _g188857_ _g188858_)))
                             (if _g188859_
                                 _g188859_
                                 (fx+ _g188857_ _g188858_))))
                         _%value186489%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab186487%_
                           (let ((_g188861_ (&raw-table-free _%tab186487%_))
                                 (_g188862_ '1))
                             (let ((_g188863_ (##fx-? _g188861_ _g188862_)))
                               (if _g188863_
                                   _g188863_
                                   (fx- _g188861_ _g188862_)))))
                          (&raw-table-count-set!
                           _%tab186487%_
                           (let ((_g188865_ (&raw-table-count _%tab186487%_))
                                 (_g188866_ '1))
                             (let ((_g188867_ (##fx+? _g188865_ _g188866_)))
                               (if _g188867_
                                   _g188867_
                                   (fx+ _g188865_ _g188866_))))))))
                  (if (eq? _%k186517%_ (macro-deleted-obj))
                      (_%loop186507%_
                       (let ((_%next-probe186524%_
                              (fx+ _%start186503%_
                                   _%i186512%_
                                   (let ((_g188868_ _%i186512%_)
                                         (_g188869_ _%i186512%_))
                                     (let ((_g188870_
                                            (##fx*? _g188868_ _g188869_)))
                                       (if _g188870_
                                           _g188870_
                                           (fx* _g188868_ _g188869_)))))))
                         (fxmodulo _%next-probe186524%_ _%size186497%_))
                       (let ((_g188871_ _%i186512%_) (_g188872_ '1))
                         (let ((_g188873_ (##fx+? _g188871_ _g188872_)))
                           (if _g188873_ _g188873_ (fx+ _g188871_ _g188872_))))
                       (let ((_%$e186527%_ _%deleted186514%_))
                         (if _%$e186527%_ _%$e186527%_ _%probe186510%_)))
                      (if (##string=? _%key186488%_ _%k186517%_)
                          (let ()
                            (vector-set!
                             _%table186491%_
                             _%probe186510%_
                             _%key186488%_)
                            (vector-set!
                             _%table186491%_
                             (let ((_g188874_ _%probe186510%_) (_g188875_ '1))
                               (let ((_g188876_ (##fx+? _g188874_ _g188875_)))
                                 (if _g188876_
                                     _g188876_
                                     (fx+ _g188874_ _g188875_))))
                             _%value186489%_))
                          (_%loop186507%_
                           (let ((_%next-probe186532%_
                                  (fx+ _%start186503%_
                                       _%i186512%_
                                       (let ((_g188877_ _%i186512%_)
                                             (_g188878_ _%i186512%_))
                                         (let ((_g188879_
                                                (##fx*? _g188877_ _g188878_)))
                                           (if _g188879_
                                               _g188879_
                                               (fx* _g188877_ _g188878_)))))))
                             (fxmodulo _%next-probe186532%_ _%size186497%_))
                           (let ((_g188880_ _%i186512%_) (_g188881_ '1))
                             (let ((_g188882_ (##fx+? _g188880_ _g188881_)))
                               (if _g188882_
                                   _g188882_
                                   (fx+ _g188880_ _g188881_))))
                           _%deleted186514%_))))))))))
  (define string-table-set!
    (lambda (_%tab186483%_ _%key186484%_ _%value186485%_)
      (if (##fx< (&raw-table-free _%tab186483%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186483%_))
                  '4))
          (__raw-table-rehash! _%tab186483%_)
          '#!void)
      (__string-table-set! _%tab186483%_ _%key186484%_ _%value186485%_)))
  (define string-table-set!/lock
    (lambda (_%tab186453%_ _%key186454%_ _%value186455%_)
      (let ((_%lock186458%_ (&raw-table-lock _%tab186453%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186463%_ ((_%spin186466%_ '0))
            (if (##fx= (##vector-cas! _%lock186458%_ '0 '1 '0) '0)
                (##vector-set! _%lock186458%_ '1 (current-thread))
                (if (##fx< _%spin186466%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186463%_ (##fx+ _%spin186466%_ '1)))
                    (let ((_%owner186472%_ (##vector-ref _%lock186458%_ '1)))
                      (if (eq? _%owner186472%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186472%_)
                              (let () (##thread-yield!) (_%again186463%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186478%_
               (string-table-set!
                _%tab186453%_
                _%key186454%_
                _%value186455%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186458%_ '1 '#f)
              (##vector-cas! _%lock186458%_ '0 '0 '1)))
          _%$r186478%_))))
  (define __string-table-update!
    (lambda (_%tab186394%_
             _%key186395%_
             _%string-table-update!186396%_
             _%default186397%_)
      (let ((_%table186399%_ (&raw-table-table _%tab186394%_))
            (_%seed186400%_ (&raw-table-seed _%tab186394%_)))
        (let* ((_%h186402%_
                (fxxor (##string=?-hash _%key186395%_) _%seed186400%_))
               (_%size186405%_ (vector-length _%table186399%_))
               (_%entries186408%_ (##fxquotient _%size186405%_ '2))
               (_%start186411%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186402%_ _%entries186408%_)
                 '1)))
          (let _%loop186415%_ ((_%probe186418%_ _%start186411%_)
                               (_%i186420%_ '1)
                               (_%deleted186422%_ '#f))
            (let ((_%k186425%_ (vector-ref _%table186399%_ _%probe186418%_)))
              (if (eq? _%k186425%_ (macro-unused-obj))
                  (let ((_%value186432%_
                         (_%string-table-update!186396%_ _%default186397%_))
                        (_%slot186434%_
                         (let ((_%$e186429%_ _%deleted186422%_))
                           (if _%$e186429%_ _%$e186429%_ _%probe186418%_))))
                    (vector-set! _%table186399%_ _%slot186434%_ _%key186395%_)
                    (vector-set!
                     _%table186399%_
                     (fx+ _%slot186434%_ '1)
                     _%value186432%_)
                    (if _%deleted186422%_
                        (&raw-table-count-set!
                         _%tab186394%_
                         (let ((_g188886_ (&raw-table-count _%tab186394%_))
                               (_g188887_ '1))
                           (let ((_g188888_ (##fx+? _g188886_ _g188887_)))
                             (if _g188888_
                                 _g188888_
                                 (fx+ _g188886_ _g188887_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab186394%_
                           (let ((_g188890_ (&raw-table-free _%tab186394%_))
                                 (_g188891_ '1))
                             (let ((_g188892_ (##fx-? _g188890_ _g188891_)))
                               (if _g188892_
                                   _g188892_
                                   (fx- _g188890_ _g188891_)))))
                          (&raw-table-count-set!
                           _%tab186394%_
                           (let ((_g188894_ (&raw-table-count _%tab186394%_))
                                 (_g188895_ '1))
                             (let ((_g188896_ (##fx+? _g188894_ _g188895_)))
                               (if _g188896_
                                   _g188896_
                                   (fx+ _g188894_ _g188895_))))))))
                  (if (eq? _%k186425%_ (macro-deleted-obj))
                      (_%loop186415%_
                       (let ((_%next-probe186440%_
                              (fx+ _%start186411%_
                                   _%i186420%_
                                   (let ((_g188897_ _%i186420%_)
                                         (_g188898_ _%i186420%_))
                                     (let ((_g188899_
                                            (##fx*? _g188897_ _g188898_)))
                                       (if _g188899_
                                           _g188899_
                                           (fx* _g188897_ _g188898_)))))))
                         (fxmodulo _%next-probe186440%_ _%size186405%_))
                       (let ((_g188900_ _%i186420%_) (_g188901_ '1))
                         (let ((_g188902_ (##fx+? _g188900_ _g188901_)))
                           (if _g188902_ _g188902_ (fx+ _g188900_ _g188901_))))
                       (let ((_%$e186443%_ _%deleted186422%_))
                         (if _%$e186443%_ _%$e186443%_ _%probe186418%_)))
                      (if (##string=? _%key186395%_ _%k186425%_)
                          (let ((_%value186447%_
                                 (_%string-table-update!186396%_
                                  (vector-ref
                                   _%table186399%_
                                   (let ((_g188903_ _%probe186418%_)
                                         (_g188904_ '1))
                                     (let ((_g188905_
                                            (##fx+? _g188903_ _g188904_)))
                                       (if _g188905_
                                           _g188905_
                                           (fx+ _g188903_ _g188904_))))))))
                            (vector-set!
                             _%table186399%_
                             _%probe186418%_
                             _%key186395%_)
                            (vector-set!
                             _%table186399%_
                             (let ((_g188906_ _%probe186418%_) (_g188907_ '1))
                               (let ((_g188908_ (##fx+? _g188906_ _g188907_)))
                                 (if _g188908_
                                     _g188908_
                                     (fx+ _g188906_ _g188907_))))
                             _%value186447%_))
                          (_%loop186415%_
                           (let ((_%next-probe186450%_
                                  (fx+ _%start186411%_
                                       _%i186420%_
                                       (let ((_g188909_ _%i186420%_)
                                             (_g188910_ _%i186420%_))
                                         (let ((_g188911_
                                                (##fx*? _g188909_ _g188910_)))
                                           (if _g188911_
                                               _g188911_
                                               (fx* _g188909_ _g188910_)))))))
                             (fxmodulo _%next-probe186450%_ _%size186405%_))
                           (let ((_g188912_ _%i186420%_) (_g188913_ '1))
                             (let ((_g188914_ (##fx+? _g188912_ _g188913_)))
                               (if _g188914_
                                   _g188914_
                                   (fx+ _g188912_ _g188913_))))
                           _%deleted186422%_))))))))))
  (define string-table-update!
    (lambda (_%tab186389%_
             _%key186390%_
             _%string-table-update!186391%_
             _%default186392%_)
      (if (##fx< (&raw-table-free _%tab186389%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186389%_))
                  '4))
          (__raw-table-rehash! _%tab186389%_)
          '#!void)
      (__string-table-update!
       _%tab186389%_
       _%key186390%_
       _%string-table-update!186391%_
       _%default186392%_)))
  (define string-table-update!/lock
    (lambda (_%tab186358%_
             _%key186359%_
             _%string-table-update!186360%_
             _%default186361%_)
      (let ((_%lock186364%_ (&raw-table-lock _%tab186358%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186369%_ ((_%spin186372%_ '0))
            (if (##fx= (##vector-cas! _%lock186364%_ '0 '1 '0) '0)
                (##vector-set! _%lock186364%_ '1 (current-thread))
                (if (##fx< _%spin186372%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186369%_ (##fx+ _%spin186372%_ '1)))
                    (let ((_%owner186378%_ (##vector-ref _%lock186364%_ '1)))
                      (if (eq? _%owner186378%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186378%_)
                              (let () (##thread-yield!) (_%again186369%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186384%_
               (_%string-table-update!186360%_
                _%tab186358%_
                _%key186359%_
                _%string-table-update!186360%_
                _%default186361%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186364%_ '1 '#f)
              (##vector-cas! _%lock186364%_ '0 '0 '1)))
          _%$r186384%_))))
  (define string-table-delete!
    (lambda (_%tab186315%_ _%key186316%_)
      (let ((_%table186318%_ (&raw-table-table _%tab186315%_))
            (_%seed186320%_ (&raw-table-seed _%tab186315%_)))
        (let* ((_%h186323%_
                (fxxor (##string=?-hash _%key186316%_) _%seed186320%_))
               (_%size186326%_ (vector-length _%table186318%_))
               (_%entries186329%_ (##fxquotient _%size186326%_ '2))
               (_%start186332%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186323%_ _%entries186329%_)
                 '1)))
          (let _%loop186336%_ ((_%probe186339%_ _%start186332%_)
                               (_%i186341%_ '1))
            (let ((_%k186344%_ (vector-ref _%table186318%_ _%probe186339%_)))
              (if (eq? _%k186344%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k186344%_ (macro-deleted-obj))
                      (_%loop186336%_
                       (let ((_%next-probe186349%_
                              (fx+ _%start186332%_
                                   _%i186341%_
                                   (let ((_g188917_ _%i186341%_)
                                         (_g188918_ _%i186341%_))
                                     (let ((_g188919_
                                            (##fx*? _g188917_ _g188918_)))
                                       (if _g188919_
                                           _g188919_
                                           (fx* _g188917_ _g188918_)))))))
                         (fxmodulo _%next-probe186349%_ _%size186326%_))
                       (let ((_g188920_ _%i186341%_) (_g188921_ '1))
                         (let ((_g188922_ (##fx+? _g188920_ _g188921_)))
                           (if _g188922_
                               _g188922_
                               (fx+ _g188920_ _g188921_)))))
                      (if (##string=? _%key186316%_ _%k186344%_)
                          (let ()
                            (vector-set!
                             _%table186318%_
                             _%probe186339%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table186318%_
                             (let ((_g188923_ _%probe186339%_) (_g188924_ '1))
                               (let ((_g188925_ (##fx+? _g188923_ _g188924_)))
                                 (if _g188925_
                                     _g188925_
                                     (fx+ _g188923_ _g188924_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab186315%_
                             (let ((_g188927_ (&raw-table-count _%tab186315%_))
                                   (_g188928_ '1))
                               (let ((_g188929_ (##fx-? _g188927_ _g188928_)))
                                 (if _g188929_
                                     _g188929_
                                     (fx- _g188927_ _g188928_))))))
                          (_%loop186336%_
                           (let ((_%next-probe186355%_
                                  (fx+ _%start186332%_
                                       _%i186341%_
                                       (let ((_g188930_ _%i186341%_)
                                             (_g188931_ _%i186341%_))
                                         (let ((_g188932_
                                                (##fx*? _g188930_ _g188931_)))
                                           (if _g188932_
                                               _g188932_
                                               (fx* _g188930_ _g188931_)))))))
                             (fxmodulo _%next-probe186355%_ _%size186326%_))
                           (let ((_g188933_ _%i186341%_) (_g188934_ '1))
                             (let ((_g188935_ (##fx+? _g188933_ _g188934_)))
                               (if _g188935_
                                   _g188935_
                                   (fx+ _g188933_ _g188934_))))))))))))))
  (define string-table-delete!/lock
    (lambda (_%tab186285%_ _%key186287%_)
      (let ((_%lock186290%_ (&raw-table-lock _%tab186285%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186295%_ ((_%spin186298%_ '0))
            (if (##fx= (##vector-cas! _%lock186290%_ '0 '1 '0) '0)
                (##vector-set! _%lock186290%_ '1 (current-thread))
                (if (##fx< _%spin186298%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186295%_ (##fx+ _%spin186298%_ '1)))
                    (let ((_%owner186304%_ (##vector-ref _%lock186290%_ '1)))
                      (if (eq? _%owner186304%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186304%_)
                              (let () (##thread-yield!) (_%again186295%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186310%_
               (string-table-delete! _%tab186285%_ _%key186287%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186290%_ '1 '#f)
              (##vector-cas! _%lock186290%_ '0 '0 '1)))
          _%$r186310%_))))
  (define make-immediate-table__%
    (lambda (_%size-hint186267%_ _%seed186268%_)
      (make-raw-table__1
       _%size-hint186267%_
       immediate-hash
       eq?
       _%seed186268%_)))
  (define make-immediate-table__0
    (lambda ()
      (let* ((_%size-hint186274%_ '#f) (_%seed186276%_ '0))
        (make-immediate-table__% _%size-hint186274%_ _%seed186276%_))))
  (define make-immediate-table__1
    (lambda (_%size-hint186278%_)
      (let ((_%seed186280%_ '0))
        (make-immediate-table__% _%size-hint186278%_ _%seed186280%_))))
  (define make-immediate-table
    (lambda (#!optional
             (_g189063_ '#!missing-argument)
             (_g189064_ '#!missing-argument))
      (cond ((##eq? _g189063_ '#!missing-argument) (make-immediate-table__0))
            ((##eq? _g189064_ '#!missing-argument)
             (make-immediate-table__1 _g189063_))
            (else (make-immediate-table__% _g189063_ _g189064_)))))
  (define make-immediate-table/lock__%
    (lambda (_%size-hint186247%_ _%seed186249%_)
      (make-raw-table/lock__%
       _%size-hint186247%_
       immediate-hash
       eq?
       _%seed186249%_)))
  (define make-immediate-table/lock__0
    (lambda ()
      (let* ((_%size-hint186255%_ '#f) (_%seed186257%_ '0))
        (make-immediate-table/lock__% _%size-hint186255%_ _%seed186257%_))))
  (define make-immediate-table/lock__1
    (lambda (_%size-hint186259%_)
      (let ((_%seed186261%_ '0))
        (make-immediate-table/lock__% _%size-hint186259%_ _%seed186261%_))))
  (define make-immediate-table/lock
    (lambda (#!optional
             (_g189065_ '#!missing-argument)
             (_g189066_ '#!missing-argument))
      (cond ((##eq? _g189065_ '#!missing-argument)
             (make-immediate-table/lock__0))
            ((##eq? _g189066_ '#!missing-argument)
             (make-immediate-table/lock__1 _g189065_))
            (else (make-immediate-table/lock__% _g189065_ _g189066_)))))
  (define immediate-table-ref
    (lambda (_%tab186200%_ _%key186201%_ _%default186202%_)
      (let ((_%table186204%_ (&raw-table-table _%tab186200%_))
            (_%seed186205%_ (&raw-table-seed _%tab186200%_)))
        (let* ((_%h186207%_
                (fxxor (immediate-hash _%key186201%_) _%seed186205%_))
               (_%size186210%_ (vector-length _%table186204%_))
               (_%entries186213%_ (##fxquotient _%size186210%_ '2))
               (_%start186216%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186207%_ _%entries186213%_)
                 '1)))
          (let _%loop186220%_ ((_%probe186223%_ _%start186216%_)
                               (_%i186225%_ '1)
                               (_%deleted186227%_ '#f))
            (let ((_%k186230%_ (vector-ref _%table186204%_ _%probe186223%_)))
              (if (eq? _%k186230%_ (macro-unused-obj))
                  _%default186202%_
                  (if (eq? _%k186230%_ (macro-deleted-obj))
                      (_%loop186220%_
                       (let ((_%next-probe186235%_
                              (fx+ _%start186216%_
                                   _%i186225%_
                                   (let ((_g188937_ _%i186225%_)
                                         (_g188938_ _%i186225%_))
                                     (let ((_g188939_
                                            (##fx*? _g188937_ _g188938_)))
                                       (if _g188939_
                                           _g188939_
                                           (fx* _g188937_ _g188938_)))))))
                         (fxmodulo _%next-probe186235%_ _%size186210%_))
                       (let ((_g188940_ _%i186225%_) (_g188941_ '1))
                         (let ((_g188942_ (##fx+? _g188940_ _g188941_)))
                           (if _g188942_ _g188942_ (fx+ _g188940_ _g188941_))))
                       (let ((_%$e186238%_ _%deleted186227%_))
                         (if _%$e186238%_ _%$e186238%_ _%probe186223%_)))
                      (if (eq? _%key186201%_ _%k186230%_)
                          (vector-ref
                           _%table186204%_
                           (let ((_g188943_ _%probe186223%_) (_g188944_ '1))
                             (let ((_g188945_ (##fx+? _g188943_ _g188944_)))
                               (if _g188945_
                                   _g188945_
                                   (fx+ _g188943_ _g188944_)))))
                          (_%loop186220%_
                           (let ((_%next-probe186243%_
                                  (fx+ _%start186216%_
                                       _%i186225%_
                                       (let ((_g188946_ _%i186225%_)
                                             (_g188947_ _%i186225%_))
                                         (let ((_g188948_
                                                (##fx*? _g188946_ _g188947_)))
                                           (if _g188948_
                                               _g188948_
                                               (fx* _g188946_ _g188947_)))))))
                             (fxmodulo _%next-probe186243%_ _%size186210%_))
                           (let ((_g188949_ _%i186225%_) (_g188950_ '1))
                             (let ((_g188951_ (##fx+? _g188949_ _g188950_)))
                               (if _g188951_
                                   _g188951_
                                   (fx+ _g188949_ _g188950_))))
                           _%deleted186227%_))))))))))
  (define immediate-table-ref/lock
    (lambda (_%tab186171%_ _%key186172%_ _%default186173%_)
      (let ((_%lock186175%_ (&raw-table-lock _%tab186171%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186180%_ ((_%spin186183%_ '0))
            (if (##fx= (##vector-cas! _%lock186175%_ '0 '1 '0) '0)
                (##vector-set! _%lock186175%_ '1 (current-thread))
                (if (##fx< _%spin186183%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186180%_ (##fx+ _%spin186183%_ '1)))
                    (let ((_%owner186189%_ (##vector-ref _%lock186175%_ '1)))
                      (if (eq? _%owner186189%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186189%_)
                              (let () (##thread-yield!) (_%again186180%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186195%_
               (immediate-table-ref
                _%tab186171%_
                _%key186172%_
                _%default186173%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186175%_ '1 '#f)
              (##vector-cas! _%lock186175%_ '0 '0 '1)))
          _%$r186195%_))))
  (define __immediate-table-set!
    (lambda (_%tab186123%_ _%key186124%_ _%value186125%_)
      (let ((_%table186127%_ (&raw-table-table _%tab186123%_))
            (_%seed186128%_ (&raw-table-seed _%tab186123%_)))
        (let* ((_%h186130%_
                (fxxor (immediate-hash _%key186124%_) _%seed186128%_))
               (_%size186133%_ (vector-length _%table186127%_))
               (_%entries186136%_ (##fxquotient _%size186133%_ '2))
               (_%start186139%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186130%_ _%entries186136%_)
                 '1)))
          (let _%loop186143%_ ((_%probe186146%_ _%start186139%_)
                               (_%i186148%_ '1)
                               (_%deleted186150%_ '#f))
            (let ((_%k186153%_ (vector-ref _%table186127%_ _%probe186146%_)))
              (if (eq? _%k186153%_ (macro-unused-obj))
                  (if _%deleted186150%_
                      (begin
                        (vector-set!
                         _%table186127%_
                         _%deleted186150%_
                         _%key186124%_)
                        (vector-set!
                         _%table186127%_
                         (fx+ _%deleted186150%_ '1)
                         _%value186125%_)
                        (&raw-table-count-set!
                         _%tab186123%_
                         (let ((_g188954_ (&raw-table-count _%tab186123%_))
                               (_g188955_ '1))
                           (let ((_g188956_ (##fx+? _g188954_ _g188955_)))
                             (if _g188956_
                                 _g188956_
                                 (fx+ _g188954_ _g188955_))))))
                      (begin
                        (vector-set!
                         _%table186127%_
                         _%probe186146%_
                         _%key186124%_)
                        (vector-set!
                         _%table186127%_
                         (let ((_g188957_ _%probe186146%_) (_g188958_ '1))
                           (let ((_g188959_ (##fx+? _g188957_ _g188958_)))
                             (if _g188959_
                                 _g188959_
                                 (fx+ _g188957_ _g188958_))))
                         _%value186125%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab186123%_
                           (let ((_g188961_ (&raw-table-free _%tab186123%_))
                                 (_g188962_ '1))
                             (let ((_g188963_ (##fx-? _g188961_ _g188962_)))
                               (if _g188963_
                                   _g188963_
                                   (fx- _g188961_ _g188962_)))))
                          (&raw-table-count-set!
                           _%tab186123%_
                           (let ((_g188965_ (&raw-table-count _%tab186123%_))
                                 (_g188966_ '1))
                             (let ((_g188967_ (##fx+? _g188965_ _g188966_)))
                               (if _g188967_
                                   _g188967_
                                   (fx+ _g188965_ _g188966_))))))))
                  (if (eq? _%k186153%_ (macro-deleted-obj))
                      (_%loop186143%_
                       (let ((_%next-probe186160%_
                              (fx+ _%start186139%_
                                   _%i186148%_
                                   (let ((_g188968_ _%i186148%_)
                                         (_g188969_ _%i186148%_))
                                     (let ((_g188970_
                                            (##fx*? _g188968_ _g188969_)))
                                       (if _g188970_
                                           _g188970_
                                           (fx* _g188968_ _g188969_)))))))
                         (fxmodulo _%next-probe186160%_ _%size186133%_))
                       (let ((_g188971_ _%i186148%_) (_g188972_ '1))
                         (let ((_g188973_ (##fx+? _g188971_ _g188972_)))
                           (if _g188973_ _g188973_ (fx+ _g188971_ _g188972_))))
                       (let ((_%$e186163%_ _%deleted186150%_))
                         (if _%$e186163%_ _%$e186163%_ _%probe186146%_)))
                      (if (eq? _%key186124%_ _%k186153%_)
                          (let ()
                            (vector-set!
                             _%table186127%_
                             _%probe186146%_
                             _%key186124%_)
                            (vector-set!
                             _%table186127%_
                             (let ((_g188974_ _%probe186146%_) (_g188975_ '1))
                               (let ((_g188976_ (##fx+? _g188974_ _g188975_)))
                                 (if _g188976_
                                     _g188976_
                                     (fx+ _g188974_ _g188975_))))
                             _%value186125%_))
                          (_%loop186143%_
                           (let ((_%next-probe186168%_
                                  (fx+ _%start186139%_
                                       _%i186148%_
                                       (let ((_g188977_ _%i186148%_)
                                             (_g188978_ _%i186148%_))
                                         (let ((_g188979_
                                                (##fx*? _g188977_ _g188978_)))
                                           (if _g188979_
                                               _g188979_
                                               (fx* _g188977_ _g188978_)))))))
                             (fxmodulo _%next-probe186168%_ _%size186133%_))
                           (let ((_g188980_ _%i186148%_) (_g188981_ '1))
                             (let ((_g188982_ (##fx+? _g188980_ _g188981_)))
                               (if _g188982_
                                   _g188982_
                                   (fx+ _g188980_ _g188981_))))
                           _%deleted186150%_))))))))))
  (define immediate-table-set!
    (lambda (_%tab186119%_ _%key186120%_ _%value186121%_)
      (if (##fx< (&raw-table-free _%tab186119%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186119%_))
                  '4))
          (__raw-table-rehash! _%tab186119%_)
          '#!void)
      (__immediate-table-set! _%tab186119%_ _%key186120%_ _%value186121%_)))
  (define immediate-table-set!/lock
    (lambda (_%tab186089%_ _%key186090%_ _%value186091%_)
      (let ((_%lock186094%_ (&raw-table-lock _%tab186089%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186099%_ ((_%spin186102%_ '0))
            (if (##fx= (##vector-cas! _%lock186094%_ '0 '1 '0) '0)
                (##vector-set! _%lock186094%_ '1 (current-thread))
                (if (##fx< _%spin186102%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186099%_ (##fx+ _%spin186102%_ '1)))
                    (let ((_%owner186108%_ (##vector-ref _%lock186094%_ '1)))
                      (if (eq? _%owner186108%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186108%_)
                              (let () (##thread-yield!) (_%again186099%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186114%_
               (immediate-table-set!
                _%tab186089%_
                _%key186090%_
                _%value186091%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186094%_ '1 '#f)
              (##vector-cas! _%lock186094%_ '0 '0 '1)))
          _%$r186114%_))))
  (define __immediate-table-update!
    (lambda (_%tab186030%_
             _%key186031%_
             _%immediate-table-update!186032%_
             _%default186033%_)
      (let ((_%table186035%_ (&raw-table-table _%tab186030%_))
            (_%seed186036%_ (&raw-table-seed _%tab186030%_)))
        (let* ((_%h186038%_
                (fxxor (immediate-hash _%key186031%_) _%seed186036%_))
               (_%size186041%_ (vector-length _%table186035%_))
               (_%entries186044%_ (##fxquotient _%size186041%_ '2))
               (_%start186047%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186038%_ _%entries186044%_)
                 '1)))
          (let _%loop186051%_ ((_%probe186054%_ _%start186047%_)
                               (_%i186056%_ '1)
                               (_%deleted186058%_ '#f))
            (let ((_%k186061%_ (vector-ref _%table186035%_ _%probe186054%_)))
              (if (eq? _%k186061%_ (macro-unused-obj))
                  (let ((_%value186068%_
                         (_%immediate-table-update!186032%_ _%default186033%_))
                        (_%slot186070%_
                         (let ((_%$e186065%_ _%deleted186058%_))
                           (if _%$e186065%_ _%$e186065%_ _%probe186054%_))))
                    (vector-set! _%table186035%_ _%slot186070%_ _%key186031%_)
                    (vector-set!
                     _%table186035%_
                     (fx+ _%slot186070%_ '1)
                     _%value186068%_)
                    (if _%deleted186058%_
                        (&raw-table-count-set!
                         _%tab186030%_
                         (let ((_g188986_ (&raw-table-count _%tab186030%_))
                               (_g188987_ '1))
                           (let ((_g188988_ (##fx+? _g188986_ _g188987_)))
                             (if _g188988_
                                 _g188988_
                                 (fx+ _g188986_ _g188987_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab186030%_
                           (let ((_g188990_ (&raw-table-free _%tab186030%_))
                                 (_g188991_ '1))
                             (let ((_g188992_ (##fx-? _g188990_ _g188991_)))
                               (if _g188992_
                                   _g188992_
                                   (fx- _g188990_ _g188991_)))))
                          (&raw-table-count-set!
                           _%tab186030%_
                           (let ((_g188994_ (&raw-table-count _%tab186030%_))
                                 (_g188995_ '1))
                             (let ((_g188996_ (##fx+? _g188994_ _g188995_)))
                               (if _g188996_
                                   _g188996_
                                   (fx+ _g188994_ _g188995_))))))))
                  (if (eq? _%k186061%_ (macro-deleted-obj))
                      (_%loop186051%_
                       (let ((_%next-probe186076%_
                              (fx+ _%start186047%_
                                   _%i186056%_
                                   (let ((_g188997_ _%i186056%_)
                                         (_g188998_ _%i186056%_))
                                     (let ((_g188999_
                                            (##fx*? _g188997_ _g188998_)))
                                       (if _g188999_
                                           _g188999_
                                           (fx* _g188997_ _g188998_)))))))
                         (fxmodulo _%next-probe186076%_ _%size186041%_))
                       (let ((_g189000_ _%i186056%_) (_g189001_ '1))
                         (let ((_g189002_ (##fx+? _g189000_ _g189001_)))
                           (if _g189002_ _g189002_ (fx+ _g189000_ _g189001_))))
                       (let ((_%$e186079%_ _%deleted186058%_))
                         (if _%$e186079%_ _%$e186079%_ _%probe186054%_)))
                      (if (eq? _%key186031%_ _%k186061%_)
                          (let ((_%value186083%_
                                 (_%immediate-table-update!186032%_
                                  (vector-ref
                                   _%table186035%_
                                   (let ((_g189003_ _%probe186054%_)
                                         (_g189004_ '1))
                                     (let ((_g189005_
                                            (##fx+? _g189003_ _g189004_)))
                                       (if _g189005_
                                           _g189005_
                                           (fx+ _g189003_ _g189004_))))))))
                            (vector-set!
                             _%table186035%_
                             _%probe186054%_
                             _%key186031%_)
                            (vector-set!
                             _%table186035%_
                             (let ((_g189006_ _%probe186054%_) (_g189007_ '1))
                               (let ((_g189008_ (##fx+? _g189006_ _g189007_)))
                                 (if _g189008_
                                     _g189008_
                                     (fx+ _g189006_ _g189007_))))
                             _%value186083%_))
                          (_%loop186051%_
                           (let ((_%next-probe186086%_
                                  (fx+ _%start186047%_
                                       _%i186056%_
                                       (let ((_g189009_ _%i186056%_)
                                             (_g189010_ _%i186056%_))
                                         (let ((_g189011_
                                                (##fx*? _g189009_ _g189010_)))
                                           (if _g189011_
                                               _g189011_
                                               (fx* _g189009_ _g189010_)))))))
                             (fxmodulo _%next-probe186086%_ _%size186041%_))
                           (let ((_g189012_ _%i186056%_) (_g189013_ '1))
                             (let ((_g189014_ (##fx+? _g189012_ _g189013_)))
                               (if _g189014_
                                   _g189014_
                                   (fx+ _g189012_ _g189013_))))
                           _%deleted186058%_))))))))))
  (define immediate-table-update!
    (lambda (_%tab186025%_
             _%key186026%_
             _%immediate-table-update!186027%_
             _%default186028%_)
      (if (##fx< (&raw-table-free _%tab186025%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186025%_))
                  '4))
          (__raw-table-rehash! _%tab186025%_)
          '#!void)
      (__immediate-table-update!
       _%tab186025%_
       _%key186026%_
       _%immediate-table-update!186027%_
       _%default186028%_)))
  (define immediate-table-update!/lock
    (lambda (_%tab185994%_
             _%key185995%_
             _%immediate-table-update!185996%_
             _%default185997%_)
      (let ((_%lock186000%_ (&raw-table-lock _%tab185994%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186005%_ ((_%spin186008%_ '0))
            (if (##fx= (##vector-cas! _%lock186000%_ '0 '1 '0) '0)
                (##vector-set! _%lock186000%_ '1 (current-thread))
                (if (##fx< _%spin186008%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186005%_ (##fx+ _%spin186008%_ '1)))
                    (let ((_%owner186014%_ (##vector-ref _%lock186000%_ '1)))
                      (if (eq? _%owner186014%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186014%_)
                              (let () (##thread-yield!) (_%again186005%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186020%_
               (_%immediate-table-update!185996%_
                _%tab185994%_
                _%key185995%_
                _%immediate-table-update!185996%_
                _%default185997%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186000%_ '1 '#f)
              (##vector-cas! _%lock186000%_ '0 '0 '1)))
          _%$r186020%_))))
  (define immediate-table-delete!
    (lambda (_%tab185951%_ _%key185952%_)
      (let ((_%table185954%_ (&raw-table-table _%tab185951%_))
            (_%seed185956%_ (&raw-table-seed _%tab185951%_)))
        (let* ((_%h185959%_
                (fxxor (immediate-hash _%key185952%_) _%seed185956%_))
               (_%size185962%_ (vector-length _%table185954%_))
               (_%entries185965%_ (##fxquotient _%size185962%_ '2))
               (_%start185968%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h185959%_ _%entries185965%_)
                 '1)))
          (let _%loop185972%_ ((_%probe185975%_ _%start185968%_)
                               (_%i185977%_ '1))
            (let ((_%k185980%_ (vector-ref _%table185954%_ _%probe185975%_)))
              (if (eq? _%k185980%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k185980%_ (macro-deleted-obj))
                      (_%loop185972%_
                       (let ((_%next-probe185985%_
                              (fx+ _%start185968%_
                                   _%i185977%_
                                   (let ((_g189017_ _%i185977%_)
                                         (_g189018_ _%i185977%_))
                                     (let ((_g189019_
                                            (##fx*? _g189017_ _g189018_)))
                                       (if _g189019_
                                           _g189019_
                                           (fx* _g189017_ _g189018_)))))))
                         (fxmodulo _%next-probe185985%_ _%size185962%_))
                       (let ((_g189020_ _%i185977%_) (_g189021_ '1))
                         (let ((_g189022_ (##fx+? _g189020_ _g189021_)))
                           (if _g189022_
                               _g189022_
                               (fx+ _g189020_ _g189021_)))))
                      (if (eq? _%key185952%_ _%k185980%_)
                          (let ()
                            (vector-set!
                             _%table185954%_
                             _%probe185975%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table185954%_
                             (let ((_g189023_ _%probe185975%_) (_g189024_ '1))
                               (let ((_g189025_ (##fx+? _g189023_ _g189024_)))
                                 (if _g189025_
                                     _g189025_
                                     (fx+ _g189023_ _g189024_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab185951%_
                             (let ((_g189027_ (&raw-table-count _%tab185951%_))
                                   (_g189028_ '1))
                               (let ((_g189029_ (##fx-? _g189027_ _g189028_)))
                                 (if _g189029_
                                     _g189029_
                                     (fx- _g189027_ _g189028_))))))
                          (_%loop185972%_
                           (let ((_%next-probe185991%_
                                  (fx+ _%start185968%_
                                       _%i185977%_
                                       (let ((_g189030_ _%i185977%_)
                                             (_g189031_ _%i185977%_))
                                         (let ((_g189032_
                                                (##fx*? _g189030_ _g189031_)))
                                           (if _g189032_
                                               _g189032_
                                               (fx* _g189030_ _g189031_)))))))
                             (fxmodulo _%next-probe185991%_ _%size185962%_))
                           (let ((_g189033_ _%i185977%_) (_g189034_ '1))
                             (let ((_g189035_ (##fx+? _g189033_ _g189034_)))
                               (if _g189035_
                                   _g189035_
                                   (fx+ _g189033_ _g189034_))))))))))))))
  (define immediate-table-delete!/lock
    (lambda (_%tab185921%_ _%key185923%_)
      (let ((_%lock185926%_ (&raw-table-lock _%tab185921%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185931%_ ((_%spin185934%_ '0))
            (if (##fx= (##vector-cas! _%lock185926%_ '0 '1 '0) '0)
                (##vector-set! _%lock185926%_ '1 (current-thread))
                (if (##fx< _%spin185934%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185931%_ (##fx+ _%spin185934%_ '1)))
                    (let ((_%owner185940%_ (##vector-ref _%lock185926%_ '1)))
                      (if (eq? _%owner185940%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185940%_)
                              (let () (##thread-yield!) (_%again185931%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185946%_
               (immediate-table-delete! _%tab185921%_ _%key185923%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185926%_ '1 '#f)
              (##vector-cas! _%lock185926%_ '0 '0 '1)))
          _%$r185946%_))))
  (define unused-obj (values (macro-unused-obj)))
  (define deleted-obj (values (macro-deleted-obj)))
  (define __gc-table::t.id 'gerbil#__gc-table::t)
  (define __gc-table::t
    (##structure
     ##type-type
     __gc-table::t.id
     'gc-table
     '26
     '#f
     '#(gcht 5 #f immediate 5 #f lock 5 #f)))
  (define __gc-table-loads '#f64(.45 .6363961030678927 .9))
  (define &gc-table-gcht
    (lambda (_%tab185919%_)
      (##unchecked-structure-ref
       _%tab185919%_
       '1
       __gc-table::t
       'gc-table-gcht)))
  (define &gc-table-immediate
    (lambda (_%tab185917%_)
      (##unchecked-structure-ref
       _%tab185917%_
       '2
       __gc-table::t
       'gc-table-immediate)))
  (define &gc-table-lock
    (lambda (_%tab185915%_)
      (##unchecked-structure-ref
       _%tab185915%_
       '3
       __gc-table::t
       'gc-table-lock)))
  (define &gc-table-gcht-set!
    (lambda (_%tab185912%_ _%val185913%_)
      (##unchecked-structure-set!
       _%tab185912%_
       _%val185913%_
       '1
       __gc-table::t
       'gc-table-gcht-set!)))
  (define &gc-table-immediate-set!
    (lambda (_%tab185909%_ _%val185910%_)
      (##unchecked-structure-set!
       _%tab185909%_
       _%val185910%_
       '2
       __gc-table::t
       'gc-table-immediate-set!)))
  (define &gc-table-lock-set!
    (lambda (_%tab185906%_ _%val185907%_)
      (##unchecked-structure-set!
       _%tab185906%_
       _%val185907%_
       '3
       __gc-table::t
       'gc-table-lock-set!)))
  (define make-gc-table__%
    (lambda (_%size-hint185870%_
             _%klass185871%_
             _%flags185872%_
             _%lock185873%_)
      (let ((_%gcht185875%_
             (__gc-table-new
              (if (fixnum? _%size-hint185870%_) _%size-hint185870%_ '16)
              _%flags185872%_)))
        (##structure _%klass185871%_ _%gcht185875%_ '#f _%lock185873%_))))
  (define make-gc-table__0
    (lambda (_%size-hint185880%_)
      (let* ((_%klass185882%_ __gc-table::t)
             (_%flags185884%_ '0)
             (_%lock185886%_ '#f))
        (make-gc-table__%
         _%size-hint185880%_
         _%klass185882%_
         _%flags185884%_
         _%lock185886%_))))
  (define make-gc-table__1
    (lambda (_%size-hint185888%_ _%klass185889%_)
      (let* ((_%flags185891%_ '0) (_%lock185893%_ '#f))
        (make-gc-table__%
         _%size-hint185888%_
         _%klass185889%_
         _%flags185891%_
         _%lock185893%_))))
  (define make-gc-table__2
    (lambda (_%size-hint185895%_ _%klass185896%_ _%flags185897%_)
      (let ((_%lock185899%_ '#f))
        (make-gc-table__%
         _%size-hint185895%_
         _%klass185896%_
         _%flags185897%_
         _%lock185899%_))))
  (define make-gc-table
    (lambda (_g189067_
             #!optional
             (_g189068_ '#!missing-argument)
             (_g189069_ '#!missing-argument)
             (_g189070_ '#!missing-argument))
      (cond ((##eq? _g189068_ '#!missing-argument)
             (make-gc-table__0 _g189067_))
            ((##eq? _g189069_ '#!missing-argument)
             (make-gc-table__1 _g189067_ _g189068_))
            ((##eq? _g189070_ '#!missing-argument)
             (make-gc-table__2 _g189067_ _g189068_ _g189069_))
            (else
             (make-gc-table__% _g189067_ _g189068_ _g189069_ _g189070_)))))
  (define make-gc-table/lock__%
    (lambda (_%size-hint185847%_ _%klass185848%_ _%flags185849%_)
      (make-gc-table__%
       _%size-hint185847%_
       _%klass185848%_
       _%flags185849%_
       (vector '0 '#f))))
  (define make-gc-table/lock__0
    (lambda (_%size-hint185854%_)
      (let* ((_%klass185856%_ __gc-table::t) (_%flags185858%_ '0))
        (make-gc-table/lock__%
         _%size-hint185854%_
         _%klass185856%_
         _%flags185858%_))))
  (define make-gc-table/lock__1
    (lambda (_%size-hint185860%_ _%klass185861%_)
      (let ((_%flags185863%_ '0))
        (make-gc-table/lock__%
         _%size-hint185860%_
         _%klass185861%_
         _%flags185863%_))))
  (define make-gc-table/lock
    (lambda (_g189071_
             #!optional
             (_g189072_ '#!missing-argument)
             (_g189073_ '#!missing-argument))
      (cond ((##eq? _g189072_ '#!missing-argument)
             (make-gc-table/lock__0 _g189071_))
            ((##eq? _g189073_ '#!missing-argument)
             (make-gc-table/lock__1 _g189071_ _g189072_))
            (else (make-gc-table/lock__% _g189071_ _g189072_ _g189073_)))))
  (define __gc-table-immediate
    (lambda (_%tab185838%_)
      (let ((_%$e185840%_ (&gc-table-immediate _%tab185838%_)))
        (if _%$e185840%_
            _%$e185840%_
            (let ((_%immediate185844%_ (make-immediate-table__% '#f '0)))
              (&gc-table-immediate-set! _%tab185838%_ _%immediate185844%_)
              _%immediate185844%_)))))
  (define __gc-table-new
    (lambda (_%size185828%_ _%flags185829%_)
      (let* ((_%flags185831%_
              (fxand _%flags185829%_
                     (fxnot (macro-gc-hash-table-flag-need-rehash))))
             (_%flags185833%_
              (fxior _%flags185831%_
                     (macro-gc-hash-table-flag-mem-alloc-keys)))
             (_%gcht185835%_
              (##gc-hash-table-allocate
               _%size185828%_
               _%flags185833%_
               __gc-table-loads)))
        _%gcht185835%_)))
  (define __gc-table-e
    (lambda (_%tab185823%_)
      (declare (not interrupts-enabled))
      (let ((_%gcht185826%_ (&gc-table-gcht _%tab185823%_)))
        (if (##fx= '0
                   (fxand (macro-gc-hash-table-flags _%gcht185826%_)
                          (macro-gc-hash-table-flag-need-rehash)))
            _%gcht185826%_
            (begin
              (__gc-table-rehash! _%tab185823%_)
              (&gc-table-gcht _%tab185823%_))))))
  (define __gc-table-rehash!
    (lambda (_%tab185814%_)
      (let* ((_%old-table185816%_ (&gc-table-gcht _%tab185814%_))
             (_%new-table185818%_
              (##gc-hash-table-resize! _%old-table185816%_ __gc-table-loads))
             (_%gcht185820%_
              (##gc-hash-table-rehash!
               _%old-table185816%_
               _%new-table185818%_)))
        (&gc-table-gcht-set! _%tab185814%_ _%gcht185820%_))))
  (define gc-table-ref
    (lambda (_%tab185798%_ _%key185799%_ _%default185800%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key185799%_)
          (let* ((_%gcht185804%_ (__gc-table-e _%tab185798%_))
                 (_%value185806%_
                  (##gc-hash-table-ref _%gcht185804%_ _%key185799%_)))
            (if (eq? _%value185806%_ (macro-unused-obj))
                _%default185800%_
                _%value185806%_))
          (let ((_%$e185808%_ (&gc-table-immediate _%tab185798%_)))
            (if _%$e185808%_
                (let ((_%immediate185811%_ _%$e185808%_))
                  (immediate-table-ref
                   _%immediate185811%_
                   _%key185799%_
                   _%default185800%_))
                _%default185800%_)))))
  (define gc-table-set!
    (lambda (_%tab185791%_ _%key185792%_ _%value185793%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key185792%_)
          (let ((_%gcht185796%_ (__gc-table-e _%tab185791%_)))
            (if (##gc-hash-table-set!
                 _%gcht185796%_
                 _%key185792%_
                 _%value185793%_)
                (begin
                  (__gc-table-rehash! _%tab185791%_)
                  (gc-table-set! _%tab185791%_ _%key185792%_ _%value185793%_))
                '#!void))
          (immediate-table-set!
           (__gc-table-immediate _%tab185791%_)
           _%key185792%_
           _%value185793%_))))
  (define gc-table-update!
    (lambda (_%tab185784%_ _%key185785%_ _%update185786%_ _%default185787%_)
      (if (##mem-allocated? _%key185785%_)
          (let ((_%value185789%_
                 (gc-table-ref _%tab185784%_ _%key185785%_ _%default185787%_)))
            (gc-table-set!
             _%tab185784%_
             _%key185785%_
             (_%update185786%_ _%value185789%_)))
          (immediate-table-update!
           (__gc-table-immediate _%tab185784%_)
           _%key185785%_
           _%update185786%_
           _%default185787%_))))
  (define gc-table-delete!
    (lambda (_%tab185772%_ _%key185773%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key185773%_)
          (let ((_%gcht185777%_ (__gc-table-e _%tab185772%_)))
            (if (##gc-hash-table-set!
                 _%gcht185777%_
                 _%key185773%_
                 (macro-absent-obj))
                (begin
                  (__gc-table-rehash! _%tab185772%_)
                  (gc-table-delete! _%tab185772%_ _%key185773%_))
                '#!void))
          (let ((_%$e185779%_ (&gc-table-immediate _%tab185772%_)))
            (if _%$e185779%_
                (let ((_%immediate185782%_ _%$e185779%_))
                  (immediate-table-delete! _%immediate185782%_ _%key185773%_))
                '#!void)))))
  (define gc-table-for-each
    (lambda (_%tab185761%_ _%proc185762%_)
      (declare (not interrupts-enabled))
      (begin
        (let ((_%gcht185765%_ (__gc-table-e _%tab185761%_)))
          (##gc-hash-table-for-each _%proc185762%_ _%gcht185765%_))
        (let ((_%$e185767%_ (&gc-table-immediate _%tab185761%_)))
          (if _%$e185767%_
              (let ((_%immediate185770%_ _%$e185767%_))
                (raw-table-for-each _%immediate185770%_ _%proc185762%_))
              '#!void)))))
  (define gc-table-new__%
    (lambda (_%tab185748%_ _%size-hint185749%_)
      (make-gc-table__%
       (if (eq? _%size-hint185749%_ '#t)
           (macro-gc-hash-table-count (__gc-table-e _%tab185748%_))
           _%size-hint185749%_)
       (##structure-type _%tab185748%_)
       (macro-gc-hash-table-flags (&gc-table-gcht _%tab185748%_))
       (if (&gc-table-lock _%tab185748%_) '#t '#f))))
  (define gc-table-new__0
    (lambda (_%tab185754%_)
      (let ((_%size-hint185756%_ '#f))
        (gc-table-new__% _%tab185754%_ _%size-hint185756%_))))
  (define gc-table-new
    (lambda (_g189074_ #!optional (_g189075_ '#!missing-argument))
      (cond ((##eq? _g189075_ '#!missing-argument) (gc-table-new__0 _g189074_))
            (else (gc-table-new__% _g189074_ _g189075_)))))
  (define gc-table-clear!
    (lambda (_%tab185740%_)
      (let* ((_%gcht185742%_ (__gc-table-e _%tab185740%_))
             (_%new-table185744%_
              (__gc-table-new '16 (macro-gc-hash-table-flags _%gcht185742%_))))
        (&gc-table-gcht-set! _%tab185740%_ _%new-table185744%_)
        (&gc-table-immediate-set! _%tab185740%_ '#f))))
  (define gc-table-length
    (lambda (_%tab185732%_)
      (let ((_%gcht185734%_ (__gc-table-e _%tab185732%_)))
        (fx+ (macro-gc-hash-table-count _%gcht185734%_)
             (let ((_%$e185736%_ (&gc-table-immediate _%tab185732%_)))
               (if _%$e185736%_ (&raw-table-count _%$e185736%_) '0))))))
  (define gc-table-ref/lock
    (lambda (_%tab185706%_ _%key185707%_ _%default185708%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185712%_ ((_%spin185715%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185706%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185706%_)
               '1
               (current-thread))
              (if (##fx< _%spin185715%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185712%_ (##fx+ _%spin185715%_ '1)))
                  (let ((_%owner185721%_
                         (##vector-ref (&gc-table-lock _%tab185706%_) '1)))
                    (if (eq? _%owner185721%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185721%_)
                            (let () (##thread-yield!) (_%again185712%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185727%_
             (gc-table-ref _%tab185706%_ _%key185707%_ _%default185708%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185706%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185706%_) '0 '0 '1)))
        _%$r185727%_)))
  (define gc-table-set/lock!
    (lambda (_%tab185680%_ _%key185681%_ _%value185682%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185686%_ ((_%spin185689%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185680%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185680%_)
               '1
               (current-thread))
              (if (##fx< _%spin185689%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185686%_ (##fx+ _%spin185689%_ '1)))
                  (let ((_%owner185695%_
                         (##vector-ref (&gc-table-lock _%tab185680%_) '1)))
                    (if (eq? _%owner185695%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185695%_)
                            (let () (##thread-yield!) (_%again185686%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185701%_
             (gc-table-set! _%tab185680%_ _%key185681%_ _%value185682%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185680%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185680%_) '0 '0 '1)))
        _%$r185701%_)))
  (define gc-table-update!/lock
    (lambda (_%tab185653%_ _%key185654%_ _%update185655%_ _%default185656%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185660%_ ((_%spin185663%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185653%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185653%_)
               '1
               (current-thread))
              (if (##fx< _%spin185663%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185660%_ (##fx+ _%spin185663%_ '1)))
                  (let ((_%owner185669%_
                         (##vector-ref (&gc-table-lock _%tab185653%_) '1)))
                    (if (eq? _%owner185669%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185669%_)
                            (let () (##thread-yield!) (_%again185660%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185675%_
             (gc-table-update!
              _%tab185653%_
              _%key185654%_
              _%update185655%_
              _%default185656%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185653%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185653%_) '0 '0 '1)))
        _%$r185675%_)))
  (define gc-table-delete!/lock
    (lambda (_%tab185628%_ _%key185629%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185633%_ ((_%spin185636%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185628%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185628%_)
               '1
               (current-thread))
              (if (##fx< _%spin185636%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185633%_ (##fx+ _%spin185636%_ '1)))
                  (let ((_%owner185642%_
                         (##vector-ref (&gc-table-lock _%tab185628%_) '1)))
                    (if (eq? _%owner185642%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185642%_)
                            (let () (##thread-yield!) (_%again185633%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185648%_ (gc-table-delete! _%tab185628%_ _%key185629%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185628%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185628%_) '0 '0 '1)))
        _%$r185648%_)))
  (define gc-table-for-each/lock
    (lambda (_%tab185603%_ _%proc185604%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185608%_ ((_%spin185611%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185603%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185603%_)
               '1
               (current-thread))
              (if (##fx< _%spin185611%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185608%_ (##fx+ _%spin185611%_ '1)))
                  (let ((_%owner185617%_
                         (##vector-ref (&gc-table-lock _%tab185603%_) '1)))
                    (if (eq? _%owner185617%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185617%_)
                            (let () (##thread-yield!) (_%again185608%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185623%_ (gc-table-for-each _%tab185603%_ _%proc185604%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185603%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185603%_) '0 '0 '1)))
        _%$r185623%_)))
  (define table-new__%
    (lambda (_%tab185577%_ _%size-hint185578%_)
      (if (table? _%tab185577%_)
          '#!void
          (error '"table-new: expected table" _%tab185577%_))
      (letrec* ((_%loads185580%_ (macro-table-loads _%tab185577%_)))
        (make-table
         'size:
         (let ((_%$e185584%_ _%size-hint185578%_))
           (if _%$e185584%_ _%$e185584%_ '16))
         'init:
         (macro-table-init _%tab185577%_)
         'weak-keys:
         (##fx< '0
                (fxand (macro-table-flags _%tab185577%_)
                       (macro-gc-hash-table-flag-weak-keys)))
         'weak-values:
         (##fx< '0
                (fxand (macro-table-flags _%tab185577%_)
                       (macro-gc-hash-table-flag-weak-vals)))
         'test:
         (let ((_%$e185587%_ (macro-table-test _%tab185577%_)))
           (if _%$e185587%_ _%$e185587%_ eq?))
         'hash:
         (let ((_%$e185590%_ (macro-table-hash _%tab185577%_)))
           (if _%$e185590%_ _%$e185590%_ eq?-hash))
         'min-load:
         (##f64vector-ref _%loads185580%_ '0)
         'max-load:
         (##f64vector-ref _%loads185580%_ '2)))))
  (define table-new__0
    (lambda (_%tab185596%_)
      (let ((_%size-hint185598%_ '#f))
        (table-new__% _%tab185596%_ _%size-hint185598%_))))
  (define table-new
    (lambda (_g189076_ #!optional (_g189077_ '#!missing-argument))
      (cond ((##eq? _g189077_ '#!missing-argument) (table-new__0 _g189076_))
            (else (table-new__% _g189076_ _g189077_)))))
  (define gc-table-copy
    (lambda (_%tab185569%_)
      (let ((_%result185571%_ (gc-table-new__% _%tab185569%_ '#t)))
        (gc-table-for-each
         _%tab185569%_
         (lambda (_%k185573%_ _%v185574%_)
           (gc-table-set! _%result185571%_ _%k185573%_ _%v185574%_)))
        _%result185571%_)))
  (define gc-table-copy/lock
    (lambda (_%tab185545%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185549%_ ((_%spin185552%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185545%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185545%_)
               '1
               (current-thread))
              (if (##fx< _%spin185552%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185549%_ (##fx+ _%spin185552%_ '1)))
                  (let ((_%owner185558%_
                         (##vector-ref (&gc-table-lock _%tab185545%_) '1)))
                    (if (eq? _%owner185558%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185558%_)
                            (let () (##thread-yield!) (_%again185549%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185564%_ (gc-table-copy _%tab185545%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185545%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185545%_) '0 '0 '1)))
        _%$r185564%_)))
  (define gc-table-clear!/lock
    (lambda (_%tab185521%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185525%_ ((_%spin185528%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185521%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185521%_)
               '1
               (current-thread))
              (if (##fx< _%spin185528%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185525%_ (##fx+ _%spin185528%_ '1)))
                  (let ((_%owner185534%_
                         (##vector-ref (&gc-table-lock _%tab185521%_) '1)))
                    (if (eq? _%owner185534%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185534%_)
                            (let () (##thread-yield!) (_%again185525%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185540%_ (gc-table-clear! _%tab185521%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185521%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185521%_) '0 '0 '1)))
        _%$r185540%_)))
  (define gc-table-length/lock
    (lambda (_%tab185497%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185501%_ ((_%spin185504%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185497%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185497%_)
               '1
               (current-thread))
              (if (##fx< _%spin185504%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185501%_ (##fx+ _%spin185504%_ '1)))
                  (let ((_%owner185510%_
                         (##vector-ref (&gc-table-lock _%tab185497%_) '1)))
                    (if (eq? _%owner185510%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185510%_)
                            (let () (##thread-yield!) (_%again185501%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185516%_ (gc-table-length _%tab185497%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185497%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185497%_) '0 '0 '1)))
        _%$r185516%_)))
  (define __object-eq-hash-lock (vector '0 '#f))
  (define __object-eq-hash-next '0)
  (define __object-eq-hash
    (make-gc-table__2
     '1024
     __gc-table::t
     (macro-gc-hash-table-flag-weak-keys)))
  (define __object->eq-hash
    (lambda (_%obj185463%_)
      (declare (not interrupts-enabled))
      (let ((_%val185466%_ (gc-table-ref __object-eq-hash _%obj185463%_ '#f)))
        (if _%val185466%_
            _%val185466%_
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again185470%_ ((_%spin185473%_ '0))
                  (if (##fx= (##vector-cas! __object-eq-hash-lock '0 '1 '0) '0)
                      (##vector-set! __object-eq-hash-lock '1 (current-thread))
                      (if (##fx< _%spin185473%_ '10)
                          (let ()
                            (##thread-yield!)
                            (_%again185470%_ (##fx+ _%spin185473%_ '1)))
                          (let ((_%owner185479%_
                                 (##vector-ref __object-eq-hash-lock '1)))
                            (if (eq? _%owner185479%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner185479%_)
                                    (let ()
                                      (##thread-yield!)
                                      (_%again185470%_ '0))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r185492%_
                     (let ((_%val185485%_
                            (gc-table-ref __object-eq-hash _%obj185463%_ '#f)))
                       (if _%val185485%_
                           _%val185485%_
                           (let ((_%h185487%_
                                  (fxand __object-eq-hash-next
                                         (macro-max-fixnum32))))
                             (set! __object-eq-hash-next
                                   (let ((_%$e185489%_
                                          (##fx+? __object-eq-hash-next '1)))
                                     (if _%$e185489%_ _%$e185489%_ '0)))
                             (gc-table-set!
                              __object-eq-hash
                              _%obj185463%_
                              _%h185487%_)
                             _%h185487%_)))))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __object-eq-hash-lock '1 '#f)
                    (##vector-cas! __object-eq-hash-lock '0 '0 '1)))
                _%$r185492%_)))))))
