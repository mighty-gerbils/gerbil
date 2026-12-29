(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::declared-value-type::t
    (let ((__tmp269311 (list gxc#::false::t))
          (__tmp269310 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::declared-value-type::t
       '::declared-value-type
       __tmp269311
       '(sources seen lookup results)
       __tmp269310
       '#f)))
  (define gxc#::declared-value-type?
    (let () (##fast-call __make-class-predicate gxc#::declared-value-type::t)))
  (define gxc#::declared-value-type-sources
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#::declared-value-type-seen
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#::declared-value-type-lookup
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#::declared-value-type-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'results)))
  (define gxc#::declared-value-type-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#::declared-value-type-seen-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#::declared-value-type-lookup-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#::declared-value-type-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'results)))
  (define gxc#&::declared-value-type-sources
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#&::declared-value-type-seen
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#&::declared-value-type-lookup
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#&::declared-value-type-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'results)))
  (define gxc#&::declared-value-type-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#&::declared-value-type-seen-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#&::declared-value-type-lookup-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#&::declared-value-type-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'results)))
  (define gxc#__make-::declared-value-type__%
    (lambda (_%@@keywords269099%_
             _%$%sources269093269100%_
             _%$%seen269094269102%_
             _%$%lookup269095269104%_
             _%$%results269096269106%_)
      (let* ((_%sources269109%_
              (if (eq? _%$%sources269093269100%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources269093269100%_))
             (_%seen269111%_
              (if (eq? _%$%seen269094269102%_ absent-value)
                  '#f
                  _%$%seen269094269102%_))
             (_%lookup269113%_
              (if (eq? _%$%lookup269095269104%_ absent-value)
                  '#f
                  _%$%lookup269095269104%_))
             (_%results269115%_
              (if (eq? _%$%results269096269106%_ absent-value)
                  '#f
                  _%$%results269096269106%_))
             (_%sources269128%_ _%sources269109%_))
        (##structure
         gxc#::declared-value-type::t
         _%sources269128%_
         _%seen269111%_
         _%lookup269113%_
         _%results269115%_))))
  (define gxc#__make-::declared-value-type__@
    (letrec ((_g269316_
              (lambda (_g269317_
                       #!optional
                       (_g269319_ '#!missing-argument)
                       #!rest
                       _g269318_)
                (if (##vector? _g269317_)
                    (let _g269320_ ((_g269322_ _g269319_) (_g269323_ #f))
                      (cond ((##not (##pair? _g269322_))
                             (##apply gxc#__make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g269319_))
                            ((##keyword? (##car _g269322_))
                             (let _g269321_ ((_g269322_ _g269322_)
                                             (_g269312_ absent-value)
                                             (_g269313_ absent-value)
                                             (_g269314_ absent-value)
                                             (_g269315_ absent-value))
                               (if (##pair? _g269322_)
                                   (let ((_g269324_ (##car _g269322_))
                                         (_g269325_ (##cdr _g269322_)))
                                     (cond ((##not (##pair? _g269325_))
                                            (##apply keyword-dispatch
                                                     _g269317_
                                                     _g269316_
                                                     _g269319_))
                                           ((and (##eq? _g269324_ 'sources:)
                                                 (##eq? _g269312_
                                                        absent-value))
                                            (_g269321_
                                             (##cdr _g269325_)
                                             (##car _g269325_)
                                             _g269313_
                                             _g269314_
                                             _g269315_))
                                           ((and (##eq? _g269324_ 'seen:)
                                                 (##eq? _g269313_
                                                        absent-value))
                                            (_g269321_
                                             (##cdr _g269325_)
                                             _g269312_
                                             (##car _g269325_)
                                             _g269314_
                                             _g269315_))
                                           ((and (##eq? _g269324_ 'lookup:)
                                                 (##eq? _g269314_
                                                        absent-value))
                                            (_g269321_
                                             (##cdr _g269325_)
                                             _g269312_
                                             _g269313_
                                             (##car _g269325_)
                                             _g269315_))
                                           ((and (##eq? _g269324_ 'results:)
                                                 (##eq? _g269315_
                                                        absent-value))
                                            (_g269321_
                                             (##cdr _g269325_)
                                             _g269312_
                                             _g269313_
                                             _g269314_
                                             (##car _g269325_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269317_
                                                     _g269316_
                                                     _g269319_))))
                                   (if _g269323_
                                       (begin
                                         (##set-cdr! _g269323_ '())
                                         (##apply gxc#__make-::declared-value-type__%
                                                  #f
                                                  _g269312_
                                                  _g269313_
                                                  _g269314_
                                                  _g269315_
                                                  _g269319_))
                                       (gxc#__make-::declared-value-type__%
                                        #f
                                        _g269312_
                                        _g269313_
                                        _g269314_
                                        _g269315_)))))
                            ((or (##eq? (##car _g269322_) '#!key)
                                 (##eq? (##car _g269322_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269317_
                                      _g269316_
                                      _g269319_))
                            (else (_g269320_ (##cdr _g269322_) _g269322_))))
                    (##apply gxc#__make-::declared-value-type__%
                             _g269317_
                             (symbolic-table-ref
                              _g269317_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g269317_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g269317_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g269317_
                              'results:
                              absent-value)
                             (if (##eq? _g269319_ '#!missing-argument)
                                 _g269318_
                                 (##cons _g269319_ _g269318_)))))))
      _g269316_))
  (define gxc#__make-::declared-value-type
    (lambda _%$%args269097269150%_
      (gxc#__make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args269097269150%_)))
  (define gxc#make-::declared-value-type__%
    (lambda (_%@@keywords269035%_
             _%$%sources269029269036%_
             _%$%seen269030269038%_
             _%$%lookup269031269040%_
             _%$%results269032269042%_)
      (let* ((_%sources269045%_
              (if (eq? _%$%sources269029269036%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources269029269036%_))
             (_%seen269047%_
              (if (eq? _%$%seen269030269038%_ absent-value)
                  '#f
                  _%$%seen269030269038%_))
             (_%lookup269050%_
              (if (eq? _%$%lookup269031269040%_ absent-value)
                  '#f
                  _%$%lookup269031269040%_))
             (_%results269053%_
              (if (eq? _%$%results269032269042%_ absent-value)
                  '#f
                  _%$%results269032269042%_))
             (_%sources269067%_
              (let ((_g269299_ _%sources269045%_))
                (if (##structure-direct-instance-of? _g269299_ 'HashTable::t)
                    _g269299_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g269299_))))))
        (gxc#__make-::declared-value-type__%
         '#f
         _%sources269067%_
         _%seen269047%_
         _%lookup269050%_
         _%results269053%_))))
  (define gxc#make-::declared-value-type__@
    (letrec ((_g269330_
              (lambda (_g269331_
                       #!optional
                       (_g269333_ '#!missing-argument)
                       #!rest
                       _g269332_)
                (if (##vector? _g269331_)
                    (let _g269334_ ((_g269336_ _g269333_) (_g269337_ #f))
                      (cond ((##not (##pair? _g269336_))
                             (##apply gxc#make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g269333_))
                            ((##keyword? (##car _g269336_))
                             (let _g269335_ ((_g269336_ _g269336_)
                                             (_g269326_ absent-value)
                                             (_g269327_ absent-value)
                                             (_g269328_ absent-value)
                                             (_g269329_ absent-value))
                               (if (##pair? _g269336_)
                                   (let ((_g269338_ (##car _g269336_))
                                         (_g269339_ (##cdr _g269336_)))
                                     (cond ((##not (##pair? _g269339_))
                                            (##apply keyword-dispatch
                                                     _g269331_
                                                     _g269330_
                                                     _g269333_))
                                           ((and (##eq? _g269338_ 'sources:)
                                                 (##eq? _g269326_
                                                        absent-value))
                                            (_g269335_
                                             (##cdr _g269339_)
                                             (##car _g269339_)
                                             _g269327_
                                             _g269328_
                                             _g269329_))
                                           ((and (##eq? _g269338_ 'seen:)
                                                 (##eq? _g269327_
                                                        absent-value))
                                            (_g269335_
                                             (##cdr _g269339_)
                                             _g269326_
                                             (##car _g269339_)
                                             _g269328_
                                             _g269329_))
                                           ((and (##eq? _g269338_ 'lookup:)
                                                 (##eq? _g269328_
                                                        absent-value))
                                            (_g269335_
                                             (##cdr _g269339_)
                                             _g269326_
                                             _g269327_
                                             (##car _g269339_)
                                             _g269329_))
                                           ((and (##eq? _g269338_ 'results:)
                                                 (##eq? _g269329_
                                                        absent-value))
                                            (_g269335_
                                             (##cdr _g269339_)
                                             _g269326_
                                             _g269327_
                                             _g269328_
                                             (##car _g269339_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269331_
                                                     _g269330_
                                                     _g269333_))))
                                   (if _g269337_
                                       (begin
                                         (##set-cdr! _g269337_ '())
                                         (##apply gxc#make-::declared-value-type__%
                                                  #f
                                                  _g269326_
                                                  _g269327_
                                                  _g269328_
                                                  _g269329_
                                                  _g269333_))
                                       (gxc#make-::declared-value-type__%
                                        #f
                                        _g269326_
                                        _g269327_
                                        _g269328_
                                        _g269329_)))))
                            ((or (##eq? (##car _g269336_) '#!key)
                                 (##eq? (##car _g269336_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269331_
                                      _g269330_
                                      _g269333_))
                            (else (_g269334_ (##cdr _g269336_) _g269336_))))
                    (##apply gxc#make-::declared-value-type__%
                             _g269331_
                             (symbolic-table-ref
                              _g269331_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g269331_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g269331_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g269331_
                              'results:
                              absent-value)
                             (if (##eq? _g269333_ '#!missing-argument)
                                 _g269332_
                                 (##cons _g269333_ _g269332_)))))))
      _g269330_))
  (define gxc#make-::declared-value-type
    (lambda _%$%args269033269089%_
      (gxc#make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args269033269089%_)))
  (define gxc#__::declared-value-type-sources-set!
    (lambda (_%$obj269003%_ _%sources269004%_)
      (let* ((_%$obj269013%_ _%$obj269003%_)
             (_%sources269018%_ _%sources269004%_))
        (##unchecked-structure-set!
         _%$obj269013%_
         _%sources269018%_
         '1
         '#f
         '#f))))
  (define gxc#::declared-value-type-sources-set!
    (lambda (_%$obj268973%_ _%sources268975%_)
      (let* ((_%$obj268988%_
              (let ((_%val268985%_ _%$obj268973%_))
                (if (##structure-direct-instance-of?
                     _%val268985%_
                     'gxc#::declared-value-type::t)
                    _%val268985%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/contract
                         '(::declared-value-type? val)
                         _%val268985%_))
                      '#!void))))
             (_%sources268993%_
              (let ((_g269300_ _%sources268975%_))
                (if (##structure-direct-instance-of? _g269300_ 'HashTable::t)
                    _g269300_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g269300_))))))
        (gxc#__::declared-value-type-sources-set!
         _%$obj268988%_
         _%sources268993%_))))
  (define gxc#::declared-value-type-bind-methods!
    (let ((__tmp269340
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#ref
                gxc#declared-value-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#call
                gxc#declared-value-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#begin-annotation
                gxc#declared-value-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#if
                gxc#declared-value-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#let-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call __seal-class! gxc#::declared-value-type::t)))))
      (##fast-call make-atomic-promise __tmp269340)))
  (define gxc#__query-declared-type__%
    (lambda (_%@@keywords268893%_
             _%$%sources268887268894%_
             _%$%seen268888268895%_
             _%$%lookup268889268896%_
             _%$%results268890268897%_
             _%stx268898%_)
      (let* ((_%sources268900%_
              (if (eq? _%$%sources268887268894%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources268887268894%_))
             (_%seen268902%_
              (if (eq? _%$%seen268888268895%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen268888268895%_))
             (_%lookup268904%_
              (if (eq? _%$%lookup268889268896%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup268889268896%_))
             (_%results268906%_
              (if (eq? _%$%results268890268897%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results268890268897%_))
             (_%sources268919%_ _%sources268900%_))
        (force gxc#::declared-value-type-bind-methods!)
        (let* ((_%self268954%_
                (let* ((_%sources268931%_ _%sources268919%_)
                       (_%seen268934%_ _%seen268902%_)
                       (_%lookup268937%_ _%lookup268904%_)
                       (_%results268940%_ _%results268906%_)
                       (_%sources268944%_ _%sources268931%_))
                  (gxc#__make-::declared-value-type__%
                   '#f
                   _%sources268944%_
                   _%seen268934%_
                   _%lookup268937%_
                   _%results268940%_)))
               (__tmp269341
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self268954%_
                     _%stx268898%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp269341
           gxc#current-compile-method
           _%self268954%_)))))
  (define gxc#__query-declared-type__@
    (letrec ((_g269346_
              (lambda (_g269347_
                       #!optional
                       (_g269349_ '#!missing-argument)
                       #!rest
                       _g269348_)
                (if (##vector? _g269347_)
                    (let _g269350_ ((_g269352_ _g269349_) (_g269353_ #f))
                      (cond ((##not (##pair? _g269352_))
                             (##apply gxc#__query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g269349_))
                            ((##keyword? (##car _g269352_))
                             (let _g269351_ ((_g269352_ _g269352_)
                                             (_g269342_ absent-value)
                                             (_g269343_ absent-value)
                                             (_g269344_ absent-value)
                                             (_g269345_ absent-value))
                               (if (##pair? _g269352_)
                                   (let ((_g269354_ (##car _g269352_))
                                         (_g269355_ (##cdr _g269352_)))
                                     (cond ((##not (##pair? _g269355_))
                                            (##apply keyword-dispatch
                                                     _g269347_
                                                     _g269346_
                                                     _g269349_))
                                           ((and (##eq? _g269354_ 'sources:)
                                                 (##eq? _g269342_
                                                        absent-value))
                                            (_g269351_
                                             (##cdr _g269355_)
                                             (##car _g269355_)
                                             _g269343_
                                             _g269344_
                                             _g269345_))
                                           ((and (##eq? _g269354_ 'seen:)
                                                 (##eq? _g269343_
                                                        absent-value))
                                            (_g269351_
                                             (##cdr _g269355_)
                                             _g269342_
                                             (##car _g269355_)
                                             _g269344_
                                             _g269345_))
                                           ((and (##eq? _g269354_ 'lookup:)
                                                 (##eq? _g269344_
                                                        absent-value))
                                            (_g269351_
                                             (##cdr _g269355_)
                                             _g269342_
                                             _g269343_
                                             (##car _g269355_)
                                             _g269345_))
                                           ((and (##eq? _g269354_ 'results:)
                                                 (##eq? _g269345_
                                                        absent-value))
                                            (_g269351_
                                             (##cdr _g269355_)
                                             _g269342_
                                             _g269343_
                                             _g269344_
                                             (##car _g269355_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269347_
                                                     _g269346_
                                                     _g269349_))))
                                   (if _g269353_
                                       (begin
                                         (##set-cdr! _g269353_ '())
                                         (##apply gxc#__query-declared-type__%
                                                  #f
                                                  _g269342_
                                                  _g269343_
                                                  _g269344_
                                                  _g269345_
                                                  _g269349_))
                                       (gxc#__query-declared-type__%
                                        #f
                                        _g269342_
                                        _g269343_
                                        _g269344_
                                        _g269345_)))))
                            ((or (##eq? (##car _g269352_) '#!key)
                                 (##eq? (##car _g269352_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269347_
                                      _g269346_
                                      _g269349_))
                            (else (_g269350_ (##cdr _g269352_) _g269352_))))
                    (##apply gxc#__query-declared-type__%
                             _g269347_
                             (symbolic-table-ref
                              _g269347_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g269347_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g269347_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g269347_
                              'results:
                              absent-value)
                             (if (##eq? _g269349_ '#!missing-argument)
                                 _g269348_
                                 (##cons _g269349_ _g269348_)))))))
      _g269346_))
  (define gxc#__query-declared-type
    (lambda _%$%args268891268969%_
      (gxc#__query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args268891268969%_)))
  (define gxc#query-declared-type__%
    (lambda (_%@@keywords268834%_
             _%$%sources268828268835%_
             _%$%seen268829268836%_
             _%$%lookup268830268837%_
             _%$%results268831268838%_
             _%stx268839%_)
      (let* ((_%sources268842%_
              (if (eq? _%$%sources268828268835%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources268828268835%_))
             (_%seen268844%_
              (if (eq? _%$%seen268829268836%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen268829268836%_))
             (_%lookup268846%_
              (if (eq? _%$%lookup268830268837%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup268830268837%_))
             (_%results268848%_
              (if (eq? _%$%results268831268838%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results268831268838%_))
             (_%sources268861%_
              (let ((_g269301_ _%sources268842%_))
                (if (##structure-direct-instance-of? _g269301_ 'HashTable::t)
                    _g269301_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g269301_))))))
        (gxc#__query-declared-type__%
         '#f
         _%sources268861%_
         _%seen268844%_
         _%lookup268846%_
         _%results268848%_
         _%stx268839%_))))
  (define gxc#query-declared-type__@
    (letrec ((_g269360_
              (lambda (_g269361_
                       #!optional
                       (_g269363_ '#!missing-argument)
                       #!rest
                       _g269362_)
                (if (##vector? _g269361_)
                    (let _g269364_ ((_g269366_ _g269363_) (_g269367_ #f))
                      (cond ((##not (##pair? _g269366_))
                             (##apply gxc#query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g269363_))
                            ((##keyword? (##car _g269366_))
                             (let _g269365_ ((_g269366_ _g269366_)
                                             (_g269356_ absent-value)
                                             (_g269357_ absent-value)
                                             (_g269358_ absent-value)
                                             (_g269359_ absent-value))
                               (if (##pair? _g269366_)
                                   (let ((_g269368_ (##car _g269366_))
                                         (_g269369_ (##cdr _g269366_)))
                                     (cond ((##not (##pair? _g269369_))
                                            (##apply keyword-dispatch
                                                     _g269361_
                                                     _g269360_
                                                     _g269363_))
                                           ((and (##eq? _g269368_ 'sources:)
                                                 (##eq? _g269356_
                                                        absent-value))
                                            (_g269365_
                                             (##cdr _g269369_)
                                             (##car _g269369_)
                                             _g269357_
                                             _g269358_
                                             _g269359_))
                                           ((and (##eq? _g269368_ 'seen:)
                                                 (##eq? _g269357_
                                                        absent-value))
                                            (_g269365_
                                             (##cdr _g269369_)
                                             _g269356_
                                             (##car _g269369_)
                                             _g269358_
                                             _g269359_))
                                           ((and (##eq? _g269368_ 'lookup:)
                                                 (##eq? _g269358_
                                                        absent-value))
                                            (_g269365_
                                             (##cdr _g269369_)
                                             _g269356_
                                             _g269357_
                                             (##car _g269369_)
                                             _g269359_))
                                           ((and (##eq? _g269368_ 'results:)
                                                 (##eq? _g269359_
                                                        absent-value))
                                            (_g269365_
                                             (##cdr _g269369_)
                                             _g269356_
                                             _g269357_
                                             _g269358_
                                             (##car _g269369_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269361_
                                                     _g269360_
                                                     _g269363_))))
                                   (if _g269367_
                                       (begin
                                         (##set-cdr! _g269367_ '())
                                         (##apply gxc#query-declared-type__%
                                                  #f
                                                  _g269356_
                                                  _g269357_
                                                  _g269358_
                                                  _g269359_
                                                  _g269363_))
                                       (gxc#query-declared-type__%
                                        #f
                                        _g269356_
                                        _g269357_
                                        _g269358_
                                        _g269359_)))))
                            ((or (##eq? (##car _g269366_) '#!key)
                                 (##eq? (##car _g269366_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269361_
                                      _g269360_
                                      _g269363_))
                            (else (_g269364_ (##cdr _g269366_) _g269366_))))
                    (##apply gxc#query-declared-type__%
                             _g269361_
                             (symbolic-table-ref
                              _g269361_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g269361_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g269361_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g269361_
                              'results:
                              absent-value)
                             (if (##eq? _g269363_ '#!missing-argument)
                                 _g269362_
                                 (##cons _g269363_ _g269362_)))))))
      _g269360_))
  (define gxc#query-declared-type
    (lambda _%$%args268832268883%_
      (gxc#query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args268832268883%_)))
  (define gxc#declared-value-if%
    (lambda (_%self268727%_ _%stx268728%_)
      (let* ((_%$%g268730268750%_
              (lambda (_%$%g268731268747%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g268731268747%_))))
             (_%$%g268729268824%_
              (lambda (_%$%g268731268753%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g268731268753%_))
                    (let ((_%$%e268734268755%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g268731268753%_))))
                      (let ((_%$%hd268735268758%_ (##car _%$%e268734268755%_))
                            (_%$%tl268736268760%_ (##cdr _%$%e268734268755%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl268736268760%_))
                            (let ((_%$%e268737268763%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl268736268760%_))))
                              (let ((_%$%hd268738268766%_
                                     (##car _%$%e268737268763%_))
                                    (_%$%tl268739268768%_
                                     (##cdr _%$%e268737268763%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl268739268768%_))
                                    (let ((_%$%e268740268771%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl268739268768%_))))
                                      (let ((_%$%hd268741268774%_
                                             (##car _%$%e268740268771%_))
                                            (_%$%tl268742268776%_
                                             (##cdr _%$%e268740268771%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl268742268776%_))
                                            (let ((_%$%e268743268779%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl268742268776%_))))
                                              (let ((_%$%hd268744268782%_
                                                     (##car _%$%e268743268779%_))
                                                    (_%$%tl268745268784%_
                                                     (##cdr _%$%e268743268779%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl268745268784%_))
                                                    (let ((_%$%left268804268806%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self268727%_
                                                              _%$%hd268741268774%_))))
                                                      (if _%$%left268804268806%_
                                                          (let* ((_%left268808%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%left268804268806%_)
                         (_%$%right268809268811%_
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self268727%_
                             _%$%hd268744268782%_))))
                    (if _%$%right268809268811%_
                        (let ((_%right268813%_ _%$%right268809268811%_))
                          (if (or (eq? _%left268808%_ _%right268813%_)
                                  (let ((_%$%same?268818268820%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%left268808%_
                                            ':same-type?))))
                                    (and _%$%same?268818268820%_
                                         (let ((_%same?268822%_
                                                _%$%same?268818268820%_))
                                           (declare (not safe))
                                           (_%same?268822%_
                                            _%left268808%_
                                            _%right268813%_)))))
                              _%left268808%_
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g268730268750%_
                                                       _%$%g268731268753%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g268730268750%_
                                               _%$%g268731268753%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g268730268750%_
                                       _%$%g268731268753%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g268730268750%_ _%$%g268731268753%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g268730268750%_ _%$%g268731268753%_))))))
        (declare (not safe))
        (_%$%g268729268824%_ _%stx268728%_))))
  (define gxc#__declared-value-ref%
    (lambda (_%self268571%_ _%stx268572%_)
      (let* ((_%self268581%_ _%self268571%_)
             (_%$%g268593268606%_
              (lambda (_%$%g268594268603%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g268594268603%_))))
             (_%$%g268592268724%_
              (lambda (_%$%g268594268609%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g268594268609%_))
                    (let ((_%$%e268596268611%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g268594268609%_))))
                      (let ((_%$%hd268597268614%_ (##car _%$%e268596268611%_))
                            (_%$%tl268598268616%_ (##cdr _%$%e268596268611%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl268598268616%_))
                            (let ((_%$%e268599268619%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl268598268616%_))))
                              (let ((_%$%hd268600268622%_
                                     (##car _%$%e268599268619%_))
                                    (_%$%tl268601268624%_
                                     (##cdr _%$%e268599268619%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl268601268624%_))
                                    (let ((_%$%binding268638268640%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-resolve-identifier
                                              _%$%hd268600268622%_))))
                                      (if _%$%binding268638268640%_
                                          (let ((_%binding268644%_
                                                 _%$%binding268638268640%_))
                                            (if (##structure-instance-of?
                                                 _%binding268644%_
                                                 'gx#runtime-binding::t)
                                                (let ((_%$e268647%_
                                                       (##unchecked-structure-ref
                                                        _%binding268644%_
                                                        '5
                                                        '#f
                                                        '#f)))
                                                  (if _%$e268647%_
                                                      _%$e268647%_
                                                      (let ((_%$%name268649268651%_
                                                             (let ()
                                                               (##fast-call
                                                                gxc#identifier-symbol
                                                                _%$%hd268600268622%_))))
                                                        (if _%$%name268649268651%_
                                                            (let* ((_%name268653%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%name268649268651%_)
                           (_%$%rhs268654268690%_
                            (let* ((_%h268664%_
                                    (##unchecked-structure-ref
                                     _%self268581%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key268667%_ _%name268653%_)
                                   (_%key268688%_
                                    (let ((_%owner268680%_ _%h268664%_)
                                          (_%candidate268682%_ _%key268667%_))
                                      _%candidate268682%_)))
                              (##fast-call
                               __hash-get
                               _%h268664%_
                               _%key268688%_))))
                      (if _%$%rhs268654268690%_
                          (let ((_%rhs268693%_ _%$%rhs268654268690%_))
                            (if (memq _%name268653%_
                                      (##unchecked-structure-ref
                                       _%self268581%_
                                       '2
                                       '#f
                                       '#f))
                                '#f
                                (let* ((_%stx268697%_ _%rhs268693%_)
                                       (_%sources268700%_
                                        (##unchecked-structure-ref
                                         _%self268581%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%seen268703%_
                                        (cons _%name268653%_
                                              (##unchecked-structure-ref
                                               _%self268581%_
                                               '2
                                               '#f
                                               '#f)))
                                       (_%lookup268706%_
                                        (##unchecked-structure-ref
                                         _%self268581%_
                                         '3
                                         '#f
                                         '#f))
                                       (_%results268709%_
                                        (##unchecked-structure-ref
                                         _%self268581%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%sources268713%_ _%sources268700%_))
                                  (gxc#__query-declared-type__%
                                   '#f
                                   _%sources268713%_
                                   _%seen268703%_
                                   _%lookup268706%_
                                   _%results268709%_
                                   _%stx268697%_))))
                          '#f))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g268593268606%_
                                       _%$%g268594268609%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g268593268606%_ _%$%g268594268609%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g268593268606%_ _%$%g268594268609%_))))))
        (declare (not safe))
        (_%$%g268592268724%_ _%stx268572%_))))
  (define gxc#declared-value-ref%
    (lambda (_%self268549%_ _%stx268550%_)
      (let ((_%self268559%_ _%self268549%_))
        (gxc#__declared-value-ref% _%self268559%_ _%stx268550%_))))
  (define gxc#__declared-value-call%
    (lambda (_%self268379%_ _%stx268380%_)
      (let* ((_%self268389%_ _%self268379%_)
             (_%$e268401%_
              (##unchecked-structure-ref _%self268389%_ '4 '#f '#f)))
        (if _%$e268401%_
            (let ((_%results268404%_ _%$e268401%_))
              (if (let* ((_%h268414%_ _%results268404%_)
                         (_%key268417%_ _%stx268380%_))
                    (if (##structure-instance-of?
                         _%h268414%_
                         'Table::template::t)
                        (let ((_%key268438%_
                               (let ((_%owner268430%_ _%h268414%_)
                                     (_%candidate268432%_ _%key268417%_))
                                 ((let* ((_%obj268435%_ _%owner268430%_)
                                         (__method269302
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj268435%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method269302
                                        (let ()
                                          (declare (not safe))
                                          (__method269302 _%obj268435%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj268435%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate268432%_))))
                          (##fast-call __hash-key? _%h268414%_ _%key268438%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/compiler/contract
                             '(Table::template? h)
                             _%h268414%_))
                          '#!void)))
                  (let* ((_%h268445%_ _%results268404%_)
                         (_%key268448%_ _%stx268380%_))
                    (if (##structure-instance-of?
                         _%h268445%_
                         'Table::template::t)
                        (let ((_%key268469%_
                               (let ((_%owner268461%_ _%h268445%_)
                                     (_%candidate268463%_ _%key268448%_))
                                 ((let* ((_%obj268466%_ _%owner268461%_)
                                         (__method269305
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj268466%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method269305
                                        (let ()
                                          (declare (not safe))
                                          (__method269305 _%obj268466%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj268466%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate268463%_))))
                          (##fast-call __hash-get _%h268445%_ _%key268469%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/compiler/contract
                             '(Table::template? h)
                             _%h268445%_))
                          '#!void)))
                  (let ((_%type268485%_
                         (let* ((_%self268471%_ _%self268389%_)
                                (_%stx268474%_ _%stx268380%_)
                                (_%self268478%_ _%self268471%_))
                           (gxc#__query-declared-call-result
                            _%self268478%_
                            _%stx268474%_))))
                    (let* ((_%h268493%_ _%results268404%_)
                           (_%key268496%_ _%stx268380%_)
                           (_%value268499%_ _%type268485%_))
                      (if (##structure-instance-of?
                           _%h268493%_
                           'Table::template::t)
                          (let* ((_%key268521%_
                                  (let ((_%owner268513%_ _%h268493%_)
                                        (_%candidate268515%_ _%key268496%_))
                                    ((let* ((_%obj268518%_ _%owner268513%_)
                                            (__method269303
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj268518%_
                                                '|[:0:]#Table::check-argument-0|))))
                                       (if __method269303
                                           (let ()
                                             (declare (not safe))
                                             (__method269303 _%obj268518%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj268518%_
                                                      '|[:0:]#Table::check-argument-0|))
                                             '#!void)))
                                     _%candidate268515%_)))
                                 (_%value268531%_
                                  (let ((_%owner268523%_ _%h268493%_)
                                        (_%candidate268525%_ _%value268499%_))
                                    ((let* ((_%obj268528%_ _%owner268523%_)
                                            (__method269304
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj268528%_
                                                '|[:0:]#Table::check-argument-1|))))
                                       (if __method269304
                                           (let ()
                                             (declare (not safe))
                                             (__method269304 _%obj268528%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj268528%_
                                                      '|[:0:]#Table::check-argument-1|))
                                             '#!void)))
                                     _%candidate268525%_))))
                            (##fast-call
                             __hash-put!
                             _%h268493%_
                             _%key268521%_
                             _%value268531%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/compiler/contract
                               '(Table::template? h)
                               _%h268493%_))
                            '#!void)))
                    _%type268485%_)))
            (let* ((_%self268534%_ _%self268389%_)
                   (_%stx268537%_ _%stx268380%_)
                   (_%self268541%_ _%self268534%_))
              (gxc#__query-declared-call-result
               _%self268541%_
               _%stx268537%_))))))
  (define gxc#declared-value-call%
    (lambda (_%self268357%_ _%stx268358%_)
      (let ((_%self268367%_ _%self268357%_))
        (gxc#__declared-value-call% _%self268367%_ _%stx268358%_))))
  (define gxc#__query-declared-call-result
    (lambda (_%self268106%_ _%stx268107%_)
      (let* ((_%self268116%_ _%self268106%_)
             (_%__stx269185269186%_ _%stx268107%_)
             (_%$%g268129268158%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx269185269186%_)))))
        (let ((_%__kont269187269188%_
               (lambda (_%$%g268131268224%_ _%$%g268132268225%_)
                 (if (let ()
                       (##fast-call gxc#mutable-binding? _%$%g268132268225%_))
                     '#f
                     (let ((_%$e268259%_
                            (let ((_%$%guard268246268255%_
                                   ((##unchecked-structure-ref
                                     _%self268116%_
                                     '3
                                     '#f
                                     '#f)
                                    _%stx268107%_
                                    _%$%g268132268225%_
                                    (let ((__tmp269370
                                           (lambda (_%$%g268247268250%_
                                                    _%$%g268248268252%_)
                                             (cons _%$%g268247268250%_
                                                   _%$%g268248268252%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp269370
                                       '()
                                       _%$%g268131268224%_))
                                    (##unchecked-structure-ref
                                     _%self268116%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self268116%_
                                     '2
                                     '#f
                                     '#f))))
                              (if _%$%guard268246268255%_
                                  (let ((_%guard268257%_
                                         _%$%guard268246268255%_))
                                    (if (car _%guard268257%_)
                                        '#f
                                        (cadr _%guard268257%_)))
                                  '#f))))
                       (if _%$e268259%_
                           _%$e268259%_
                           (let ((_%$%proc268261268263%_
                                  (let ((__tmp269371
                                         (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g268132268225%_
                                                     '()))))
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self268116%_
                                     __tmp269371))))
                             (if _%$%proc268261268263%_
                                 (let* ((_%proc268265%_ _%$%proc268261268263%_)
                                        (_%$%result268266268268%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%proc268265%_
                                            ':declared-call-result))))
                                   (if _%$%result268266268268%_
                                       (let ((_%result268270%_
                                              _%$%result268266268268%_))
                                         (letrec ((_%operand268273%_
                                                   (lambda (_%arg268286%_)
                                                     (let* ((_%__stx269159269160%_
                                                             _%arg268286%_)
                                                            (_%$%g268289268302%_
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%__stx269159269160%_)))))
               (let ((_%__kont269161269162%_
                      (lambda (_%$%g268291268330%_) _%$%g268291268330%_))
                     (_%__kont269163269164%_ (lambda () _%arg268286%_)))
                 (let ((_%__match269182269183%_
                        (lambda (_%$%e268292268314%_
                                 _%$%hd268293268317%_
                                 _%$%tl268294268319%_
                                 _%$%e268295268322%_
                                 _%$%hd268296268325%_
                                 _%$%tl268297268327%_)
                          (let ((_%$%g268291268330%_ _%$%hd268296268325%_))
                            (if (keyword?
                                 (let ()
                                   (##fast-call gx#stx-e _%$%g268291268330%_)))
                                (_%__kont269161269162%_ _%$%g268291268330%_)
                                (_%__kont269163269164%_))))))
                   (if (let ()
                         (##fast-call gx#stx-pair? _%__stx269159269160%_))
                       (let ((_%$%e268292268314%_
                              (let ()
                                (##fast-call gx#stx-e _%__stx269159269160%_))))
                         (let ((_%$%tl268294268319%_
                                (##cdr _%$%e268292268314%_))
                               (_%$%hd268293268317%_
                                (##car _%$%e268292268314%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd268293268317%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#quote
                                      _%$%hd268293268317%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl268294268319%_))
                                       (let ((_%$%e268295268322%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl268294268319%_))))
                                         (let ((_%$%tl268297268327%_
                                                (##cdr _%$%e268295268322%_))
                                               (_%$%hd268296268325%_
                                                (##car _%$%e268295268322%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl268297268327%_))
                                               (_%__match269182269183%_
                                                _%$%e268292268314%_
                                                _%$%hd268293268317%_
                                                _%$%tl268294268319%_
                                                _%$%e268295268322%_
                                                _%$%hd268296268325%_
                                                _%$%tl268297268327%_)
                                               (_%__kont269163269164%_))))
                                       (_%__kont269163269164%_))
                                   (_%__kont269163269164%_))
                               (_%__kont269163269164%_))))
                       (_%__kont269163269164%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ((__tmp269373
                                                  (map _%operand268273%_
                                                       (let ((__tmp269374
                                                              (lambda (_%$%g268274268277%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g268275268279%_)
                        (cons _%$%g268274268277%_ _%$%g268275268279%_))))
                 (##fast-call foldr__0 __tmp269374 '() _%$%g268131268224%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp269372
                                                  (lambda (_%$%g268281268283%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self268116%_
                                                       _%$%g268281268283%_)))))
                                             (declare (not safe))
                                             (_%result268270%_
                                              _%proc268265%_
                                              _%stx268107%_
                                              __tmp269373
                                              __tmp269372))))
                                       '#f))
                                 '#f)))))))
              (_%__kont269191269192%_ (lambda () '#f)))
          (let ((_%__match269230269231%_
                 (lambda (_%$%e268133268170%_
                          _%$%hd268134268173%_
                          _%$%tl268135268175%_
                          _%$%e268136268178%_
                          _%$%hd268137268181%_
                          _%$%tl268138268183%_
                          _%$%e268139268186%_
                          _%$%hd268140268189%_
                          _%$%tl268141268191%_
                          _%$%e268142268194%_
                          _%$%hd268143268197%_
                          _%$%tl268144268199%_
                          _%__splice269189269190%_
                          _%$%target268145268202%_
                          _%$%tl268147268204%_)
                   (letrec ((_%$%loop268148268207%_
                             (lambda (_%$%hd268146268210%_
                                      _%$%args268152268212%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd268146268210%_))
                                   (let ((_%$%e268149268214%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd268146268210%_))))
                                     (let ((_%$%lp-tl268151268219%_
                                            (##cdr _%$%e268149268214%_))
                                           (_%$%lp-hd268150268217%_
                                            (##car _%$%e268149268214%_)))
                                       (let ((__tmp269375
                                              (cons _%$%lp-hd268150268217%_
                                                    _%$%args268152268212%_)))
                                         (declare (not safe))
                                         (_%$%loop268148268207%_
                                          _%$%lp-tl268151268219%_
                                          __tmp269375))))
                                   (let ((_%$%args268153268222%_
                                          (reverse _%$%args268152268212%_)))
                                     (_%__kont269187269188%_
                                      _%$%args268153268222%_
                                      _%$%hd268143268197%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop268148268207%_
                        _%$%target268145268202%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx269185269186%_))
                (let ((_%$%e268133268170%_
                       (let () (##fast-call gx#stx-e _%__stx269185269186%_))))
                  (let ((_%$%tl268135268175%_ (##cdr _%$%e268133268170%_))
                        (_%$%hd268134268173%_ (##car _%$%e268133268170%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl268135268175%_))
                        (let ((_%$%e268136268178%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl268135268175%_))))
                          (let ((_%$%tl268138268183%_
                                 (##cdr _%$%e268136268178%_))
                                (_%$%hd268137268181%_
                                 (##car _%$%e268136268178%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd268137268181%_))
                                (let ((_%$%e268139268186%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd268137268181%_))))
                                  (let ((_%$%tl268141268191%_
                                         (##cdr _%$%e268139268186%_))
                                        (_%$%hd268140268189%_
                                         (##car _%$%e268139268186%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd268140268189%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd268140268189%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl268141268191%_))
                                                (let ((_%$%e268142268194%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl268141268191%_))))
                                                  (let ((_%$%tl268144268199%_
                                                         (##cdr _%$%e268142268194%_))
                                                        (_%$%hd268143268197%_
                                                         (##car _%$%e268142268194%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl268144268199%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair/null?
                                                               _%$%tl268138268183%_))
                                                            (let ((_%__splice269189269190%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              gx#syntax-split-splice->vector
                              _%$%tl268138268183%_
                              '0))))
                      (let ((_%$%tl268147268204%_
                             (##vector-ref _%__splice269189269190%_ '1))
                            (_%$%target268145268202%_
                             (##vector-ref _%__splice269189269190%_ '0)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl268147268204%_))
                            (_%__match269230269231%_
                             _%$%e268133268170%_
                             _%$%hd268134268173%_
                             _%$%tl268135268175%_
                             _%$%e268136268178%_
                             _%$%hd268137268181%_
                             _%$%tl268138268183%_
                             _%$%e268139268186%_
                             _%$%hd268140268189%_
                             _%$%tl268141268191%_
                             _%$%e268142268194%_
                             _%$%hd268143268197%_
                             _%$%tl268144268199%_
                             _%__splice269189269190%_
                             _%$%target268145268202%_
                             _%$%tl268147268204%_)
                            (_%__kont269191269192%_))))
                    (_%__kont269191269192%_))
                (_%__kont269191269192%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont269191269192%_))
                                            (_%__kont269191269192%_))
                                        (_%__kont269191269192%_))))
                                (_%__kont269191269192%_))))
                        (_%__kont269191269192%_))))
                (_%__kont269191269192%_)))))))
  (define gxc#query-declared-call-result
    (lambda (_%self268084%_ _%stx268085%_)
      (let ((_%self268094%_ _%self268084%_))
        (gxc#__query-declared-call-result _%self268094%_ _%stx268085%_))))
  (define gxc#declared-value-annotation%
    (lambda (_%self267935%_ _%stx267936%_)
      (let* ((_%__stx269233269234%_ _%stx267936%_)
             (_%$%g267939267972%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx269233269234%_)))))
        (let ((_%__kont269235269236%_
               (lambda (_%$%g267941268060%_ _%$%g267942268061%_)
                 (let ((_%meta268079%_
                        (let () (##fast-call gx#stx-e _%$%g267942268061%_))))
                   (if (let () (##fast-call object? _%meta268079%_))
                       (if (let ()
                             (##fast-call method-ref _%meta268079%_ ':type))
                           _%meta268079%_
                           '#f)
                       '#f))))
              (_%__kont269237269238%_
               (lambda (_%$%g267958268001%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self267935%_
                    _%$%g267958268001%_)))))
          (let ((_%__match269288269289%_
                 (lambda (_%$%e267959267977%_
                          _%$%hd267960267980%_
                          _%$%tl267961267982%_
                          _%$%e267962267985%_
                          _%$%hd267963267988%_
                          _%$%tl267964267990%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl267964267990%_))
                       (let ((_%$%e267965267993%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl267964267990%_))))
                         (let ((_%$%tl267967267998%_
                                (##cdr _%$%e267965267993%_))
                               (_%$%hd267966267996%_
                                (##car _%$%e267965267993%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl267967267998%_))
                               (_%__kont269237269238%_ _%$%hd267966267996%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g267939267972%_)))))
                       (let () (declare (not safe)) (_%$%g267939267972%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx269233269234%_))
                (let ((_%$%e267943268020%_
                       (let () (##fast-call gx#stx-e _%__stx269233269234%_))))
                  (let ((_%$%tl267945268025%_ (##cdr _%$%e267943268020%_))
                        (_%$%hd267944268023%_ (##car _%$%e267943268020%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl267945268025%_))
                        (let ((_%$%e267946268028%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl267945268025%_))))
                          (let ((_%$%tl267948268033%_
                                 (##cdr _%$%e267946268028%_))
                                (_%$%hd267947268031%_
                                 (##car _%$%e267946268028%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd267947268031%_))
                                (let ((_%$%e267949268036%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd267947268031%_))))
                                  (let ((_%$%tl267951268041%_
                                         (##cdr _%$%e267949268036%_))
                                        (_%$%hd267950268039%_
                                         (##car _%$%e267949268036%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd267950268039%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd267950268039%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl267951268041%_))
                                                (let ((_%$%e267952268044%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl267951268041%_))))
                                                  (let ((_%$%tl267954268049%_
                                                         (##cdr _%$%e267952268044%_))
                                                        (_%$%hd267953268047%_
                                                         (##car _%$%e267952268044%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl267954268049%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl267948268033%_))
                                                            (let ((_%$%e267955268052%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl267948268033%_))))
                      (let ((_%$%tl267957268057%_ (##cdr _%$%e267955268052%_))
                            (_%$%hd267956268055%_ (##car _%$%e267955268052%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl267957268057%_))
                            (_%__kont269235269236%_
                             _%$%hd267956268055%_
                             _%$%hd267953268047%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g267939267972%_)))))
                    (let () (declare (not safe)) (_%$%g267939267972%_)))
                (_%__match269288269289%_
                 _%$%e267943268020%_
                 _%$%hd267944268023%_
                 _%$%tl267945268025%_
                 _%$%e267946268028%_
                 _%$%hd267947268031%_
                 _%$%tl267948268033%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match269288269289%_
                                                 _%$%e267943268020%_
                                                 _%$%hd267944268023%_
                                                 _%$%tl267945268025%_
                                                 _%$%e267946268028%_
                                                 _%$%hd267947268031%_
                                                 _%$%tl267948268033%_))
                                            (_%__match269288269289%_
                                             _%$%e267943268020%_
                                             _%$%hd267944268023%_
                                             _%$%tl267945268025%_
                                             _%$%e267946268028%_
                                             _%$%hd267947268031%_
                                             _%$%tl267948268033%_))
                                        (_%__match269288269289%_
                                         _%$%e267943268020%_
                                         _%$%hd267944268023%_
                                         _%$%tl267945268025%_
                                         _%$%e267946268028%_
                                         _%$%hd267947268031%_
                                         _%$%tl267948268033%_))))
                                (_%__match269288269289%_
                                 _%$%e267943268020%_
                                 _%$%hd267944268023%_
                                 _%$%tl267945268025%_
                                 _%$%e267946268028%_
                                 _%$%hd267947268031%_
                                 _%$%tl267948268033%_))))
                        (let () (declare (not safe)) (_%$%g267939267972%_)))))
                (let () (declare (not safe)) (_%$%g267939267972%_))))))))
  (define gxc#component-guard
    (lambda (_%contract267924%_
             _%meta267925%_
             _%receiver267926%_
             _%field267927%_
             _%value267928%_)
      (let ((_%$%guard267929267931%_
             (_%contract267924%_ _%meta267925%_ _%field267927%_)))
        (if _%$%guard267929267931%_
            (let ((_%guard267933%_ _%$%guard267929267931%_))
              (cons (if (pair? _%value267928%_)
                        (cons (##car _%value267928%_)
                              (cons _%receiver267926%_
                                    (cons _%meta267925%_ '())))
                        '#f)
                    _%guard267933%_))
            '#f))))
  (define gxc#::component-guards::t
    (let ((__tmp269376 (list gxc#::basic-xform::t)))
      (##fast-call
       make-class-type
       'gxc#::component-guards::t
       '::component-guards
       __tmp269376
       '(guards)
       '()
       '#f)))
  (define gxc#::component-guards?
    (let () (##fast-call __make-class-predicate gxc#::component-guards::t)))
  (define gxc#::component-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::component-guards::t
       'guards)))
  (define gxc#::component-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::component-guards::t
       'guards)))
  (define gxc#&::component-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::component-guards::t
       'guards)))
  (define gxc#&::component-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::component-guards::t
       'guards)))
  (define gxc#__make-::component-guards__%
    (lambda (_%@@keywords267885%_ _%$%guards267882267886%_)
      (let* ((_%guards267889%_
              (if (eq? _%$%guards267882267886%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267882267886%_))
             (_%guards267899%_ _%guards267889%_))
        (##structure gxc#::component-guards::t _%guards267899%_))))
  (define gxc#__make-::component-guards__@
    (letrec ((_g269378_
              (lambda (_g269379_
                       #!optional
                       (_g269381_ '#!missing-argument)
                       #!rest
                       _g269380_)
                (if (##vector? _g269379_)
                    (let _g269382_ ((_g269384_ _g269381_) (_g269385_ #f))
                      (cond ((##not (##pair? _g269384_))
                             (##apply gxc#__make-::component-guards__%
                                      #f
                                      absent-value
                                      _g269381_))
                            ((##keyword? (##car _g269384_))
                             (let _g269383_ ((_g269384_ _g269384_)
                                             (_g269377_ absent-value))
                               (if (##pair? _g269384_)
                                   (let ((_g269386_ (##car _g269384_))
                                         (_g269387_ (##cdr _g269384_)))
                                     (cond ((##not (##pair? _g269387_))
                                            (##apply keyword-dispatch
                                                     _g269379_
                                                     _g269378_
                                                     _g269381_))
                                           ((and (##eq? _g269386_ 'guards:)
                                                 (##eq? _g269377_
                                                        absent-value))
                                            (_g269383_
                                             (##cdr _g269387_)
                                             (##car _g269387_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269379_
                                                     _g269378_
                                                     _g269381_))))
                                   (if _g269385_
                                       (begin
                                         (##set-cdr! _g269385_ '())
                                         (##apply gxc#__make-::component-guards__%
                                                  #f
                                                  _g269377_
                                                  _g269381_))
                                       (gxc#__make-::component-guards__%
                                        #f
                                        _g269377_)))))
                            ((or (##eq? (##car _g269384_) '#!key)
                                 (##eq? (##car _g269384_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269379_
                                      _g269378_
                                      _g269381_))
                            (else (_g269382_ (##cdr _g269384_) _g269384_))))
                    (##apply gxc#__make-::component-guards__%
                             _g269379_
                             (symbolic-table-ref
                              _g269379_
                              'guards:
                              absent-value)
                             (if (##eq? _g269381_ '#!missing-argument)
                                 _g269380_
                                 (##cons _g269381_ _g269380_)))))))
      _g269378_))
  (define gxc#__make-::component-guards
    (lambda _%$%args267883267921%_
      (gxc#__make-::component-guards__@ '#(guards:) _%$%args267883267921%_)))
  (define gxc#make-::component-guards__%
    (lambda (_%@@keywords267842%_ _%$%guards267839267843%_)
      (let* ((_%guards267846%_
              (if (eq? _%$%guards267839267843%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267839267843%_))
             (_%guards267856%_
              (let ((_g269307_ _%guards267846%_))
                (if (##structure-direct-instance-of? _g269307_ 'HashTable::t)
                    _g269307_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g269307_))))))
        (gxc#__make-::component-guards__% '#f _%guards267856%_))))
  (define gxc#make-::component-guards__@
    (letrec ((_g269389_
              (lambda (_g269390_
                       #!optional
                       (_g269392_ '#!missing-argument)
                       #!rest
                       _g269391_)
                (if (##vector? _g269390_)
                    (let _g269393_ ((_g269395_ _g269392_) (_g269396_ #f))
                      (cond ((##not (##pair? _g269395_))
                             (##apply gxc#make-::component-guards__%
                                      #f
                                      absent-value
                                      _g269392_))
                            ((##keyword? (##car _g269395_))
                             (let _g269394_ ((_g269395_ _g269395_)
                                             (_g269388_ absent-value))
                               (if (##pair? _g269395_)
                                   (let ((_g269397_ (##car _g269395_))
                                         (_g269398_ (##cdr _g269395_)))
                                     (cond ((##not (##pair? _g269398_))
                                            (##apply keyword-dispatch
                                                     _g269390_
                                                     _g269389_
                                                     _g269392_))
                                           ((and (##eq? _g269397_ 'guards:)
                                                 (##eq? _g269388_
                                                        absent-value))
                                            (_g269394_
                                             (##cdr _g269398_)
                                             (##car _g269398_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269390_
                                                     _g269389_
                                                     _g269392_))))
                                   (if _g269396_
                                       (begin
                                         (##set-cdr! _g269396_ '())
                                         (##apply gxc#make-::component-guards__%
                                                  #f
                                                  _g269388_
                                                  _g269392_))
                                       (gxc#make-::component-guards__%
                                        #f
                                        _g269388_)))))
                            ((or (##eq? (##car _g269395_) '#!key)
                                 (##eq? (##car _g269395_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269390_
                                      _g269389_
                                      _g269392_))
                            (else (_g269393_ (##cdr _g269395_) _g269395_))))
                    (##apply gxc#make-::component-guards__%
                             _g269390_
                             (symbolic-table-ref
                              _g269390_
                              'guards:
                              absent-value)
                             (if (##eq? _g269392_ '#!missing-argument)
                                 _g269391_
                                 (##cons _g269392_ _g269391_)))))))
      _g269389_))
  (define gxc#make-::component-guards
    (lambda _%$%args267840267878%_
      (gxc#make-::component-guards__@ '#(guards:) _%$%args267840267878%_)))
  (define gxc#__::component-guards-guards-set!
    (lambda (_%$obj267813%_ _%guards267814%_)
      (let* ((_%$obj267823%_ _%$obj267813%_)
             (_%guards267828%_ _%guards267814%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj267823%_
         'guards
         _%guards267828%_))))
  (define gxc#::component-guards-guards-set!
    (lambda (_%$obj267783%_ _%guards267785%_)
      (let* ((_%$obj267798%_
              (let ((_%val267795%_ _%$obj267783%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::component-guards::t
                       _%val267795%_))
                    _%val267795%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/contract
                         '(::component-guards? val)
                         _%val267795%_))
                      '#!void))))
             (_%guards267803%_
              (let ((_g269308_ _%guards267785%_))
                (if (##structure-direct-instance-of? _g269308_ 'HashTable::t)
                    _g269308_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g269308_))))))
        (gxc#__::component-guards-guards-set!
         _%$obj267798%_
         _%guards267803%_))))
  (define gxc#::component-guards-bind-methods!
    (let ((__tmp269399
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::component-guards::t
                '%#call
                gxc#guard-component-call%))
             (let () (##fast-call __seal-class! gxc#::component-guards::t)))))
      (##fast-call make-atomic-promise __tmp269399)))
  (define gxc#__apply-component-guards__%
    (lambda (_%@@keywords267727%_ _%$%guards267724267728%_ _%stx267729%_)
      (let* ((_%guards267731%_
              (if (eq? _%$%guards267724267728%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267724267728%_))
             (_%guards267741%_ _%guards267731%_))
        (force gxc#::component-guards-bind-methods!)
        (let* ((_%self267764%_
                (let* ((_%guards267753%_ _%guards267741%_)
                       (_%guards267757%_ _%guards267753%_))
                  (gxc#__make-::component-guards__% '#f _%guards267757%_)))
               (__tmp269400
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self267764%_
                     _%stx267729%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp269400
           gxc#current-compile-method
           _%self267764%_)))))
  (define gxc#__apply-component-guards__@
    (letrec ((_g269402_
              (lambda (_g269403_
                       #!optional
                       (_g269405_ '#!missing-argument)
                       #!rest
                       _g269404_)
                (if (##vector? _g269403_)
                    (let _g269406_ ((_g269408_ _g269405_) (_g269409_ #f))
                      (cond ((##not (##pair? _g269408_))
                             (##apply gxc#__apply-component-guards__%
                                      #f
                                      absent-value
                                      _g269405_))
                            ((##keyword? (##car _g269408_))
                             (let _g269407_ ((_g269408_ _g269408_)
                                             (_g269401_ absent-value))
                               (if (##pair? _g269408_)
                                   (let ((_g269410_ (##car _g269408_))
                                         (_g269411_ (##cdr _g269408_)))
                                     (cond ((##not (##pair? _g269411_))
                                            (##apply keyword-dispatch
                                                     _g269403_
                                                     _g269402_
                                                     _g269405_))
                                           ((and (##eq? _g269410_ 'guards:)
                                                 (##eq? _g269401_
                                                        absent-value))
                                            (_g269407_
                                             (##cdr _g269411_)
                                             (##car _g269411_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269403_
                                                     _g269402_
                                                     _g269405_))))
                                   (if _g269409_
                                       (begin
                                         (##set-cdr! _g269409_ '())
                                         (##apply gxc#__apply-component-guards__%
                                                  #f
                                                  _g269401_
                                                  _g269405_))
                                       (gxc#__apply-component-guards__%
                                        #f
                                        _g269401_)))))
                            ((or (##eq? (##car _g269408_) '#!key)
                                 (##eq? (##car _g269408_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269403_
                                      _g269402_
                                      _g269405_))
                            (else (_g269406_ (##cdr _g269408_) _g269408_))))
                    (##apply gxc#__apply-component-guards__%
                             _g269403_
                             (symbolic-table-ref
                              _g269403_
                              'guards:
                              absent-value)
                             (if (##eq? _g269405_ '#!missing-argument)
                                 _g269404_
                                 (##cons _g269405_ _g269404_)))))))
      _g269402_))
  (define gxc#__apply-component-guards
    (lambda _%$%args267725267779%_
      (gxc#__apply-component-guards__@ '#(guards:) _%$%args267725267779%_)))
  (define gxc#apply-component-guards__%
    (lambda (_%@@keywords267683%_ _%$%guards267680267684%_ _%stx267685%_)
      (let* ((_%guards267688%_
              (if (eq? _%$%guards267680267684%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267680267684%_))
             (_%guards267698%_
              (let ((_g269309_ _%guards267688%_))
                (if (##structure-direct-instance-of? _g269309_ 'HashTable::t)
                    _g269309_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g269309_))))))
        (gxc#__apply-component-guards__% '#f _%guards267698%_ _%stx267685%_))))
  (define gxc#apply-component-guards__@
    (letrec ((_g269413_
              (lambda (_g269414_
                       #!optional
                       (_g269416_ '#!missing-argument)
                       #!rest
                       _g269415_)
                (if (##vector? _g269414_)
                    (let _g269417_ ((_g269419_ _g269416_) (_g269420_ #f))
                      (cond ((##not (##pair? _g269419_))
                             (##apply gxc#apply-component-guards__%
                                      #f
                                      absent-value
                                      _g269416_))
                            ((##keyword? (##car _g269419_))
                             (let _g269418_ ((_g269419_ _g269419_)
                                             (_g269412_ absent-value))
                               (if (##pair? _g269419_)
                                   (let ((_g269421_ (##car _g269419_))
                                         (_g269422_ (##cdr _g269419_)))
                                     (cond ((##not (##pair? _g269422_))
                                            (##apply keyword-dispatch
                                                     _g269414_
                                                     _g269413_
                                                     _g269416_))
                                           ((and (##eq? _g269421_ 'guards:)
                                                 (##eq? _g269412_
                                                        absent-value))
                                            (_g269418_
                                             (##cdr _g269422_)
                                             (##car _g269422_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g269414_
                                                     _g269413_
                                                     _g269416_))))
                                   (if _g269420_
                                       (begin
                                         (##set-cdr! _g269420_ '())
                                         (##apply gxc#apply-component-guards__%
                                                  #f
                                                  _g269412_
                                                  _g269416_))
                                       (gxc#apply-component-guards__%
                                        #f
                                        _g269412_)))))
                            ((or (##eq? (##car _g269419_) '#!key)
                                 (##eq? (##car _g269419_) '#!rest))
                             (##apply keyword-dispatch
                                      _g269414_
                                      _g269413_
                                      _g269416_))
                            (else (_g269417_ (##cdr _g269419_) _g269419_))))
                    (##apply gxc#apply-component-guards__%
                             _g269414_
                             (symbolic-table-ref
                              _g269414_
                              'guards:
                              absent-value)
                             (if (##eq? _g269416_ '#!missing-argument)
                                 _g269415_
                                 (##cons _g269416_ _g269415_)))))))
      _g269413_))
  (define gxc#apply-component-guards
    (lambda _%$%args267681267720%_
      (gxc#apply-component-guards__@ '#(guards:) _%$%args267681267720%_)))
  (define gxc#apply-value-check
    (lambda (_%expand-check267598%_ _%expr267599%_)
      (let* ((_%$%g267601267621%_
              (lambda (_%$%g267602267618%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g267602267618%_))))
             (_%$%g267600267676%_
              (lambda (_%$%g267602267624%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g267602267624%_))
                    (let ((_%$%e267605267626%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g267602267624%_))))
                      (let ((_%$%hd267606267629%_ (##car _%$%e267605267626%_))
                            (_%$%tl267607267631%_ (##cdr _%$%e267605267626%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd267606267629%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd267606267629%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl267607267631%_))
                                    (let ((_%$%e267608267634%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl267607267631%_))))
                                      (let ((_%$%hd267609267637%_
                                             (##car _%$%e267608267634%_))
                                            (_%$%tl267610267639%_
                                             (##cdr _%$%e267608267634%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd267609267637%_))
                                            (let ((_%$%e267611267642%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd267609267637%_))))
                                              (let ((_%$%hd267612267645%_
                                                     (##car _%$%e267611267642%_))
                                                    (_%$%tl267613267647%_
                                                     (##cdr _%$%e267611267642%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl267613267647%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl267610267639%_))
                                                        (let ((_%$%e267614267650%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl267610267639%_))))
                  (let ((_%$%hd267615267653%_ (##car _%$%e267614267650%_))
                        (_%$%tl267616267655%_ (##cdr _%$%e267614267650%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl267616267655%_))
                        (cons '%#let-values
                              (cons (cons (cons (cons _%$%hd267612267645%_ '())
                                                (cons _%expr267599%_ '()))
                                          '())
                                    (cons _%$%hd267615267653%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g267601267621%_ _%$%g267602267624%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g267601267621%_ _%$%g267602267624%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g267601267621%_
                                                       _%$%g267602267624%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g267601267621%_
                                               _%$%g267602267624%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g267601267621%_
                                       _%$%g267602267624%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g267601267621%_ _%$%g267602267624%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g267601267621%_ _%$%g267602267624%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g267601267621%_ _%$%g267602267624%_)))))
             (__tmp269423 (_%expand-check267598%_)))
        (declare (not safe))
        (_%$%g267600267676%_ __tmp269423))))
  (define gxc#__guard-component-call%
    (lambda (_%self267330%_ _%stx267331%_)
      (let* ((_%self267340%_ _%self267330%_)
             (_%$e267384%_
              (let* ((_%h267358%_
                      (let ()
                        (##fast-call
                         unchecked-slot-ref
                         _%self267340%_
                         'guards)))
                     (_%key267361%_ _%stx267331%_)
                     (_%key267382%_
                      (let ((_%owner267374%_ _%h267358%_)
                            (_%candidate267376%_ _%key267361%_))
                        _%candidate267376%_)))
                (##fast-call __hash-get _%h267358%_ _%key267382%_))))
        (if _%$e267384%_
            (let* ((_%guard267388%_ _%$e267384%_)
                   (_%$%guard267390267399%_ _%guard267388%_)
                   (_%$%E267392267402%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%guard267390267399%_
                               '([store meta . expand-check])))
                      '#!void))
                   (_%$%K267393267578%_
                    (lambda (_%expand-check267405%_
                             _%meta267406%_
                             _%store267407%_)
                      (letrec ((_%check267409%_
                                (lambda (_%expr267576%_)
                                  (gxc#apply-value-check
                                   _%expand-check267405%_
                                   _%expr267576%_))))
                        (let* ((_%$%g267411267434%_
                                (lambda (_%$%g267412267431%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g267412267431%_))))
                               (_%$%g267410267573%_
                                (lambda (_%$%g267412267437%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%g267412267437%_))
                                      (let ((_%$%e267415267439%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%g267412267437%_))))
                                        (let ((_%$%hd267416267442%_
                                               (##car _%$%e267415267439%_))
                                              (_%$%tl267417267444%_
                                               (##cdr _%$%e267415267439%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl267417267444%_))
                                              (let ((_%$%e267418267447%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl267417267444%_))))
                                                (let ((_%$%hd267419267450%_
                                                       (##car _%$%e267418267447%_))
                                                      (_%$%tl267420267452%_
                                                       (##cdr _%$%e267418267447%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair/null?
                                                         _%$%tl267420267452%_))
                                                      (let ((_g269424_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-split-splice
                                                                _%$%tl267420267452%_
                                                                '0))))
                                                        (begin
                                                          #!void
                                                          (let ((_%$%target267421267455%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##values-ref _g269424_ 0))
                        (_%$%tl267423267457%_ (##values-ref _g269424_ 1)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl267423267457%_))
                        (letrec ((_%$%loop267424267460%_
                                  (lambda (_%$%hd267422267463%_
                                           _%$%arg267428267465%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd267422267463%_))
                                        (let ((_%$%e267425267467%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd267422267463%_))))
                                          (let ((_%$%lp-hd267426267470%_
                                                 (##car _%$%e267425267467%_))
                                                (_%$%lp-tl267427267472%_
                                                 (##cdr _%$%e267425267467%_)))
                                            (let ((__tmp269425
                                                   (cons _%$%lp-hd267426267470%_
                                                         _%$%arg267428267465%_)))
                                              (declare (not safe))
                                              (_%$%loop267424267460%_
                                               _%$%lp-tl267427267472%_
                                               __tmp269425))))
                                        (let* ((_%$%arg267429267475%_
                                                (reverse _%$%arg267428267465%_))
                                               (_%args267509%_
                                                (map (lambda (_%$%g267497267499%_)
                                                       (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%self267340%_
                                                          _%$%g267497267499%_)))
                                                     (let ((__tmp269426
                                                            (lambda (_%$%g267501267504%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g267502267506%_)
                      (cons _%$%g267501267504%_ _%$%g267502267506%_))))
               (##fast-call foldr__0 __tmp269426 '() _%$%arg267429267475%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp269427
                                                (if _%store267407%_
                                                    (let* ((_%$%store267510267521%_
                                                            _%store267407%_)
                                                           (_%$%E267512267524%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (error '"No clause matching"
                               _%$%store267510267521%_
                               '([value receiver owner])))
                      '#!void))
                   (_%$%K267513267549%_
                    (lambda (_%owner267527%_
                             _%receiver267528%_
                             _%value267529%_)
                      (let* ((_%ids267533%_
                              (map (lambda (_%_267531%_)
                                     (let ()
                                       (##fast-call
                                        gxc#generate-runtime-temporary__0)))
                                   _%args267509%_))
                             (_%refs267537%_
                              (map (lambda (_%id267535%_)
                                     (cons '%#ref (cons _%id267535%_ '())))
                                   _%ids267533%_))
                             (_%indices267539%_
                              (##iota (length _%args267509%_))))
                        (cons '%#begin-annotation
                              (cons (cons '@component-write
                                          (cons _%receiver267528%_
                                                (cons _%owner267527%_ '())))
                                    (cons (cons '%#let-values
                                                (cons (map (lambda (_%id267542%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg267543%_
                            _%i267544%_)
                     (cons (cons _%id267542%_ '())
                           (cons (if (= _%i267544%_ _%value267529%_)
                                     (cons '%#begin-annotation
                                           (cons (cons '@checked-cast
                                                       (cons _%meta267406%_
                                                             '()))
                                                 (cons _%arg267543%_ '())))
                                     _%arg267543%_)
                                 '())))
                   _%ids267533%_
                   _%args267509%_
                   _%indices267539%_)
              (cons (cons '%#call
                          (cons _%$%hd267419267450%_
                                (map (lambda (_%ref267546%_ _%i267547%_)
                                       (if (= _%i267547%_ _%value267529%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%check267409%_ _%ref267546%_))
                                           _%ref267546%_))
                                     _%refs267537%_
                                     _%indices267539%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))))
              (if (pair? _%$%store267510267521%_)
                  (let ((_%$%hd267514267552%_ (##car _%$%store267510267521%_))
                        (_%$%tl267515267554%_ (##cdr _%$%store267510267521%_)))
                    (let ((_%value267557%_ _%$%hd267514267552%_))
                      (if (pair? _%$%tl267515267554%_)
                          (let ((_%$%hd267516267559%_
                                 (##car _%$%tl267515267554%_))
                                (_%$%tl267517267561%_
                                 (##cdr _%$%tl267515267554%_)))
                            (let ((_%receiver267564%_ _%$%hd267516267559%_))
                              (if (pair? _%$%tl267517267561%_)
                                  (let ((_%$%hd267518267566%_
                                         (##car _%$%tl267517267561%_))
                                        (_%$%tl267519267568%_
                                         (##cdr _%$%tl267517267561%_)))
                                    (let ((_%owner267571%_
                                           _%$%hd267518267566%_))
                                      (if (null? _%$%tl267519267568%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K267513267549%_
                                             _%owner267571%_
                                             _%receiver267564%_
                                             _%value267557%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E267512267524%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E267512267524%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E267512267524%_)))))
                  (let () (declare (not safe)) (_%$%E267512267524%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons '%#begin-annotation
                                                          (cons (cons '@component-read
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%meta267406%_ '()))
                        (cons (let ((__tmp269428
                                     (cons '%#call
                                           (cons _%$%hd267419267450%_
                                                 _%args267509%_))))
                                (declare (not safe))
                                (_%check267409%_ __tmp269428))
                              '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp269427
                                           _%stx267331%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop267424267460%_
                             _%$%target267421267455%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g267411267434%_ _%$%g267412267437%_))))))
              (let ()
                (declare (not safe))
                (_%$%g267411267434%_ _%$%g267412267437%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g267411267434%_
                                                 _%$%g267412267437%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g267411267434%_
                                         _%$%g267412267437%_))))))
                          (declare (not safe))
                          (_%$%g267410267573%_ _%stx267331%_))))))
              (if (pair? _%$%guard267390267399%_)
                  (let ((_%$%hd267394267581%_ (##car _%$%guard267390267399%_))
                        (_%$%tl267395267583%_ (##cdr _%$%guard267390267399%_)))
                    (let ((_%store267586%_ _%$%hd267394267581%_))
                      (if (pair? _%$%tl267395267583%_)
                          (let ((_%$%hd267396267588%_
                                 (##car _%$%tl267395267583%_))
                                (_%$%tl267397267590%_
                                 (##cdr _%$%tl267395267583%_)))
                            (let* ((_%meta267593%_ _%$%hd267396267588%_)
                                   (_%expand-check267595%_
                                    _%$%tl267397267590%_))
                              (declare (not safe))
                              (_%$%K267393267578%_
                               _%expand-check267595%_
                               _%meta267593%_
                               _%store267586%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E267392267402%_)))))
                  (let () (declare (not safe)) (_%$%E267392267402%_))))
            (let ()
              (declare (not safe))
              (gxc#xform-call% _%self267340%_ _%stx267331%_))))))
  (define gxc#guard-component-call%
    (lambda (_%self267308%_ _%stx267309%_)
      (let ((_%self267318%_ _%self267308%_))
        (gxc#__guard-component-call% _%self267318%_ _%stx267309%_)))))
