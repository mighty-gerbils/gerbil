(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define type-flag-opaque '1)
  (define type-flag-extensible '2)
  (define type-flag-macros '4)
  (define type-flag-concrete '8)
  (define type-flag-id '16)
  (define class-type-flag-struct '1024)
  (define class-type-flag-sealed '2048)
  (define class-type-flag-metaclass '4096)
  (define class-type-flag-system '8192)
  (define class-type-flag-acyclic '16384)
  (define t::t
    (let ((_%flags201287%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties201288%_ '((direct-slots:) (system: . #t)))
          (_%slot-table201289%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       '#f
       't
       't
       _%flags201287%_
       '#f
       '#()
       '()
       '#(#f)
       _%slot-table201289%_
       _%properties201288%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define class::t
    (let* ((_%slots201246%_
            '(id name
                 flags
                 super
                 fields
                 precedence-list
                 slot-vector
                 slot-table
                 properties
                 constructor
                 methods
                 specializer
                 interface
                 initializer))
           (_%slot-vector201248%_ (list->vector (cons '#f _%slots201246%_)))
           (_%slot-table201272%_
            (let ((_%slot-table201250%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot201252%_ _%field201253%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table201250%_
                    _%slot201252%_
                    _%field201253%_))
                 (let ((__tmp202880
                        (let* ((_%sym201255%_ _%slot201252%_)
                               (_%sym201262%_
                                (let ((_%val201259%_ _%sym201255%_))
                                  (if (symbol? _%val201259%_)
                                      _%val201259%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (__raise-contract-violation
                                           'gerbil/runtime/mop
                                           '(symbol? val)
                                           _%val201259%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym201262%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table201250%_
                    __tmp202880
                    _%field201253%_)))
               _%slots201246%_
               (##iota (length _%slots201246%_) '1))
              _%slot-table201250%_))
           (_%flags201274%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields201280%_
            (list->vector
             (let ((_g202869_ append)
                   (_g202870_
                    (map (lambda (_%$%g201275201277%_)
                           (list _%$%g201275201277%_ '5 '#f))
                         (drop _%slots201246%_ '5))))
               (if (list? _g202870_)
                   (##apply _g202869_ _g202870_)
                   (apply _g202869_ _g202870_)))))
           (_%properties201282%_
            (cons (cons 'direct-slots: _%slots201246%_) '((struct: . #t))))
           (_%t201284%_
            (##structure
             '#f
             'class
             'class
             _%flags201274%_
             ##type-type
             _%fields201280%_
             (cons t::t '())
             _%slot-vector201248%_
             _%slot-table201272%_
             _%properties201282%_
             '#f
             '#f
             '#f
             '#f
             '#f)))
      (##structure-type-set! _%t201284%_ _%t201284%_)
      _%t201284%_))
  (##structure-type-set! t::t class::t)
  (define object::t
    (let ((_%flags201242%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties201243%_ '((direct-slots:) (system: . #t)))
          (_%slot-table201244%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       class::t
       'object
       'object
       _%flags201242%_
       '#f
       '#()
       (cons t::t '())
       '#(#f)
       _%slot-table201244%_
       _%properties201243%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define __class-type
    (lambda (_%klass201221%_)
      (let ((_%klass201230%_ _%klass201221%_))
        (##structure-type _%klass201230%_))))
  (define class-type
    (lambda (_%klass201197%_)
      (let ((_%klass201209%_
             (let ((_%val201206%_ _%klass201197%_))
               (if (##structure-instance-of? _%val201206%_ 'class)
                   _%val201206%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@170.19-170.24"
                        '(class-type? val)
                        _%val201206%_))
                     '#!void)))))
        (__class-type _%klass201209%_))))
  (define class-type?
    (lambda (_%obj201195%_) (##structure-instance-of? _%obj201195%_ 'class)))
  (define __class-type=?
    (lambda (_%x201170%_ _%y201171%_)
      (let* ((_%x201180%_ _%x201170%_) (_%y201185%_ _%y201171%_))
        (eq? (##unchecked-structure-ref _%x201180%_ '1 '#f '#f)
             (##unchecked-structure-ref _%y201185%_ '1 '#f '#f)))))
  (define class-type=?
    (lambda (_%x201139%_ _%y201140%_)
      (let* ((_%x201152%_
              (let ((_%val201149%_ _%x201139%_))
                (if (##structure-instance-of? _%val201149%_ 'class)
                    _%val201149%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@179.21-179.22"
                         '(class-type? val)
                         _%val201149%_))
                      '#!void))))
             (_%y201160%_
              (let ((_%val201157%_ _%y201140%_))
                (if (##structure-instance-of? _%val201157%_ 'class)
                    _%val201157%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@179.34-179.35"
                         '(class-type? val)
                         _%val201157%_))
                      '#!void)))))
        (__class-type=? _%x201152%_ _%y201160%_))))
  (define @contract-type-opaque?-type-1
    (lambda (_%type201137%_) (##type? _%type201137%_)))
  (define __type-opaque?
    (lambda (_%type201086%_)
      (let ((_%type201095%_ _%type201086%_))
        (##fx= (##fxand (##type-flags _%type201095%_) type-flag-opaque)
               type-flag-opaque))))
  (define type-opaque?
    (lambda (_%type201034%_)
      (if (##type? _%type201034%_)
          (let ((_%type201044%_ _%type201034%_))
            (__type-opaque? _%type201044%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/mop.ss\"@193.21-193.25"
               '##type?
               _%type201034%_))
            '#!void))))
  (define __class-type-opaque?
    (lambda (_%klass201013%_)
      (let ((_%klass201022%_ _%klass201013%_))
        (##fx= (##fxand (##type-flags _%klass201022%_) type-flag-opaque)
               type-flag-opaque))))
  (define class-type-opaque?
    (lambda (_%klass200989%_)
      (let ((_%klass201001%_
             (let ((_%val200998%_ _%klass200989%_))
               (if (##structure-instance-of? _%val200998%_ 'class)
                   _%val200998%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@195.27-195.32"
                        '(class-type? val)
                        _%val200998%_))
                     '#!void)))))
        (__class-type-opaque? _%klass201001%_))))
  (define @contract-type-extensible?-type-1
    (lambda (_%type200987%_) (##type? _%type200987%_)))
  (define __type-extensible?
    (lambda (_%type200936%_)
      (let ((_%type200945%_ _%type200936%_))
        (##fx= (##fxand (##type-flags _%type200945%_) type-flag-extensible)
               type-flag-extensible))))
  (define type-extensible?
    (lambda (_%type200884%_)
      (if (##type? _%type200884%_)
          (let ((_%type200894%_ _%type200884%_))
            (__type-extensible? _%type200894%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/mop.ss\"@197.25-197.29"
               '##type?
               _%type200884%_))
            '#!void))))
  (define __class-type-final?
    (lambda (_%type200863%_)
      (let ((_%type200872%_ _%type200863%_))
        (##fx= (##fxand (##type-flags _%type200872%_) type-flag-extensible)
               '0))))
  (define class-type-final?
    (lambda (_%type200839%_)
      (let ((_%type200851%_
             (let ((_%val200848%_ _%type200839%_))
               (if (##structure-instance-of? _%val200848%_ 'class)
                   _%val200848%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@199.26-199.30"
                        '(class-type? val)
                        _%val200848%_))
                     '#!void)))))
        (__class-type-final? _%type200851%_))))
  (define __class-type-abstract?
    (lambda (_%klass200818%_)
      (let ((_%klass200827%_ _%klass200818%_))
        (##fx= (##fxand (##type-flags _%klass200827%_) type-flag-concrete)
               '0))))
  (define class-type-abstract?
    (lambda (_%klass200794%_)
      (let ((_%klass200806%_
             (let ((_%val200803%_ _%klass200794%_))
               (if (##structure-instance-of? _%val200803%_ 'class)
                   _%val200803%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@201.35-201.40"
                        '(class-type? val)
                        _%val200803%_))
                     '#!void)))))
        (__class-type-abstract? _%klass200806%_))))
  (define __class-type-struct?
    (lambda (_%klass200773%_)
      (let ((_%klass200782%_ _%klass200773%_))
        (##fx= (##fxand (##type-flags _%klass200782%_) class-type-flag-struct)
               class-type-flag-struct))))
  (define class-type-struct?
    (lambda (_%klass200749%_)
      (let ((_%klass200761%_
             (let ((_%val200758%_ _%klass200749%_))
               (if (##structure-instance-of? _%val200758%_ 'class)
                   _%val200758%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@203.27-203.32"
                        '(class-type? val)
                        _%val200758%_))
                     '#!void)))))
        (__class-type-struct? _%klass200761%_))))
  (define __class-type-sealed?
    (lambda (_%klass200728%_)
      (let ((_%klass200737%_ _%klass200728%_))
        (##fx= (##fxand (##type-flags _%klass200737%_) class-type-flag-sealed)
               class-type-flag-sealed))))
  (define class-type-sealed?
    (lambda (_%klass200704%_)
      (let ((_%klass200716%_
             (let ((_%val200713%_ _%klass200704%_))
               (if (##structure-instance-of? _%val200713%_ 'class)
                   _%val200713%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@205.27-205.32"
                        '(class-type? val)
                        _%val200713%_))
                     '#!void)))))
        (__class-type-sealed? _%klass200716%_))))
  (define __class-type-metaclass?
    (lambda (_%klass200683%_)
      (let ((_%klass200692%_ _%klass200683%_))
        (##fx= (##fxand (##type-flags _%klass200692%_)
                        class-type-flag-metaclass)
               class-type-flag-metaclass))))
  (define class-type-metaclass?
    (lambda (_%klass200659%_)
      (let ((_%klass200671%_
             (let ((_%val200668%_ _%klass200659%_))
               (if (##structure-instance-of? _%val200668%_ 'class)
                   _%val200668%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@207.30-207.35"
                        '(class-type? val)
                        _%val200668%_))
                     '#!void)))))
        (__class-type-metaclass? _%klass200671%_))))
  (define __class-type-system?
    (lambda (_%klass200638%_)
      (let ((_%klass200647%_ _%klass200638%_))
        (##fx= (##fxand (##type-flags _%klass200647%_) class-type-flag-system)
               class-type-flag-system))))
  (define class-type-system?
    (lambda (_%klass200614%_)
      (let ((_%klass200626%_
             (let ((_%val200623%_ _%klass200614%_))
               (if (##structure-instance-of? _%val200623%_ 'class)
                   _%val200623%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@209.27-209.32"
                        '(class-type? val)
                        _%val200623%_))
                     '#!void)))))
        (__class-type-system? _%klass200626%_))))
  (define __class-type-acyclic?
    (lambda (_%klass200593%_)
      (let ((_%klass200602%_ _%klass200593%_))
        (##fx= (##fxand (##type-flags _%klass200602%_) class-type-flag-acyclic)
               class-type-flag-acyclic))))
  (define class-type-acyclic?
    (lambda (_%klass200569%_)
      (let ((_%klass200581%_
             (let ((_%val200578%_ _%klass200569%_))
               (if (##structure-instance-of? _%val200578%_ 'class)
                   _%val200578%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@211.28-211.33"
                        '(class-type? val)
                        _%val200578%_))
                     '#!void)))))
        (__class-type-acyclic? _%klass200581%_))))
  (define make-class-type-descriptor
    (lambda (_%type-id200324%_
             _%type-name200325%_
             _%type-super200326%_
             _%precedence-list200327%_
             _%slot-vector200328%_
             _%properties200329%_
             _%constructor200330%_
             _%slot-table200331%_
             _%methods200332%_)
      (letrec ((_%make-props!200335%_
                (lambda (_%key200494%_ _%transparent?200495%_)
                  (letrec* ((_%ht200497%_
                             (let ()
                               (##fast-call make-symbolic-table__% '#f '0)))
                            (_%put-slots!200500%_
                             (lambda (_%ht200562%_ _%slots200563%_)
                               (for-each
                                (lambda (_%$%g200564200566%_)
                                  (let ()
                                    (##fast-call
                                     symbolic-table-set!
                                     _%ht200562%_
                                     _%$%g200564200566%_
                                     '#t)))
                                _%slots200563%_)))
                            (_%put-all-new-slots!200501%_
                             (lambda (_%ht200532%_)
                               (let ((_%first200534%_
                                      (if (##structure-instance-of?
                                           _%type-super200326%_
                                           'class)
                                          (##vector-length
                                           (##unchecked-structure-ref
                                            _%type-super200326%_
                                            '7
                                            '#f
                                            '#f))
                                          '1)))
                                 (let _%lp200536%_ ((_%i200538%_
                                                     _%first200534%_))
                                   (let ((_%i200550%_ _%i200538%_))
                                     (if (##fx< _%i200550%_
                                                (##vector-length
                                                 _%slot-vector200328%_))
                                         (begin
                                           (let ((__tmp202881
                                                  (##vector-ref
                                                   _%slot-vector200328%_
                                                   _%i200550%_)))
                                             (##fast-call
                                              symbolic-table-set!
                                              _%ht200532%_
                                              __tmp202881
                                              '#t))
                                           (let ((__tmp202882
                                                  (##fx+ _%i200550%_ '1)))
                                             (declare (not safe))
                                             (_%lp200536%_ __tmp202882)))
                                         '#!void))))))
                            (_%put-alist!200502%_
                             (lambda (_%ht200523%_
                                      _%key200524%_
                                      _%alist200525%_)
                               (let ((_%$e200527%_
                                      (let ()
                                        (##fast-call
                                         agetq__case1
                                         _%key200524%_
                                         _%alist200525%_
                                         _%transparent?200495%_))))
                                 (if _%$e200527%_
                                     (let ((_%v200530%_ _%$e200527%_))
                                       (if (eq? _%v200530%_ '#t)
                                           (let ()
                                             (declare (not safe))
                                             (_%put-all-new-slots!200501%_
                                              _%ht200523%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%put-slots!200500%_
                                              _%ht200523%_
                                              _%v200530%_))))
                                     '#!void)))))
                    (let ()
                      (declare (not safe))
                      (_%put-alist!200502%_
                       _%ht200497%_
                       _%key200494%_
                       _%properties200329%_))
                    (for-each
                     (lambda (_%mixin200504%_)
                       (let ((_%alist200506%_
                              (##structure-ref
                               _%mixin200504%_
                               '9
                               class::t
                               '#f)))
                         (if (eq? '#t
                                  (let ()
                                    (##fast-call
                                     agetq__case1
                                     _%key200494%_
                                     _%alist200506%_
                                     _%transparent?200495%_)))
                             (let ((__tmp202883
                                    (let* ((_%klass200508%_ _%mixin200504%_)
                                           (_%klass200515%_
                                            (let ((_%val200512%_
                                                   _%klass200508%_))
                                              (if (##structure-instance-of?
                                                   _%val200512%_
                                                   'class)
                                                  _%val200512%_
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (__raise-contract-violation
                                                       'gerbil/runtime/mop
                                                       '(class-type? val)
                                                       _%val200512%_))
                                                    '#!void)))))
                                      (__class-type-slot-list
                                       _%klass200515%_))))
                               (declare (not safe))
                               (_%put-slots!200500%_ _%ht200497%_ __tmp202883))
                             (let ()
                               (declare (not safe))
                               (_%put-alist!200502%_
                                _%ht200497%_
                                _%key200494%_
                                _%alist200506%_)))))
                     _%precedence-list200327%_)
                    _%ht200497%_)))
               (_%all-slots-property?200336%_
                (lambda (_%key200489%_ _%transparent?200490%_)
                  (let ((_%entry200492%_
                         (assq _%key200489%_ _%properties200329%_)))
                    (if _%entry200492%_
                        (eq? (##cdr _%entry200492%_) '#t)
                        _%transparent?200490%_)))))
        (let* ((_%transparent?200353%_
                (let ((__tmp202884
                       (if _%type-super200326%_
                           (not (let ((_%type200338%_ _%type-super200326%_))
                                  (if (##type? _%type200338%_)
                                      (let ((_%type200343%_ _%type200338%_))
                                        (__type-opaque? _%type200343%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (__raise-contract-violation
                                           'gerbil/runtime/mop
                                           '##type?
                                           _%type200338%_))
                                        '#!void))))
                           '#t)))
                  (##fast-call
                   agetq__case1
                   'transparent:
                   _%properties200329%_
                   __tmp202884)))
               (_%all-slots-printable?200355%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?200336%_
                   'print:
                   _%transparent?200353%_)))
               (_%printable200357%_
                (if _%all-slots-printable?200355%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!200335%_ 'print: _%transparent?200353%_))))
               (_%all-slots-equalable?200359%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?200336%_
                   'equal:
                   _%transparent?200353%_)))
               (_%equalable200361%_
                (if _%all-slots-equalable?200359%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!200335%_ 'equal: _%transparent?200353%_))))
               (_%first-new-field200363%_
                (if (##structure-instance-of? _%type-super200326%_ 'class)
                    (##vector-length
                     (##unchecked-structure-ref
                      _%type-super200326%_
                      '7
                      '#f
                      '#f))
                    '1))
               (_%field-info-length200365%_
                (##fx* '3
                       (##fx- (##vector-length _%slot-vector200328%_)
                              _%first-new-field200363%_)))
               (_%field-info200367%_
                (##make-vector _%field-info-length200365%_ '#f))
               (_%_200416%_
                (let _%loop200369%_ ((_%i200371%_ _%first-new-field200363%_)
                                     (_%j200372%_ '0))
                  (let* ((_%i200390%_ _%i200371%_) (_%j200395%_ _%j200372%_))
                    (if (##fx< _%j200395%_ _%field-info-length200365%_)
                        (let* ((_%slot200405%_
                                (##vector-ref
                                 _%slot-vector200328%_
                                 _%i200390%_))
                               (_%flags200413%_
                                (##fxior (if (or _%all-slots-printable?200355%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%printable200357%_
                                                    _%slot200405%_
                                                    '#f)))
                                             '0
                                             '1)
                                         (if (or _%all-slots-equalable?200359%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%equalable200361%_
                                                    _%slot200405%_
                                                    '#f)))
                                             '0
                                             '4))))
                          (vector-set!
                           _%field-info200367%_
                           _%j200395%_
                           _%slot200405%_)
                          (vector-set!
                           _%field-info200367%_
                           (##fx+ _%j200395%_ '1)
                           _%flags200413%_)
                          (let ((__tmp202886 (##fx+ _%i200390%_ '1))
                                (__tmp202885 (##fx+ _%j200395%_ '3)))
                            (declare (not safe))
                            (_%loop200369%_ __tmp202886 __tmp202885)))
                        '#!void))))
               (_%struct?200418%_
                (let () (##fast-call agetq__0 'struct: _%properties200329%_)))
               (_%final?200420%_
                (let () (##fast-call agetq__0 'final: _%properties200329%_)))
               (_%metaclass200427%_
                (let ((_%$%metaclass200421200423%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'metaclass:
                          _%properties200329%_))))
                  (if _%$%metaclass200421200423%_
                      (let ((_%metaclass200425%_ _%$%metaclass200421200423%_))
                        (if (##structure-instance-of?
                             _%metaclass200425%_
                             'class)
                            '#!void
                            (error '"metaclass is not a class type"
                                   'class:
                                   _%type-id200324%_
                                   'metaclass:
                                   _%metaclass200425%_))
                        _%metaclass200425%_)
                      '#f)))
               (_%system?200429%_
                (let () (##fast-call agetq__0 'system: _%properties200329%_)))
               (_%opaque?200464%_
                (let ((_%$e200435%_
                       (let ((_%eq-entry200431%_
                              (assq 'equal: _%properties200329%_)))
                         (if _%eq-entry200431%_
                             (not (##cdr _%eq-entry200431%_))
                             (let ((_%tr-entry200433%_
                                    (assq 'transparent: _%properties200329%_)))
                               (if _%tr-entry200433%_
                                   (not (##cdr _%tr-entry200433%_))
                                   '#f))))))
                  (if _%$e200435%_
                      _%$e200435%_
                      (let* ((_%f200455%_ type-opaque?)
                             (_%lst200458%_
                              (let ()
                                (##fast-call
                                 agetq__case1
                                 'direct-supers:
                                 _%properties200329%_
                                 '()))))
                        (##fast-call
                         __ormap__case0
                         _%f200455%_
                         _%lst200458%_)))))
               (_%acyclic?200466%_
                (let () (##fast-call agetq__0 'acyclic: _%properties200329%_)))
               (_%type-flags200471%_
                (##fxior type-flag-id
                         (if (or _%system?200429%_
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    'abstract:
                                    _%properties200329%_)))
                             '0
                             type-flag-concrete)
                         (if _%final?200420%_ '0 type-flag-extensible)
                         (if _%opaque?200464%_ type-flag-opaque '0)
                         (if _%struct?200418%_ class-type-flag-struct '0)
                         (if _%metaclass200427%_ class-type-flag-metaclass '0)
                         (if _%system?200429%_ class-type-flag-system '0)
                         (if _%acyclic?200466%_ class-type-flag-acyclic '0)))
               (_%precedence-list200479%_
                (let ((_%$e200473%_ (memq t::t _%precedence-list200327%_)))
                  (if _%$e200473%_
                      (let ((_%tail200476%_ _%$e200473%_))
                        (if (null? (cdr _%tail200476%_))
                            _%precedence-list200327%_
                            (error '"BUG: t::t is not last in the precedence list"
                                   'precedence-list:
                                   _%precedence-list200327%_)))
                      (append _%precedence-list200327%_ (cons t::t '())))))
               (_%klass200484%_
                (if _%metaclass200427%_
                    (let ((_%val200481%_
                           (make-instance
                            _%metaclass200427%_
                            _%type-id200324%_
                            _%type-name200325%_
                            _%type-flags200471%_
                            _%type-super200326%_
                            _%field-info200367%_
                            _%precedence-list200479%_
                            _%slot-vector200328%_
                            _%slot-table200331%_
                            _%properties200329%_
                            _%constructor200330%_
                            _%methods200332%_
                            '#f
                            '#f
                            '#f)))
                      (if (##structure-instance-of? _%val200481%_ 'class)
                          _%val200481%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               '"\"gerbil/runtime/mop.ss\"@332.16-335.40"
                               '(class-type? val)
                               _%val200481%_))
                            '#!void)))
                    (##structure
                     class::t
                     _%type-id200324%_
                     _%type-name200325%_
                     _%type-flags200471%_
                     _%type-super200326%_
                     _%field-info200367%_
                     _%precedence-list200479%_
                     _%slot-vector200328%_
                     _%slot-table200331%_
                     _%properties200329%_
                     _%constructor200330%_
                     _%methods200332%_
                     '#f
                     '#f
                     '#f))))
          (for-each
           (lambda (_%super200487%_)
             (__register-subclass! _%super200487%_ _%klass200484%_))
           (let ()
             (##fast-call
              agetq__case1
              'direct-supers:
              _%properties200329%_
              '())))
          _%klass200484%_))))
  (define __register-subclass!
    (lambda (_%parent200291%_ _%klass200292%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again200296%_ ((_%spin200299%_ '0))
          (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0) '0)
              (##vector-set! __class-type-properties-lock '1 (current-thread))
              (if (##fx< _%spin200299%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp202887 (##fx+ _%spin200299%_ '1)))
                      (declare (not safe))
                      (_%again200296%_ __tmp202887)))
                  (let ((_%owner200305%_
                         (##vector-ref __class-type-properties-lock '1)))
                    (if (eq? _%owner200305%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner200305%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again200296%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r200319%_
             (let* ((_%props200311%_
                     (##unchecked-structure-ref _%parent200291%_ '9 '#f '#f))
                    (_%$e200313%_ (assq 'subclasses: _%props200311%_)))
               (if _%$e200313%_
                   (let ((_%entry200316%_ _%$e200313%_))
                     (##set-cdr!
                      _%entry200316%_
                      (cons _%klass200292%_ (##cdr _%entry200316%_))))
                   (##unchecked-structure-set!
                    _%parent200291%_
                    (cons (cons 'subclasses: (cons _%klass200292%_ '()))
                          _%props200311%_)
                    '9
                    '#f
                    '#f)))))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __class-type-properties-lock '1 '#f)
            (##vector-cas! __class-type-properties-lock '0 '0 '1)))
        _%$r200319%_)))
  (define class-type-id
    (lambda (_%klass200289%_)
      (##structure-ref _%klass200289%_ '1 class::t 'id)))
  (define &class-type-id
    (lambda (_%klass200287%_)
      (##unchecked-structure-ref _%klass200287%_ '1 class::t 'id)))
  (define class-type-id-set!
    (lambda (_%klass200284%_ _%val200285%_)
      (##structure-set! _%klass200284%_ _%val200285%_ '1 class::t 'id)))
  (define &class-type-id-set!
    (lambda (_%klass200279%_ _%val200281%_)
      (##unchecked-structure-set!
       _%klass200279%_
       _%val200281%_
       '1
       class::t
       'id)))
  (define class-type-name
    (lambda (_%klass200277%_)
      (##structure-ref _%klass200277%_ '2 class::t 'name)))
  (define &class-type-name
    (lambda (_%klass200275%_)
      (##unchecked-structure-ref _%klass200275%_ '2 class::t 'name)))
  (define class-type-name-set!
    (lambda (_%klass200272%_ _%val200273%_)
      (##structure-set! _%klass200272%_ _%val200273%_ '2 class::t 'name)))
  (define &class-type-name-set!
    (lambda (_%klass200267%_ _%val200269%_)
      (##unchecked-structure-set!
       _%klass200267%_
       _%val200269%_
       '2
       class::t
       'name)))
  (define class-type-flags
    (lambda (_%klass200265%_)
      (##structure-ref _%klass200265%_ '3 class::t 'flags)))
  (define &class-type-flags
    (lambda (_%klass200263%_)
      (##unchecked-structure-ref _%klass200263%_ '3 class::t 'flags)))
  (define class-type-flags-set!
    (lambda (_%klass200260%_ _%val200261%_)
      (##structure-set! _%klass200260%_ _%val200261%_ '3 class::t 'flags)))
  (define &class-type-flags-set!
    (lambda (_%klass200255%_ _%val200257%_)
      (##unchecked-structure-set!
       _%klass200255%_
       _%val200257%_
       '3
       class::t
       'flags)))
  (define class-type-super
    (lambda (_%klass200253%_)
      (##structure-ref _%klass200253%_ '4 class::t 'super)))
  (define &class-type-super
    (lambda (_%klass200251%_)
      (##unchecked-structure-ref _%klass200251%_ '4 class::t 'super)))
  (define class-type-super-set!
    (lambda (_%klass200248%_ _%val200249%_)
      (##structure-set! _%klass200248%_ _%val200249%_ '4 class::t 'super)))
  (define &class-type-super-set!
    (lambda (_%klass200243%_ _%val200245%_)
      (##unchecked-structure-set!
       _%klass200243%_
       _%val200245%_
       '4
       class::t
       'super)))
  (define class-type-fields
    (lambda (_%klass200241%_)
      (##structure-ref _%klass200241%_ '5 class::t 'fields)))
  (define &class-type-fields
    (lambda (_%klass200239%_)
      (##unchecked-structure-ref _%klass200239%_ '5 class::t 'fields)))
  (define class-type-fields-set!
    (lambda (_%klass200236%_ _%val200237%_)
      (##structure-set! _%klass200236%_ _%val200237%_ '5 class::t 'fields)))
  (define &class-type-fields-set!
    (lambda (_%klass200231%_ _%val200233%_)
      (##unchecked-structure-set!
       _%klass200231%_
       _%val200233%_
       '5
       class::t
       'fields)))
  (define class-type-precedence-list
    (lambda (_%klass200229%_)
      (##structure-ref _%klass200229%_ '6 class::t 'precedence-list)))
  (define &class-type-precedence-list
    (lambda (_%klass200227%_)
      (##unchecked-structure-ref
       _%klass200227%_
       '6
       class::t
       'precedence-list)))
  (define class-type-precedence-list-set!
    (lambda (_%klass200224%_ _%val200225%_)
      (##structure-set!
       _%klass200224%_
       _%val200225%_
       '6
       class::t
       'precedence-list)))
  (define &class-type-precedence-list-set!
    (lambda (_%klass200219%_ _%val200221%_)
      (##unchecked-structure-set!
       _%klass200219%_
       _%val200221%_
       '6
       class::t
       'precedence-list)))
  (define class-type-slot-vector
    (lambda (_%klass200217%_)
      (##structure-ref _%klass200217%_ '7 class::t 'slot-vector)))
  (define &class-type-slot-vector
    (lambda (_%klass200215%_)
      (##unchecked-structure-ref _%klass200215%_ '7 class::t 'slot-vector)))
  (define class-type-slot-vector-set!
    (lambda (_%klass200212%_ _%val200213%_)
      (##structure-set!
       _%klass200212%_
       _%val200213%_
       '7
       class::t
       'slot-vector)))
  (define &class-type-slot-vector-set!
    (lambda (_%klass200207%_ _%val200209%_)
      (##unchecked-structure-set!
       _%klass200207%_
       _%val200209%_
       '7
       class::t
       'slot-vector)))
  (define class-type-slot-table
    (lambda (_%klass200205%_)
      (##structure-ref _%klass200205%_ '8 class::t 'slot-table)))
  (define &class-type-slot-table
    (lambda (_%klass200203%_)
      (##unchecked-structure-ref _%klass200203%_ '8 class::t 'slot-table)))
  (define class-type-slot-table-set!
    (lambda (_%klass200200%_ _%val200201%_)
      (##structure-set!
       _%klass200200%_
       _%val200201%_
       '8
       class::t
       'slot-table)))
  (define &class-type-slot-table-set!
    (lambda (_%klass200195%_ _%val200197%_)
      (##unchecked-structure-set!
       _%klass200195%_
       _%val200197%_
       '8
       class::t
       'slot-table)))
  (define class-type-properties
    (lambda (_%klass200193%_)
      (##structure-ref _%klass200193%_ '9 class::t 'properties)))
  (define &class-type-properties
    (lambda (_%klass200191%_)
      (##unchecked-structure-ref _%klass200191%_ '9 class::t 'properties)))
  (define class-type-properties-set!
    (lambda (_%klass200188%_ _%val200189%_)
      (##structure-set!
       _%klass200188%_
       _%val200189%_
       '9
       class::t
       'properties)))
  (define &class-type-properties-set!
    (lambda (_%klass200183%_ _%val200185%_)
      (##unchecked-structure-set!
       _%klass200183%_
       _%val200185%_
       '9
       class::t
       'properties)))
  (define class-type-constructor
    (lambda (_%klass200181%_)
      (##structure-ref _%klass200181%_ '10 class::t 'constructor)))
  (define &class-type-constructor
    (lambda (_%klass200179%_)
      (##unchecked-structure-ref _%klass200179%_ '10 class::t 'constructor)))
  (define class-type-constructor-set!
    (lambda (_%klass200176%_ _%val200177%_)
      (##structure-set!
       _%klass200176%_
       _%val200177%_
       '10
       class::t
       'constructor)))
  (define &class-type-constructor-set!
    (lambda (_%klass200171%_ _%val200173%_)
      (##unchecked-structure-set!
       _%klass200171%_
       _%val200173%_
       '10
       class::t
       'constructor)))
  (define class-type-methods
    (lambda (_%klass200169%_)
      (##structure-ref _%klass200169%_ '11 class::t 'methods)))
  (define &class-type-methods
    (lambda (_%klass200167%_)
      (##unchecked-structure-ref _%klass200167%_ '11 class::t 'methods)))
  (define class-type-methods-set!
    (lambda (_%klass200164%_ _%val200165%_)
      (##structure-set! _%klass200164%_ _%val200165%_ '11 class::t 'methods)))
  (define &class-type-methods-set!
    (lambda (_%klass200159%_ _%val200161%_)
      (##unchecked-structure-set!
       _%klass200159%_
       _%val200161%_
       '11
       class::t
       'methods)))
  (define class-type-specializer
    (lambda (_%klass200157%_)
      (##structure-ref _%klass200157%_ '12 class::t 'specializer)))
  (define &class-type-specializer
    (lambda (_%klass200155%_)
      (##unchecked-structure-ref _%klass200155%_ '12 class::t 'specializer)))
  (define class-type-specializer-set!
    (lambda (_%klass200152%_ _%val200153%_)
      (##structure-set!
       _%klass200152%_
       _%val200153%_
       '12
       class::t
       'specializer)))
  (define &class-type-specializer-set!
    (lambda (_%klass200147%_ _%val200149%_)
      (##unchecked-structure-set!
       _%klass200147%_
       _%val200149%_
       '12
       class::t
       'specializer)))
  (define class-type-interface
    (lambda (_%klass200145%_)
      (##structure-ref _%klass200145%_ '13 class::t 'interface)))
  (define &class-type-interface
    (lambda (_%klass200143%_)
      (##unchecked-structure-ref _%klass200143%_ '13 class::t 'interface)))
  (define class-type-interface-set!
    (lambda (_%klass200140%_ _%val200141%_)
      (##structure-set!
       _%klass200140%_
       _%val200141%_
       '13
       class::t
       'interface)))
  (define &class-type-interface-set!
    (lambda (_%klass200135%_ _%val200137%_)
      (##unchecked-structure-set!
       _%klass200135%_
       _%val200137%_
       '13
       class::t
       'interface)))
  (define class-type-initializer
    (lambda (_%klass200133%_)
      (##structure-ref _%klass200133%_ '14 class::t 'initializer)))
  (define &class-type-initializer
    (lambda (_%klass200131%_)
      (##unchecked-structure-ref _%klass200131%_ '14 class::t 'initializer)))
  (define class-type-initializer-set!
    (lambda (_%klass200128%_ _%val200129%_)
      (##structure-set!
       _%klass200128%_
       _%val200129%_
       '14
       class::t
       'initializer)))
  (define &class-type-initializer-set!
    (lambda (_%klass200123%_ _%val200125%_)
      (##unchecked-structure-set!
       _%klass200123%_
       _%val200125%_
       '14
       class::t
       'initializer)))
  (define type-field-list
    (lambda (_%type200003%_)
      (letrec ((_%__fields->list200010%_
                (lambda (_%fields200073%_)
                  (let* ((_%fields200082%_ _%fields200073%_)
                         (_%fields-len200094%_
                          (##vector-length _%fields200082%_)))
                    (let _%loop200096%_ ((_%i200098%_ '0) (_%r200099%_ '()))
                      (let ((_%i200111%_ _%i200098%_))
                        (if (##fx< _%i200111%_ _%fields-len200094%_)
                            (let ((__tmp202889 (##fx+ _%i200111%_ '3))
                                  (__tmp202888
                                   (cons (vector-ref
                                          _%fields200082%_
                                          _%i200111%_)
                                         _%r200099%_)))
                              (declare (not safe))
                              (_%loop200096%_ __tmp202889 __tmp202888))
                            (reverse! _%r200099%_)))))))
               (_%fields->list200011%_
                (lambda (_%fields200052%_)
                  (let ((_%fields200061%_ _%fields200052%_))
                    (declare (not safe))
                    (_%__fields->list200010%_ _%fields200061%_)))))
        (let _%loop200013%_ ((_%type200015%_ _%type200003%_))
          (if (##type? _%type200015%_)
              (if (eq? _%type200015%_ ##type-type)
                  '()
                  (let ((_%$e200019%_ (##type-super _%type200015%_)))
                    (if _%$e200019%_
                        (let ((_%super200022%_ _%$e200019%_))
                          (append (let ()
                                    (declare (not safe))
                                    (_%loop200013%_ _%super200022%_))
                                  (let* ((_%fields200024%_
                                          (##type-fields _%type200015%_))
                                         (_%fields200028%_ _%fields200024%_))
                                    (declare (not safe))
                                    (_%__fields->list200010%_
                                     _%fields200028%_))))
                        (let* ((_%fields200040%_
                                (##type-fields _%type200015%_))
                               (_%fields200044%_ _%fields200040%_))
                          (declare (not safe))
                          (_%__fields->list200010%_ _%fields200044%_)))))
              '())))))
  (define __class-type-field-list
    (lambda (_%klass199958%_)
      (let ((_%klass199967%_ _%klass199958%_))
        (letrec ((_%get-fields!199979%_
                  (lambda (_%klass199994%_ _%type199995%_)
                    (let ((_%fields199997%_ (type-field-list _%type199995%_)))
                      (##structure-set!
                       _%klass199994%_
                       (cons (cons 'fields: _%fields199997%_)
                             (##structure-ref _%klass199994%_ '9 class::t '#f))
                       '9
                       class::t
                       '#f)
                      _%fields199997%_))))
          (let* ((_%props199981%_
                  (##unchecked-structure-ref _%klass199967%_ '9 '#f '#f))
                 (_%$e199983%_
                  (let () (##fast-call agetq__0 'fields: _%props199981%_))))
            (if _%$e199983%_
                _%$e199983%_
                (let ((_%$e199986%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props199981%_))))
                  (if _%$e199986%_
                      (let ()
                        (declare (not safe))
                        (_%get-fields!199979%_ _%klass199967%_ _%$e199986%_))
                      (let ()
                        (declare (not safe))
                        (_%get-fields!199979%_
                         _%klass199967%_
                         _%klass199967%_))))))))))
  (define class-type-field-list
    (lambda (_%klass199934%_)
      (let ((_%klass199946%_
             (let ((_%val199943%_ _%klass199934%_))
               (if (##structure-instance-of? _%val199943%_ 'class)
                   _%val199943%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@429.30-429.35"
                        '(class-type? val)
                        _%val199943%_))
                     '#!void)))))
        (__class-type-field-list _%klass199946%_))))
  (define __class-type-slot-list
    (lambda (_%klass199913%_)
      (let ((_%klass199922%_ _%klass199913%_))
        (vector->list
         (##unchecked-structure-ref _%klass199922%_ '7 '#f '#f)
         '1))))
  (define class-type-slot-list
    (lambda (_%klass199889%_)
      (let ((_%klass199901%_
             (let ((_%val199898%_ _%klass199889%_))
               (if (##structure-instance-of? _%val199898%_ 'class)
                   _%val199898%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@445.29-445.34"
                        '(class-type? val)
                        _%val199898%_))
                     '#!void)))))
        (__class-type-slot-list _%klass199901%_))))
  (define __class-type-field-count
    (lambda (_%klass199868%_)
      (let ((_%klass199877%_ _%klass199868%_))
        (##fx- (##vector-length
                (##unchecked-structure-ref _%klass199877%_ '7 '#f '#f))
               '1))))
  (define class-type-field-count
    (lambda (_%klass199844%_)
      (let ((_%klass199856%_
             (let ((_%val199853%_ _%klass199844%_))
               (if (##structure-instance-of? _%val199853%_ 'class)
                   _%val199853%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@448.31-448.36"
                        '(class-type? val)
                        _%val199853%_))
                     '#!void)))))
        (__class-type-field-count _%klass199856%_))))
  (define __class-type-seal!
    (lambda (_%klass199801%_)
      (let ((_%klass199810%_ _%klass199801%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again199824%_ ((_%spin199827%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin199827%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202890 (##fx+ _%spin199827%_ '1)))
                        (declare (not safe))
                        (_%again199824%_ __tmp202890)))
                    (let ((_%owner199833%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner199833%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner199833%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again199824%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r199839%_
               (begin
                 (##unchecked-structure-set!
                  _%klass199810%_
                  (##fxior class-type-flag-sealed
                           (##type-flags _%klass199810%_))
                  '3
                  class::t
                  class-type-seal!)
                 (##unchecked-structure-set!
                  _%klass199810%_
                  '#f
                  '14
                  '#f
                  '#f))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r199839%_)
        '#!void)))
  (define class-type-seal!
    (lambda (_%klass199777%_)
      (let ((_%klass199789%_
             (let ((_%val199786%_ _%klass199777%_))
               (if (##structure-instance-of? _%val199786%_ 'class)
                   _%val199786%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@450.25-450.30"
                        '(class-type? val)
                        _%val199786%_))
                     '#!void)))))
        (__class-type-seal! _%klass199789%_))))
  (define __class-type-properties-lock (vector '0 '#f))
  (define __class-type-properties-put!
    (lambda (_%klass199727%_ _%key199728%_ _%val199729%_)
      (let* ((_%klass199738%_ _%klass199727%_) (_%key199743%_ _%key199728%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again199755%_ ((_%spin199758%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin199758%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202891 (##fx+ _%spin199758%_ '1)))
                        (declare (not safe))
                        (_%again199755%_ __tmp202891)))
                    (let ((_%owner199764%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner199764%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner199764%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again199755%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r199772%_
               (let ((_%props199770%_
                      (##unchecked-structure-ref _%klass199738%_ '9 '#f '#f)))
                 (if (assq _%key199743%_ _%props199770%_)
                     '#!void
                     (##unchecked-structure-set!
                      _%klass199738%_
                      (cons (cons _%key199743%_ _%val199729%_) _%props199770%_)
                      '9
                      '#f
                      '#f)))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r199772%_))))
  (define class-type-properties-put!
    (lambda (_%klass199695%_ _%key199696%_ _%val199697%_)
      (let* ((_%klass199709%_
              (let ((_%val199706%_ _%klass199695%_))
                (if (##structure-instance-of? _%val199706%_ 'class)
                    _%val199706%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@462.35-462.40"
                         '(class-type? val)
                         _%val199706%_))
                      '#!void))))
             (_%key199717%_
              (let ((_%val199714%_ _%key199696%_))
                (if (keyword? _%val199714%_)
                    _%val199714%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@462.52-462.55"
                         '(keyword? val)
                         _%val199714%_))
                      '#!void)))))
        (__class-type-properties-put!
         _%klass199709%_
         _%key199717%_
         _%val199697%_))))
  (define __class-type-printable-slots
    (lambda (_%klass199559%_)
      (let ((_%klass199568%_ _%klass199559%_))
        (letrec ((_%get-field-vector199580%_
                  (lambda (_%type199679%_)
                    (let _%loop199681%_ ((_%type199683%_ _%type199679%_))
                      (let* ((_%fields199685%_ (##type-fields _%type199683%_))
                             (_%$e199687%_ (##type-super _%type199683%_)))
                        (if _%$e199687%_
                            (let* ((_%super199690%_ _%$e199687%_)
                                   (_%super-fields199692%_
                                    (let ()
                                      (declare (not safe))
                                      (_%loop199681%_ _%super199690%_))))
                              (vector-append
                               _%super-fields199692%_
                               _%fields199685%_))
                            _%fields199685%_)))))
                 (_%get-printable-slot-alist199581%_
                  (lambda (_%type199633%_)
                    (let* ((_%fields199635%_
                            (let ()
                              (declare (not safe))
                              (_%get-field-vector199580%_ _%type199633%_)))
                           (_%count199637%_ (vector-length _%fields199635%_)))
                      (let _%loop199640%_ ((_%i199642%_ '0)
                                           (_%offset199643%_ '1)
                                           (_%r199644%_ '()))
                        (let* ((_%i199658%_ _%i199642%_)
                               (_%offset199663%_ _%offset199643%_))
                          (if (##fx< _%i199658%_ _%count199637%_)
                              (let ((_%slot-name199673%_
                                     (vector-ref _%fields199635%_ _%i199658%_))
                                    (_%slot-flags199674%_
                                     (vector-ref
                                      _%fields199635%_
                                      (##fx+ _%i199658%_ '1)))
                                    (_%next-i199675%_ (##fx+ _%i199658%_ '3)))
                                (if (##fx= (fxand _%slot-flags199674%_ '1) '0)
                                    (let ((__tmp202893
                                           (##fx+ _%offset199663%_ '1))
                                          (__tmp202892
                                           (cons (cons _%slot-name199673%_
                                                       _%offset199663%_)
                                                 _%r199644%_)))
                                      (declare (not safe))
                                      (_%loop199640%_
                                       _%next-i199675%_
                                       __tmp202893
                                       __tmp202892))
                                    (let ((__tmp202894
                                           (##fx+ _%offset199663%_ '1)))
                                      (declare (not safe))
                                      (_%loop199640%_
                                       _%next-i199675%_
                                       __tmp202894
                                       _%r199644%_))))
                              (reverse! _%r199644%_)))))))
                 (_%get-printable-slots!199582%_
                  (lambda (_%klass199597%_ _%type199598%_)
                    (let ((_%printable199600%_
                           (let ()
                             (declare (not safe))
                             (_%get-printable-slot-alist199581%_
                              _%type199598%_))))
                      (let* ((_%klass199602%_ _%klass199597%_)
                             (_%key199605%_ 'printable-slots:)
                             (_%val199608%_ _%printable199600%_)
                             (_%klass199615%_
                              (let ((_%val199612%_ _%klass199602%_))
                                (if (##structure-instance-of?
                                     _%val199612%_
                                     'class)
                                    _%val199612%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         'gerbil/runtime/mop
                                         '(class-type? val)
                                         _%val199612%_))
                                      '#!void))))
                             (_%key199629%_
                              (let ((_%val199626%_ _%key199605%_))
                                _%val199626%_)))
                        (__class-type-properties-put!
                         _%klass199615%_
                         _%key199629%_
                         _%val199608%_))
                      _%printable199600%_))))
          (let* ((_%props199584%_
                  (##unchecked-structure-ref _%klass199568%_ '9 '#f '#f))
                 (_%$e199586%_
                  (let ()
                    (##fast-call agetq__0 'printable-slots: _%props199584%_))))
            (if _%$e199586%_
                _%$e199586%_
                (let ((_%$e199589%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props199584%_))))
                  (if _%$e199589%_
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!199582%_
                         _%klass199568%_
                         _%$e199589%_))
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!199582%_
                         _%klass199568%_
                         _%klass199568%_))))))))))
  (define class-type-printable-slots
    (lambda (_%klass199535%_)
      (let ((_%klass199547%_
             (let ((_%val199544%_ _%klass199535%_))
               (if (##structure-instance-of? _%val199544%_ 'class)
                   _%val199544%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@471.35-471.40"
                        '(class-type? val)
                        _%val199544%_))
                     '#!void)))))
        (__class-type-printable-slots _%klass199547%_))))
  (define __substruct?
    (lambda (_%maybe-sub-struct199500%_ _%maybe-super-struct199501%_)
      (let* ((_%maybe-sub-struct199510%_ _%maybe-sub-struct199500%_)
             (_%maybe-super-struct199515%_ _%maybe-super-struct199501%_)
             (_%maybe-super-struct-id199525%_
              (##type-id _%maybe-super-struct199515%_)))
        (let _%lp199527%_ ((_%super-struct199529%_ _%maybe-sub-struct199510%_))
          (if _%super-struct199529%_
              (if (eq? _%maybe-super-struct-id199525%_
                       (##type-id _%super-struct199529%_))
                  '#t
                  (let ((__tmp202895 (##type-super _%super-struct199529%_)))
                    (declare (not safe))
                    (_%lp199527%_ __tmp202895)))
              '#f)))))
  (define substruct?
    (lambda (_%maybe-sub-struct199469%_ _%maybe-super-struct199470%_)
      (let* ((_%maybe-sub-struct199482%_
              (let ((_%val199479%_ _%maybe-sub-struct199469%_))
                (if (##structure-instance-of? _%val199479%_ 'class)
                    _%val199479%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@517.19-517.35"
                         '(class-type? val)
                         _%val199479%_))
                      '#!void))))
             (_%maybe-super-struct199490%_
              (let ((_%val199487%_ _%maybe-super-struct199470%_))
                (if (##structure-instance-of? _%val199487%_ 'class)
                    _%val199487%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@517.47-517.65"
                         '(class-type? val)
                         _%val199487%_))
                      '#!void)))))
        (__substruct?
         _%maybe-sub-struct199482%_
         _%maybe-super-struct199490%_))))
  (define base-struct/1
    (lambda (_%klass199449%_)
      (if (##structure-instance-of? _%klass199449%_ 'class)
          (if (let* ((_%klass199452%_ _%klass199449%_)
                     (_%klass199459%_
                      (let ((_%val199456%_ _%klass199452%_)) _%val199456%_)))
                (__class-type-struct? _%klass199459%_))
              _%klass199449%_
              (##type-super _%klass199449%_))
          (if _%klass199449%_
              (error '"not a class or false" _%klass199449%_)
              '#f))))
  (define base-struct/2
    (lambda (_%klass1199384%_ _%klass2199385%_)
      (let ((_%s1199387%_ (base-struct/1 _%klass1199384%_))
            (_%s2199388%_ (base-struct/1 _%klass2199385%_)))
        (if (or (not _%s1199387%_)
                (and _%s2199388%_
                     (let* ((_%maybe-sub-struct199393%_ _%s1199387%_)
                            (_%maybe-super-struct199396%_ _%s2199388%_)
                            (_%maybe-sub-struct199403%_
                             (let ((_%val199400%_ _%maybe-sub-struct199393%_))
                               (if (##structure-instance-of?
                                    _%val199400%_
                                    'class)
                                   _%val199400%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        'gerbil/runtime/mop
                                        '(class-type? val)
                                        _%val199400%_))
                                     '#!void))))
                            (_%maybe-super-struct199415%_
                             (let ((_%val199412%_
                                    _%maybe-super-struct199396%_))
                               (if (##structure-instance-of?
                                    _%val199412%_
                                    'class)
                                   _%val199412%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        'gerbil/runtime/mop
                                        '(class-type? val)
                                        _%val199412%_))
                                     '#!void)))))
                       (__substruct?
                        _%maybe-sub-struct199403%_
                        _%maybe-super-struct199415%_))))
            _%s2199388%_
            (if (or (not _%s2199388%_)
                    (and _%s1199387%_
                         (let* ((_%maybe-sub-struct199423%_ _%s2199388%_)
                                (_%maybe-super-struct199426%_ _%s1199387%_)
                                (_%maybe-sub-struct199433%_
                                 (let ((_%val199430%_
                                        _%maybe-sub-struct199423%_))
                                   (if (##structure-instance-of?
                                        _%val199430%_
                                        'class)
                                       _%val199430%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (__raise-contract-violation
                                            'gerbil/runtime/mop
                                            '(class-type? val)
                                            _%val199430%_))
                                         '#!void))))
                                (_%maybe-super-struct199443%_
                                 (let ((_%val199440%_
                                        _%maybe-super-struct199426%_))
                                   (if (##structure-instance-of?
                                        _%val199440%_
                                        'class)
                                       _%val199440%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (__raise-contract-violation
                                            'gerbil/runtime/mop
                                            '(class-type? val)
                                            _%val199440%_))
                                         '#!void)))))
                           (__substruct?
                            _%maybe-sub-struct199433%_
                            _%maybe-super-struct199443%_))))
                _%s1199387%_
                (error '"bad mixin: incompatible struct bases"
                       _%klass1199384%_
                       _%klass2199385%_
                       _%s1199387%_
                       _%s2199388%_))))))
  (define base-struct/list
    (lambda (_%all-supers199239%_)
      (let* ((_%$%all-supers199240199265%_ _%all-supers199239%_)
             (_%$%E199245199269%_
              (lambda ()
                (error '"No clause matching"
                       _%$%all-supers199240199265%_
                       '([])
                       '([x])
                       '([x y])
                       '([x y ...]))
                '#!void)))
        (let ((_%$%K199263199381%_ (lambda () '#f))
              (_%$%K199260199367%_
               (lambda (_%x199365%_) (base-struct/1 _%x199365%_)))
              (_%$%K199255199344%_
               (lambda (_%y199341%_ _%x199342%_)
                 (base-struct/2 _%x199342%_ _%y199341%_)))
              (_%$%K199246199306%_
               (lambda (_%y199273%_ _%x199274%_)
                 (let* ((_%f199294%_ base-struct/2)
                        (_%iv199297%_ _%x199274%_)
                        (_%lst199300%_ _%y199273%_))
                   (##fast-call
                    __foldr__case0
                    _%f199294%_
                    _%iv199297%_
                    _%lst199300%_)))))
          (let* ((_%__match202723202724%_
                  (lambda (_%$%hd199247199309%_ _%$%tl199248199311%_)
                    (let ((_%x199314%_ _%$%hd199247199309%_))
                      (letrec ((_%$%splice-rest199250199316%_
                                (lambda (_%$%rest199254199323%_ _%y199325%_)
                                  (if (null? _%$%rest199254199323%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K199246199306%_
                                         _%y199325%_
                                         _%x199314%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E199245199269%_)))))
                               (_%$%splice-try199252199318%_
                                (lambda (_%$%hd199253199327%_
                                         _%$%rest199254199329%_
                                         _%$%y199249199330%_)
                                  (let ((_%y199332%_ _%$%hd199253199327%_))
                                    (let ((__tmp202897
                                           (##cdr _%$%rest199254199329%_))
                                          (__tmp202896
                                           (cons _%y199332%_
                                                 _%$%y199249199330%_)))
                                      (declare (not safe))
                                      (_%$%splice-loop199251199320%_
                                       __tmp202897
                                       __tmp202896)))))
                               (_%$%splice-loop199251199320%_
                                (lambda (_%$%rest199254199334%_
                                         _%$%y199249199335%_)
                                  (if (pair? _%$%rest199254199334%_)
                                      (let ((__tmp202898
                                             (##car _%$%rest199254199334%_)))
                                        (declare (not safe))
                                        (_%$%splice-try199252199318%_
                                         __tmp202898
                                         _%$%rest199254199334%_
                                         _%$%y199249199335%_))
                                      (let ((__tmp202899
                                             (reverse _%$%y199249199335%_)))
                                        (declare (not safe))
                                        (_%$%splice-rest199250199316%_
                                         _%$%rest199254199334%_
                                         __tmp202899))))))
                        (let ()
                          (declare (not safe))
                          (_%$%splice-loop199251199320%_
                           _%$%tl199248199311%_
                           '()))))))
                 (_%$%try-match199242199377%_
                  (lambda ()
                    (if (pair? _%$%all-supers199240199265%_)
                        (let ((_%$%tl199262199372%_
                               (##cdr _%$%all-supers199240199265%_))
                              (_%$%hd199261199370%_
                               (##car _%$%all-supers199240199265%_)))
                          (if (null? _%$%tl199262199372%_)
                              (let ((_%x199375%_ _%$%hd199261199370%_))
                                (base-struct/1 _%x199375%_))
                              (if (pair? _%$%tl199262199372%_)
                                  (let ((_%$%tl199259199356%_
                                         (##cdr _%$%tl199262199372%_))
                                        (_%$%hd199258199354%_
                                         (##car _%$%tl199262199372%_)))
                                    (if (null? _%$%tl199259199356%_)
                                        (let ((_%x199352%_
                                               _%$%hd199261199370%_)
                                              (_%y199359%_
                                               _%$%hd199258199354%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K199255199344%_
                                             _%y199359%_
                                             _%x199352%_)))
                                        (_%__match202723202724%_
                                         _%$%hd199261199370%_
                                         _%$%tl199262199372%_)))
                                  (_%__match202723202724%_
                                   _%$%hd199261199370%_
                                   _%$%tl199262199372%_))))
                        (let () (declare (not safe)) (_%$%E199245199269%_))))))
            (if (null? _%$%all-supers199240199265%_)
                (let () (declare (not safe)) (_%$%K199263199381%_))
                (let ()
                  (declare (not safe))
                  (_%$%try-match199242199377%_))))))))
  (define base-struct
    (lambda _%all-supers199237%_ (base-struct/list _%all-supers199237%_)))
  (define find-super-constructor
    (lambda (_%super199188%_)
      (let _%lp199190%_ ((_%rest199192%_ _%super199188%_)
                         (_%constructor199193%_ '#f))
        (let* ((_%$%rest199194199202%_ _%rest199192%_)
               (_%$%else199196199210%_ (lambda () _%constructor199193%_))
               (_%$%K199198199225%_
                (lambda (_%rest199213%_ _%hd199214%_)
                  (let ((_%$e199216%_
                         (##unchecked-structure-ref _%hd199214%_ '10 '#f '#f)))
                    (if _%$e199216%_
                        (let ((_%xconstructor199219%_ _%$e199216%_))
                          (if (or (not _%constructor199193%_)
                                  (eq? _%constructor199193%_
                                       _%xconstructor199219%_))
                              (let ()
                                (declare (not safe))
                                (_%lp199190%_
                                 _%rest199213%_
                                 _%xconstructor199219%_))
                              (error '"conflicting implicit constructors"
                                     _%constructor199193%_
                                     _%xconstructor199219%_)))
                        (let ()
                          (declare (not safe))
                          (_%lp199190%_
                           _%rest199213%_
                           _%constructor199193%_)))))))
          (if (pair? _%$%rest199194199202%_)
              (let ((_%$%hd199199199228%_ (##car _%$%rest199194199202%_))
                    (_%$%tl199200199230%_ (##cdr _%$%rest199194199202%_)))
                (let* ((_%hd199233%_ _%$%hd199199199228%_)
                       (_%rest199235%_ _%$%tl199200199230%_))
                  (declare (not safe))
                  (_%$%K199198199225%_ _%rest199235%_ _%hd199233%_)))
              (let () (declare (not safe)) (_%$%else199196199210%_)))))))
  (define compute-class-slots
    (lambda (_%class-precedence-list199180%_ _%direct-slots199181%_)
      (let ((__tmp202901
             (lambda (_%mixin199183%_)
               (let ((__tmp202902
                      (##unchecked-structure-ref _%mixin199183%_ '9 '#f '#f)))
                 (##fast-call agetq__case1 'direct-slots: __tmp202902 '()))))
            (__tmp202900
             (lambda (_%slot-list199185%_ _%slot-table199186%_)
               (values (list->vector _%slot-list199185%_)
                       _%slot-table199186%_))))
        (##fast-call
         c4-compute-class-slots
         _%class-precedence-list199180%_
         _%direct-slots199181%_
         __tmp202901
         __tmp202900))))
  (define @contract-make-class-type-constructor-1
    (lambda (_%id199150%_
             _%name199151%_
             _%direct-supers199152%_
             _%direct-slots199153%_
             _%properties199154%_
             _%constructor199155%_)
      (let* ((_%id199157%_ _%id199150%_)
             (_%name199161%_ _%name199151%_)
             (_%direct-supers199164%_ _%direct-supers199152%_)
             (_%direct-slots199167%_ _%direct-slots199153%_)
             (_%properties199170%_ _%properties199154%_)
             (_%$e199177%_ (not _%constructor199155%_)))
        (if _%$e199177%_ _%$e199177%_ (symbol? _%constructor199155%_)))))
  (define __make-class-type
    (lambda (_%id198917%_
             _%name198918%_
             _%direct-supers198919%_
             _%direct-slots198920%_
             _%properties198921%_
             _%constructor198922%_)
      (let* ((_%id198931%_ _%id198917%_)
             (_%name198936%_ _%name198918%_)
             (_%direct-supers198939%_ _%direct-supers198919%_)
             (_%direct-slots198942%_ _%direct-slots198920%_)
             (_%properties198945%_ _%properties198921%_)
             (_%constructor198948%_ _%constructor198922%_))
        (let ((_%$e199005%_
               (let* ((_%pred198996%_ (lambda (_%$obj198993%_) (not '#t)))
                      (_%lst198999%_ _%direct-supers198939%_))
                 (##fast-call __find _%pred198996%_ _%lst198999%_))))
          (if _%$e199005%_
              (error '"Illegal super class; not a class descriptor"
                     _%$e199005%_)
              (let ((_%$e199025%_
                     (let* ((_%pred199016%_ __class-type-final?)
                            (_%lst199019%_ _%direct-supers198939%_))
                       (##fast-call __find _%pred199016%_ _%lst199019%_))))
                (if _%$e199025%_
                    (error '"Cannot extend final class" _%$e199025%_)
                    '#!void))))
        (let ((_g202903_ (compute-precedence-list _%direct-supers198939%_)))
          (begin
            #!void
            (let ((_%precedence-list199032%_ (##values-ref _g202903_ 0))
                  (_%struct-super199033%_ (##values-ref _g202903_ 1)))
              (let ((_g202904_
                     (compute-class-slots
                      _%precedence-list199032%_
                      _%direct-slots198942%_)))
                (begin
                  (let ((_g202905_
                         (if (##values? _g202904_)
                             (##values-length _g202904_)
                             1)))
                    (if (not (##fx= _g202905_ 2))
                        (error "Context expects 2 values" _g202905_)))
                  (let ((_%slot-vector199035%_ (##values-ref _g202904_ 0))
                        (_%slot-table199036%_ (##values-ref _g202904_ 1)))
                    (let* ((_%properties199038%_
                            (cons (cons 'direct-slots: _%direct-slots198942%_)
                                  (cons (cons 'direct-supers:
                                              _%direct-supers198939%_)
                                        _%properties198945%_)))
                           (_%constructor*199043%_
                            (let ((_%$e199040%_ _%constructor198948%_))
                              (if _%$e199040%_
                                  _%$e199040%_
                                  (find-super-constructor
                                   _%direct-supers198939%_))))
                           (_%precedence-list199147%_
                            (if (or (let ()
                                      (##fast-call
                                       agetq__0
                                       'system:
                                       _%properties199038%_))
                                    (memq object::t _%precedence-list199032%_))
                                _%precedence-list199032%_
                                (let _%loop199048%_ ((_%tail199050%_
                                                      _%precedence-list199032%_)
                                                     (_%head199051%_ '()))
                                  (let* ((_%$%tail199052199060%_
                                          _%tail199050%_)
                                         (_%$%else199054199102%_
                                          (lambda ()
                                            (let* ((_%f199090%_ cons)
                                                   (_%iv199093%_
                                                    (cons object::t
                                                          (cons t::t '())))
                                                   (_%lst199096%_
                                                    _%head199051%_))
                                              (##fast-call
                                               __foldl__case0
                                               _%f199090%_
                                               _%iv199093%_
                                               _%lst199096%_))))
                                         (_%$%K199056199135%_
                                          (lambda (_%rest199105%_ _%hd199106%_)
                                            (if (eq? _%hd199106%_ t::t)
                                                (let* ((_%f199123%_ cons)
                                                       (_%iv199126%_
                                                        (cons object::t
                                                              _%tail199050%_))
                                                       (_%lst199129%_
                                                        _%head199051%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f199123%_
                                                   _%iv199126%_
                                                   _%lst199129%_))
                                                (let ((__tmp202906
                                                       (cons _%hd199106%_
                                                             _%head199051%_)))
                                                  (declare (not safe))
                                                  (_%loop199048%_
                                                   _%rest199105%_
                                                   __tmp202906))))))
                                    (if (pair? _%$%tail199052199060%_)
                                        (let ((_%$%hd199057199138%_
                                               (##car _%$%tail199052199060%_))
                                              (_%$%tl199058199140%_
                                               (##cdr _%$%tail199052199060%_)))
                                          (let* ((_%hd199143%_
                                                  _%$%hd199057199138%_)
                                                 (_%rest199145%_
                                                  _%$%tl199058199140%_))
                                            (declare (not safe))
                                            (_%$%K199056199135%_
                                             _%rest199145%_
                                             _%hd199143%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else199054199102%_))))))))
                      (make-class-type-descriptor
                       _%id198931%_
                       _%name198936%_
                       _%struct-super199033%_
                       _%precedence-list199147%_
                       _%slot-vector199035%_
                       _%properties199038%_
                       _%constructor*199043%_
                       _%slot-table199036%_
                       '#f)))))))))))
  (define make-class-type
    (lambda (_%id198816%_
             _%name198817%_
             _%direct-supers198818%_
             _%direct-slots198819%_
             _%properties198820%_
             _%constructor198821%_)
      (let* ((_%id198833%_
              (let ((_%val198830%_ _%id198816%_))
                (if (symbol? _%val198830%_)
                    _%val198830%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@593.24-593.26"
                         '(symbol? val)
                         _%val198830%_))
                      '#!void))))
             (_%name198841%_
              (let ((_%val198838%_ _%name198817%_))
                (if (symbol? _%val198838%_)
                    _%val198838%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@594.24-594.28"
                         '(symbol? val)
                         _%val198838%_))
                      '#!void))))
             (_%direct-supers198849%_
              (let ((_%val198844%_ _%direct-supers198818%_))
                (if (let ()
                      (##fast-call list-of?__1 class-type? _%val198844%_))
                    _%val198844%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@595.24-595.37"
                         '((lambda (val)
                             (and (true val) (list-of? class-type? val)))
                           val)
                         _%val198844%_))
                      '#!void))))
             (_%direct-slots198857%_
              (let ((_%val198852%_ _%direct-slots198819%_))
                (if (let () (##fast-call list-of?__1 symbol? _%val198852%_))
                    _%val198852%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@596.24-596.36"
                         '((lambda (val)
                             (and (true val) (list-of? symbol? val)))
                           val)
                         _%val198852%_))
                      '#!void))))
             (_%properties198867%_
              (let ((_%val198860%_ _%properties198820%_))
                (if (let ((__tmp202907
                           (lambda (_%val198865%_)
                             (and (pair? _%val198865%_) '#t))))
                      (##fast-call list-of?__1 __tmp202907 _%val198860%_))
                    _%val198860%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@597.24-597.34"
                         '((lambda (val)
                             (and (true val)
                                  (list-of?
                                   (lambda (val)
                                     (and (pair? val)
                                          (pair-fields? true true val)))
                                   val)))
                           val)
                         _%val198860%_))
                      '#!void)))))
        (if (or (not _%constructor198821%_) (symbol? _%constructor198821%_))
            (let ((_%constructor198877%_ _%constructor198821%_))
              (__make-class-type
               _%id198833%_
               _%name198841%_
               _%direct-supers198849%_
               _%direct-slots198857%_
               _%properties198867%_
               _%constructor198877%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/mop.ss\"@598.24-598.35"
                 '(? (or not symbol?))
                 _%constructor198821%_))
              '#!void)))))
  (define __class-precedence-list
    (lambda (_%klass198795%_)
      (let ((_%klass198804%_ _%klass198795%_))
        (cons _%klass198804%_
              (##unchecked-structure-ref _%klass198804%_ '6 '#f '#f)))))
  (define class-precedence-list
    (lambda (_%klass198771%_)
      (let ((_%klass198783%_
             (let ((_%val198780%_ _%klass198771%_))
               (if (##structure-instance-of? _%val198780%_ 'class)
                   _%val198780%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@631.30-631.35"
                        '(class-type? val)
                        _%val198780%_))
                     '#!void)))))
        (__class-precedence-list _%klass198783%_))))
  (define compute-precedence-list
    (lambda (_%direct-supers198769%_)
      (let ()
        (##fast-call
         c4-linearize__%
         '#f
         class-precedence-list
         class-type-struct?
         eq?
         ##type-name
         '()
         _%direct-supers198769%_))))
  (define __make-class-predicate
    (lambda (_%klass198684%_)
      (let* ((_%klass198693%_ _%klass198684%_)
             (_%tid198705%_ (##type-id _%klass198693%_)))
        (if (let* ((_%type198707%_ _%klass198693%_)
                   (_%type198714%_
                    (let ((_%val198711%_ _%type198707%_)) _%val198711%_)))
              (__class-type-final? _%type198714%_))
            (lambda (_%$%g198722198724%_)
              (##structure-direct-instance-of?
               _%$%g198722198724%_
               _%tid198705%_))
            (if (let* ((_%klass198727%_ _%klass198693%_)
                       (_%klass198734%_
                        (let ((_%val198731%_ _%klass198727%_)) _%val198731%_)))
                  (__class-type-struct? _%klass198734%_))
                (lambda (_%$%g198740198742%_)
                  (##structure-instance-of? _%$%g198740198742%_ _%tid198705%_))
                (lambda (_%$%g198745198747%_)
                  (let* ((_%klass198750%_ _%klass198693%_)
                         (_%obj198753%_ _%$%g198745198747%_)
                         (_%klass198760%_
                          (let ((_%val198757%_ _%klass198750%_))
                            _%val198757%_)))
                    (__class-instance? _%klass198760%_ _%obj198753%_))))))))
  (define make-class-predicate
    (lambda (_%klass198660%_)
      (let ((_%klass198672%_
             (let ((_%val198669%_ _%klass198660%_))
               (if (##structure-instance-of? _%val198669%_ 'class)
                   _%val198669%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@644.29-644.34"
                        '(class-type? val)
                        _%val198669%_))
                     '#!void)))))
        (__make-class-predicate _%klass198672%_))))
  (define __make-class-slot-accessor
    (lambda (_%klass198596%_ _%slot198597%_)
      (let* ((_%klass198606%_ _%klass198596%_)
             (_%slot198611%_ _%slot198597%_)
             (_%field198621%_
              (let ((__tmp202908
                     (##unchecked-structure-ref _%klass198606%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202908
                 _%slot198611%_
                 '#f))))
        (if _%field198621%_
            (if (let* ((_%type198625%_ _%klass198606%_)
                       (_%type198632%_
                        (let ((_%val198629%_ _%type198625%_)) _%val198629%_)))
                  (__class-type-final? _%type198632%_))
                (make-final-slot-accessor
                 _%klass198606%_
                 _%slot198611%_
                 _%field198621%_)
                (if (let* ((_%klass198641%_ _%klass198606%_)
                           (_%klass198648%_
                            (let ((_%val198645%_ _%klass198641%_))
                              _%val198645%_)))
                      (__class-type-struct? _%klass198648%_))
                    (make-struct-slot-accessor
                     _%klass198606%_
                     _%slot198611%_
                     _%field198621%_)
                    (if (let ((_%strukt198655%_
                               (base-struct/1 _%klass198606%_)))
                          (and (##structure-instance-of?
                                _%strukt198655%_
                                'class)
                               (##fx< _%field198621%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198655%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-accessor
                         _%klass198606%_
                         _%slot198611%_
                         _%field198621%_)
                        (make-class-cached-slot-accessor
                         _%klass198606%_
                         _%slot198611%_
                         _%field198621%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198606%_
                     'slot:
                     _%slot198611%_)
              '#!void)))))
  (define make-class-slot-accessor
    (lambda (_%klass198565%_ _%slot198566%_)
      (let* ((_%klass198578%_
              (let ((_%val198575%_ _%klass198565%_))
                (if (##structure-instance-of? _%val198575%_ 'class)
                    _%val198575%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@675.33-675.38"
                         '(class-type? val)
                         _%val198575%_))
                      '#!void))))
             (_%slot198586%_
              (let ((_%val198583%_ _%slot198566%_))
                (if (symbol? _%val198583%_)
                    _%val198583%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@675.50-675.54"
                         '(symbol? val)
                         _%val198583%_))
                      '#!void)))))
        (__make-class-slot-accessor _%klass198578%_ _%slot198586%_))))
  (define __make-class-slot-mutator
    (lambda (_%klass198501%_ _%slot198502%_)
      (let* ((_%klass198511%_ _%klass198501%_)
             (_%slot198516%_ _%slot198502%_)
             (_%field198526%_
              (let ((__tmp202909
                     (##unchecked-structure-ref _%klass198511%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202909
                 _%slot198516%_
                 '#f))))
        (if _%field198526%_
            (if (let* ((_%type198530%_ _%klass198511%_)
                       (_%type198537%_
                        (let ((_%val198534%_ _%type198530%_)) _%val198534%_)))
                  (__class-type-final? _%type198537%_))
                (make-final-slot-mutator
                 _%klass198511%_
                 _%slot198516%_
                 _%field198526%_)
                (if (let* ((_%klass198546%_ _%klass198511%_)
                           (_%klass198553%_
                            (let ((_%val198550%_ _%klass198546%_))
                              _%val198550%_)))
                      (__class-type-struct? _%klass198553%_))
                    (make-struct-slot-mutator
                     _%klass198511%_
                     _%slot198516%_
                     _%field198526%_)
                    (if (let ((_%strukt198560%_
                               (base-struct/1 _%klass198511%_)))
                          (and (##structure-instance-of?
                                _%strukt198560%_
                                'class)
                               (##fx< _%field198526%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198560%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-mutator
                         _%klass198511%_
                         _%slot198516%_
                         _%field198526%_)
                        (make-class-cached-slot-mutator
                         _%klass198511%_
                         _%slot198516%_
                         _%field198526%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198511%_
                     'slot:
                     _%slot198516%_)
              '#!void)))))
  (define make-class-slot-mutator
    (lambda (_%klass198470%_ _%slot198471%_)
      (let* ((_%klass198483%_
              (let ((_%val198480%_ _%klass198470%_))
                (if (##structure-instance-of? _%val198480%_ 'class)
                    _%val198480%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@683.32-683.37"
                         '(class-type? val)
                         _%val198480%_))
                      '#!void))))
             (_%slot198491%_
              (let ((_%val198488%_ _%slot198471%_))
                (if (symbol? _%val198488%_)
                    _%val198488%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@683.49-683.53"
                         '(symbol? val)
                         _%val198488%_))
                      '#!void)))))
        (__make-class-slot-mutator _%klass198483%_ _%slot198491%_))))
  (define __make-class-slot-unchecked-accessor
    (lambda (_%klass198406%_ _%slot198407%_)
      (let* ((_%klass198416%_ _%klass198406%_)
             (_%slot198421%_ _%slot198407%_)
             (_%field198431%_
              (let ((__tmp202910
                     (##unchecked-structure-ref _%klass198416%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202910
                 _%slot198421%_
                 '#f))))
        (if _%field198431%_
            (if (let* ((_%type198435%_ _%klass198416%_)
                       (_%type198442%_
                        (let ((_%val198439%_ _%type198435%_)) _%val198439%_)))
                  (__class-type-final? _%type198442%_))
                (make-struct-slot-unchecked-accessor
                 _%klass198416%_
                 _%slot198421%_
                 _%field198431%_)
                (if (let* ((_%klass198451%_ _%klass198416%_)
                           (_%klass198458%_
                            (let ((_%val198455%_ _%klass198451%_))
                              _%val198455%_)))
                      (__class-type-struct? _%klass198458%_))
                    (make-struct-slot-unchecked-accessor
                     _%klass198416%_
                     _%slot198421%_
                     _%field198431%_)
                    (if (let ((_%strukt198465%_
                               (base-struct/1 _%klass198416%_)))
                          (and (##structure-instance-of?
                                _%strukt198465%_
                                'class)
                               (##fx< _%field198431%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198465%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-accessor
                         _%klass198416%_
                         _%slot198421%_
                         _%field198431%_)
                        (make-class-cached-slot-unchecked-accessor
                         _%klass198416%_
                         _%slot198421%_
                         _%field198431%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198416%_
                     'slot:
                     _%slot198421%_)
              '#!void)))))
  (define make-class-slot-unchecked-accessor
    (lambda (_%klass198375%_ _%slot198376%_)
      (let* ((_%klass198388%_
              (let ((_%val198385%_ _%klass198375%_))
                (if (##structure-instance-of? _%val198385%_ 'class)
                    _%val198385%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@691.43-691.48"
                         '(class-type? val)
                         _%val198385%_))
                      '#!void))))
             (_%slot198396%_
              (let ((_%val198393%_ _%slot198376%_))
                (if (symbol? _%val198393%_)
                    _%val198393%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@691.60-691.64"
                         '(symbol? val)
                         _%val198393%_))
                      '#!void)))))
        (__make-class-slot-unchecked-accessor
         _%klass198388%_
         _%slot198396%_))))
  (define __make-class-slot-unchecked-mutator
    (lambda (_%klass198311%_ _%slot198312%_)
      (let* ((_%klass198321%_ _%klass198311%_)
             (_%slot198326%_ _%slot198312%_)
             (_%field198336%_
              (let ((__tmp202911
                     (##unchecked-structure-ref _%klass198321%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202911
                 _%slot198326%_
                 '#f))))
        (if _%field198336%_
            (if (let* ((_%type198340%_ _%klass198321%_)
                       (_%type198347%_
                        (let ((_%val198344%_ _%type198340%_)) _%val198344%_)))
                  (__class-type-final? _%type198347%_))
                (make-struct-slot-unchecked-mutator
                 _%klass198321%_
                 _%slot198326%_
                 _%field198336%_)
                (if (let* ((_%klass198356%_ _%klass198321%_)
                           (_%klass198363%_
                            (let ((_%val198360%_ _%klass198356%_))
                              _%val198360%_)))
                      (__class-type-struct? _%klass198363%_))
                    (make-struct-slot-unchecked-mutator
                     _%klass198321%_
                     _%slot198326%_
                     _%field198336%_)
                    (if (let ((_%strukt198370%_
                               (base-struct/1 _%klass198321%_)))
                          (and (##structure-instance-of?
                                _%strukt198370%_
                                'class)
                               (##fx< _%field198336%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198370%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-mutator
                         _%klass198321%_
                         _%slot198326%_
                         _%field198336%_)
                        (make-class-cached-slot-unchecked-mutator
                         _%klass198321%_
                         _%slot198326%_
                         _%field198336%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198321%_
                     'slot:
                     _%slot198326%_)
              '#!void)))))
  (define make-class-slot-unchecked-mutator
    (lambda (_%klass198280%_ _%slot198281%_)
      (let* ((_%klass198293%_
              (let ((_%val198290%_ _%klass198280%_))
                (if (##structure-instance-of? _%val198290%_ 'class)
                    _%val198290%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@699.42-699.47"
                         '(class-type? val)
                         _%val198290%_))
                      '#!void))))
             (_%slot198301%_
              (let ((_%val198298%_ _%slot198281%_))
                (if (symbol? _%val198298%_)
                    _%val198298%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@699.59-699.63"
                         '(symbol? val)
                         _%val198298%_))
                      '#!void)))))
        (__make-class-slot-unchecked-mutator _%klass198293%_ _%slot198301%_))))
  (define not-an-instance__%
    (lambda (_%object198264%_ _%class198265%_ _%slot198266%_)
      (apply error
             '"not an instance"
             'object:
             _%object198264%_
             'class:
             _%class198265%_
             (if _%slot198266%_ (cons 'slot: (cons _%slot198266%_ '())) '()))))
  (define not-an-instance__0
    (lambda (_%object198271%_ _%class198272%_)
      (let ((_%slot198274%_ '#f))
        (not-an-instance__% _%object198271%_ _%class198272%_ _%slot198274%_))))
  (define not-an-instance
    (lambda (_g202912_ _g202913_ #!optional (_g202914_ '#!missing-argument))
      (cond ((##eq? _g202914_ '#!missing-argument)
             (not-an-instance__0 _g202912_ _g202913_))
            (else (not-an-instance__% _g202912_ _g202913_ _g202914_)))))
  (define make-final-slot-accessor
    (lambda (_%klass198257%_ _%slot198258%_ _%field198259%_)
      (lambda (_%obj198261%_)
        (##direct-structure-ref
         _%obj198261%_
         _%field198259%_
         _%klass198257%_
         _%slot198258%_))))
  (define make-final-slot-mutator
    (lambda (_%klass198250%_ _%slot198251%_ _%field198252%_)
      (lambda (_%obj198254%_ _%val198255%_)
        (##direct-structure-set!
         _%obj198254%_
         _%val198255%_
         _%field198252%_
         _%klass198250%_
         _%slot198251%_))))
  (define make-struct-slot-accessor
    (lambda (_%klass198244%_ _%slot198245%_ _%field198246%_)
      (lambda (_%obj198248%_)
        (##structure-ref
         _%obj198248%_
         _%field198246%_
         _%klass198244%_
         _%slot198245%_))))
  (define make-struct-slot-mutator
    (lambda (_%klass198237%_ _%slot198238%_ _%field198239%_)
      (lambda (_%obj198241%_ _%val198242%_)
        (##structure-set!
         _%obj198241%_
         _%val198242%_
         _%field198239%_
         _%klass198237%_
         _%slot198238%_))))
  (define make-struct-slot-unchecked-accessor
    (lambda (_%klass198231%_ _%slot198232%_ _%field198233%_)
      (lambda (_%obj198235%_)
        (##unchecked-structure-ref
         _%obj198235%_
         _%field198233%_
         _%klass198231%_
         _%slot198232%_))))
  (define make-struct-slot-unchecked-mutator
    (lambda (_%klass198224%_ _%slot198225%_ _%field198226%_)
      (lambda (_%obj198228%_ _%val198229%_)
        (##unchecked-structure-set!
         _%obj198228%_
         _%val198229%_
         _%field198226%_
         _%klass198224%_
         _%slot198225%_))))
  (define make-struct-subclass-slot-accessor
    (lambda (_%klass198199%_ _%slot198200%_ _%field198201%_)
      (lambda (_%obj198203%_)
        (if (let* ((_%klass198205%_ _%klass198199%_)
                   (_%obj198208%_ _%obj198203%_)
                   (_%klass198215%_
                    (let ((_%val198212%_ _%klass198205%_))
                      (if (##structure-instance-of? _%val198212%_ 'class)
                          _%val198212%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/mop
                               '(class-type? val)
                               _%val198212%_))
                            '#!void)))))
              (__class-instance? _%klass198215%_ _%obj198208%_))
            (unchecked-field-ref _%obj198203%_ _%field198201%_)
            (not-an-instance__%
             _%obj198203%_
             _%klass198199%_
             _%slot198200%_)))))
  (define make-struct-subclass-slot-mutator
    (lambda (_%klass198173%_ _%slot198174%_ _%field198175%_)
      (lambda (_%obj198177%_ _%val198178%_)
        (if (let* ((_%klass198180%_ _%klass198173%_)
                   (_%obj198183%_ _%obj198177%_)
                   (_%klass198190%_
                    (let ((_%val198187%_ _%klass198180%_))
                      (if (##structure-instance-of? _%val198187%_ 'class)
                          _%val198187%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/mop
                               '(class-type? val)
                               _%val198187%_))
                            '#!void)))))
              (__class-instance? _%klass198190%_ _%obj198183%_))
            (unchecked-field-set! _%obj198177%_ _%field198175%_ _%val198178%_)
            (not-an-instance__%
             _%obj198177%_
             _%klass198173%_
             _%slot198174%_)))))
  (define make-class-cached-slot-accessor
    (lambda (_%klass198128%_ _%slot198129%_ _%field198130%_)
      (lambda (_%obj198132%_)
        (if (let* ((_%klass198134%_ _%klass198128%_)
                   (_%obj198137%_ _%obj198132%_)
                   (_%klass198144%_
                    (let ((_%val198141%_ _%klass198134%_))
                      (if (##structure-instance-of? _%val198141%_ 'class)
                          _%val198141%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/mop
                               '(class-type? val)
                               _%val198141%_))
                            '#!void)))))
              (__direct-instance? _%klass198144%_ _%obj198137%_))
            (unchecked-field-ref _%obj198132%_ _%field198130%_)
            (if (let* ((_%klass198154%_ _%klass198128%_)
                       (_%obj198157%_ _%obj198132%_)
                       (_%klass198164%_
                        (let ((_%val198161%_ _%klass198154%_))
                          (if (##structure-instance-of? _%val198161%_ 'class)
                              _%val198161%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/mop
                                   '(class-type? val)
                                   _%val198161%_))
                                '#!void)))))
                  (__class-instance? _%klass198164%_ _%obj198157%_))
                (unchecked-slot-ref _%obj198132%_ _%slot198129%_)
                (not-an-instance__%
                 _%obj198132%_
                 _%klass198128%_
                 _%slot198129%_))))))
  (define make-class-cached-slot-mutator
    (lambda (_%klass198082%_ _%slot198083%_ _%field198084%_)
      (lambda (_%obj198086%_ _%val198087%_)
        (if (let* ((_%klass198089%_ _%klass198082%_)
                   (_%obj198092%_ _%obj198086%_)
                   (_%klass198099%_
                    (let ((_%val198096%_ _%klass198089%_))
                      (if (##structure-instance-of? _%val198096%_ 'class)
                          _%val198096%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/mop
                               '(class-type? val)
                               _%val198096%_))
                            '#!void)))))
              (__direct-instance? _%klass198099%_ _%obj198092%_))
            (unchecked-field-set! _%obj198086%_ _%field198084%_ _%val198087%_)
            (if (let* ((_%klass198109%_ _%klass198082%_)
                       (_%obj198112%_ _%obj198086%_)
                       (_%klass198119%_
                        (let ((_%val198116%_ _%klass198109%_))
                          (if (##structure-instance-of? _%val198116%_ 'class)
                              _%val198116%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/mop
                                   '(class-type? val)
                                   _%val198116%_))
                                '#!void)))))
                  (__class-instance? _%klass198119%_ _%obj198112%_))
                (unchecked-slot-set!
                 _%obj198086%_
                 _%slot198083%_
                 _%val198087%_)
                (not-an-instance__%
                 _%obj198086%_
                 _%klass198082%_
                 _%slot198083%_))))))
  (define make-class-cached-slot-unchecked-accessor
    (lambda (_%klass198057%_ _%slot198058%_ _%field198059%_)
      (lambda (_%obj198061%_)
        (if (let* ((_%klass198063%_ _%klass198057%_)
                   (_%obj198066%_ _%obj198061%_)
                   (_%klass198073%_
                    (let ((_%val198070%_ _%klass198063%_))
                      (if (##structure-instance-of? _%val198070%_ 'class)
                          _%val198070%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/mop
                               '(class-type? val)
                               _%val198070%_))
                            '#!void)))))
              (__direct-instance? _%klass198073%_ _%obj198066%_))
            (unchecked-field-ref _%obj198061%_ _%field198059%_)
            (unchecked-slot-ref _%obj198061%_ _%slot198058%_)))))
  (define make-class-cached-slot-unchecked-mutator
    (lambda (_%klass198031%_ _%slot198032%_ _%field198033%_)
      (lambda (_%obj198035%_ _%val198036%_)
        (if (let* ((_%klass198038%_ _%klass198031%_)
                   (_%obj198041%_ _%obj198035%_)
                   (_%klass198048%_
                    (let ((_%val198045%_ _%klass198038%_))
                      (if (##structure-instance-of? _%val198045%_ 'class)
                          _%val198045%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/mop
                               '(class-type? val)
                               _%val198045%_))
                            '#!void)))))
              (__direct-instance? _%klass198048%_ _%obj198041%_))
            (unchecked-field-set! _%obj198035%_ _%field198033%_ _%val198036%_)
            (unchecked-slot-set!
             _%obj198035%_
             _%slot198032%_
             _%val198036%_)))))
  (define __class-slot-offset
    (lambda (_%klass198006%_ _%slot198007%_)
      (let* ((_%klass198016%_ _%klass198006%_)
             (_%slot198021%_ _%slot198007%_)
             (__tmp202915
              (##unchecked-structure-ref _%klass198016%_ '8 '#f '#f)))
        (##fast-call symbolic-table-ref __tmp202915 _%slot198021%_ '#f))))
  (define class-slot-offset
    (lambda (_%klass197975%_ _%slot197976%_)
      (let* ((_%klass197988%_
              (let ((_%val197985%_ _%klass197975%_))
                (if (##structure-instance-of? _%val197985%_ 'class)
                    _%val197985%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@761.26-761.31"
                         '(class-type? val)
                         _%val197985%_))
                      '#!void))))
             (_%slot197996%_
              (let ((_%val197993%_ _%slot197976%_))
                (if (let () (##fast-call symbolic? _%val197993%_))
                    _%val197993%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@761.43-761.47"
                         '(symbolic? val)
                         _%val197993%_))
                      '#!void)))))
        (__class-slot-offset _%klass197988%_ _%slot197996%_))))
  (define __class-slot-ref
    (lambda (_%klass197893%_ _%obj197894%_ _%slot197895%_)
      (let* ((_%klass197904%_ _%klass197893%_)
             (_%slot197909%_ _%slot197895%_)
             (_%off197973%_
              (let ((_%actual197919%_
                     (if (##structure? _%obj197894%_)
                         (##structure-type _%obj197894%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual197919%_ 'class)
                         (let* ((_%maybe-sub-class197922%_ _%actual197919%_)
                                (_%maybe-super-class197925%_ _%klass197904%_)
                                (_%maybe-sub-class197932%_
                                 (let ((_%val197929%_
                                        _%maybe-sub-class197922%_))
                                   _%val197929%_))
                                (_%maybe-super-class197943%_
                                 (let ((_%val197940%_
                                        _%maybe-super-class197925%_))
                                   _%val197940%_)))
                           (__subclass?
                            _%maybe-sub-class197932%_
                            _%maybe-super-class197943%_)))
                    (let ((_%$e197970%_
                           (let* ((_%klass197947%_ _%actual197919%_)
                                  (_%slot197950%_ _%slot197909%_)
                                  (_%klass197957%_
                                   (let ((_%val197954%_ _%klass197947%_))
                                     _%val197954%_))
                                  (_%slot197966%_
                                   (let ((_%val197963%_ _%slot197950%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val197963%_))
                                         _%val197963%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (__raise-contract-violation
                                              'gerbil/runtime/mop
                                              '(symbolic? val)
                                              _%val197963%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass197957%_
                              _%slot197966%_))))
                      (if _%$e197970%_
                          _%$e197970%_
                          (__slot-error _%obj197894%_ _%slot197909%_)))
                    (not-an-instance__0 _%obj197894%_ _%klass197904%_)))))
        (##unchecked-structure-ref
         _%obj197894%_
         _%off197973%_
         _%klass197904%_
         _%slot197909%_))))
  (define class-slot-ref
    (lambda (_%klass197861%_ _%obj197862%_ _%slot197863%_)
      (let* ((_%klass197875%_
              (let ((_%val197872%_ _%klass197861%_))
                (if (##structure-instance-of? _%val197872%_ 'class)
                    _%val197872%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@770.23-770.28"
                         '(class-type? val)
                         _%val197872%_))
                      '#!void))))
             (_%slot197883%_
              (let ((_%val197880%_ _%slot197863%_))
                (if (let () (##fast-call symbolic? _%val197880%_))
                    _%val197880%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@770.44-770.48"
                         '(symbolic? val)
                         _%val197880%_))
                      '#!void)))))
        (__class-slot-ref _%klass197875%_ _%obj197862%_ _%slot197883%_))))
  (define __class-slot-set!
    (lambda (_%klass197778%_ _%obj197779%_ _%slot197780%_ _%val197781%_)
      (let* ((_%klass197790%_ _%klass197778%_)
             (_%slot197795%_ _%slot197780%_)
             (_%off197859%_
              (let ((_%actual197805%_
                     (if (##structure? _%obj197779%_)
                         (##structure-type _%obj197779%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual197805%_ 'class)
                         (let* ((_%maybe-sub-class197808%_ _%actual197805%_)
                                (_%maybe-super-class197811%_ _%klass197790%_)
                                (_%maybe-sub-class197818%_
                                 (let ((_%val197815%_
                                        _%maybe-sub-class197808%_))
                                   _%val197815%_))
                                (_%maybe-super-class197829%_
                                 (let ((_%val197826%_
                                        _%maybe-super-class197811%_))
                                   _%val197826%_)))
                           (__subclass?
                            _%maybe-sub-class197818%_
                            _%maybe-super-class197829%_)))
                    (let ((_%$e197856%_
                           (let* ((_%klass197833%_ _%actual197805%_)
                                  (_%slot197836%_ _%slot197795%_)
                                  (_%klass197843%_
                                   (let ((_%val197840%_ _%klass197833%_))
                                     _%val197840%_))
                                  (_%slot197852%_
                                   (let ((_%val197849%_ _%slot197836%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val197849%_))
                                         _%val197849%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (__raise-contract-violation
                                              'gerbil/runtime/mop
                                              '(symbolic? val)
                                              _%val197849%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass197843%_
                              _%slot197852%_))))
                      (if _%$e197856%_
                          _%$e197856%_
                          (__slot-error _%obj197779%_ _%slot197795%_)))
                    (not-an-instance__0 _%obj197779%_ _%klass197790%_)))))
        (##unchecked-structure-set!
         _%obj197779%_
         _%val197781%_
         _%off197859%_
         _%klass197790%_
         _%slot197795%_))))
  (define class-slot-set!
    (lambda (_%klass197745%_ _%obj197746%_ _%slot197747%_ _%val197748%_)
      (let* ((_%klass197760%_
              (let ((_%val197757%_ _%klass197745%_))
                (if (##structure-instance-of? _%val197757%_ 'class)
                    _%val197757%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@774.24-774.29"
                         '(class-type? val)
                         _%val197757%_))
                      '#!void))))
             (_%slot197768%_
              (let ((_%val197765%_ _%slot197747%_))
                (if (let () (##fast-call symbolic? _%val197765%_))
                    _%val197765%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@774.45-774.49"
                         '(symbolic? val)
                         _%val197765%_))
                      '#!void)))))
        (__class-slot-set!
         _%klass197760%_
         _%obj197746%_
         _%slot197768%_
         _%val197748%_))))
  (define unchecked-field-ref
    (lambda (_%obj197742%_ _%off197743%_)
      (##unchecked-structure-ref _%obj197742%_ _%off197743%_ '#f '#f)))
  (define unchecked-field-set!
    (lambda (_%obj197738%_ _%off197739%_ _%val197740%_)
      (##unchecked-structure-set!
       _%obj197738%_
       _%val197740%_
       _%off197739%_
       '#f
       '#f)))
  (define unchecked-slot-ref
    (lambda (_%obj197735%_ _%slot197736%_)
      (unchecked-field-ref
       _%obj197735%_
       (__class-slot-offset (##structure-type _%obj197735%_) _%slot197736%_))))
  (define unchecked-slot-set!
    (lambda (_%obj197731%_ _%slot197732%_ _%val197733%_)
      (unchecked-field-set!
       _%obj197731%_
       (__class-slot-offset (##structure-type _%obj197731%_) _%slot197732%_)
       _%val197733%_)))
  (define __slot-error
    (lambda (_%obj197728%_ _%slot197729%_)
      (error '"Cannot find slot"
             'object:
             _%obj197728%_
             'slot:
             _%slot197729%_)))
  (define __slot-ref__%
    (lambda (_%obj197656%_ _%slot197657%_ _%E197658%_)
      (let* ((_%slot197667%_ _%slot197657%_)
             (_%E197672%_ _%E197658%_)
             (_%klass197682%_ (class-of _%obj197656%_))
             (_%$e197710%_
              (let* ((_%klass197687%_ _%klass197682%_)
                     (_%slot197690%_ _%slot197667%_)
                     (_%klass197697%_
                      (let ((_%val197694%_ _%klass197687%_)) _%val197694%_))
                     (_%slot197706%_
                      (let ((_%val197703%_ _%slot197690%_))
                        (if (let () (##fast-call symbolic? _%val197703%_))
                            _%val197703%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 'gerbil/runtime/mop
                                 '(symbolic? val)
                                 _%val197703%_))
                              '#!void)))))
                (__class-slot-offset _%klass197697%_ _%slot197706%_))))
        (if _%$e197710%_
            (let ((_%off197713%_ _%$e197710%_))
              (unchecked-field-ref _%obj197656%_ _%off197713%_))
            (let ()
              (declare (not safe))
              (_%E197672%_ _%obj197656%_ _%slot197667%_))))))
  (define __slot-ref__0
    (lambda (_%obj197719%_ _%slot197720%_)
      (let ((_%E197722%_ __slot-error))
        (__slot-ref__% _%obj197719%_ _%slot197720%_ _%E197722%_))))
  (define __slot-ref
    (lambda (_g202916_ _g202917_ #!optional (_g202918_ '#!missing-argument))
      (cond ((##eq? _g202918_ '#!missing-argument)
             (__slot-ref__0 _g202916_ _g202917_))
            (else (__slot-ref__% _g202916_ _g202917_ _g202918_)))))
  (define slot-ref__%
    (lambda (_%obj197611%_ _%slot197612%_ _%E197613%_)
      (let* ((_%slot197625%_
              (let ((_%val197622%_ _%slot197612%_))
                (if (symbol? _%val197622%_)
                    _%val197622%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@798.21-798.25"
                         '(symbol? val)
                         _%val197622%_))
                      '#!void))))
             (_%E197633%_
              (let ((_%val197630%_ _%E197613%_))
                (if (procedure? _%val197630%_)
                    _%val197630%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@798.38-798.39"
                         '(procedure? val)
                         _%val197630%_))
                      '#!void)))))
        (__slot-ref__% _%obj197611%_ _%slot197625%_ _%E197633%_))))
  (define slot-ref__0
    (lambda (_%obj197646%_ _%slot197647%_)
      (let ((_%E197649%_ __slot-error))
        (slot-ref__% _%obj197646%_ _%slot197647%_ _%E197649%_))))
  (define slot-ref
    (lambda (_g202919_ _g202920_ #!optional (_g202921_ '#!missing-argument))
      (cond ((##eq? _g202921_ '#!missing-argument)
             (slot-ref__0 _g202919_ _g202920_))
            (else (slot-ref__% _g202919_ _g202920_ _g202921_)))))
  (define __slot-set!__%
    (lambda (_%obj197535%_ _%slot197536%_ _%val197537%_ _%E197538%_)
      (let* ((_%slot197547%_ _%slot197536%_)
             (_%E197552%_ _%E197538%_)
             (_%klass197562%_ (class-of _%obj197535%_))
             (_%$e197590%_
              (let* ((_%klass197567%_ _%klass197562%_)
                     (_%slot197570%_ _%slot197547%_)
                     (_%klass197577%_
                      (let ((_%val197574%_ _%klass197567%_)) _%val197574%_))
                     (_%slot197586%_
                      (let ((_%val197583%_ _%slot197570%_))
                        (if (let () (##fast-call symbolic? _%val197583%_))
                            _%val197583%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 'gerbil/runtime/mop
                                 '(symbolic? val)
                                 _%val197583%_))
                              '#!void)))))
                (__class-slot-offset _%klass197577%_ _%slot197586%_))))
        (if _%$e197590%_
            (let ((_%off197593%_ _%$e197590%_))
              (unchecked-field-set! _%obj197535%_ _%off197593%_ _%val197537%_))
            (let ()
              (declare (not safe))
              (_%E197552%_ _%obj197535%_ _%slot197547%_))))))
  (define __slot-set!__0
    (lambda (_%obj197599%_ _%slot197600%_ _%val197601%_)
      (let ((_%E197603%_ __slot-error))
        (__slot-set!__%
         _%obj197599%_
         _%slot197600%_
         _%val197601%_
         _%E197603%_))))
  (define __slot-set!
    (lambda (_g202922_
             _g202923_
             _g202924_
             #!optional
             (_g202925_ '#!missing-argument))
      (cond ((##eq? _g202925_ '#!missing-argument)
             (__slot-set!__0 _g202922_ _g202923_ _g202924_))
            (else (__slot-set!__% _g202922_ _g202923_ _g202924_ _g202925_)))))
  (define slot-set!__%
    (lambda (_%obj197487%_ _%slot197488%_ _%val197489%_ _%E197490%_)
      (let* ((_%slot197502%_
              (let ((_%val197499%_ _%slot197488%_))
                (if (symbol? _%val197499%_)
                    _%val197499%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@800.22-800.26"
                         '(symbol? val)
                         _%val197499%_))
                      '#!void))))
             (_%E197510%_
              (let ((_%val197507%_ _%E197490%_))
                (if (procedure? _%val197507%_)
                    _%val197507%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@800.43-800.44"
                         '(procedure? val)
                         _%val197507%_))
                      '#!void)))))
        (__slot-set!__%
         _%obj197487%_
         _%slot197502%_
         _%val197489%_
         _%E197510%_))))
  (define slot-set!__0
    (lambda (_%obj197523%_ _%slot197524%_ _%val197525%_)
      (let ((_%E197527%_ __slot-error))
        (slot-set!__%
         _%obj197523%_
         _%slot197524%_
         _%val197525%_
         _%E197527%_))))
  (define slot-set!
    (lambda (_g202926_
             _g202927_
             _g202928_
             #!optional
             (_g202929_ '#!missing-argument))
      (cond ((##eq? _g202929_ '#!missing-argument)
             (slot-set!__0 _g202926_ _g202927_ _g202928_))
            (else (slot-set!__% _g202926_ _g202927_ _g202928_ _g202929_)))))
  (define __subclass?
    (lambda (_%maybe-sub-class197431%_ _%maybe-super-class197432%_)
      (let* ((_%maybe-sub-class197441%_ _%maybe-sub-class197431%_)
             (_%maybe-super-class197446%_ _%maybe-super-class197432%_)
             (_%maybe-super-class-id197456%_
              (##type-id _%maybe-super-class197446%_))
             (_%$e197458%_
              (eq? _%maybe-super-class-id197456%_
                   (##type-id _%maybe-sub-class197441%_))))
        (if _%$e197458%_
            _%$e197458%_
            (let* ((_%f197477%_
                    (lambda (_%super-class197475%_)
                      (eq? (##type-id _%super-class197475%_)
                           _%maybe-super-class-id197456%_)))
                   (_%lst197480%_
                    (##unchecked-structure-ref
                     _%maybe-sub-class197441%_
                     '6
                     '#f
                     '#f)))
              (##fast-call __ormap__case0 _%f197477%_ _%lst197480%_))))))
  (define subclass?
    (lambda (_%maybe-sub-class197400%_ _%maybe-super-class197401%_)
      (let* ((_%maybe-sub-class197413%_
              (let ((_%val197410%_ _%maybe-sub-class197400%_))
                (if (##structure-instance-of? _%val197410%_ 'class)
                    _%val197410%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@806.18-806.33"
                         '(class-type? val)
                         _%val197410%_))
                      '#!void))))
             (_%maybe-super-class197421%_
              (let ((_%val197418%_ _%maybe-super-class197401%_))
                (if (##structure-instance-of? _%val197418%_ 'class)
                    _%val197418%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@806.45-806.62"
                         '(class-type? val)
                         _%val197418%_))
                      '#!void)))))
        (__subclass? _%maybe-sub-class197413%_ _%maybe-super-class197421%_))))
  (define object?
    (lambda (_%o197397%_)
      (if (##structure? _%o197397%_)
          (##structure-instance-of? (##structure-type _%o197397%_) 'class)
          '#f)))
  (define __direct-instance?
    (lambda (_%klass197375%_ _%obj197376%_)
      (let ((_%klass197385%_ _%klass197375%_))
        (##structure-direct-instance-of?
         _%obj197376%_
         (##type-id _%klass197385%_)))))
  (define direct-instance?
    (lambda (_%klass197350%_ _%obj197351%_)
      (let ((_%klass197363%_
             (let ((_%val197360%_ _%klass197350%_))
               (if (##structure-instance-of? _%val197360%_ 'class)
                   _%val197360%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@818.25-818.30"
                        '(class-type? val)
                        _%val197360%_))
                     '#!void)))))
        (__direct-instance? _%klass197363%_ _%obj197351%_))))
  (define __struct-instance?
    (lambda (_%klass197328%_ _%obj197329%_)
      (let ((_%klass197338%_ _%klass197328%_))
        (##structure-instance-of? _%obj197329%_ (##type-id _%klass197338%_)))))
  (define struct-instance?
    (lambda (_%klass197303%_ _%obj197304%_)
      (let ((_%klass197316%_
             (let ((_%val197313%_ _%klass197303%_))
               (if (##structure-instance-of? _%val197313%_ 'class)
                   _%val197313%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@829.25-829.30"
                        '(class-type? val)
                        _%val197313%_))
                     '#!void)))))
        (__struct-instance? _%klass197316%_ _%obj197304%_))))
  (define __class-instance?
    (lambda (_%klass197254%_ _%obj197255%_)
      (let* ((_%klass197264%_ _%klass197254%_)
             (_%type197276%_ (class-of _%obj197255%_))
             (_%maybe-sub-class197280%_ _%type197276%_)
             (_%maybe-super-class197283%_ _%klass197264%_)
             (_%maybe-sub-class197290%_
              (let ((_%val197287%_ _%maybe-sub-class197280%_)) _%val197287%_))
             (_%maybe-super-class197299%_
              (let ((_%val197296%_ _%maybe-super-class197283%_))
                _%val197296%_)))
        (__subclass? _%maybe-sub-class197290%_ _%maybe-super-class197299%_))))
  (define class-instance?
    (lambda (_%klass197229%_ _%obj197230%_)
      (let ((_%klass197242%_
             (let ((_%val197239%_ _%klass197229%_))
               (if (##structure-instance-of? _%val197239%_ 'class)
                   _%val197239%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@840.24-840.29"
                        '(class-type? val)
                        _%val197239%_))
                     '#!void)))))
        (__class-instance? _%klass197242%_ _%obj197230%_))))
  (define __make-object
    (lambda (_%klass197225%_ _%k197226%_)
      (__object-fill! (##make-structure _%klass197225%_ _%k197226%_) '#f)))
  (define __object-class
    (lambda (_%obj197204%_)
      (let ((_%obj197213%_ _%obj197204%_)) (##structure-type _%obj197213%_))))
  (define object-class
    (lambda (_%obj197180%_)
      (let ((_%obj197192%_
             (let ((_%val197189%_ _%obj197180%_))
               (if (object? _%val197189%_)
                   _%val197189%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@863.21-863.24"
                        '(object? val)
                        _%val197189%_))
                     '#!void)))))
        (__object-class _%obj197192%_))))
  (define __object-fill!
    (lambda (_%obj197133%_ _%fill197134%_)
      (let ((_%obj197143%_ _%obj197133%_))
        (let _%loop197155%_ ((_%i197157%_
                              (##fx- (##structure-length _%obj197143%_) '1)))
          (let ((_%i197168%_ _%i197157%_))
            (if (##fx> _%i197168%_ '0)
                (begin
                  (##unchecked-structure-set!
                   _%obj197143%_
                   _%fill197134%_
                   _%i197168%_
                   '#f
                   '#f)
                  (let ((__tmp202930 (##fx- _%i197168%_ '1)))
                    (declare (not safe))
                    (_%loop197155%_ __tmp202930)))
                _%obj197143%_))))))
  (define object-fill!
    (lambda (_%obj197108%_ _%fill197109%_)
      (let ((_%obj197121%_
             (let ((_%val197118%_ _%obj197108%_))
               (if (object? _%val197118%_)
                   _%val197118%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@867.21-867.24"
                        '(object? val)
                        _%val197118%_))
                     '#!void)))))
        (__object-fill! _%obj197121%_ _%fill197109%_))))
  (define __new-instance
    (lambda (_%klass197066%_)
      (let ((_%klass197075%_ _%klass197066%_))
        (let ((_%type197087%_ _%klass197075%_))
          (if (let* ((_%klass197092%_ _%type197087%_)
                     (_%val197105%_
                      (let ((_%klass197099%_
                             (let ((_%val197096%_ _%klass197092%_))
                               _%val197096%_)))
                        (##fx= (##fxand (##type-flags _%klass197099%_)
                                        type-flag-concrete)
                               '0))))
                _%val197105%_)
              (error '"cannot instantiate abstract class"
                     'class:
                     _%type197087%_)
              '#!void))
        (let ((__obj202871
               (##make-structure
                _%klass197075%_
                (##vector-length
                 (##unchecked-structure-ref _%klass197075%_ '7 '#f '#f)))))
          (__object-fill! __obj202871 '#f)
          __obj202871))))
  (define new-instance
    (lambda (_%klass197042%_)
      (let ((_%klass197054%_
             (let ((_%val197051%_ _%klass197042%_))
               (if (##structure-instance-of? _%val197051%_ 'class)
                   _%val197051%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@885.21-885.26"
                        '(class-type? val)
                        _%val197051%_))
                     '#!void)))))
        (__new-instance _%klass197054%_))))
  (define __make-instance
    (lambda (_%klass196923%_ . _%args196924%_)
      (let* ((_%klass196933%_ _%klass196923%_)
             (_%$e196945%_
              (##unchecked-structure-ref _%klass196933%_ '10 '#f '#f)))
        (if _%$e196945%_
            (let* ((_%kons-id196948%_ _%$e196945%_)
                   (_%obj196950%_ (__new-instance _%klass196933%_)))
              (___constructor-init!
               _%klass196933%_
               _%kons-id196948%_
               _%obj196950%_
               _%args196924%_)
              _%obj196950%_)
            (if (let* ((_%klass196956%_ _%klass196933%_)
                       (_%klass196963%_
                        (let ((_%val196960%_ _%klass196956%_)) _%val196960%_)))
                  (__class-type-metaclass? _%klass196963%_))
                (let ((_%obj196970%_ (__new-instance _%klass196933%_)))
                  (__metaclass-instance-init!
                   _%klass196933%_
                   _%obj196970%_
                   _%args196924%_)
                  _%obj196970%_)
                (if (let* ((_%klass196974%_ _%klass196933%_)
                           (_%klass196981%_
                            (let ((_%val196978%_ _%klass196974%_))
                              _%val196978%_)))
                      (__class-type-struct? _%klass196981%_))
                    (if (##fx= (let* ((_%klass196992%_ _%klass196933%_)
                                      (_%klass196999%_
                                       (let ((_%val196996%_ _%klass196992%_))
                                         _%val196996%_)))
                                 (__class-type-field-count _%klass196999%_))
                               (length _%args196924%_))
                        (let ()
                          (let ((_%type197006%_ _%klass196933%_))
                            (if (let* ((_%klass197011%_ _%type197006%_)
                                       (_%val197024%_
                                        (let ((_%klass197018%_
                                               (let ((_%val197015%_
                                                      _%klass197011%_))
                                                 _%val197015%_)))
                                          (##fx= (##fxand (##type-flags
                                                           _%klass197018%_)
                                                          type-flag-concrete)
                                                 '0))))
                                  _%val197024%_)
                                (error '"cannot instantiate abstract class"
                                       'class:
                                       _%type197006%_)
                                '#!void))
                          (apply ##structure _%klass196933%_ _%args196924%_))
                        (let ()
                          (error '"arguments don't match object size"
                                 'class:
                                 _%klass196933%_
                                 'slots:
                                 (let* ((_%klass197028%_ _%klass196933%_)
                                        (_%klass197035%_
                                         (let ((_%val197032%_ _%klass197028%_))
                                           _%val197032%_)))
                                   (__class-type-slot-list _%klass197035%_))
                                 'args:
                                 _%args196924%_)
                          '#!void))
                    (let ((_%obj196988%_ (__new-instance _%klass196933%_)))
                      (___class-instance-init!
                       _%klass196933%_
                       _%obj196988%_
                       _%args196924%_)
                      _%obj196988%_)))))))
  (define make-instance
    (lambda (_%klass196898%_ . _%args196899%_)
      (let ((_%klass196911%_
             (let ((_%val196908%_ _%klass196898%_))
               (if (##structure-instance-of? _%val196908%_ 'class)
                   _%val196908%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@890.22-890.27"
                        '(class-type? val)
                        _%val196908%_))
                     '#!void)))))
        (##apply __make-instance _%klass196911%_ _%args196899%_))))
  (define make-class-instance make-instance)
  (define __struct-instance-init!
    (lambda (_%obj196876%_ . _%args196877%_)
      (let ((_%obj196886%_ _%obj196876%_))
        (if (##fx< (length _%args196877%_) (##structure-length _%obj196886%_))
            (___struct-instance-init! _%obj196886%_ _%args196877%_)
            (error '"too many arguments for struct"
                   'object:
                   _%obj196886%_
                   'args:
                   _%args196877%_))
        '#!void)))
  (define struct-instance-init!
    (lambda (_%obj196851%_ . _%args196852%_)
      (let ((_%obj196864%_
             (let ((_%val196861%_ _%obj196851%_))
               (if (object? _%val196861%_)
                   _%val196861%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@917.30-917.33"
                        '(object? val)
                        _%val196861%_))
                     '#!void)))))
        (##apply __struct-instance-init! _%obj196864%_ _%args196852%_))))
  (define ___struct-instance-init!
    (lambda (_%obj196789%_ _%args196790%_)
      (let _%lp196792%_ ((_%k196794%_ '1) (_%rest196795%_ _%args196790%_))
        (let* ((_%k196806%_ _%k196794%_)
               (_%$%rest196817196825%_ _%rest196795%_)
               (_%$%else196819196833%_ (lambda () _%obj196789%_))
               (_%$%K196821196839%_
                (lambda (_%rest196836%_ _%hd196837%_)
                  (unchecked-field-set! _%obj196789%_ _%k196806%_ _%hd196837%_)
                  (let ((__tmp202931 (##fx+ _%k196806%_ '1)))
                    (declare (not safe))
                    (_%lp196792%_ __tmp202931 _%rest196836%_)))))
          (if (pair? _%$%rest196817196825%_)
              (let ((_%$%hd196822196842%_ (##car _%$%rest196817196825%_))
                    (_%$%tl196823196844%_ (##cdr _%$%rest196817196825%_)))
                (let* ((_%hd196847%_ _%$%hd196822196842%_)
                       (_%rest196849%_ _%$%tl196823196844%_))
                  (declare (not safe))
                  (_%$%K196821196839%_ _%rest196849%_ _%hd196847%_)))
              (let () (declare (not safe)) (_%$%else196819196833%_)))))))
  (define __class-instance-init!
    (lambda (_%obj196767%_ . _%args196768%_)
      (let ((_%obj196777%_ _%obj196767%_))
        (___class-instance-init!
         (##structure-type _%obj196777%_)
         _%obj196777%_
         _%args196768%_)
        '#!void)))
  (define class-instance-init!
    (lambda (_%obj196742%_ . _%args196743%_)
      (let ((_%obj196755%_
             (let ((_%val196752%_ _%obj196742%_))
               (if (object? _%val196752%_)
                   _%val196752%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@957.29-957.32"
                        '(object? val)
                        _%val196752%_))
                     '#!void)))))
        (##apply __class-instance-init! _%obj196755%_ _%args196743%_))))
  (define ___class-instance-init!
    (lambda (_%klass196684%_ _%obj196685%_ _%args196686%_)
      (let _%lp196688%_ ((_%rest196690%_ _%args196686%_))
        (let* ((_%$%rest196691196701%_ _%rest196690%_)
               (_%$%else196693196709%_
                (lambda ()
                  (if (null? _%rest196690%_)
                      _%obj196685%_
                      (error '"unexpected class initializer arguments"
                             'class:
                             _%klass196684%_
                             'rest:
                             _%rest196690%_))))
               (_%$%K196695196723%_
                (lambda (_%rest196712%_ _%val196713%_ _%key196714%_)
                  (if (keyword? _%key196714%_)
                      (let ((_%$e196717%_
                             (__class-slot-offset
                              _%klass196684%_
                              _%key196714%_)))
                        (if _%$e196717%_
                            (let ((_%off196720%_ _%$e196717%_))
                              (unchecked-field-set!
                               _%obj196685%_
                               _%off196720%_
                               _%val196713%_)
                              (let ()
                                (declare (not safe))
                                (_%lp196688%_ _%rest196712%_)))
                            (error '"unknown slot"
                                   'class:
                                   _%klass196684%_
                                   'slot:
                                   _%key196714%_)))
                      (error '"non keyword slot initializer"
                             'slot:
                             _%key196714%_)))))
          (if (pair? _%$%rest196691196701%_)
              (let ((_%$%hd196696196726%_ (##car _%$%rest196691196701%_))
                    (_%$%tl196697196728%_ (##cdr _%$%rest196691196701%_)))
                (let ((_%key196731%_ _%$%hd196696196726%_))
                  (if (pair? _%$%tl196697196728%_)
                      (let ((_%$%hd196698196733%_ (##car _%$%tl196697196728%_))
                            (_%$%tl196699196735%_
                             (##cdr _%$%tl196697196728%_)))
                        (let* ((_%val196738%_ _%$%hd196698196733%_)
                               (_%rest196740%_ _%$%tl196699196735%_))
                          (declare (not safe))
                          (_%$%K196695196723%_
                           _%rest196740%_
                           _%val196738%_
                           _%key196731%_)))
                      (let () (declare (not safe)) (_%$%else196693196709%_)))))
              (let () (declare (not safe)) (_%$%else196693196709%_)))))))
  (define __metaclass-instance-init!
    (lambda (_%klass196680%_ _%obj196681%_ _%args196682%_)
      (let ((_g202872_ call-method)
            (_g202873_ _%klass196680%_)
            (_g202874_ 'instance-init!)
            (_g202875_ _%obj196681%_)
            (_g202876_ _%args196682%_))
        (if (list? _g202876_)
            (##apply _g202872_ _g202873_ _g202874_ _g202875_ _g202876_)
            (apply _g202872_ _g202873_ _g202874_ _g202875_ _g202876_)))))
  (define __constructor-init!
    (lambda (_%klass196650%_ _%kons-id196651%_ _%obj196652%_ . _%args196653%_)
      (let* ((_%klass196662%_ _%klass196650%_)
             (_%kons-id196667%_ _%kons-id196651%_)
             (_%obj196670%_ _%obj196652%_))
        (___constructor-init!
         _%klass196662%_
         _%kons-id196667%_
         _%obj196670%_
         _%args196653%_)
        '#!void)))
  (define constructor-init!
    (lambda (_%klass196611%_ _%kons-id196612%_ _%obj196613%_ . _%args196614%_)
      (let* ((_%klass196626%_
              (let ((_%val196623%_ _%klass196611%_))
                (if (##structure-instance-of? _%val196623%_ 'class)
                    _%val196623%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@981.26-981.31"
                         '(class-type? val)
                         _%val196623%_))
                      '#!void))))
             (_%kons-id196634%_
              (let ((_%val196631%_ _%kons-id196612%_))
                (if (symbol? _%val196631%_)
                    _%val196631%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@981.43-981.50"
                         '(symbol? val)
                         _%val196631%_))
                      '#!void))))
             (_%obj196640%_
              (let ((_%val196637%_ _%obj196613%_))
                (if (object? _%val196637%_)
                    _%val196637%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@981.63-981.66"
                         '(object? val)
                         _%val196637%_))
                      '#!void)))))
        (##apply __constructor-init!
                 _%klass196626%_
                 _%kons-id196634%_
                 _%obj196640%_
                 _%args196614%_))))
  (define ___constructor-init!
    (lambda (_%klass196600%_ _%kons-id196601%_ _%obj196602%_ _%args196603%_)
      (let ((_%$e196605%_
             (if (eq? _%kons-id196601%_
                      (##unchecked-structure-ref _%klass196600%_ '10 '#f '#f))
                 (__class-initializer _%klass196600%_ _%obj196602%_)
                 (__find-method
                  _%klass196600%_
                  _%obj196602%_
                  _%kons-id196601%_))))
        (if _%$e196605%_
            (let ((_%kons196608%_ _%$e196605%_))
              (let ((_g202877_ _%kons196608%_)
                    (_g202878_ _%obj196602%_)
                    (_g202879_ _%args196603%_))
                (if (list? _g202879_)
                    (##apply _g202877_ _g202878_ _g202879_)
                    (apply _g202877_ _g202878_ _g202879_)))
              _%obj196602%_)
            (error '"missing constructor"
                   'class:
                   _%klass196600%_
                   'method:
                   _%kons-id196601%_)))))
  (define __struct-copy
    (lambda (_%struct196579%_)
      (let ((_%struct196588%_ _%struct196579%_))
        (##structure-copy _%struct196588%_))))
  (define struct-copy
    (lambda (_%struct196555%_)
      (let ((_%struct196567%_
             (let ((_%val196564%_ _%struct196555%_))
               (if (object? _%val196564%_)
                   _%val196564%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@997.20-997.26"
                        '(object? val)
                        _%val196564%_))
                     '#!void)))))
        (__struct-copy _%struct196567%_))))
  (define __struct->list
    (lambda (_%obj196526%_)
      (let* ((_%obj196535%_ _%obj196526%_)
             (_%len196547%_ (##structure-length _%obj196535%_)))
        (let _%recur196551%_ ((_%i196553%_ '0))
          (if (##fx< _%i196553%_ _%len196547%_)
              (cons (##unchecked-structure-ref
                     _%obj196535%_
                     _%i196553%_
                     '#f
                     '#f)
                    (let ((__tmp202932 (##fx+ _%i196553%_ '1)))
                      (declare (not safe))
                      (_%recur196551%_ __tmp202932)))
              '())))))
  (define struct->list
    (lambda (_%obj196502%_)
      (let ((_%obj196514%_
             (let ((_%val196511%_ _%obj196502%_))
               (if (object? _%val196511%_)
                   _%val196511%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1001.21-1001.24"
                        '(object? val)
                        _%val196511%_))
                     '#!void)))))
        (__struct->list _%obj196514%_))))
  (define __class->list
    (lambda (_%obj196432%_)
      (let* ((_%obj196441%_ _%obj196432%_)
             (_%klass196453%_ (##structure-type _%obj196441%_))
             (_%slot-vector196455%_
              (##unchecked-structure-ref _%klass196453%_ '7 '#f '#f)))
        (let _%loop196457%_ ((_%index196459%_
                              (##fx- (##vector-length _%slot-vector196455%_)
                                     '1))
                             (_%plist196460%_ '()))
          (let ((_%index196473%_ _%index196459%_))
            (if (##fx< _%index196473%_ '1)
                (cons _%klass196453%_ _%plist196460%_)
                (let ((_%slot196485%_
                       (##vector-ref _%slot-vector196455%_ _%index196473%_)))
                  (let ((__tmp202934 (##fx- _%index196473%_ '1))
                        (__tmp202933
                         (cons (let* ((_%sym196487%_ _%slot196485%_)
                                      (_%sym196494%_
                                       (let ((_%val196491%_ _%sym196487%_))
                                         (if (symbol? _%val196491%_)
                                             _%val196491%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (__raise-contract-violation
                                                  'gerbil/runtime/mop
                                                  '(symbol? val)
                                                  _%val196491%_))
                                               '#!void)))))
                                 (##fast-call __symbol->keyword _%sym196494%_))
                               (cons (unchecked-field-ref
                                      _%obj196441%_
                                      _%index196473%_)
                                     _%plist196460%_))))
                    (declare (not safe))
                    (_%loop196457%_ __tmp202934 __tmp202933)))))))))
  (define class->list
    (lambda (_%obj196408%_)
      (let ((_%obj196420%_
             (let ((_%val196417%_ _%obj196408%_))
               (if (object? _%val196417%_)
                   _%val196417%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1010.20-1010.23"
                        '(object? val)
                        _%val196417%_))
                     '#!void)))))
        (__class->list _%obj196420%_))))
  (define __call-method
    (lambda (_%obj196361%_ _%id196362%_ . _%args196363%_)
      (let* ((_%id196372%_ _%id196362%_)
             (_%$e196402%_
              (let* ((_%obj196384%_ _%obj196361%_)
                     (_%id196387%_ _%id196372%_)
                     (_%id196394%_
                      (let ((_%val196391%_ _%id196387%_)) _%val196391%_)))
                (__method-ref _%obj196384%_ _%id196394%_))))
        (if _%$e196402%_
            (let ((_%method196405%_ _%$e196402%_))
              (##apply _%method196405%_ _%obj196361%_ _%args196363%_))
            (error '"cannot find method"
                   'object:
                   _%obj196361%_
                   'method:
                   _%id196372%_)))))
  (define call-method
    (lambda (_%obj196335%_ _%id196336%_ . _%args196337%_)
      (let ((_%id196349%_
             (let ((_%val196346%_ _%id196336%_))
               (if (symbol? _%val196346%_)
                   _%val196346%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1025.24-1025.26"
                        '(symbol? val)
                        _%val196346%_))
                     '#!void)))))
        (##apply __call-method _%obj196335%_ _%id196349%_ _%args196337%_))))
  (define __method-ref
    (lambda (_%obj196285%_ _%id196286%_)
      (let* ((_%id196295%_ _%id196286%_)
             (_%klass196307%_ (class-of _%obj196285%_))
             (_%obj196310%_ _%obj196285%_)
             (_%id196313%_ _%id196295%_)
             (_%klass196320%_
              (let ((_%val196317%_ _%klass196307%_)) _%val196317%_))
             (_%id196331%_ (let ((_%val196328%_ _%id196313%_)) _%val196328%_)))
        (__find-method _%klass196320%_ _%obj196310%_ _%id196331%_))))
  (define method-ref
    (lambda (_%obj196260%_ _%id196261%_)
      (let ((_%id196273%_
             (let ((_%val196270%_ _%id196261%_))
               (if (symbol? _%val196270%_)
                   _%val196270%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1051.23-1051.25"
                        '(symbol? val)
                        _%val196270%_))
                     '#!void)))))
        (__method-ref _%obj196260%_ _%id196273%_))))
  (define checked-method-ref
    (lambda (_%obj196236%_ _%id196237%_)
      (let ((_%$e196257%_
             (let* ((_%obj196239%_ _%obj196236%_)
                    (_%id196242%_ _%id196237%_)
                    (_%id196249%_
                     (let ((_%val196246%_ _%id196242%_))
                       (if (symbol? _%val196246%_)
                           _%val196246%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/runtime/mop
                                '(symbol? val)
                                _%val196246%_))
                             '#!void)))))
               (__method-ref _%obj196239%_ _%id196249%_))))
        (if _%$e196257%_
            _%$e196257%_
            (begin
              (error '"missing method"
                     'object:
                     _%obj196236%_
                     'method:
                     _%id196237%_)
              '#!void)))))
  (define __bound-method-ref
    (lambda (_%obj196188%_ _%id196189%_)
      (let* ((_%id196198%_ _%id196189%_)
             (_%$e196228%_
              (let* ((_%obj196210%_ _%obj196188%_)
                     (_%id196213%_ _%id196198%_)
                     (_%id196220%_
                      (let ((_%val196217%_ _%id196213%_)) _%val196217%_)))
                (__method-ref _%obj196210%_ _%id196220%_))))
        (if _%$e196228%_
            (let ((_%method196231%_ _%$e196228%_))
              (lambda _%args196233%_
                (##apply _%method196231%_ _%obj196188%_ _%args196233%_)))
            '#f))))
  (define bound-method-ref
    (lambda (_%obj196163%_ _%id196164%_)
      (let ((_%id196176%_
             (let ((_%val196173%_ _%id196164%_))
               (if (symbol? _%val196173%_)
                   _%val196173%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1058.29-1058.31"
                        '(symbol? val)
                        _%val196173%_))
                     '#!void)))))
        (__bound-method-ref _%obj196163%_ _%id196176%_))))
  (define __checked-bound-method-ref
    (lambda (_%obj196137%_ _%id196138%_)
      (let* ((_%id196147%_ _%id196138%_)
             (_%method196159%_
              (checked-method-ref _%obj196137%_ _%id196147%_)))
        (lambda _%args196161%_
          (##apply _%method196159%_ _%obj196137%_ _%args196161%_)))))
  (define checked-bound-method-ref
    (lambda (_%obj196112%_ _%id196113%_)
      (let ((_%id196125%_
             (let ((_%val196122%_ _%id196113%_))
               (if (symbol? _%val196122%_)
                   _%val196122%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1066.37-1066.39"
                        '(symbol? val)
                        _%val196122%_))
                     '#!void)))))
        (__checked-bound-method-ref _%obj196112%_ _%id196125%_))))
  (define __find-method
    (lambda (_%klass195995%_ _%obj195996%_ _%id195997%_)
      (let* ((_%klass196006%_ _%klass195995%_) (_%id196011%_ _%id195997%_))
        (if (let* ((_%klass196021%_ _%klass196006%_)
                   (_%klass196028%_
                    (let ((_%val196025%_ _%klass196021%_)) _%val196025%_)))
              (__class-type-sealed? _%klass196028%_))
            (let ((_%tab196050%_
                   (let* ((_%klass196036%_ _%klass196006%_)
                          (_%klass196043%_
                           (let ((_%val196040%_ _%klass196036%_))
                             _%val196040%_)))
                     (__specialize-class _%klass196043%_))))
              (##fast-call symbolic-table-ref _%tab196050%_ _%id196011%_ '#f))
            (let ((_%$e196079%_
                   (let* ((_%klass196052%_ _%klass196006%_)
                          (_%obj196055%_ _%obj195996%_)
                          (_%id196058%_ _%id196011%_)
                          (_%klass196065%_
                           (let ((_%val196062%_ _%klass196052%_))
                             _%val196062%_))
                          (_%id196075%_
                           (let ((_%val196072%_ _%id196058%_)) _%val196072%_)))
                     (__direct-method-ref
                      _%klass196065%_
                      _%obj196055%_
                      _%id196075%_))))
              (if _%$e196079%_
                  _%$e196079%_
                  (let* ((_%klass196083%_ _%klass196006%_)
                         (_%obj196086%_ _%obj195996%_)
                         (_%id196089%_ _%id196011%_)
                         (_%klass196096%_
                          (let ((_%val196093%_ _%klass196083%_))
                            _%val196093%_))
                         (_%id196108%_
                          (let ((_%val196105%_ _%id196089%_)) _%val196105%_)))
                    (__mixin-method-ref
                     _%klass196096%_
                     _%obj196086%_
                     _%id196108%_))))))))
  (define find-method
    (lambda (_%klass195963%_ _%obj195964%_ _%id195965%_)
      (let* ((_%klass195977%_
              (let ((_%val195974%_ _%klass195963%_))
                (if (##structure-instance-of? _%val195974%_ 'class)
                    _%val195974%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1071.20-1071.25"
                         '(class-type? val)
                         _%val195974%_))
                      '#!void))))
             (_%id195985%_
              (let ((_%val195982%_ _%id195965%_))
                (if (symbol? _%val195982%_)
                    _%val195982%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1073.20-1073.22"
                         '(symbol? val)
                         _%val195982%_))
                      '#!void)))))
        (__find-method _%klass195977%_ _%obj195964%_ _%id195985%_))))
  (define __class-initializer
    (lambda (_%klass195956%_ _%obj195957%_)
      (let ((_%$e195960%_
             (##unchecked-structure-ref _%klass195956%_ '14 '#f '#f)))
        (if _%$e195960%_
            _%$e195960%_
            (__resolve-class-initializer _%klass195956%_ _%obj195957%_)))))
  (define __resolve-class-initializer
    (lambda (_%klass195799%_ _%obj195800%_)
      (let ((_%id195802%_
             (##unchecked-structure-ref _%klass195799%_ '10 '#f '#f)))
        (if (or (let* ((_%klass195804%_ _%klass195799%_)
                       (_%klass195811%_
                        (let ((_%val195808%_ _%klass195804%_))
                          (if (##structure-instance-of? _%val195808%_ 'class)
                              _%val195808%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/mop
                                   '(class-type? val)
                                   _%val195808%_))
                                '#!void)))))
                  (__class-type-sealed? _%klass195811%_))
                (let* ((_%klass195822%_ _%klass195799%_)
                       (_%klass195829%_
                        (let ((_%val195826%_ _%klass195822%_))
                          (if (##structure-instance-of? _%val195826%_ 'class)
                              _%val195826%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/mop
                                   '(class-type? val)
                                   _%val195826%_))
                                '#!void)))))
                  (__class-type-metaclass? _%klass195829%_))
                (let* ((_%f195851%_ class-type-metaclass?)
                       (_%lst195854%_
                        (##unchecked-structure-ref
                         _%klass195799%_
                         '6
                         '#f
                         '#f)))
                  (##fast-call __ormap__case0 _%f195851%_ _%lst195854%_)))
            (__find-method _%klass195799%_ _%obj195800%_ _%id195802%_)
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again195862%_ ((_%spin195865%_ '0))
                  (if (##fx= (##vector-cas!
                              __class-type-properties-lock
                              '0
                              '1
                              '0)
                             '0)
                      (##vector-set!
                       __class-type-properties-lock
                       '1
                       (current-thread))
                      (if (##fx< _%spin195865%_ '10)
                          (let ()
                            (##thread-yield!)
                            (let ((__tmp202935 (##fx+ _%spin195865%_ '1)))
                              (declare (not safe))
                              (_%again195862%_ __tmp202935)))
                          (let ((_%owner195871%_
                                 (##vector-ref
                                  __class-type-properties-lock
                                  '1)))
                            (if (eq? _%owner195871%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner195871%_)
                                    (let ()
                                      (##thread-yield!)
                                      (let ()
                                        (declare (not safe))
                                        (_%again195862%_ '0)))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r195951%_
                     (let ((_%method195935%_
                            (let ((_%$e195904%_
                                   (let* ((_%klass195877%_ _%klass195799%_)
                                          (_%obj195880%_ _%obj195800%_)
                                          (_%id195883%_ _%id195802%_)
                                          (_%klass195890%_
                                           (let ((_%val195887%_
                                                  _%klass195877%_))
                                             (if (##structure-instance-of?
                                                  _%val195887%_
                                                  'class)
                                                 _%val195887%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (__raise-contract-violation
                                                      'gerbil/runtime/mop
                                                      '(class-type? val)
                                                      _%val195887%_))
                                                   '#!void))))
                                          (_%id195900%_
                                           (let ((_%val195897%_ _%id195883%_))
                                             (if (symbol? _%val195897%_)
                                                 _%val195897%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (__raise-contract-violation
                                                      'gerbil/runtime/mop
                                                      '(symbol? val)
                                                      _%val195897%_))
                                                   '#!void)))))
                                     (__direct-method-ref
                                      _%klass195890%_
                                      _%obj195880%_
                                      _%id195900%_))))
                              (if _%$e195904%_
                                  _%$e195904%_
                                  (let* ((_%klass195907%_ _%klass195799%_)
                                         (_%obj195910%_ _%obj195800%_)
                                         (_%id195913%_ _%id195802%_)
                                         (_%klass195920%_
                                          (let ((_%val195917%_
                                                 _%klass195907%_))
                                            (if (##structure-instance-of?
                                                 _%val195917%_
                                                 'class)
                                                _%val195917%_
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (__raise-contract-violation
                                                     'gerbil/runtime/mop
                                                     '(class-type? val)
                                                     _%val195917%_))
                                                  '#!void))))
                                         (_%id195931%_
                                          (let ((_%val195928%_ _%id195913%_))
                                            (if (symbol? _%val195928%_)
                                                _%val195928%_
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (__raise-contract-violation
                                                     'gerbil/runtime/mop
                                                     '(symbol? val)
                                                     _%val195928%_))
                                                  '#!void)))))
                                    (__mixin-method-ref
                                     _%klass195920%_
                                     _%obj195910%_
                                     _%id195931%_))))))
                       (if (let* ((_%klass195937%_ _%klass195799%_)
                                  (_%klass195944%_
                                   (let ((_%val195941%_ _%klass195937%_))
                                     (if (##structure-instance-of?
                                          _%val195941%_
                                          'class)
                                         _%val195941%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (__raise-contract-violation
                                              'gerbil/runtime/mop
                                              '(class-type? val)
                                              _%val195941%_))
                                           '#!void)))))
                             (__class-type-sealed? _%klass195944%_))
                           '#!void
                           (##unchecked-structure-set!
                            _%klass195799%_
                            _%method195935%_
                            '14
                            '#f
                            '#f))
                       _%method195935%_)))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __class-type-properties-lock '1 '#f)
                    (##vector-cas! __class-type-properties-lock '0 '0 '1)))
                _%$r195951%_))))))
  (define __mixin-find-method
    (lambda (_%mixins195722%_ _%obj195723%_ _%id195724%_)
      (let* ((_%id195733%_ _%id195724%_)
             (_%f195790%_
              (lambda (_%$%g195756195758%_)
                (let* ((_%klass195761%_ _%$%g195756195758%_)
                       (_%obj195764%_ _%obj195723%_)
                       (_%id195767%_ _%id195733%_)
                       (_%klass195774%_
                        (let ((_%val195771%_ _%klass195761%_))
                          (if (##structure-instance-of? _%val195771%_ 'class)
                              _%val195771%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/mop
                                   '(class-type? val)
                                   _%val195771%_))
                                '#!void))))
                       (_%id195786%_
                        (let ((_%val195783%_ _%id195767%_)) _%val195783%_)))
                  (__direct-method-ref
                   _%klass195774%_
                   _%obj195764%_
                   _%id195786%_))))
             (_%lst195793%_ _%mixins195722%_))
        (##fast-call __ormap__case0 _%f195790%_ _%lst195793%_))))
  (define mixin-find-method
    (lambda (_%mixins195696%_ _%obj195697%_ _%id195698%_)
      (let ((_%id195710%_
             (let ((_%val195707%_ _%id195698%_))
               (if (symbol? _%val195707%_)
                   _%val195707%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1100.37-1100.39"
                        '(symbol? val)
                        _%val195707%_))
                     '#!void)))))
        (__mixin-find-method _%mixins195696%_ _%obj195697%_ _%id195710%_))))
  (define __direct-method-ref
    (lambda (_%klass195593%_ _%obj195594%_ _%id195595%_)
      (let* ((_%klass195604%_ _%klass195593%_) (_%id195609%_ _%id195595%_))
        (letrec ((_%metaclass-resolve-method195619%_
                  (lambda ()
                    (let* ((_%obj195674%_ _%klass195604%_)
                           (_%id195677%_ 'direct-method-ref)
                           (_%args195680%_ (list _%obj195594%_ _%id195609%_))
                           (_%id195687%_
                            (let ((_%val195684%_ _%id195677%_))
                              _%val195684%_)))
                      (##apply __call-method
                               _%obj195674%_
                               _%id195687%_
                               _%args195680%_))))
                 (_%metaclass-resolve-method!195620%_
                  (lambda ()
                    (let ((_%method195671%_
                           (let ()
                             (declare (not safe))
                             (_%metaclass-resolve-method195619%_))))
                      (let ((__tmp202937
                             (##unchecked-structure-ref
                              _%klass195604%_
                              '11
                              '#f
                              '#f))
                            (__tmp202936
                             (if _%method195671%_ 'resolved 'unknown)))
                        (##fast-call
                         symbolic-table-set!
                         __tmp202937
                         _%id195609%_
                         __tmp202936))
                      _%method195671%_))))
          (let ((_%$e195622%_
                 (##unchecked-structure-ref _%klass195604%_ '11 '#f '#f)))
            (if _%$e195622%_
                (let* ((_%ht195625%_ _%$e195622%_)
                       (_%method195627%_
                        (let ()
                          (##fast-call
                           symbolic-table-ref
                           _%ht195625%_
                           _%id195609%_
                           '#f))))
                  (if (procedure? _%method195627%_)
                      _%method195627%_
                      (if (let* ((_%klass195630%_ _%klass195604%_)
                                 (_%klass195637%_
                                  (let ((_%val195634%_ _%klass195630%_))
                                    _%val195634%_)))
                            (__class-type-metaclass? _%klass195637%_))
                          (let ((_%$e195649%_ _%method195627%_))
                            (if (eq? 'resolved _%$e195649%_)
                                (let ()
                                  (declare (not safe))
                                  (_%metaclass-resolve-method195619%_))
                                (if (eq? 'unknown _%$e195649%_)
                                    '#f
                                    (let ()
                                      (declare (not safe))
                                      (_%metaclass-resolve-method!195620%_)))))
                          '#f)))
                (if (let* ((_%klass195653%_ _%klass195604%_)
                           (_%klass195660%_
                            (let ((_%val195657%_ _%klass195653%_))
                              _%val195657%_)))
                      (__class-type-metaclass? _%klass195660%_))
                    (let ((_%tab195667%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass195604%_
                       _%tab195667%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%metaclass-resolve-method!195620%_)))
                    '#f)))))))
  (define direct-method-ref
    (lambda (_%klass195561%_ _%obj195562%_ _%id195563%_)
      (let* ((_%klass195575%_
              (let ((_%val195572%_ _%klass195561%_))
                (if (##structure-instance-of? _%val195572%_ 'class)
                    _%val195572%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1103.26-1103.31"
                         '(class-type? val)
                         _%val195572%_))
                      '#!void))))
             (_%id195583%_
              (let ((_%val195580%_ _%id195563%_))
                (if (symbol? _%val195580%_)
                    _%val195580%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1103.47-1103.49"
                         '(symbol? val)
                         _%val195580%_))
                      '#!void)))))
        (__direct-method-ref _%klass195575%_ _%obj195562%_ _%id195583%_))))
  (define __mixin-method-ref
    (lambda (_%klass195513%_ _%obj195514%_ _%id195515%_)
      (let* ((_%klass195524%_ _%klass195513%_)
             (_%id195529%_ _%id195515%_)
             (_%mixins195539%_
              (##unchecked-structure-ref _%klass195524%_ '6 '#f '#f))
             (_%obj195542%_ _%obj195514%_)
             (_%id195545%_ _%id195529%_)
             (_%id195552%_ (let ((_%val195549%_ _%id195545%_)) _%val195549%_)))
        (__mixin-find-method _%mixins195539%_ _%obj195542%_ _%id195552%_))))
  (define mixin-method-ref
    (lambda (_%klass195481%_ _%obj195482%_ _%id195483%_)
      (let* ((_%klass195495%_
              (let ((_%val195492%_ _%klass195481%_))
                (if (##structure-instance-of? _%val195492%_ 'class)
                    _%val195492%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1134.25-1134.30"
                         '(class-type? val)
                         _%val195492%_))
                      '#!void))))
             (_%id195503%_
              (let ((_%val195500%_ _%id195483%_))
                (if (symbol? _%val195500%_)
                    _%val195500%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1134.46-1134.48"
                         '(symbol? val)
                         _%val195500%_))
                      '#!void)))))
        (__mixin-method-ref _%klass195495%_ _%obj195482%_ _%id195503%_))))
  (define __bind-method!__%
    (lambda (_%klass195351%_ _%id195352%_ _%proc195353%_ _%rebind?195354%_)
      (let* ((_%id195363%_ _%id195352%_) (_%proc195368%_ _%proc195353%_))
        (letrec ((_%flush-caches!195378%_
                  (lambda (_%type195424%_)
                    (if (##unchecked-structure-ref _%type195424%_ '12 '#f '#f)
                        (begin
                          (##unchecked-structure-set!
                           _%type195424%_
                           '#f
                           '12
                           '#f
                           '#f)
                          (if (let* ((_%klass195426%_ _%type195424%_)
                                     (_%klass195433%_
                                      (let ((_%val195430%_ _%klass195426%_))
                                        (if (##structure-instance-of?
                                             _%val195430%_
                                             'class)
                                            _%val195430%_
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (__raise-contract-violation
                                                 'gerbil/runtime/mop
                                                 '(class-type? val)
                                                 _%val195430%_))
                                              '#!void)))))
                                (__class-type-sealed? _%klass195433%_))
                              (##unchecked-structure-set!
                               _%type195424%_
                               (##fxand (##fxnot class-type-flag-sealed)
                                        (##type-flags _%type195424%_))
                               '3
                               class::t
                               bind-method!)
                              '#!void))
                        '#!void)
                    (if (eq? _%id195363%_
                             (##unchecked-structure-ref
                              _%type195424%_
                              '10
                              '#f
                              '#f))
                        (begin
                          (let ()
                            (declare (not interrupts-enabled))
                            (let _%again195442%_ ((_%spin195445%_ '0))
                              (if (##fx= (##vector-cas!
                                          __class-type-properties-lock
                                          '0
                                          '1
                                          '0)
                                         '0)
                                  (##vector-set!
                                   __class-type-properties-lock
                                   '1
                                   (current-thread))
                                  (if (##fx< _%spin195445%_ '10)
                                      (let ()
                                        (##thread-yield!)
                                        (let ((__tmp202938
                                               (##fx+ _%spin195445%_ '1)))
                                          (declare (not safe))
                                          (_%again195442%_ __tmp202938)))
                                      (let ((_%owner195451%_
                                             (##vector-ref
                                              __class-type-properties-lock
                                              '1)))
                                        (if (eq? _%owner195451%_
                                                 (macro-current-thread))
                                            (##thread-deadlock-action!)
                                            (if (macro-thread-end-condvar
                                                 _%owner195451%_)
                                                (let ()
                                                  (##thread-yield!)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%again195442%_ '0)))
                                                (##thread-deadlock-action!))))))))
                          (let ((_%$r195457%_
                                 (##unchecked-structure-set!
                                  _%type195424%_
                                  (if (eq? _%type195424%_ _%klass195351%_)
                                      _%proc195368%_
                                      '#f)
                                  '14
                                  '#f
                                  '#f)))
                            (let ()
                              (declare (not interrupts-enabled))
                              (begin
                                (##vector-set!
                                 __class-type-properties-lock
                                 '1
                                 '#f)
                                (##vector-cas!
                                 __class-type-properties-lock
                                 '0
                                 '0
                                 '1)))
                            _%$r195457%_))
                        '#!void)
                    (if (and _%rebind?195354%_
                             (##unchecked-structure-ref
                              _%type195424%_
                              '13
                              '#f
                              '#f))
                        (##unchecked-structure-set!
                         _%type195424%_
                         '#f
                         '13
                         '#f
                         '#f)
                        '#!void)
                    (let ((_%$%props195461195463%_
                           (##unchecked-structure-ref
                            _%type195424%_
                            '9
                            '#f
                            '#f)))
                      (if _%$%props195461195463%_
                          (let ((_%props195465%_ _%$%props195461195463%_))
                            (for-each
                             _%flush-caches!195378%_
                             (let ()
                               (##fast-call
                                agetq__case1
                                'subclasses:
                                _%props195465%_
                                '()))))
                          '#f))))
                 (_%bind!195379%_
                  (lambda (_%ht195422%_)
                    (if (if _%rebind?195354%_
                            '#f
                            (let ()
                              (##fast-call
                               symbolic-table-ref
                               _%ht195422%_
                               _%id195363%_
                               '#f)))
                        (error '"method already bound"
                               'class:
                               _%klass195351%_
                               'method:
                               _%id195363%_)
                        (begin
                          (let ()
                            (##fast-call
                             symbolic-table-set!
                             _%ht195422%_
                             _%id195363%_
                             _%proc195368%_))
                          (let ()
                            (declare (not safe))
                            (_%flush-caches!195378%_ _%klass195351%_))
                          '#!void)))))
          (if (##structure-instance-of? _%klass195351%_ 'class)
              (let ((_%ht195382%_
                     (##unchecked-structure-ref _%klass195351%_ '11 '#f '#f)))
                (if _%ht195382%_
                    (let ()
                      (declare (not safe))
                      (_%bind!195379%_ _%ht195382%_))
                    (let ((_%ht195384%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass195351%_
                       _%ht195384%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%bind!195379%_ _%ht195384%_)))))
              (if (##type? _%klass195351%_)
                  (let* ((_%klass195387%_ (__shadow-class__0 _%klass195351%_))
                         (_%id195390%_ _%id195363%_)
                         (_%proc195393%_ _%proc195368%_)
                         (_%rebind?195396%_ _%rebind?195354%_)
                         (_%id195403%_
                          (let ((_%val195400%_ _%id195390%_)) _%val195400%_))
                         (_%proc195417%_
                          (let ((_%val195414%_ _%proc195393%_))
                            _%val195414%_)))
                    (__bind-method!__%
                     _%klass195387%_
                     _%id195403%_
                     _%proc195417%_
                     _%rebind?195396%_))
                  (error '"bad class; expected class or builtin type"
                         _%klass195351%_)))))))
  (define __bind-method!__0
    (lambda (_%klass195470%_ _%id195471%_ _%proc195472%_)
      (let ((_%rebind?195474%_ '#f))
        (__bind-method!__%
         _%klass195470%_
         _%id195471%_
         _%proc195472%_
         _%rebind?195474%_))))
  (define __bind-method!
    (lambda (_g202939_
             _g202940_
             _g202941_
             #!optional
             (_g202942_ '#!missing-argument))
      (cond ((##eq? _g202942_ '#!missing-argument)
             (__bind-method!__0 _g202939_ _g202940_ _g202941_))
            (else
             (__bind-method!__% _g202939_ _g202940_ _g202941_ _g202942_)))))
  (define bind-method!__%
    (lambda (_%klass195303%_ _%id195304%_ _%proc195305%_ _%rebind?195306%_)
      (let* ((_%id195318%_
              (let ((_%val195315%_ _%id195304%_))
                (if (symbol? _%val195315%_)
                    _%val195315%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1137.27-1137.29"
                         '(symbol? val)
                         _%val195315%_))
                      '#!void))))
             (_%proc195326%_
              (let ((_%val195323%_ _%proc195305%_))
                (if (procedure? _%val195323%_)
                    _%val195323%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1137.42-1137.46"
                         '(procedure? val)
                         _%val195323%_))
                      '#!void)))))
        (__bind-method!__%
         _%klass195303%_
         _%id195318%_
         _%proc195326%_
         _%rebind?195306%_))))
  (define bind-method!__0
    (lambda (_%klass195339%_ _%id195340%_ _%proc195341%_)
      (let ((_%rebind?195343%_ '#f))
        (bind-method!__%
         _%klass195339%_
         _%id195340%_
         _%proc195341%_
         _%rebind?195343%_))))
  (define bind-method!
    (lambda (_g202943_
             _g202944_
             _g202945_
             #!optional
             (_g202946_ '#!missing-argument))
      (cond ((##eq? _g202946_ '#!missing-argument)
             (bind-method!__0 _g202943_ _g202944_ _g202945_))
            (else (bind-method!__% _g202943_ _g202944_ _g202945_ _g202946_)))))
  (define make-method-specializer-table__%
    (lambda (_%size-hint195284%_ _%seed195285%_)
      (let ()
        (##fast-call
         make-raw-table__1
         _%size-hint195284%_
         procedure-hash
         eq?
         _%seed195285%_))))
  (define make-method-specializer-table__0
    (lambda ()
      (let* ((_%size-hint195291%_ '#f) (_%seed195293%_ '0))
        (make-method-specializer-table__%
         _%size-hint195291%_
         _%seed195293%_))))
  (define make-method-specializer-table__1
    (lambda (_%size-hint195295%_)
      (let ((_%seed195297%_ '0))
        (make-method-specializer-table__%
         _%size-hint195295%_
         _%seed195297%_))))
  (define make-method-specializer-table
    (lambda (#!optional
             (_g202947_ '#!missing-argument)
             (_g202948_ '#!missing-argument))
      (cond ((##eq? _g202947_ '#!missing-argument)
             (make-method-specializer-table__0))
            ((##eq? _g202948_ '#!missing-argument)
             (make-method-specializer-table__1 _g202947_))
            (else (make-method-specializer-table__% _g202947_ _g202948_)))))
  (define make-method-specializer-table/lock__%
    (lambda (_%size-hint195264%_ _%seed195266%_)
      (let ()
        (##fast-call
         make-raw-table/lock__%
         _%size-hint195264%_
         procedure-hash
         eq?
         _%seed195266%_))))
  (define make-method-specializer-table/lock__0
    (lambda ()
      (let* ((_%size-hint195272%_ '#f) (_%seed195274%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint195272%_
         _%seed195274%_))))
  (define make-method-specializer-table/lock__1
    (lambda (_%size-hint195276%_)
      (let ((_%seed195278%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint195276%_
         _%seed195278%_))))
  (define make-method-specializer-table/lock
    (lambda (#!optional
             (_g202949_ '#!missing-argument)
             (_g202950_ '#!missing-argument))
      (cond ((##eq? _g202949_ '#!missing-argument)
             (make-method-specializer-table/lock__0))
            ((##eq? _g202950_ '#!missing-argument)
             (make-method-specializer-table/lock__1 _g202949_))
            (else
             (make-method-specializer-table/lock__% _g202949_ _g202950_)))))
  (define method-specializer-table-ref
    (lambda (_%tab195217%_ _%key195218%_ _%default195219%_)
      (let ((_%table195221%_
             (let () (##fast-call &raw-table-table _%tab195217%_)))
            (_%seed195222%_
             (let () (##fast-call &raw-table-seed _%tab195217%_))))
        (let* ((_%h195224%_
                (fxxor (let () (##fast-call procedure-hash _%key195218%_))
                       _%seed195222%_))
               (_%size195227%_ (vector-length _%table195221%_))
               (_%entries195230%_ (##fxquotient _%size195227%_ '2))
               (_%start195233%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h195224%_ _%entries195230%_)
                 '1)))
          (let _%loop195237%_ ((_%probe195240%_ _%start195233%_)
                               (_%i195242%_ '1)
                               (_%deleted195244%_ '#f))
            (let ((_%k195247%_ (vector-ref _%table195221%_ _%probe195240%_)))
              (if (eq? _%k195247%_ (macro-unused-obj))
                  _%default195219%_
                  (if (eq? _%k195247%_ (macro-deleted-obj))
                      (let ((__tmp202953
                             (let ((_%next-probe195252%_
                                    (fx+ _%start195233%_
                                         _%i195242%_
                                         (let ((_g201319_ _%i195242%_)
                                               (_g201320_ _%i195242%_))
                                           (let ((_g201321_
                                                  (##fx*? _g201319_
                                                          _g201320_)))
                                             (if _g201321_
                                                 _g201321_
                                                 (fx* _g201319_
                                                      _g201320_)))))))
                               (fxmodulo _%next-probe195252%_ _%size195227%_)))
                            (__tmp202952
                             (let ((_g201322_ _%i195242%_) (_g201323_ '1))
                               (let ((_g201324_ (##fx+? _g201322_ _g201323_)))
                                 (if _g201324_
                                     _g201324_
                                     (fx+ _g201322_ _g201323_)))))
                            (__tmp202951
                             (let ((_%$e195255%_ _%deleted195244%_))
                               (if _%$e195255%_
                                   _%$e195255%_
                                   _%probe195240%_))))
                        (declare (not safe))
                        (_%loop195237%_ __tmp202953 __tmp202952 __tmp202951))
                      (if (eq? _%key195218%_ _%k195247%_)
                          (vector-ref
                           _%table195221%_
                           (let ((_g201325_ _%probe195240%_) (_g201326_ '1))
                             (let ((_g201327_ (##fx+? _g201325_ _g201326_)))
                               (if _g201327_
                                   _g201327_
                                   (fx+ _g201325_ _g201326_)))))
                          (let ((__tmp202955
                                 (let ((_%next-probe195260%_
                                        (fx+ _%start195233%_
                                             _%i195242%_
                                             (let ((_g201328_ _%i195242%_)
                                                   (_g201329_ _%i195242%_))
                                               (let ((_g201330_
                                                      (##fx*? _g201328_
                                                              _g201329_)))
                                                 (if _g201330_
                                                     _g201330_
                                                     (fx* _g201328_
                                                          _g201329_)))))))
                                   (fxmodulo
                                    _%next-probe195260%_
                                    _%size195227%_)))
                                (__tmp202954
                                 (let ((_g201331_ _%i195242%_) (_g201332_ '1))
                                   (let ((_g201333_
                                          (##fx+? _g201331_ _g201332_)))
                                     (if _g201333_
                                         _g201333_
                                         (fx+ _g201331_ _g201332_))))))
                            (declare (not safe))
                            (_%loop195237%_
                             __tmp202955
                             __tmp202954
                             _%deleted195244%_)))))))))))
  (define method-specializer-table-ref/lock
    (lambda (_%tab195188%_ _%key195189%_ _%default195190%_)
      (let ((_%lock195192%_
             (let () (##fast-call &raw-table-lock _%tab195188%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again195197%_ ((_%spin195200%_ '0))
            (if (##fx= (##vector-cas! _%lock195192%_ '0 '1 '0) '0)
                (##vector-set! _%lock195192%_ '1 (current-thread))
                (if (##fx< _%spin195200%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202956 (##fx+ _%spin195200%_ '1)))
                        (declare (not safe))
                        (_%again195197%_ __tmp202956)))
                    (let ((_%owner195206%_ (##vector-ref _%lock195192%_ '1)))
                      (if (eq? _%owner195206%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner195206%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again195197%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r195212%_
               (method-specializer-table-ref
                _%tab195188%_
                _%key195189%_
                _%default195190%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock195192%_ '1 '#f)
              (##vector-cas! _%lock195192%_ '0 '0 '1)))
          _%$r195212%_))))
  (define __method-specializer-table-set!
    (lambda (_%tab195140%_ _%key195141%_ _%value195142%_)
      (let ((_%table195144%_
             (let () (##fast-call &raw-table-table _%tab195140%_)))
            (_%seed195145%_
             (let () (##fast-call &raw-table-seed _%tab195140%_))))
        (let* ((_%h195147%_
                (fxxor (let () (##fast-call procedure-hash _%key195141%_))
                       _%seed195145%_))
               (_%size195150%_ (vector-length _%table195144%_))
               (_%entries195153%_ (##fxquotient _%size195150%_ '2))
               (_%start195156%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h195147%_ _%entries195153%_)
                 '1)))
          (let _%loop195160%_ ((_%probe195163%_ _%start195156%_)
                               (_%i195165%_ '1)
                               (_%deleted195167%_ '#f))
            (let ((_%k195170%_ (vector-ref _%table195144%_ _%probe195163%_)))
              (if (eq? _%k195170%_ (macro-unused-obj))
                  (if _%deleted195167%_
                      (begin
                        (vector-set!
                         _%table195144%_
                         _%deleted195167%_
                         _%key195141%_)
                        (vector-set!
                         _%table195144%_
                         (fx+ _%deleted195167%_ '1)
                         _%value195142%_)
                        (let ((__tmp202957
                               (let ((_g201336_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab195140%_)))
                                     (_g201337_ '1))
                                 (let ((_g201338_
                                        (##fx+? _g201336_ _g201337_)))
                                   (if _g201338_
                                       _g201338_
                                       (fx+ _g201336_ _g201337_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab195140%_
                           __tmp202957)))
                      (begin
                        (vector-set!
                         _%table195144%_
                         _%probe195163%_
                         _%key195141%_)
                        (vector-set!
                         _%table195144%_
                         (let ((_g201339_ _%probe195163%_) (_g201340_ '1))
                           (let ((_g201341_ (##fx+? _g201339_ _g201340_)))
                             (if _g201341_
                                 _g201341_
                                 (fx+ _g201339_ _g201340_))))
                         _%value195142%_)
                        (let ()
                          (let ((__tmp202958
                                 (let ((_g201343_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab195140%_)))
                                       (_g201344_ '1))
                                   (let ((_g201345_
                                          (##fx-? _g201343_ _g201344_)))
                                     (if _g201345_
                                         _g201345_
                                         (fx- _g201343_ _g201344_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab195140%_
                             __tmp202958))
                          (let ((__tmp202959
                                 (let ((_g201347_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab195140%_)))
                                       (_g201348_ '1))
                                   (let ((_g201349_
                                          (##fx+? _g201347_ _g201348_)))
                                     (if _g201349_
                                         _g201349_
                                         (fx+ _g201347_ _g201348_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab195140%_
                             __tmp202959)))))
                  (if (eq? _%k195170%_ (macro-deleted-obj))
                      (let ((__tmp202962
                             (let ((_%next-probe195177%_
                                    (fx+ _%start195156%_
                                         _%i195165%_
                                         (let ((_g201350_ _%i195165%_)
                                               (_g201351_ _%i195165%_))
                                           (let ((_g201352_
                                                  (##fx*? _g201350_
                                                          _g201351_)))
                                             (if _g201352_
                                                 _g201352_
                                                 (fx* _g201350_
                                                      _g201351_)))))))
                               (fxmodulo _%next-probe195177%_ _%size195150%_)))
                            (__tmp202961
                             (let ((_g201353_ _%i195165%_) (_g201354_ '1))
                               (let ((_g201355_ (##fx+? _g201353_ _g201354_)))
                                 (if _g201355_
                                     _g201355_
                                     (fx+ _g201353_ _g201354_)))))
                            (__tmp202960
                             (let ((_%$e195180%_ _%deleted195167%_))
                               (if _%$e195180%_
                                   _%$e195180%_
                                   _%probe195163%_))))
                        (declare (not safe))
                        (_%loop195160%_ __tmp202962 __tmp202961 __tmp202960))
                      (if (eq? _%key195141%_ _%k195170%_)
                          (let ()
                            (vector-set!
                             _%table195144%_
                             _%probe195163%_
                             _%key195141%_)
                            (vector-set!
                             _%table195144%_
                             (let ((_g201356_ _%probe195163%_) (_g201357_ '1))
                               (let ((_g201358_ (##fx+? _g201356_ _g201357_)))
                                 (if _g201358_
                                     _g201358_
                                     (fx+ _g201356_ _g201357_))))
                             _%value195142%_))
                          (let ((__tmp202964
                                 (let ((_%next-probe195185%_
                                        (fx+ _%start195156%_
                                             _%i195165%_
                                             (let ((_g201359_ _%i195165%_)
                                                   (_g201360_ _%i195165%_))
                                               (let ((_g201361_
                                                      (##fx*? _g201359_
                                                              _g201360_)))
                                                 (if _g201361_
                                                     _g201361_
                                                     (fx* _g201359_
                                                          _g201360_)))))))
                                   (fxmodulo
                                    _%next-probe195185%_
                                    _%size195150%_)))
                                (__tmp202963
                                 (let ((_g201362_ _%i195165%_) (_g201363_ '1))
                                   (let ((_g201364_
                                          (##fx+? _g201362_ _g201363_)))
                                     (if _g201364_
                                         _g201364_
                                         (fx+ _g201362_ _g201363_))))))
                            (declare (not safe))
                            (_%loop195160%_
                             __tmp202964
                             __tmp202963
                             _%deleted195167%_)))))))))))
  (define method-specializer-table-set!
    (lambda (_%tab195136%_ _%key195137%_ _%value195138%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab195136%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab195136%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab195136%_))
          '#!void)
      (__method-specializer-table-set!
       _%tab195136%_
       _%key195137%_
       _%value195138%_)))
  (define method-specializer-table-set!/lock
    (lambda (_%tab195106%_ _%key195107%_ _%value195108%_)
      (let ((_%lock195111%_
             (let () (##fast-call &raw-table-lock _%tab195106%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again195116%_ ((_%spin195119%_ '0))
            (if (##fx= (##vector-cas! _%lock195111%_ '0 '1 '0) '0)
                (##vector-set! _%lock195111%_ '1 (current-thread))
                (if (##fx< _%spin195119%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202965 (##fx+ _%spin195119%_ '1)))
                        (declare (not safe))
                        (_%again195116%_ __tmp202965)))
                    (let ((_%owner195125%_ (##vector-ref _%lock195111%_ '1)))
                      (if (eq? _%owner195125%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner195125%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again195116%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r195131%_
               (method-specializer-table-set!
                _%tab195106%_
                _%key195107%_
                _%value195108%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock195111%_ '1 '#f)
              (##vector-cas! _%lock195111%_ '0 '0 '1)))
          _%$r195131%_))))
  (define __method-specializer-table-update!
    (lambda (_%tab195047%_
             _%key195048%_
             _%method-specializer-table-update!195049%_
             _%default195050%_)
      (let ((_%table195052%_
             (let () (##fast-call &raw-table-table _%tab195047%_)))
            (_%seed195053%_
             (let () (##fast-call &raw-table-seed _%tab195047%_))))
        (let* ((_%h195055%_
                (fxxor (let () (##fast-call procedure-hash _%key195048%_))
                       _%seed195053%_))
               (_%size195058%_ (vector-length _%table195052%_))
               (_%entries195061%_ (##fxquotient _%size195058%_ '2))
               (_%start195064%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h195055%_ _%entries195061%_)
                 '1)))
          (let _%loop195068%_ ((_%probe195071%_ _%start195064%_)
                               (_%i195073%_ '1)
                               (_%deleted195075%_ '#f))
            (let ((_%k195078%_ (vector-ref _%table195052%_ _%probe195071%_)))
              (if (eq? _%k195078%_ (macro-unused-obj))
                  (let ((_%value195085%_
                         (_%method-specializer-table-update!195049%_
                          _%default195050%_))
                        (_%slot195087%_
                         (let ((_%$e195082%_ _%deleted195075%_))
                           (if _%$e195082%_ _%$e195082%_ _%probe195071%_))))
                    (vector-set! _%table195052%_ _%slot195087%_ _%key195048%_)
                    (vector-set!
                     _%table195052%_
                     (fx+ _%slot195087%_ '1)
                     _%value195085%_)
                    (if _%deleted195075%_
                        (let ((__tmp202966
                               (let ((_g201368_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab195047%_)))
                                     (_g201369_ '1))
                                 (let ((_g201370_
                                        (##fx+? _g201368_ _g201369_)))
                                   (if _g201370_
                                       _g201370_
                                       (fx+ _g201368_ _g201369_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab195047%_
                           __tmp202966))
                        (let ()
                          (let ((__tmp202967
                                 (let ((_g201372_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab195047%_)))
                                       (_g201373_ '1))
                                   (let ((_g201374_
                                          (##fx-? _g201372_ _g201373_)))
                                     (if _g201374_
                                         _g201374_
                                         (fx- _g201372_ _g201373_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab195047%_
                             __tmp202967))
                          (let ((__tmp202968
                                 (let ((_g201376_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab195047%_)))
                                       (_g201377_ '1))
                                   (let ((_g201378_
                                          (##fx+? _g201376_ _g201377_)))
                                     (if _g201378_
                                         _g201378_
                                         (fx+ _g201376_ _g201377_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab195047%_
                             __tmp202968)))))
                  (if (eq? _%k195078%_ (macro-deleted-obj))
                      (let ((__tmp202971
                             (let ((_%next-probe195093%_
                                    (fx+ _%start195064%_
                                         _%i195073%_
                                         (let ((_g201379_ _%i195073%_)
                                               (_g201380_ _%i195073%_))
                                           (let ((_g201381_
                                                  (##fx*? _g201379_
                                                          _g201380_)))
                                             (if _g201381_
                                                 _g201381_
                                                 (fx* _g201379_
                                                      _g201380_)))))))
                               (fxmodulo _%next-probe195093%_ _%size195058%_)))
                            (__tmp202970
                             (let ((_g201382_ _%i195073%_) (_g201383_ '1))
                               (let ((_g201384_ (##fx+? _g201382_ _g201383_)))
                                 (if _g201384_
                                     _g201384_
                                     (fx+ _g201382_ _g201383_)))))
                            (__tmp202969
                             (let ((_%$e195096%_ _%deleted195075%_))
                               (if _%$e195096%_
                                   _%$e195096%_
                                   _%probe195071%_))))
                        (declare (not safe))
                        (_%loop195068%_ __tmp202971 __tmp202970 __tmp202969))
                      (if (eq? _%key195048%_ _%k195078%_)
                          (let ((_%value195100%_
                                 (_%method-specializer-table-update!195049%_
                                  (vector-ref
                                   _%table195052%_
                                   (let ((_g201385_ _%probe195071%_)
                                         (_g201386_ '1))
                                     (let ((_g201387_
                                            (##fx+? _g201385_ _g201386_)))
                                       (if _g201387_
                                           _g201387_
                                           (fx+ _g201385_ _g201386_))))))))
                            (vector-set!
                             _%table195052%_
                             _%probe195071%_
                             _%key195048%_)
                            (vector-set!
                             _%table195052%_
                             (let ((_g201388_ _%probe195071%_) (_g201389_ '1))
                               (let ((_g201390_ (##fx+? _g201388_ _g201389_)))
                                 (if _g201390_
                                     _g201390_
                                     (fx+ _g201388_ _g201389_))))
                             _%value195100%_))
                          (let ((__tmp202973
                                 (let ((_%next-probe195103%_
                                        (fx+ _%start195064%_
                                             _%i195073%_
                                             (let ((_g201391_ _%i195073%_)
                                                   (_g201392_ _%i195073%_))
                                               (let ((_g201393_
                                                      (##fx*? _g201391_
                                                              _g201392_)))
                                                 (if _g201393_
                                                     _g201393_
                                                     (fx* _g201391_
                                                          _g201392_)))))))
                                   (fxmodulo
                                    _%next-probe195103%_
                                    _%size195058%_)))
                                (__tmp202972
                                 (let ((_g201394_ _%i195073%_) (_g201395_ '1))
                                   (let ((_g201396_
                                          (##fx+? _g201394_ _g201395_)))
                                     (if _g201396_
                                         _g201396_
                                         (fx+ _g201394_ _g201395_))))))
                            (declare (not safe))
                            (_%loop195068%_
                             __tmp202973
                             __tmp202972
                             _%deleted195075%_)))))))))))
  (define method-specializer-table-update!
    (lambda (_%tab195042%_
             _%key195043%_
             _%method-specializer-table-update!195044%_
             _%default195045%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab195042%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab195042%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab195042%_))
          '#!void)
      (__method-specializer-table-update!
       _%tab195042%_
       _%key195043%_
       _%method-specializer-table-update!195044%_
       _%default195045%_)))
  (define method-specializer-table-update!/lock
    (lambda (_%tab195011%_
             _%key195012%_
             _%method-specializer-table-update!195013%_
             _%default195014%_)
      (let ((_%lock195017%_
             (let () (##fast-call &raw-table-lock _%tab195011%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again195022%_ ((_%spin195025%_ '0))
            (if (##fx= (##vector-cas! _%lock195017%_ '0 '1 '0) '0)
                (##vector-set! _%lock195017%_ '1 (current-thread))
                (if (##fx< _%spin195025%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202974 (##fx+ _%spin195025%_ '1)))
                        (declare (not safe))
                        (_%again195022%_ __tmp202974)))
                    (let ((_%owner195031%_ (##vector-ref _%lock195017%_ '1)))
                      (if (eq? _%owner195031%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner195031%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again195022%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r195037%_
               (_%method-specializer-table-update!195013%_
                _%tab195011%_
                _%key195012%_
                _%method-specializer-table-update!195013%_
                _%default195014%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock195017%_ '1 '#f)
              (##vector-cas! _%lock195017%_ '0 '0 '1)))
          _%$r195037%_))))
  (define method-specializer-table-delete!
    (lambda (_%tab194968%_ _%key194969%_)
      (let ((_%table194971%_
             (let () (##fast-call &raw-table-table _%tab194968%_)))
            (_%seed194973%_
             (let () (##fast-call &raw-table-seed _%tab194968%_))))
        (let* ((_%h194976%_
                (fxxor (let () (##fast-call procedure-hash _%key194969%_))
                       _%seed194973%_))
               (_%size194979%_ (vector-length _%table194971%_))
               (_%entries194982%_ (##fxquotient _%size194979%_ '2))
               (_%start194985%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h194976%_ _%entries194982%_)
                 '1)))
          (let _%loop194989%_ ((_%probe194992%_ _%start194985%_)
                               (_%i194994%_ '1))
            (let ((_%k194997%_ (vector-ref _%table194971%_ _%probe194992%_)))
              (if (eq? _%k194997%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k194997%_ (macro-deleted-obj))
                      (let ((__tmp202976
                             (let ((_%next-probe195002%_
                                    (fx+ _%start194985%_
                                         _%i194994%_
                                         (let ((_g201399_ _%i194994%_)
                                               (_g201400_ _%i194994%_))
                                           (let ((_g201401_
                                                  (##fx*? _g201399_
                                                          _g201400_)))
                                             (if _g201401_
                                                 _g201401_
                                                 (fx* _g201399_
                                                      _g201400_)))))))
                               (fxmodulo _%next-probe195002%_ _%size194979%_)))
                            (__tmp202975
                             (let ((_g201402_ _%i194994%_) (_g201403_ '1))
                               (let ((_g201404_ (##fx+? _g201402_ _g201403_)))
                                 (if _g201404_
                                     _g201404_
                                     (fx+ _g201402_ _g201403_))))))
                        (declare (not safe))
                        (_%loop194989%_ __tmp202976 __tmp202975))
                      (if (eq? _%key194969%_ _%k194997%_)
                          (let ()
                            (vector-set!
                             _%table194971%_
                             _%probe194992%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table194971%_
                             (let ((_g201405_ _%probe194992%_) (_g201406_ '1))
                               (let ((_g201407_ (##fx+? _g201405_ _g201406_)))
                                 (if _g201407_
                                     _g201407_
                                     (fx+ _g201405_ _g201406_))))
                             (macro-absent-obj))
                            (let ((__tmp202977
                                   (let ((_g201409_
                                          (let ()
                                            (##fast-call
                                             &raw-table-count
                                             _%tab194968%_)))
                                         (_g201410_ '1))
                                     (let ((_g201411_
                                            (##fx-? _g201409_ _g201410_)))
                                       (if _g201411_
                                           _g201411_
                                           (fx- _g201409_ _g201410_))))))
                              (##fast-call
                               &raw-table-count-set!
                               _%tab194968%_
                               __tmp202977)))
                          (let ((__tmp202979
                                 (let ((_%next-probe195008%_
                                        (fx+ _%start194985%_
                                             _%i194994%_
                                             (let ((_g201412_ _%i194994%_)
                                                   (_g201413_ _%i194994%_))
                                               (let ((_g201414_
                                                      (##fx*? _g201412_
                                                              _g201413_)))
                                                 (if _g201414_
                                                     _g201414_
                                                     (fx* _g201412_
                                                          _g201413_)))))))
                                   (fxmodulo
                                    _%next-probe195008%_
                                    _%size194979%_)))
                                (__tmp202978
                                 (let ((_g201415_ _%i194994%_) (_g201416_ '1))
                                   (let ((_g201417_
                                          (##fx+? _g201415_ _g201416_)))
                                     (if _g201417_
                                         _g201417_
                                         (fx+ _g201415_ _g201416_))))))
                            (declare (not safe))
                            (_%loop194989%_ __tmp202979 __tmp202978)))))))))))
  (define method-specializer-table-delete!/lock
    (lambda (_%tab194938%_ _%key194940%_)
      (let ((_%lock194943%_
             (let () (##fast-call &raw-table-lock _%tab194938%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again194948%_ ((_%spin194951%_ '0))
            (if (##fx= (##vector-cas! _%lock194943%_ '0 '1 '0) '0)
                (##vector-set! _%lock194943%_ '1 (current-thread))
                (if (##fx< _%spin194951%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202980 (##fx+ _%spin194951%_ '1)))
                        (declare (not safe))
                        (_%again194948%_ __tmp202980)))
                    (let ((_%owner194957%_ (##vector-ref _%lock194943%_ '1)))
                      (if (eq? _%owner194957%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner194957%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again194948%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r194963%_
               (method-specializer-table-delete! _%tab194938%_ _%key194940%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock194943%_ '1 '#f)
              (##vector-cas! _%lock194943%_ '0 '0 '1)))
          _%$r194963%_))))
  (define __method-specializers (make-method-specializer-table/lock__% '#f '0))
  (define bind-specializer!
    (lambda (_%method-proc194935%_ _%specializer194936%_)
      (method-specializer-table-set!/lock
       __method-specializers
       _%method-proc194935%_
       _%specializer194936%_)))
  (define __lookup-method-specializer
    (lambda (_%proc194933%_)
      (method-specializer-table-ref/lock
       __method-specializers
       _%proc194933%_
       '#f)))
  (define __specialize-class
    (lambda (_%klass194906%_)
      (let* ((_%klass194915%_ _%klass194906%_)
             (_%$e194927%_
              (##unchecked-structure-ref _%klass194915%_ '12 '#f '#f)))
        (if _%$e194927%_
            _%$e194927%_
            (let ((_%method-table194931%_
                   (___specialize-class _%klass194915%_)))
              (##unchecked-structure-set!
               _%klass194915%_
               _%method-table194931%_
               '12
               '#f
               '#f)
              _%method-table194931%_)))))
  (define specialize-class
    (lambda (_%klass194882%_)
      (let ((_%klass194894%_
             (let ((_%val194891%_ _%klass194882%_))
               (if (##structure-instance-of? _%val194891%_ 'class)
                   _%val194891%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1206.25-1206.30"
                        '(class-type? val)
                        _%val194891%_))
                     '#!void)))))
        (__specialize-class _%klass194894%_))))
  (define __specialize-method
    (lambda (_%klass194866%_
             _%method-table194867%_
             _%method194868%_
             _%proc194869%_)
      (let ((_%$e194871%_
             (let ()
               (##fast-call
                symbolic-table-ref
                _%method-table194867%_
                _%method194868%_
                '#f))))
        (if _%$e194871%_
            _%$e194871%_
            (let ((_%$e194874%_ (__lookup-method-specializer _%proc194869%_)))
              (if _%$e194874%_
                  (let* ((_%specialize194877%_ _%$e194874%_)
                         (_%specialized-proc194879%_
                          (_%specialize194877%_
                           _%klass194866%_
                           _%method-table194867%_)))
                    (##fast-call
                     symbolic-table-set!
                     _%method-table194867%_
                     _%method194868%_
                     _%specialized-proc194879%_))
                  (let ()
                    (##fast-call
                     symbolic-table-set!
                     _%method-table194867%_
                     _%method194868%_
                     _%proc194869%_))))))))
  (define ___specialize-class
    (lambda (_%klass194746%_)
      (if (##structure-instance-of? _%klass194746%_ 'class)
          (if (let* ((_%klass194749%_ _%klass194746%_)
                     (_%klass194756%_
                      (let ((_%val194753%_ _%klass194749%_)) _%val194753%_)))
                (__class-type-metaclass? _%klass194756%_))
              (let* ((_%obj194764%_ _%klass194746%_)
                     (_%id194767%_ 'specialize-class)
                     (_%args194770%_ '())
                     (_%id194777%_
                      (let ((_%val194774%_ _%id194767%_)) _%val194774%_)))
                (##apply __call-method
                         _%obj194764%_
                         _%id194777%_
                         _%args194770%_))
              (if (let* ((_%pred194789%_ class-type-metaclass?)
                         (_%lst194792%_
                          (##unchecked-structure-ref
                           _%klass194746%_
                           '6
                           '#f
                           '#f)))
                    (##fast-call __find _%pred194789%_ _%lst194792%_))
                  (error '"cannot specialize class that extends metaclass without a metaclass"
                         _%klass194746%_)
                  (let ((_%method-table194800%_
                         (let () (##fast-call make-symbolic-table__% '#f '0))))
                    (let _%loop194802%_ ((_%rest194804%_
                                          (let* ((_%klass194851%_
                                                  _%klass194746%_)
                                                 (_%klass194858%_
                                                  (let ((_%val194855%_
                                                         _%klass194851%_))
                                                    _%val194855%_)))
                                            (__class-precedence-list
                                             _%klass194858%_))))
                      (let* ((_%$%rest194805194813%_ _%rest194804%_)
                             (_%$%else194807194821%_
                              (lambda () _%method-table194800%_))
                             (_%$%K194809194839%_
                              (lambda (_%rest194824%_ _%xklass194825%_)
                                (let ((_%$%xmethod-table194826194828%_
                                       (##unchecked-structure-ref
                                        _%xklass194825%_
                                        '11
                                        '#f
                                        '#f)))
                                  (if _%$%xmethod-table194826194828%_
                                      (let* ((_%xmethod-table194830%_
                                              _%$%xmethod-table194826194828%_)
                                             (__tmp202981
                                              (lambda (_%$%g194831194834%_
                                                       _%$%g194832194836%_)
                                                (__specialize-method
                                                 _%klass194746%_
                                                 _%method-table194800%_
                                                 _%$%g194831194834%_
                                                 _%$%g194832194836%_))))
                                        (##fast-call
                                         raw-table-for-each
                                         _%xmethod-table194830%_
                                         __tmp202981))
                                      '#f))
                                (let ()
                                  (declare (not safe))
                                  (_%loop194802%_ _%rest194824%_)))))
                        (if (pair? _%$%rest194805194813%_)
                            (let ((_%$%hd194810194842%_
                                   (##car _%$%rest194805194813%_))
                                  (_%$%tl194811194844%_
                                   (##cdr _%$%rest194805194813%_)))
                              (let* ((_%xklass194847%_ _%$%hd194810194842%_)
                                     (_%rest194849%_ _%$%tl194811194844%_))
                                (declare (not safe))
                                (_%$%K194809194839%_
                                 _%rest194849%_
                                 _%xklass194847%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else194807194821%_))))))))
          (if (##type? _%klass194746%_)
              (__specialize-class (__shadow-class__0 _%klass194746%_))
              (error '"bad class; cannot specialize" _%klass194746%_)))))
  (define __seal-class!
    (lambda (_%klass194621%_)
      (let ((_%klass194630%_ _%klass194621%_))
        (if (let* ((_%klass194642%_ _%klass194630%_)
                   (_%klass194649%_
                    (let ((_%val194646%_ _%klass194642%_)) _%val194646%_)))
              (__class-type-sealed? _%klass194649%_))
            '#!void
            (begin
              (if (let* ((_%klass194656%_ _%klass194630%_)
                         (_%klass194663%_
                          (let ((_%val194660%_ _%klass194656%_))
                            _%val194660%_)))
                    (__class-type-metaclass? _%klass194663%_))
                  (let ()
                    (let* ((_%obj194670%_ _%klass194630%_)
                           (_%id194673%_ 'seal-class!)
                           (_%args194676%_ '())
                           (_%id194683%_
                            (let ((_%val194680%_ _%id194673%_))
                              _%val194680%_)))
                      (##apply __call-method
                               _%obj194670%_
                               _%id194683%_
                               _%args194676%_))
                    (let* ((_%klass194692%_ _%klass194630%_)
                           (_%klass194699%_
                            (let ((_%val194696%_ _%klass194692%_))
                              _%val194696%_)))
                      (__specialize-class _%klass194699%_)))
                  (if (let* ((_%pred194708%_ class-type-metaclass?)
                             (_%lst194711%_
                              (##unchecked-structure-ref
                               _%klass194630%_
                               '6
                               '#f
                               '#f)))
                        (##fast-call __find _%pred194708%_ _%lst194711%_))
                      (error '"cannot seal class that extends metaclass without a metaclass"
                             _%klass194630%_)
                      (let* ((_%klass194719%_ _%klass194630%_)
                             (_%klass194726%_
                              (let ((_%val194723%_ _%klass194719%_))
                                _%val194723%_)))
                        (__specialize-class _%klass194726%_))))
              (let* ((_%klass194733%_ _%klass194630%_)
                     (_%klass194740%_
                      (let ((_%val194737%_ _%klass194733%_)) _%val194737%_)))
                (__class-type-seal! _%klass194740%_)))))))
  (define seal-class!
    (lambda (_%klass194597%_)
      (let ((_%klass194609%_
             (let ((_%val194606%_ _%klass194597%_))
               (if (##structure-instance-of? _%val194606%_ 'class)
                   _%val194606%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/mop.ss\"@1252.20-1252.25"
                        '(class-type? val)
                        _%val194606%_))
                     '#!void)))))
        (__seal-class! _%klass194609%_))))
  (define __next-method
    (lambda (_%subklass194455%_ _%obj194456%_ _%id194457%_)
      (let* ((_%subklass194466%_ _%subklass194455%_)
             (_%id194471%_ _%id194457%_))
        (letrec ((_%find-next-method194481%_
                  (lambda (_%klass194483%_)
                    (let _%lp194485%_ ((_%rest194487%_
                                        (let* ((_%klass194584%_
                                                _%klass194483%_)
                                               (_%klass194591%_
                                                (let ((_%val194588%_
                                                       _%klass194584%_))
                                                  (if (##structure-instance-of?
                                                       _%val194588%_
                                                       'class)
                                                      _%val194588%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (__raise-contract-violation
                                                           'gerbil/runtime/mop
                                                           '(class-type? val)
                                                           _%val194588%_))
                                                        '#!void)))))
                                          (__class-precedence-list
                                           _%klass194591%_))))
                      (let* ((_%$%rest194488194496%_ _%rest194487%_)
                             (_%$%else194490194504%_ (lambda () '#f))
                             (_%$%K194492194572%_
                              (lambda (_%rest194507%_ _%klass194508%_)
                                (if (eq? (##type-id _%subklass194466%_)
                                         (##type-id _%klass194508%_))
                                    (let* ((_%f194563%_
                                            (lambda (_%$%g194529194531%_)
                                              (let* ((_%klass194534%_
                                                      _%$%g194529194531%_)
                                                     (_%obj194537%_
                                                      _%obj194456%_)
                                                     (_%id194540%_
                                                      _%id194471%_)
                                                     (_%klass194547%_
                                                      (let ((_%val194544%_
                                                             _%klass194534%_))
                                                        (if (##structure-instance-of?
                                                             _%val194544%_
                                                             'class)
                                                            _%val194544%_
                                                            (begin
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/mop
                         '(class-type? val)
                         _%val194544%_))
                      '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%id194559%_
                                                      (let ((_%val194556%_
                                                             _%id194540%_))
                                                        _%val194556%_)))
                                                (__direct-method-ref
                                                 _%klass194547%_
                                                 _%obj194537%_
                                                 _%id194559%_))))
                                           (_%lst194566%_ _%rest194507%_))
                                      (##fast-call
                                       __ormap__case0
                                       _%f194563%_
                                       _%lst194566%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp194485%_ _%rest194507%_))))))
                        (if (pair? _%$%rest194488194496%_)
                            (let ((_%$%hd194493194575%_
                                   (##car _%$%rest194488194496%_))
                                  (_%$%tl194494194577%_
                                   (##cdr _%$%rest194488194496%_)))
                              (let* ((_%klass194580%_ _%$%hd194493194575%_)
                                     (_%rest194582%_ _%$%tl194494194577%_))
                                (declare (not safe))
                                (_%$%K194492194572%_
                                 _%rest194582%_
                                 _%klass194580%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else194490194504%_))))))))
          (let ((__tmp202982 (class-of _%obj194456%_)))
            (declare (not safe))
            (_%find-next-method194481%_ __tmp202982))))))
  (define next-method
    (lambda (_%subklass194423%_ _%obj194424%_ _%id194425%_)
      (let* ((_%subklass194437%_
              (let ((_%val194434%_ _%subklass194423%_))
                (if (##structure-instance-of? _%val194434%_ 'class)
                    _%val194434%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1275.20-1275.28"
                         '(class-type? val)
                         _%val194434%_))
                      '#!void))))
             (_%id194445%_
              (let ((_%val194442%_ _%id194425%_))
                (if (symbol? _%val194442%_)
                    _%val194442%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1275.44-1275.46"
                         '(symbol? val)
                         _%val194442%_))
                      '#!void)))))
        (__next-method _%subklass194437%_ _%obj194424%_ _%id194445%_))))
  (define __call-next-method
    (lambda (_%subklass194362%_ _%obj194363%_ _%id194364%_ . _%args194365%_)
      (let* ((_%subklass194374%_ _%subklass194362%_)
             (_%id194379%_ _%id194364%_)
             (_%$e194417%_
              (let* ((_%subklass194389%_ _%subklass194374%_)
                     (_%obj194392%_ _%obj194363%_)
                     (_%id194395%_ _%id194379%_)
                     (_%subklass194402%_
                      (let ((_%val194399%_ _%subklass194389%_)) _%val194399%_))
                     (_%id194413%_
                      (let ((_%val194410%_ _%id194395%_)) _%val194410%_)))
                (__next-method
                 _%subklass194402%_
                 _%obj194392%_
                 _%id194413%_))))
        (if _%$e194417%_
            (let ((_%methodf194420%_ _%$e194417%_))
              (##apply _%methodf194420%_ _%obj194363%_ _%args194365%_))
            (error '"cannot find next method"
                   'object:
                   _%obj194363%_
                   'method:
                   _%id194379%_)))))
  (define call-next-method
    (lambda (_%subklass194329%_ _%obj194330%_ _%id194331%_ . _%args194332%_)
      (let* ((_%subklass194344%_
              (let ((_%val194341%_ _%subklass194329%_))
                (if (##structure-instance-of? _%val194341%_ 'class)
                    _%val194341%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1286.25-1286.33"
                         '(class-type? val)
                         _%val194341%_))
                      '#!void))))
             (_%id194352%_
              (let ((_%val194349%_ _%id194331%_))
                (if (symbol? _%val194349%_)
                    _%val194349%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/mop.ss\"@1286.49-1286.51"
                         '(symbol? val)
                         _%val194349%_))
                      '#!void)))))
        (##apply __call-next-method
                 _%subklass194344%_
                 _%obj194330%_
                 _%id194352%_
                 _%args194332%_))))
  (define __shadow-classes
    (let () (##fast-call make-symbolic-table__% '#f '0)))
  (define __shadow-classes-lock (vector '0 '#f))
  (define __shadow-class__%
    (lambda (_%type194125%_ _%properties194126%_)
      (letrec ((_%shadow-type-id194128%_
                (lambda (_%type194317%_)
                  (let ((__tmp202983 (##type-name _%type194317%_)))
                    (declare (not safe))
                    (make-symbol__1 __tmp202983 '"::t"))))
               (_%shadow-type-name194129%_
                (lambda (_%type194315%_) (##type-name _%type194315%_)))
               (_%make-shadow-class194130%_
                (lambda (_%type194214%_ _%precedence-list194215%_)
                  (let* ((_%super194217%_
                          (if (pair? _%precedence-list194215%_)
                              (cons (##car _%precedence-list194215%_) '())
                              '()))
                         (_%klass194311%_
                          (let* ((_%id194219%_
                                  (let ()
                                    (declare (not safe))
                                    (_%shadow-type-id194128%_ _%type194214%_)))
                                 (_%name194222%_
                                  (let ()
                                    (declare (not safe))
                                    (##type-name _%type194214%_)))
                                 (_%direct-supers194225%_ _%super194217%_)
                                 (_%direct-slots194228%_ '())
                                 (_%properties194251%_
                                  (cons (cons 'struct: '#t)
                                        (cons (cons 'system: '#t)
                                              (cons (cons 'system-type:
                                                          _%type194214%_)
                                                    (append (if (let ((_%type194231%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type194214%_))
                          (if (##type? _%type194231%_)
                              (let ((_%type194236%_ _%type194231%_))
                                (__type-extensible? _%type194236%_))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/mop
                                   '##type?
                                   _%type194231%_))
                                '#!void)))
                        '()
                        (cons (cons 'final: '#t) '()))
                    _%properties194126%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (_%constructor194254%_ '#f)
                                 (_%id194261%_
                                  (let ((_%val194258%_ _%id194219%_))
                                    _%val194258%_))
                                 (_%name194270%_
                                  (let ((_%val194267%_ _%name194222%_))
                                    (if (symbol? _%val194267%_)
                                        _%val194267%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (__raise-contract-violation
                                             'gerbil/runtime/mop
                                             '(symbol? val)
                                             _%val194267%_))
                                          '#!void))))
                                 (_%direct-supers194278%_
                                  (let ((_%val194273%_
                                         _%direct-supers194225%_))
                                    (if (let ()
                                          (##fast-call
                                           list-of?__1
                                           class-type?
                                           _%val194273%_))
                                        _%val194273%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (__raise-contract-violation
                                             'gerbil/runtime/mop
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       class-type?
                                                       val)))
                                               val)
                                             _%val194273%_))
                                          '#!void))))
                                 (_%direct-slots194286%_
                                  _%direct-slots194228%_)
                                 (_%properties194296%_
                                  (let ((_%val194289%_ _%properties194251%_))
                                    (if (let ((__tmp202984
                                               (lambda (_%val194294%_)
                                                 (and (pair? _%val194294%_)
                                                      '#t))))
                                          (##fast-call
                                           list-of?__1
                                           __tmp202984
                                           _%val194289%_))
                                        _%val194289%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (__raise-contract-violation
                                             'gerbil/runtime/mop
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       (lambda (val)
                                                         (and (pair? val)
                                                              (pair-fields?
                                                               true
                                                               true
                                                               val)))
                                                       val)))
                                               val)
                                             _%val194289%_))
                                          '#!void)))))
                            (if (let ((_%$e194302%_ '#t))
                                  (and _%$e194302%_ _%$e194302%_))
                                (let ((_%constructor194306%_
                                       _%constructor194254%_))
                                  (__make-class-type
                                   _%id194261%_
                                   _%name194270%_
                                   _%direct-supers194278%_
                                   _%direct-slots194286%_
                                   _%properties194296%_
                                   _%constructor194306%_))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (__raise-contract-violation
                                     'gerbil/runtime/mop
                                     '(? (or not symbol?))
                                     _%constructor194254%_))
                                  '#!void)))))
                    (let ((__tmp202985 (##type-id _%type194214%_)))
                      (##fast-call
                       symbolic-table-set!
                       __shadow-classes
                       __tmp202985
                       _%klass194311%_))
                    _%klass194311%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again194134%_ ((_%spin194137%_ '0))
            (if (##fx= (##vector-cas! __shadow-classes-lock '0 '1 '0) '0)
                (##vector-set! __shadow-classes-lock '1 (current-thread))
                (if (##fx< _%spin194137%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202986 (##fx+ _%spin194137%_ '1)))
                        (declare (not safe))
                        (_%again194134%_ __tmp202986)))
                    (let ((_%owner194143%_
                           (##vector-ref __shadow-classes-lock '1)))
                      (if (eq? _%owner194143%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner194143%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again194134%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$e194149%_
               (let ((__tmp202987 (##type-id _%type194125%_)))
                 (##fast-call
                  symbolic-table-ref
                  __shadow-classes
                  __tmp202987
                  '#f))))
          (if _%$e194149%_
              (let ((_%klass194152%_ _%$e194149%_))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __shadow-classes-lock '1 '#f)
                    (##vector-cas! __shadow-classes-lock '0 '0 '1)))
                _%klass194152%_)
              (let _%loop194157%_ ((_%super194159%_
                                    (##type-super _%type194125%_))
                                   (_%hierarchy194160%_ '()))
                (if _%super194159%_
                    (let ((__tmp202989 (##type-super _%super194159%_))
                          (__tmp202988
                           (cons _%super194159%_ _%hierarchy194160%_)))
                      (declare (not safe))
                      (_%loop194157%_ __tmp202989 __tmp202988))
                    (let _%loop194163%_ ((_%rest194165%_ _%hierarchy194160%_)
                                         (_%precedence-list194166%_ '()))
                      (let* ((_%$%rest194167194175%_ _%rest194165%_)
                             (_%$%else194169194187%_
                              (lambda ()
                                (let ((_%klass194183%_
                                       (let ()
                                         (declare (not safe))
                                         (_%make-shadow-class194130%_
                                          _%type194125%_
                                          _%precedence-list194166%_))))
                                  (let ()
                                    (declare (not interrupts-enabled))
                                    (begin
                                      (##vector-set!
                                       __shadow-classes-lock
                                       '1
                                       '#f)
                                      (##vector-cas!
                                       __shadow-classes-lock
                                       '0
                                       '0
                                       '1)))
                                  _%klass194183%_)))
                             (_%$%K194171194201%_
                              (lambda (_%rest194190%_ _%type194191%_)
                                (let ((_%$e194193%_
                                       (let ((__tmp202990
                                              (##type-id _%type194191%_)))
                                         (##fast-call
                                          symbolic-table-ref
                                          __shadow-classes
                                          __tmp202990
                                          '#f))))
                                  (if _%$e194193%_
                                      (let* ((_%klass194196%_ _%$e194193%_)
                                             (__tmp202991
                                              (cons _%klass194196%_
                                                    _%precedence-list194166%_)))
                                        (declare (not safe))
                                        (_%loop194163%_
                                         _%rest194190%_
                                         __tmp202991))
                                      (let* ((_%klass194199%_
                                              (let ()
                                                (declare (not safe))
                                                (_%make-shadow-class194130%_
                                                 _%type194191%_
                                                 _%precedence-list194166%_)))
                                             (__tmp202992
                                              (cons _%klass194199%_
                                                    _%precedence-list194166%_)))
                                        (declare (not safe))
                                        (_%loop194163%_
                                         _%rest194190%_
                                         __tmp202992)))))))
                        (if (pair? _%$%rest194167194175%_)
                            (let ((_%$%hd194172194204%_
                                   (##car _%$%rest194167194175%_))
                                  (_%$%tl194173194206%_
                                   (##cdr _%$%rest194167194175%_)))
                              (let* ((_%type194209%_ _%$%hd194172194204%_)
                                     (_%rest194211%_ _%$%tl194173194206%_))
                                (declare (not safe))
                                (_%$%K194171194201%_
                                 _%rest194211%_
                                 _%type194209%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else194169194187%_))))))))))))
  (define __shadow-class__0
    (lambda (_%type194322%_)
      (let ((_%properties194324%_ '()))
        (__shadow-class__% _%type194322%_ _%properties194324%_))))
  (define __shadow-class
    (lambda (_g202993_ #!optional (_g202994_ '#!missing-argument))
      (cond ((##eq? _g202994_ '#!missing-argument)
             (__shadow-class__0 _g202993_))
            (else (__shadow-class__% _g202993_ _g202994_)))))
  (define __type
    (let* ((_%tb194107%_ (##c-code '"___RESULT = ___FIX(___TB);"))
           (_%$e194109%_ _%tb194107%_))
      (if (eq? '2 _%$e194109%_)
          '#(fixnum subtyped special pair)
          (if (eq? '3 _%$e194109%_)
              (let ((_%flonum-self-tagging-tags194112%_
                     (##c-code
                      '"___RESULT = ___FIX(___FLONUM_SELF_TAGGING_TAGS);"))
                    (_%fixnum-tag-bits194113%_
                     (##c-code
                      '"#ifdef ___USE_2_TAG_BITS_FOR_FIXNUMS\n___RESULT = ___FIX(2) ;\n#else\n___RESULT = ___FIX(3) ;\n#endif")))
                (let ((_%$e194115%_ _%flonum-self-tagging-tags194112%_))
                  (if (or (eq? '0 _%$e194115%_) (eq? '1 _%$e194115%_))
                      (let ((_%aggregate194121%_
                             (if (##c-code
                                  '"___RESULT = ___BOOLEAN(___tSTRUCTURE != ___tSUBTYPED);")
                                 'structure
                                 'vector))
                            (_%immediate194122%_
                             (if (##fx= _%flonum-self-tagging-tags194112%_ '1)
                                 'stflonum
                                 'undefined)))
                        (if (##fx= _%fixnum-tag-bits194113%_ '2)
                            (vector 'fixnum
                                    'subtyped
                                    'special
                                    _%aggregate194121%_
                                    'fixnum
                                    'pair
                                    _%immediate194122%_
                                    'haflonum)
                            (vector 'fixnum
                                    'subtyped
                                    'undefined
                                    _%aggregate194121%_
                                    'special
                                    'pair
                                    _%immediate194122%_
                                    'haflonum)))
                      (if (eq? '2 _%$e194115%_)
                          '#(fixnum
                             subtyped
                             stflonum
                             haflonum
                             special
                             pair
                             stflonum
                             undefined)
                          (if (eq? '3 _%$e194115%_)
                              '#(fixnum
                                 subtyped
                                 haflonum
                                 immedate-flonum
                                 special
                                 pair
                                 stflonum
                                 stflonum)
                              (if (eq? '4 _%$e194115%_)
                                  '#(fixnum
                                     subtyped
                                     stflonum
                                     stflonum
                                     special
                                     pair
                                     stflonum
                                     stflonum)
                                  (error '"unexpected flonum self tagging tags"
                                         _%flonum-self-tagging-tags194112%_)))))))
              (error '"unexpected tag width" _%tb194107%_)))))
  (define __primitive-class (##make-vector (vector-length __type) '#f))
  (define __boxvalues-class (##make-vector '2 '#f))
  (define __subtype-class (##make-vector '32 '#f))
  (define __char-class '#f)
  (define __special-class (##make-vector '16 '#f))
  (define __class-of
    (let* ((_%len193991%_ (vector-length __type))
           (_%cv193993%_ (##make-vector _%len193991%_ '#f)))
      (letrec ((_%structure-class193996%_
                (lambda (_%obj194102%_)
                  (declare (not interrupts-enabled) (not safe))
                  (let ((_%klass194105%_ (##structure-type _%obj194102%_)))
                    (if (##structure-instance-of? _%klass194105%_ 'class)
                        _%klass194105%_
                        (__shadow-class__0 _%klass194105%_))))))
        (let _%loop193998%_ ((_%i194000%_ '0))
          (if (##fx< _%i194000%_ _%len193991%_)
              (let* ((_%t194002%_ (##vector-ref __type _%i194000%_))
                     (_%f194099%_
                      (if (eq? _%t194002%_ 'undefined)
                          (lambda (_%obj194005%_)
                            (error '"object type is undefined" _%obj194005%_))
                          (if (memq _%t194002%_
                                    '(fixnum flonum
                                             stflonum
                                             haflonum
                                             pair
                                             vector))
                              (lambda (_%obj194008%_)
                                (declare (not interrupts-enabled) (not safe))
                                (let ((_%$e194011%_
                                       (##vector-ref
                                        __primitive-class
                                        _%i194000%_)))
                                  (if _%$e194011%_
                                      _%$e194011%_
                                      (let ((_%klass194015%_
                                             (__system-class _%t194002%_)))
                                        (##vector-set!
                                         __primitive-class
                                         _%i194000%_
                                         _%klass194015%_)
                                        _%klass194015%_))))
                              (if (eq? _%t194002%_ 'structure)
                                  _%structure-class193996%_
                                  (if (eq? _%t194002%_ 'subtyped)
                                      (lambda (_%obj194020%_)
                                        (declare
                                          (not interrupts-enabled)
                                          (not safe))
                                        (let ((_%st194023%_
                                               (##subtype _%obj194020%_)))
                                          (if (##fx= _%st194023%_
                                                     (macro-subtype-structure))
                                              (_%structure-class193996%_
                                               _%obj194020%_)
                                              (if (##fx= _%st194023%_
                                                         (macro-subtype-boxvalues))
                                                  (if (fx= (##values-length
                                                            _%obj194020%_)
                                                           '1)
                                                      (let ((_%$e194027%_
                                                             (##vector-ref
                                                              __boxvalues-class
                                                              '0)))
                                                        (if _%$e194027%_
                                                            _%$e194027%_
                                                            (let ((_%klass194031%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (__system-class 'box)))
                      (##vector-set! __boxvalues-class '0 _%klass194031%_)
                      _%klass194031%_)))
              (let ((_%$e194034%_ (##vector-ref __boxvalues-class '1)))
                (if _%$e194034%_
                    _%$e194034%_
                    (let ((_%klass194038%_ (__system-class 'values)))
                      (##vector-set! __boxvalues-class '1 _%klass194038%_)
                      _%klass194038%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$e194041%_
                                                         (##vector-ref
                                                          __subtype-class
                                                          _%st194023%_)))
                                                    (if _%$e194041%_
                                                        _%$e194041%_
                                                        (let ((_%klass194058%_
                                                               (let ((_%$e194045%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##vector-ref __subtype-id _%st194023%_)))
                         (if _%$e194045%_
                             (let* ((_%subtype-t194048%_ _%$e194045%_)
                                    (_%$e194050%_
                                     (##vector-ref
                                      __subtype-class
                                      _%st194023%_)))
                               (if _%$e194050%_
                                   _%$e194050%_
                                   (let ((_%klass194054%_
                                          (__system-class
                                           _%subtype-t194048%_)))
                                     (##vector-set!
                                      __subtype-class
                                      _%st194023%_
                                      _%klass194054%_)
                                     _%klass194054%_)))
                             (error '"unknown class"
                                    'object:
                                    _%obj194020%_
                                    'subtype:
                                    _%st194023%_)))))
                  (##vector-set! __subtype-class _%st194023%_ _%klass194058%_)
                  _%klass194058%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (if (eq? _%t194002%_ 'special)
                                          (lambda (_%obj194062%_)
                                            (declare
                                              (not interrupts-enabled)
                                              (not safe))
                                            (let ((_%x194065%_
                                                   (##type-cast
                                                    _%obj194062%_
                                                    '0)))
                                              (if (fx> _%x194065%_ '0)
                                                  (let ((_%$e194068%_
                                                         __char-class))
                                                    (if _%$e194068%_
                                                        _%$e194068%_
                                                        (let ((_%klass194072%_
                                                               (__system-class
                                                                'char)))
                                                          (set! __char-class
                                                                _%klass194072%_)
                                                          _%klass194072%_)))
                                                  (let* ((_%t194075%_
                                                          (fx- _%x194065%_))
                                                         (_%$e194078%_
                                                          (##vector-ref
                                                           __special-class
                                                           _%t194075%_)))
                                                    (if _%$e194078%_
                                                        _%$e194078%_
                                                        (let ((_%klass194096%_
                                                               (if (eq? _%obj194062%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                           (__system-class 'null)
                           (if (eq? _%obj194062%_ '#f)
                               (__system-class 'false)
                               (if (eq? _%obj194062%_ '#t)
                                   (__system-class 'true)
                                   (if (eq? _%obj194062%_ '#!void)
                                       (__system-class 'void)
                                       (if (eq? _%obj194062%_ '#!eof)
                                           (__system-class 'eof)
                                           (if (eq? _%obj194062%_ '#!unbound)
                                               (__system-class 'unbound)
                                               (if (eq? _%obj194062%_
                                                        '#!unbound2)
                                                   (__system-class 'unbound2)
                                                   (if (eq? _%obj194062%_
                                                            '#!optional)
                                                       (__system-class
                                                        'optional)
                                                       (if (eq? _%obj194062%_
                                                                '#!rest)
                                                           (__system-class
                                                            'rest)
                                                           (if (eq? _%obj194062%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#!key)
                       (__system-class 'key)
                       (if (eq? _%obj194062%_ (macro-unused-obj))
                           (__system-class 'unused)
                           (if (eq? _%obj194062%_ (macro-deleted-obj))
                               (__system-class 'deleted)
                               (if (eq? _%obj194062%_ (macro-absent-obj))
                                   (__system-class 'absent)
                                   (__system-class 'unknown))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  (##vector-set! __special-class _%t194075%_ _%klass194096%_)
                  _%klass194096%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (error '"unexpected object type"
                                                 _%t194002%_))))))))
                (##vector-set! _%cv193993%_ _%i194000%_ _%f194099%_)
                (let ((__tmp202995 (##fx+ _%i194000%_ '1)))
                  (declare (not safe))
                  (_%loop193998%_ __tmp202995)))
              _%cv193993%_)))))
  (define type-of
    (lambda (_%obj193987%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (##vector-ref __type (##type _%obj193987%_)))))
  (define class-of
    (lambda (_%obj193978%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (let* ((_%t193982%_ (##type _%obj193978%_))
               (_%f193984%_ (##vector-ref __class-of _%t193982%_)))
          (_%f193984%_ _%obj193978%_)))))
  (define __subtype-id (##make-vector '32 '#f))
  (vector-set! __subtype-id (macro-subtype-vector) 'vector)
  (vector-set! __subtype-id (macro-subtype-pair) 'pair)
  (vector-set! __subtype-id (macro-subtype-ratnum) 'ratnum)
  (vector-set! __subtype-id (macro-subtype-cpxnum) 'cpxnum)
  (vector-set! __subtype-id (macro-subtype-symbol) 'symbol)
  (vector-set! __subtype-id (macro-subtype-keyword) 'keyword)
  (vector-set! __subtype-id (macro-subtype-frame) 'frame)
  (vector-set! __subtype-id (macro-subtype-continuation) 'continuation)
  (vector-set! __subtype-id (macro-subtype-promise) 'promise)
  (vector-set! __subtype-id (macro-subtype-weak) 'weak)
  (vector-set! __subtype-id (macro-subtype-procedure) 'procedure)
  (vector-set! __subtype-id (macro-subtype-return) 'return)
  (vector-set! __subtype-id (macro-subtype-foreign) 'foreign)
  (vector-set! __subtype-id (macro-subtype-string) 'string)
  (vector-set! __subtype-id (macro-subtype-s8vector) 's8vector)
  (vector-set! __subtype-id (macro-subtype-u8vector) 'u8vector)
  (vector-set! __subtype-id (macro-subtype-s16vector) 's16vector)
  (vector-set! __subtype-id (macro-subtype-u16vector) 'u16vector)
  (vector-set! __subtype-id (macro-subtype-s32vector) 's32vector)
  (vector-set! __subtype-id (macro-subtype-u32vector) 'u32vector)
  (vector-set! __subtype-id (macro-subtype-f32vector) 'f32vector)
  (vector-set! __subtype-id (macro-subtype-s64vector) 's64vector)
  (vector-set! __subtype-id (macro-subtype-u64vector) 'u64vector)
  (vector-set! __subtype-id (macro-subtype-f64vector) 'f64vector)
  (vector-set! __subtype-id (macro-subtype-flonum) 'haflonum)
  (vector-set! __subtype-id (macro-subtype-bignum) 'bignum)
  (define __system-classes
    (let () (##fast-call make-symbolic-table__% '#f '0)))
  (define __system-class
    (lambda (_%id193972%_)
      (let ((_%$e193974%_
             (let ()
               (##fast-call
                symbolic-table-ref
                __system-classes
                _%id193972%_
                '#f))))
        (if _%$e193974%_
            _%$e193974%_
            (error '"unknown system class" _%id193972%_)))))
  (define __make-system-class
    (lambda (_%id193888%_ _%super193889%_ _%properties193890%_)
      (let ((_%klass193969%_
             (let* ((_%id193892%_ _%id193888%_)
                    (_%name193895%_ _%id193888%_)
                    (_%direct-supers193898%_ _%super193889%_)
                    (_%direct-slots193901%_ '())
                    (_%properties193904%_
                     (cons '(system: . #t) _%properties193890%_))
                    (_%constructor193907%_ '#f)
                    (_%id193914%_
                     (let ((_%val193911%_ _%id193892%_))
                       (if (symbol? _%val193911%_)
                           _%val193911%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/runtime/mop
                                '(symbol? val)
                                _%val193911%_))
                             '#!void))))
                    (_%name193928%_
                     (let ((_%val193925%_ _%name193895%_))
                       (if (symbol? _%val193925%_)
                           _%val193925%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/runtime/mop
                                '(symbol? val)
                                _%val193925%_))
                             '#!void))))
                    (_%direct-supers193936%_
                     (let ((_%val193931%_ _%direct-supers193898%_))
                       (if (let ()
                             (##fast-call
                              list-of?__1
                              class-type?
                              _%val193931%_))
                           _%val193931%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/runtime/mop
                                '((lambda (val)
                                    (and (true val)
                                         (list-of? class-type? val)))
                                  val)
                                _%val193931%_))
                             '#!void))))
                    (_%direct-slots193944%_ _%direct-slots193901%_)
                    (_%properties193954%_
                     (let ((_%val193947%_ _%properties193904%_))
                       (if (let ((__tmp202996
                                  (lambda (_%val193952%_)
                                    (and (pair? _%val193952%_) '#t))))
                             (##fast-call
                              list-of?__1
                              __tmp202996
                              _%val193947%_))
                           _%val193947%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/runtime/mop
                                '((lambda (val)
                                    (and (true val)
                                         (list-of?
                                          (lambda (val)
                                            (and (pair? val)
                                                 (pair-fields? true true val)))
                                          val)))
                                  val)
                                _%val193947%_))
                             '#!void)))))
               (if (let ((_%$e193960%_ '#t)) (and _%$e193960%_ _%$e193960%_))
                   (let ((_%constructor193964%_ _%constructor193907%_))
                     (__make-class-type
                      _%id193914%_
                      _%name193928%_
                      _%direct-supers193936%_
                      _%direct-slots193944%_
                      _%properties193954%_
                      _%constructor193964%_))
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/runtime/mop
                        '(? (or not symbol?))
                        _%constructor193907%_))
                     '#!void)))))
        (let ()
          (##fast-call
           symbolic-table-set!
           __system-classes
           _%id193888%_
           _%klass193969%_))
        _%klass193969%_))))
