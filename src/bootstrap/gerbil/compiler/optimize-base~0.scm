(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-optimizer-info (make-parameter '#f))
  (define gxc#current-compile-local-type (make-parameter '#f))
  (define gxc#current-compile-path-type (make-parameter '()))
  (define gxc#optimizer-info::t
    (let ((__tmp299079 (list)) (__tmp299078 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#optimizer-info::t
       'optimizer-info
       __tmp299079
       '(type classes
              ssxi
              methods
              nominal-types
              rigid-parameters
              case-dispatch
              fixed-entries
              inference-rules
              predicates
              higher-order-summaries
              structural-families
              component-operations)
       __tmp299078
       ':init!)))
  (define gxc#optimizer-info?
    (let () (##fast-call __make-class-predicate gxc#optimizer-info::t)))
  (define gxc#make-optimizer-info
    (lambda _%$args298440%_
      (##apply make-instance gxc#optimizer-info::t _%$args298440%_)))
  (define gxc#optimizer-info-type
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'type)))
  (define gxc#optimizer-info-classes
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'classes)))
  (define gxc#optimizer-info-ssxi
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'ssxi)))
  (define gxc#optimizer-info-methods
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'methods)))
  (define gxc#optimizer-info-nominal-types
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#optimizer-info-rigid-parameters
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#optimizer-info-case-dispatch
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#optimizer-info-fixed-entries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#optimizer-info-inference-rules
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#optimizer-info-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#optimizer-info-higher-order-summaries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#optimizer-info-structural-families
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#optimizer-info-component-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#optimizer-info-unchecked-type-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'type)))
  (define gxc#optimizer-info-unchecked-classes-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'classes)))
  (define gxc#optimizer-info-unchecked-ssxi-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'ssxi)))
  (define gxc#optimizer-info-unchecked-methods-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'methods)))
  (define gxc#optimizer-info-unchecked-nominal-types-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#optimizer-info-unchecked-rigid-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#optimizer-info-unchecked-case-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#optimizer-info-unchecked-fixed-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#optimizer-info-unchecked-inference-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#optimizer-info-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#optimizer-info-unchecked-higher-order-summaries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#optimizer-info-unchecked-structural-families-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#optimizer-info-unchecked-component-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#&optimizer-info-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'type)))
  (define gxc#&optimizer-info-classes
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'classes)))
  (define gxc#&optimizer-info-ssxi
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'ssxi)))
  (define gxc#&optimizer-info-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'methods)))
  (define gxc#&optimizer-info-nominal-types
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#&optimizer-info-rigid-parameters
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#&optimizer-info-case-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#&optimizer-info-fixed-entries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#&optimizer-info-inference-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#&optimizer-info-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#&optimizer-info-higher-order-summaries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#&optimizer-info-structural-families
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#&optimizer-info-component-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#&optimizer-info-unchecked-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'type)))
  (define gxc#&optimizer-info-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'classes)))
  (define gxc#&optimizer-info-unchecked-ssxi-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'ssxi)))
  (define gxc#&optimizer-info-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'methods)))
  (define gxc#&optimizer-info-unchecked-nominal-types-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#&optimizer-info-unchecked-rigid-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#&optimizer-info-unchecked-case-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#&optimizer-info-unchecked-fixed-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#&optimizer-info-unchecked-inference-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#&optimizer-info-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#&optimizer-info-unchecked-higher-order-summaries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#&optimizer-info-unchecked-structural-families-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#&optimizer-info-unchecked-component-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#__optimizer-info-type-set!
    (lambda (_%$obj298415%_ _%type298416%_)
      (let* ((_%$obj298425%_ _%$obj298415%_) (_%type298430%_ _%type298416%_))
        (##unchecked-structure-set!
         _%$obj298425%_
         _%type298430%_
         '1
         '#f
         '#f))))
  (define gxc#optimizer-info-type-set!
    (lambda (_%$obj298386%_ _%type298387%_)
      (let* ((_%$obj298400%_
              (let ((_%val298397%_ _%$obj298386%_))
                (if (##structure-instance-of?
                     _%val298397%_
                     'gxc#optimizer-info::t)
                    _%val298397%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298397%_))
                      '#!void))))
             (_%type298405%_
              (let ((_g299003_ _%type298387%_))
                (if (##structure-direct-instance-of? _g299003_ 'HashTable::t)
                    _g299003_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299003_))))))
        (gxc#__optimizer-info-type-set! _%$obj298400%_ _%type298405%_))))
  (define gxc#__optimizer-info-classes-set!
    (lambda (_%$obj298361%_ _%classes298362%_)
      (let* ((_%$obj298371%_ _%$obj298361%_)
             (_%classes298376%_ _%classes298362%_))
        (##unchecked-structure-set!
         _%$obj298371%_
         _%classes298376%_
         '2
         '#f
         '#f))))
  (define gxc#optimizer-info-classes-set!
    (lambda (_%$obj298332%_ _%classes298333%_)
      (let* ((_%$obj298346%_
              (let ((_%val298343%_ _%$obj298332%_))
                (if (##structure-instance-of?
                     _%val298343%_
                     'gxc#optimizer-info::t)
                    _%val298343%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298343%_))
                      '#!void))))
             (_%classes298351%_
              (let ((_g299004_ _%classes298333%_))
                (if (##structure-direct-instance-of? _g299004_ 'HashTable::t)
                    _g299004_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299004_))))))
        (gxc#__optimizer-info-classes-set! _%$obj298346%_ _%classes298351%_))))
  (define gxc#__optimizer-info-ssxi-set!
    (lambda (_%$obj298307%_ _%ssxi298308%_)
      (let* ((_%$obj298317%_ _%$obj298307%_) (_%ssxi298322%_ _%ssxi298308%_))
        (##unchecked-structure-set!
         _%$obj298317%_
         _%ssxi298322%_
         '3
         '#f
         '#f))))
  (define gxc#optimizer-info-ssxi-set!
    (lambda (_%$obj298278%_ _%ssxi298279%_)
      (let* ((_%$obj298292%_
              (let ((_%val298289%_ _%$obj298278%_))
                (if (##structure-instance-of?
                     _%val298289%_
                     'gxc#optimizer-info::t)
                    _%val298289%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298289%_))
                      '#!void))))
             (_%ssxi298297%_
              (let ((_g299005_ _%ssxi298279%_))
                (if (##structure-direct-instance-of? _g299005_ 'HashTable::t)
                    _g299005_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299005_))))))
        (gxc#__optimizer-info-ssxi-set! _%$obj298292%_ _%ssxi298297%_))))
  (define gxc#__optimizer-info-methods-set!
    (lambda (_%$obj298253%_ _%methods298254%_)
      (let* ((_%$obj298263%_ _%$obj298253%_)
             (_%methods298268%_ _%methods298254%_))
        (##unchecked-structure-set!
         _%$obj298263%_
         _%methods298268%_
         '4
         '#f
         '#f))))
  (define gxc#optimizer-info-methods-set!
    (lambda (_%$obj298224%_ _%methods298225%_)
      (let* ((_%$obj298238%_
              (let ((_%val298235%_ _%$obj298224%_))
                (if (##structure-instance-of?
                     _%val298235%_
                     'gxc#optimizer-info::t)
                    _%val298235%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298235%_))
                      '#!void))))
             (_%methods298243%_
              (let ((_g299006_ _%methods298225%_))
                (if (##structure-direct-instance-of? _g299006_ 'HashTable::t)
                    _g299006_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299006_))))))
        (gxc#__optimizer-info-methods-set! _%$obj298238%_ _%methods298243%_))))
  (define gxc#__optimizer-info-nominal-types-set!
    (lambda (_%$obj298199%_ _%nominal-types298200%_)
      (let* ((_%$obj298209%_ _%$obj298199%_)
             (_%nominal-types298214%_ _%nominal-types298200%_))
        (##unchecked-structure-set!
         _%$obj298209%_
         _%nominal-types298214%_
         '5
         '#f
         '#f))))
  (define gxc#optimizer-info-nominal-types-set!
    (lambda (_%$obj298170%_ _%nominal-types298171%_)
      (let* ((_%$obj298184%_
              (let ((_%val298181%_ _%$obj298170%_))
                (if (##structure-instance-of?
                     _%val298181%_
                     'gxc#optimizer-info::t)
                    _%val298181%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298181%_))
                      '#!void))))
             (_%nominal-types298189%_
              (let ((_g299007_ _%nominal-types298171%_))
                (if (##structure-direct-instance-of? _g299007_ 'HashTable::t)
                    _g299007_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299007_))))))
        (gxc#__optimizer-info-nominal-types-set!
         _%$obj298184%_
         _%nominal-types298189%_))))
  (define gxc#__optimizer-info-rigid-parameters-set!
    (lambda (_%$obj298145%_ _%rigid-parameters298146%_)
      (let* ((_%$obj298155%_ _%$obj298145%_)
             (_%rigid-parameters298160%_ _%rigid-parameters298146%_))
        (##unchecked-structure-set!
         _%$obj298155%_
         _%rigid-parameters298160%_
         '6
         '#f
         '#f))))
  (define gxc#optimizer-info-rigid-parameters-set!
    (lambda (_%$obj298116%_ _%rigid-parameters298117%_)
      (let* ((_%$obj298130%_
              (let ((_%val298127%_ _%$obj298116%_))
                (if (##structure-instance-of?
                     _%val298127%_
                     'gxc#optimizer-info::t)
                    _%val298127%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298127%_))
                      '#!void))))
             (_%rigid-parameters298135%_
              (let ((_g299008_ _%rigid-parameters298117%_))
                (if (##structure-direct-instance-of? _g299008_ 'HashTable::t)
                    _g299008_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299008_))))))
        (gxc#__optimizer-info-rigid-parameters-set!
         _%$obj298130%_
         _%rigid-parameters298135%_))))
  (define gxc#__optimizer-info-case-dispatch-set!
    (lambda (_%$obj298091%_ _%case-dispatch298092%_)
      (let* ((_%$obj298101%_ _%$obj298091%_)
             (_%case-dispatch298106%_ _%case-dispatch298092%_))
        (##unchecked-structure-set!
         _%$obj298101%_
         _%case-dispatch298106%_
         '7
         '#f
         '#f))))
  (define gxc#optimizer-info-case-dispatch-set!
    (lambda (_%$obj298062%_ _%case-dispatch298063%_)
      (let* ((_%$obj298076%_
              (let ((_%val298073%_ _%$obj298062%_))
                (if (##structure-instance-of?
                     _%val298073%_
                     'gxc#optimizer-info::t)
                    _%val298073%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298073%_))
                      '#!void))))
             (_%case-dispatch298081%_
              (let ((_g299009_ _%case-dispatch298063%_))
                (if (##structure-direct-instance-of? _g299009_ 'HashTable::t)
                    _g299009_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299009_))))))
        (gxc#__optimizer-info-case-dispatch-set!
         _%$obj298076%_
         _%case-dispatch298081%_))))
  (define gxc#__optimizer-info-fixed-entries-set!
    (lambda (_%$obj298037%_ _%fixed-entries298038%_)
      (let* ((_%$obj298047%_ _%$obj298037%_)
             (_%fixed-entries298052%_ _%fixed-entries298038%_))
        (##unchecked-structure-set!
         _%$obj298047%_
         _%fixed-entries298052%_
         '8
         '#f
         '#f))))
  (define gxc#optimizer-info-fixed-entries-set!
    (lambda (_%$obj298008%_ _%fixed-entries298009%_)
      (let* ((_%$obj298022%_
              (let ((_%val298019%_ _%$obj298008%_))
                (if (##structure-instance-of?
                     _%val298019%_
                     'gxc#optimizer-info::t)
                    _%val298019%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val298019%_))
                      '#!void))))
             (_%fixed-entries298027%_
              (let ((_g299010_ _%fixed-entries298009%_))
                (if (##structure-direct-instance-of? _g299010_ 'HashTable::t)
                    _g299010_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299010_))))))
        (gxc#__optimizer-info-fixed-entries-set!
         _%$obj298022%_
         _%fixed-entries298027%_))))
  (define gxc#__optimizer-info-inference-rules-set!
    (lambda (_%$obj297983%_ _%inference-rules297984%_)
      (let* ((_%$obj297993%_ _%$obj297983%_)
             (_%inference-rules297998%_ _%inference-rules297984%_))
        (##unchecked-structure-set!
         _%$obj297993%_
         _%inference-rules297998%_
         '9
         '#f
         '#f))))
  (define gxc#optimizer-info-inference-rules-set!
    (lambda (_%$obj297954%_ _%inference-rules297955%_)
      (let* ((_%$obj297968%_
              (let ((_%val297965%_ _%$obj297954%_))
                (if (##structure-instance-of?
                     _%val297965%_
                     'gxc#optimizer-info::t)
                    _%val297965%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val297965%_))
                      '#!void))))
             (_%inference-rules297973%_
              (let ((_g299011_ _%inference-rules297955%_))
                (if (##structure-direct-instance-of? _g299011_ 'HashTable::t)
                    _g299011_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299011_))))))
        (gxc#__optimizer-info-inference-rules-set!
         _%$obj297968%_
         _%inference-rules297973%_))))
  (define gxc#__optimizer-info-predicates-set!
    (lambda (_%$obj297929%_ _%predicates297930%_)
      (let* ((_%$obj297939%_ _%$obj297929%_)
             (_%predicates297944%_ _%predicates297930%_))
        (##unchecked-structure-set!
         _%$obj297939%_
         _%predicates297944%_
         '10
         '#f
         '#f))))
  (define gxc#optimizer-info-predicates-set!
    (lambda (_%$obj297900%_ _%predicates297901%_)
      (let* ((_%$obj297914%_
              (let ((_%val297911%_ _%$obj297900%_))
                (if (##structure-instance-of?
                     _%val297911%_
                     'gxc#optimizer-info::t)
                    _%val297911%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val297911%_))
                      '#!void))))
             (_%predicates297919%_
              (let ((_g299012_ _%predicates297901%_))
                (if (##structure-direct-instance-of? _g299012_ 'HashTable::t)
                    _g299012_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299012_))))))
        (gxc#__optimizer-info-predicates-set!
         _%$obj297914%_
         _%predicates297919%_))))
  (define gxc#__optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj297875%_ _%higher-order-summaries297876%_)
      (let* ((_%$obj297885%_ _%$obj297875%_)
             (_%higher-order-summaries297890%_
              _%higher-order-summaries297876%_))
        (##unchecked-structure-set!
         _%$obj297885%_
         _%higher-order-summaries297890%_
         '11
         '#f
         '#f))))
  (define gxc#optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj297846%_ _%higher-order-summaries297847%_)
      (let* ((_%$obj297860%_
              (let ((_%val297857%_ _%$obj297846%_))
                (if (##structure-instance-of?
                     _%val297857%_
                     'gxc#optimizer-info::t)
                    _%val297857%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val297857%_))
                      '#!void))))
             (_%higher-order-summaries297865%_
              (let ((_g299013_ _%higher-order-summaries297847%_))
                (if (##structure-direct-instance-of? _g299013_ 'HashTable::t)
                    _g299013_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299013_))))))
        (gxc#__optimizer-info-higher-order-summaries-set!
         _%$obj297860%_
         _%higher-order-summaries297865%_))))
  (define gxc#__optimizer-info-structural-families-set!
    (lambda (_%$obj297821%_ _%structural-families297822%_)
      (let* ((_%$obj297831%_ _%$obj297821%_)
             (_%structural-families297836%_ _%structural-families297822%_))
        (##unchecked-structure-set!
         _%$obj297831%_
         _%structural-families297836%_
         '12
         '#f
         '#f))))
  (define gxc#optimizer-info-structural-families-set!
    (lambda (_%$obj297792%_ _%structural-families297793%_)
      (let* ((_%$obj297806%_
              (let ((_%val297803%_ _%$obj297792%_))
                (if (##structure-instance-of?
                     _%val297803%_
                     'gxc#optimizer-info::t)
                    _%val297803%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val297803%_))
                      '#!void))))
             (_%structural-families297811%_
              (let ((_g299014_ _%structural-families297793%_))
                (if (##structure-direct-instance-of? _g299014_ 'HashTable::t)
                    _g299014_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299014_))))))
        (gxc#__optimizer-info-structural-families-set!
         _%$obj297806%_
         _%structural-families297811%_))))
  (define gxc#__optimizer-info-component-operations-set!
    (lambda (_%$obj297767%_ _%component-operations297768%_)
      (let* ((_%$obj297777%_ _%$obj297767%_)
             (_%component-operations297782%_ _%component-operations297768%_))
        (##unchecked-structure-set!
         _%$obj297777%_
         _%component-operations297782%_
         '13
         '#f
         '#f))))
  (define gxc#optimizer-info-component-operations-set!
    (lambda (_%$obj297737%_ _%component-operations297739%_)
      (let* ((_%$obj297752%_
              (let ((_%val297749%_ _%$obj297737%_))
                (if (##structure-instance-of?
                     _%val297749%_
                     'gxc#optimizer-info::t)
                    _%val297749%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(optimizer-info? val)
                         _%val297749%_))
                      '#!void))))
             (_%component-operations297757%_
              (let ((_g299015_ _%component-operations297739%_))
                (if (##structure-direct-instance-of? _g299015_ 'HashTable::t)
                    _g299015_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g299015_))))))
        (gxc#__optimizer-info-component-operations-set!
         _%$obj297752%_
         _%component-operations297757%_))))
  (define gxc#optimizer-info:::init!
    (lambda (_%self297452%_)
      (let ((_%self297462%_ _%self297452%_))
        (let* ((_%$obj297475%_ _%self297462%_)
               (_%type297478%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297485%_
                (let ((_%val297482%_ _%$obj297475%_)) _%val297482%_))
               (_%type297493%_ _%type297478%_))
          (##unchecked-structure-set!
           _%$obj297485%_
           _%type297493%_
           '1
           '#f
           '#f))
        (let* ((_%$obj297497%_ _%self297462%_)
               (_%classes297500%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297507%_
                (let ((_%val297504%_ _%$obj297497%_)) _%val297504%_))
               (_%classes297513%_ _%classes297500%_))
          (##unchecked-structure-set!
           _%$obj297507%_
           _%classes297513%_
           '2
           '#f
           '#f))
        (let* ((_%$obj297517%_ _%self297462%_)
               (_%ssxi297520%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297527%_
                (let ((_%val297524%_ _%$obj297517%_)) _%val297524%_))
               (_%ssxi297533%_ _%ssxi297520%_))
          (##unchecked-structure-set!
           _%$obj297527%_
           _%ssxi297533%_
           '3
           '#f
           '#f))
        (let* ((_%$obj297537%_ _%self297462%_)
               (_%methods297540%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297547%_
                (let ((_%val297544%_ _%$obj297537%_)) _%val297544%_))
               (_%methods297553%_ _%methods297540%_))
          (##unchecked-structure-set!
           _%$obj297547%_
           _%methods297553%_
           '4
           '#f
           '#f))
        (let* ((_%$obj297557%_ _%self297462%_)
               (_%nominal-types297560%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297567%_
                (let ((_%val297564%_ _%$obj297557%_)) _%val297564%_))
               (_%nominal-types297573%_ _%nominal-types297560%_))
          (##unchecked-structure-set!
           _%$obj297567%_
           _%nominal-types297573%_
           '5
           '#f
           '#f))
        (let* ((_%$obj297577%_ _%self297462%_)
               (_%rigid-parameters297580%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297587%_
                (let ((_%val297584%_ _%$obj297577%_)) _%val297584%_))
               (_%rigid-parameters297593%_ _%rigid-parameters297580%_))
          (##unchecked-structure-set!
           _%$obj297587%_
           _%rigid-parameters297593%_
           '6
           '#f
           '#f))
        (let* ((_%$obj297597%_ _%self297462%_)
               (_%case-dispatch297600%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297607%_
                (let ((_%val297604%_ _%$obj297597%_)) _%val297604%_))
               (_%case-dispatch297613%_ _%case-dispatch297600%_))
          (##unchecked-structure-set!
           _%$obj297607%_
           _%case-dispatch297613%_
           '7
           '#f
           '#f))
        (let* ((_%$obj297617%_ _%self297462%_)
               (_%fixed-entries297620%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297627%_
                (let ((_%val297624%_ _%$obj297617%_)) _%val297624%_))
               (_%fixed-entries297633%_ _%fixed-entries297620%_))
          (##unchecked-structure-set!
           _%$obj297627%_
           _%fixed-entries297633%_
           '8
           '#f
           '#f))
        (let* ((_%$obj297637%_ _%self297462%_)
               (_%inference-rules297640%_
                (let () (##fast-call gxc#make-inference-rules)))
               (_%$obj297647%_
                (let ((_%val297644%_ _%$obj297637%_)) _%val297644%_))
               (_%inference-rules297653%_ _%inference-rules297640%_))
          (##unchecked-structure-set!
           _%$obj297647%_
           _%inference-rules297653%_
           '9
           '#f
           '#f))
        (let* ((_%$obj297657%_ _%self297462%_)
               (_%predicates297660%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297667%_
                (let ((_%val297664%_ _%$obj297657%_)) _%val297664%_))
               (_%predicates297673%_ _%predicates297660%_))
          (##unchecked-structure-set!
           _%$obj297667%_
           _%predicates297673%_
           '10
           '#f
           '#f))
        (let* ((_%$obj297677%_ _%self297462%_)
               (_%higher-order-summaries297680%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297687%_
                (let ((_%val297684%_ _%$obj297677%_)) _%val297684%_))
               (_%higher-order-summaries297693%_
                _%higher-order-summaries297680%_))
          (##unchecked-structure-set!
           _%$obj297687%_
           _%higher-order-summaries297693%_
           '11
           '#f
           '#f))
        (let* ((_%$obj297697%_ _%self297462%_)
               (_%structural-families297700%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297707%_
                (let ((_%val297704%_ _%$obj297697%_)) _%val297704%_))
               (_%structural-families297713%_ _%structural-families297700%_))
          (##unchecked-structure-set!
           _%$obj297707%_
           _%structural-families297713%_
           '12
           '#f
           '#f))
        (let* ((_%$obj297717%_ _%self297462%_)
               (_%component-operations297720%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj297727%_
                (let ((_%val297724%_ _%$obj297717%_)) _%val297724%_))
               (_%component-operations297733%_ _%component-operations297720%_))
          (##unchecked-structure-set!
           _%$obj297727%_
           _%component-operations297733%_
           '13
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#optimizer-info::t
     ':init!
     gxc#optimizer-info:::init!
     '#f))
  (define gxc#optimizer-higher-order-summaries
    (lambda ()
      (##structure-ref
       (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
       '11
       gxc#optimizer-info::t
       '#f)))
  (define gxc#optimizer-case-dispatch
    (lambda ()
      (##structure-ref
       (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
       '7
       gxc#optimizer-info::t
       '#f)))
  (define gxc#binding-unchecked-entry
    (lambda (_%id297312%_)
      (let ((_%$%binding297313297315%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id297312%_))))
        (if _%$%binding297313297315%_
            (let* ((_%binding297319%_ _%$%binding297313297315%_)
                   (_%$%props297321297323%_
                    (##unchecked-structure-ref _%binding297319%_ '4 '#f '#f)))
              (if _%$%props297321297323%_
                  (let ((_%props297325%_ _%$%props297321297323%_))
                    (##fast-call pgetq__0 'unchecked-entry: _%props297325%_))
                  '#f))
            '#f))))
  (define gxc#!type::t
    (let ((__tmp299081 (list))
          (__tmp299080
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!type::t
       '!type
       __tmp299081
       '(id)
       __tmp299080
       '#f)))
  (define gxc#!type?
    (let () (##fast-call __make-class-predicate gxc#!type::t)))
  (define gxc#make-!type
    (lambda _%$args297309%_
      (##apply make-instance gxc#!type::t _%$args297309%_)))
  (define gxc#!type-id
    (let () (##fast-call __make-class-slot-accessor gxc#!type::t 'id)))
  (define gxc#!type-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!type::t 'id)))
  (define gxc#&!type-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!type::t 'id)))
  (define gxc#&!type-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!type::t 'id)))
  (define gxc#!abort::t
    (let ((__tmp299083 (list gxc#!type::t))
          (__tmp299082 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!abort::t
       '!abort
       __tmp299083
       '()
       __tmp299082
       ':init!)))
  (define gxc#!abort?
    (let () (##fast-call __make-class-predicate gxc#!abort::t)))
  (define gxc#make-!abort
    (lambda _%$args297306%_
      (##apply make-instance gxc#!abort::t _%$args297306%_)))
  (define gxc#!abort-id
    (let () (##fast-call __make-class-slot-accessor gxc#!abort::t 'id)))
  (define gxc#!abort-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!abort::t 'id)))
  (define gxc#&!abort-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!abort::t 'id)))
  (define gxc#&!abort-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!abort::t 'id)))
  (define gxc#!unspecified::t
    (let ((__tmp299085 (list gxc#!type::t))
          (__tmp299084
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#!unspecified::t
       '!unspecified
       __tmp299085
       '()
       __tmp299084
       '#f)))
  (define gxc#!unspecified?
    (let () (##fast-call __make-class-predicate gxc#!unspecified::t)))
  (define gxc#make-!unspecified
    (lambda _%$args297303%_
      (##apply make-instance gxc#!unspecified::t _%$args297303%_)))
  (define gxc#!unspecified-id
    (let () (##fast-call __make-class-slot-accessor gxc#!unspecified::t 'id)))
  (define gxc#!unspecified-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!unspecified::t 'id)))
  (define gxc#&!unspecified-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!unspecified::t
       'id)))
  (define gxc#&!unspecified-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!unspecified::t
       'id)))
  (define gxc#unspecified-result
    (##structure gxc#!unspecified::t 'unspecified))
  (define gxc#!alias::t
    (let ((__tmp299087 (list gxc#!type::t))
          (__tmp299086 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!alias::t
       '!alias
       __tmp299087
       '()
       __tmp299086
       '#f)))
  (define gxc#!alias?
    (let () (##fast-call __make-class-predicate gxc#!alias::t)))
  (define gxc#make-!alias
    (lambda _%$args297300%_
      (##apply make-instance gxc#!alias::t _%$args297300%_)))
  (define gxc#!alias-id
    (let () (##fast-call __make-class-slot-accessor gxc#!alias::t 'id)))
  (define gxc#!alias-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!alias::t 'id)))
  (define gxc#&!alias-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!alias::t 'id)))
  (define gxc#&!alias-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!alias::t 'id)))
  (define gxc#!union::t
    (let ((__tmp299089 (list gxc#!type::t))
          (__tmp299088 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!union::t
       '!union
       __tmp299089
       '(members)
       __tmp299088
       '#f)))
  (define gxc#!union?
    (let () (##fast-call __make-class-predicate gxc#!union::t)))
  (define gxc#make-!union
    (lambda _%$args297297%_
      (##apply make-instance gxc#!union::t _%$args297297%_)))
  (define gxc#!union-members
    (let () (##fast-call __make-class-slot-accessor gxc#!union::t 'members)))
  (define gxc#!union-id
    (let () (##fast-call __make-class-slot-accessor gxc#!union::t 'id)))
  (define gxc#!union-members-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!union::t 'members)))
  (define gxc#!union-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!union::t 'id)))
  (define gxc#&!union-members
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!union::t
       'members)))
  (define gxc#&!union-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!union::t 'id)))
  (define gxc#&!union-members-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!union::t
       'members)))
  (define gxc#&!union-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!union::t 'id)))
  (define gxc#union-type
    (lambda (_%types297224%_)
      (letrec* ((_%nullable?297226%_ '#f)
                (_%add297227%_
                 (lambda (_%type297282%_ _%members297283%_)
                   (if (##structure-instance-of? _%type297282%_ 'gxc#!abort::t)
                       _%members297283%_
                       (if (##structure-instance-of?
                            _%type297282%_
                            'gxc#!union::t)
                           (let ((__tmp299090
                                  (##unchecked-structure-ref
                                   _%type297282%_
                                   '2
                                   '#f
                                   '#f)))
                             (##fast-call
                              foldl__0
                              _%add297227%_
                              _%members297283%_
                              __tmp299090))
                           (if (##structure-instance-of?
                                _%type297282%_
                                'gxc#!nullable::t)
                               (let ()
                                 (set! _%nullable?297226%_ '#t)
                                 (let ((__tmp299091
                                        (##unchecked-structure-ref
                                         _%type297282%_
                                         '2
                                         '#f
                                         '#f)))
                                   (declare (not safe))
                                   (_%add297227%_
                                    __tmp299091
                                    _%members297283%_)))
                               (if (eq? (##structure-ref
                                         _%type297282%_
                                         '1
                                         gxc#!type::t
                                         '#f)
                                        'false)
                                   (let ()
                                     (set! _%nullable?297226%_ '#t)
                                     _%members297283%_)
                                   (if (let ((__tmp299092
                                              (lambda (_%$%g297288297290%_)
                                                (gxc#!type-subtype?
                                                 _%type297282%_
                                                 _%$%g297288297290%_))))
                                         (##fast-call
                                          ormap__0
                                          __tmp299092
                                          _%members297283%_))
                                       _%members297283%_
                                       (cons _%type297282%_
                                             (filter (lambda (_%old297295%_)
                                                       (not (gxc#!type-subtype?
                                                             _%old297295%_
                                                             _%type297282%_)))
                                                     _%members297283%_))))))))))
        (if (memq gxc#unspecified-result _%types297224%_)
            gxc#unspecified-result
            (if (memq '#f _%types297224%_)
                '#f
                (let ((_%base297280%_
                       (let* ((_%$%g297231297242%_
                               (let ()
                                 (##fast-call
                                  foldl__0
                                  _%add297227%_
                                  '()
                                  _%types297224%_)))
                              (_%$%E297235297246%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%g297231297242%_
                                          '([])
                                          '([type])
                                          '(members)))
                                 '#!void)))
                         (let ((_%$%K297240297277%_
                                (lambda ()
                                  (let ((__obj299021
                                         (##structure gxc#!abort::t '#f)))
                                    (gxc#!abort:::init! __obj299021)
                                    __obj299021)))
                               (_%$%K297237297263%_
                                (lambda (_%type297261%_) _%type297261%_))
                               (_%$%K297236297252%_
                                (lambda (_%members297250%_)
                                  (##structure
                                   gxc#!union::t
                                   'union
                                   (reverse! _%members297250%_)))))
                           (let ((_%$%try-match297233297273%_
                                  (lambda ()
                                    (if (pair? _%$%g297231297242%_)
                                        (let ((_%$%tl297239297268%_
                                               (##cdr _%$%g297231297242%_))
                                              (_%$%hd297238297266%_
                                               (##car _%$%g297231297242%_)))
                                          (if (null? _%$%tl297239297268%_)
                                              (let ((_%type297271%_
                                                     _%$%hd297238297266%_))
                                                (declare (not safe))
                                                (_%$%K297237297263%_
                                                 _%type297271%_))
                                              (let ((_%members297255%_
                                                     _%$%g297231297242%_))
                                                (declare (not safe))
                                                (_%$%K297236297252%_
                                                 _%members297255%_))))
                                        (let ((_%members297255%_
                                               _%$%g297231297242%_))
                                          (declare (not safe))
                                          (_%$%K297236297252%_
                                           _%members297255%_))))))
                             (if (null? _%$%g297231297242%_)
                                 (let ((__obj299022
                                        (##structure gxc#!abort::t '#f)))
                                   (gxc#!abort:::init! __obj299022)
                                   __obj299022)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%try-match297233297273%_))))))))
                  (if _%nullable?297226%_
                      (gxc#nullable-type _%base297280%_)
                      _%base297280%_)))))))
  (define gxc#!values::t
    (let ((__tmp299094 (list gxc#!type::t))
          (__tmp299093 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!values::t
       '!values
       __tmp299094
       '(components)
       __tmp299093
       '#f)))
  (define gxc#!values?
    (let () (##fast-call __make-class-predicate gxc#!values::t)))
  (define gxc#make-!values
    (lambda _%$args297221%_
      (##apply make-instance gxc#!values::t _%$args297221%_)))
  (define gxc#!values-components
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!values::t 'components)))
  (define gxc#!values-id
    (let () (##fast-call __make-class-slot-accessor gxc#!values::t 'id)))
  (define gxc#!values-components-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!values::t 'components)))
  (define gxc#!values-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!values::t 'id)))
  (define gxc#&!values-components
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!values::t
       'components)))
  (define gxc#&!values-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!values::t 'id)))
  (define gxc#&!values-components-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!values::t
       'components)))
  (define gxc#&!values-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!values::t 'id)))
  (define gxc#!application::t
    (let ((__tmp299096 (list gxc#!type::t))
          (__tmp299095 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!application::t
       '!application
       __tmp299096
       '(constructor runtime arguments)
       __tmp299095
       '#f)))
  (define gxc#!application?
    (let () (##fast-call __make-class-predicate gxc#!application::t)))
  (define gxc#make-!application
    (lambda _%$args297218%_
      (##apply make-instance gxc#!application::t _%$args297218%_)))
  (define gxc#!application-constructor
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!application::t
       'constructor)))
  (define gxc#!application-runtime
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!application::t 'runtime)))
  (define gxc#!application-arguments
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!application::t 'arguments)))
  (define gxc#!application-id
    (let () (##fast-call __make-class-slot-accessor gxc#!application::t 'id)))
  (define gxc#!application-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!application::t
       'constructor)))
  (define gxc#!application-runtime-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!application::t 'runtime)))
  (define gxc#!application-arguments-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!application::t 'arguments)))
  (define gxc#!application-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!application::t 'id)))
  (define gxc#&!application-constructor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'constructor)))
  (define gxc#&!application-runtime
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'runtime)))
  (define gxc#&!application-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'arguments)))
  (define gxc#&!application-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'id)))
  (define gxc#&!application-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'constructor)))
  (define gxc#&!application-runtime-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'runtime)))
  (define gxc#&!application-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'arguments)))
  (define gxc#&!application-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'id)))
  (define gxc#values-type
    (lambda (_%components297216%_)
      (if (and (pair? _%components297216%_)
               (null? (##cdr _%components297216%_)))
          (##car _%components297216%_)
          (##structure gxc#!values::t 'values-type _%components297216%_))))
  (define gxc#!nullable::t
    (let ((__tmp299098 (list gxc#!type::t))
          (__tmp299097 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!nullable::t
       '!nullable
       __tmp299098
       '(base)
       __tmp299097
       '#f)))
  (define gxc#!nullable?
    (let () (##fast-call __make-class-predicate gxc#!nullable::t)))
  (define gxc#make-!nullable
    (lambda _%$args297213%_
      (##apply make-instance gxc#!nullable::t _%$args297213%_)))
  (define gxc#!nullable-base
    (let () (##fast-call __make-class-slot-accessor gxc#!nullable::t 'base)))
  (define gxc#!nullable-id
    (let () (##fast-call __make-class-slot-accessor gxc#!nullable::t 'id)))
  (define gxc#!nullable-base-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!nullable::t 'base)))
  (define gxc#!nullable-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!nullable::t 'id)))
  (define gxc#&!nullable-base
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!nullable::t
       'base)))
  (define gxc#&!nullable-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!nullable::t 'id)))
  (define gxc#&!nullable-base-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!nullable::t
       'base)))
  (define gxc#&!nullable-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!nullable::t 'id)))
  (define gxc#nullable-type
    (lambda (_%type297203%_)
      (if (or (not _%type297203%_)
              (##structure-direct-instance-of?
               _%type297203%_
               'gxc#!unspecified::t))
          _%type297203%_
          (if (##structure-instance-of? _%type297203%_ 'gxc#!abort::t)
              (gxc#optimizer-resolve-class 'nullable-type 'false::t)
              (if (##structure-instance-of? _%type297203%_ 'gxc#!nullable::t)
                  _%type297203%_
                  (if (gxc#!type-subtype?
                       (gxc#optimizer-resolve-class 'nullable-type 'false::t)
                       _%type297203%_)
                      _%type297203%_
                      (##structure
                       gxc#!nullable::t
                       'nullable
                       _%type297203%_)))))))
  (define gxc#!signature::t
    (let ((__tmp299100 (list))
          (__tmp299099
           (cons (cons 'final: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!signature::t
       '!signature
       __tmp299100
       '(return effect arguments unchecked origin declared-return?)
       __tmp299099
       '#f)))
  (define gxc#!signature?
    (let () (##fast-call __make-class-predicate gxc#!signature::t)))
  (define gxc#make-!signature
    (lambda _%$args297200%_
      (##apply make-instance gxc#!signature::t _%$args297200%_)))
  (define gxc#!signature-return
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'return)))
  (define gxc#!signature-effect
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'effect)))
  (define gxc#!signature-arguments
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'arguments)))
  (define gxc#!signature-unchecked
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'unchecked)))
  (define gxc#!signature-origin
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'origin)))
  (define gxc#!signature-declared-return?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!signature::t
       'declared-return?)))
  (define gxc#!signature-return-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'return)))
  (define gxc#!signature-effect-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'effect)))
  (define gxc#!signature-arguments-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!signature::t 'arguments)))
  (define gxc#!signature-unchecked-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!signature::t 'unchecked)))
  (define gxc#!signature-origin-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'origin)))
  (define gxc#!signature-declared-return?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!signature::t
       'declared-return?)))
  (define gxc#&!signature-return
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'return)))
  (define gxc#&!signature-effect
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'effect)))
  (define gxc#&!signature-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'arguments)))
  (define gxc#&!signature-unchecked
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'unchecked)))
  (define gxc#&!signature-origin
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'origin)))
  (define gxc#&!signature-declared-return?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'declared-return?)))
  (define gxc#&!signature-return-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'return)))
  (define gxc#&!signature-effect-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'effect)))
  (define gxc#&!signature-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'arguments)))
  (define gxc#&!signature-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'unchecked)))
  (define gxc#&!signature-origin-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'origin)))
  (define gxc#&!signature-declared-return?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'declared-return?)))
  (define gxc#!procedure::t
    (let ((__tmp299102 (list gxc#!type::t))
          (__tmp299101
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!procedure::t
       '!procedure
       __tmp299102
       '(signature)
       __tmp299101
       '#f)))
  (define gxc#!procedure?
    (let () (##fast-call __make-class-predicate gxc#!procedure::t)))
  (define gxc#!procedure-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!procedure::t 'signature)))
  (define gxc#!procedure-id
    (let () (##fast-call __make-class-slot-accessor gxc#!procedure::t 'id)))
  (define gxc#!procedure-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!procedure::t 'signature)))
  (define gxc#!procedure-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!procedure::t 'id)))
  (define gxc#&!procedure-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!procedure::t
       'signature)))
  (define gxc#&!procedure-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!procedure::t
       'id)))
  (define gxc#&!procedure-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!procedure::t
       'signature)))
  (define gxc#&!procedure-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!procedure::t 'id)))
  (define gxc#__make-!procedure
    (lambda (_%id297178%_ _%signature297179%_)
      (let ((_%signature297188%_ _%signature297179%_))
        (##structure gxc#!procedure::t _%id297178%_ _%signature297188%_))))
  (define gxc#make-!procedure
    (lambda (_%id297147%_ _%signature297149%_)
      (let ((_%signature297166%_
             (let ((_%val297158%_ _%signature297149%_))
               (if (or (not _%val297158%_)
                       (##structure-direct-instance-of?
                        _%val297158%_
                        'gxc#!signature::t))
                   _%val297158%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/optimize-base
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        _%val297158%_))
                     '#!void)))))
        (gxc#__make-!procedure _%id297147%_ _%signature297166%_))))
  (define gxc#__!procedure-signature-set!
    (lambda (_%$obj297122%_ _%signature297123%_)
      (let* ((_%$obj297132%_ _%$obj297122%_)
             (_%signature297137%_ _%signature297123%_))
        (##unchecked-structure-set!
         _%$obj297132%_
         _%signature297137%_
         '2
         '#f
         '#f))))
  (define gxc#!procedure-signature-set!
    (lambda (_%$obj297084%_ _%signature297086%_)
      (let* ((_%$obj297099%_
              (let ((_%val297096%_ _%$obj297084%_))
                (if (##structure-instance-of? _%val297096%_ 'gxc#!procedure::t)
                    _%val297096%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!procedure? val)
                         _%val297096%_))
                      '#!void))))
             (_%signature297112%_
              (let ((_%val297104%_ _%signature297086%_))
                (if (or (not _%val297104%_)
                        (##structure-direct-instance-of?
                         _%val297104%_
                         'gxc#!signature::t))
                    _%val297104%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val297104%_))
                      '#!void)))))
        (gxc#__!procedure-signature-set! _%$obj297099%_ _%signature297112%_))))
  (define gxc#!class-meta::t
    (let ((__tmp299104 (list gxc#!type::t))
          (__tmp299103 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!class-meta::t
       '!class-meta
       __tmp299104
       '(class)
       __tmp299103
       ':init!)))
  (define gxc#!class-meta?
    (let () (##fast-call __make-class-predicate gxc#!class-meta::t)))
  (define gxc#make-!class-meta
    (lambda _%$args297081%_
      (##apply make-instance gxc#!class-meta::t _%$args297081%_)))
  (define gxc#!class-meta-class
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class-meta::t 'class)))
  (define gxc#!class-meta-id
    (let () (##fast-call __make-class-slot-accessor gxc#!class-meta::t 'id)))
  (define gxc#!class-meta-class-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class-meta::t 'class)))
  (define gxc#!class-meta-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class-meta::t 'id)))
  (define gxc#&!class-meta-class
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class-meta::t
       'class)))
  (define gxc#&!class-meta-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class-meta::t
       'id)))
  (define gxc#&!class-meta-class-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class-meta::t
       'class)))
  (define gxc#&!class-meta-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class-meta::t
       'id)))
  (define gxc#!class::t
    (let ((__tmp299106 (list gxc#!type::t))
          (__tmp299105
           (cons (cons 'struct: '#t)
                 '((equal: . #t) (print: super precedence-list)))))
      (##fast-call
       make-class-type
       'gxc#!class::t
       '!class
       __tmp299106
       '(super precedence-list
               slots
               fields
               constructor
               struct?
               final?
               system?
               metaclass
               methods
               template
               interface-descriptor)
       __tmp299105
       ':init!)))
  (define gxc#!class?
    (let () (##fast-call __make-class-predicate gxc#!class::t)))
  (define gxc#make-!class
    (lambda _%$args297078%_
      (##apply make-instance gxc#!class::t _%$args297078%_)))
  (define gxc#!class-super
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'super)))
  (define gxc#!class-precedence-list
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class::t 'precedence-list)))
  (define gxc#!class-slots
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'slots)))
  (define gxc#!class-fields
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'fields)))
  (define gxc#!class-constructor
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class::t 'constructor)))
  (define gxc#!class-struct?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'struct?)))
  (define gxc#!class-final?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'final?)))
  (define gxc#!class-system?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'system?)))
  (define gxc#!class-metaclass
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'metaclass)))
  (define gxc#!class-methods
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'methods)))
  (define gxc#!class-template
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'template)))
  (define gxc#!class-interface-descriptor
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#!class-id
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'id)))
  (define gxc#!class-super-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'super)))
  (define gxc#!class-precedence-list-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!class::t 'precedence-list)))
  (define gxc#!class-slots-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'slots)))
  (define gxc#!class-fields-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'fields)))
  (define gxc#!class-constructor-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!class::t 'constructor)))
  (define gxc#!class-struct?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'struct?)))
  (define gxc#!class-final?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'final?)))
  (define gxc#!class-system?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'system?)))
  (define gxc#!class-metaclass-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'metaclass)))
  (define gxc#!class-unchecked-methods-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'methods)))
  (define gxc#!class-template-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'template)))
  (define gxc#!class-interface-descriptor-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#!class-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'id)))
  (define gxc#&!class-super
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'super)))
  (define gxc#&!class-precedence-list
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'precedence-list)))
  (define gxc#&!class-slots
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'slots)))
  (define gxc#&!class-fields
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'fields)))
  (define gxc#&!class-constructor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'constructor)))
  (define gxc#&!class-struct?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'struct?)))
  (define gxc#&!class-final?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'final?)))
  (define gxc#&!class-system?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'system?)))
  (define gxc#&!class-metaclass
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'metaclass)))
  (define gxc#&!class-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'methods)))
  (define gxc#&!class-template
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'template)))
  (define gxc#&!class-interface-descriptor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#&!class-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'id)))
  (define gxc#&!class-super-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'super)))
  (define gxc#&!class-precedence-list-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'precedence-list)))
  (define gxc#&!class-slots-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'slots)))
  (define gxc#&!class-fields-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'fields)))
  (define gxc#&!class-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'constructor)))
  (define gxc#&!class-struct?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'struct?)))
  (define gxc#&!class-final?-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'final?)))
  (define gxc#&!class-system?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'system?)))
  (define gxc#&!class-metaclass-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'metaclass)))
  (define gxc#&!class-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'methods)))
  (define gxc#&!class-template-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'template)))
  (define gxc#&!class-interface-descriptor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#&!class-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'id)))
  (define gxc#__!class-methods-set!
    (lambda (_%$obj297053%_ _%methods297054%_)
      (let* ((_%$obj297063%_ _%$obj297053%_)
             (_%methods297068%_ _%methods297054%_))
        (##unchecked-structure-set!
         _%$obj297063%_
         _%methods297068%_
         '11
         '#f
         '#f))))
  (define gxc#!class-methods-set!
    (lambda (_%$obj297015%_ _%methods297017%_)
      (let* ((_%$obj297030%_
              (let ((_%val297027%_ _%$obj297015%_))
                (if (##structure-instance-of? _%val297027%_ 'gxc#!class::t)
                    _%val297027%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!class? val)
                         _%val297027%_))
                      '#!void))))
             (_%methods297043%_
              (let ((_%val297035%_ _%methods297017%_))
                (if (or (not _%val297035%_)
                        (##structure-direct-instance-of?
                         _%val297035%_
                         'HashTable::t))
                    _%val297035%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         _%val297035%_))
                      '#!void)))))
        (gxc#__!class-methods-set! _%$obj297030%_ _%methods297043%_))))
  (define gxc#!predicate::t
    (let ((__tmp299108 (list gxc#!procedure::t))
          (__tmp299107 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!predicate::t
       '!predicate
       __tmp299108
       '()
       __tmp299107
       ':init!)))
  (define gxc#!predicate?
    (let () (##fast-call __make-class-predicate gxc#!predicate::t)))
  (define gxc#make-!predicate
    (lambda _%$args297012%_
      (##apply make-instance gxc#!predicate::t _%$args297012%_)))
  (define gxc#!predicate-id
    (let () (##fast-call __make-class-slot-accessor gxc#!predicate::t 'id)))
  (define gxc#!predicate-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!predicate::t 'signature)))
  (define gxc#!predicate-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!predicate::t 'id)))
  (define gxc#!predicate-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!predicate::t 'signature)))
  (define gxc#&!predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!predicate::t
       'id)))
  (define gxc#&!predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!predicate::t
       'signature)))
  (define gxc#&!predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!predicate::t 'id)))
  (define gxc#&!predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!predicate::t
       'signature)))
  (define gxc#__!predicate-signature-set!
    (lambda (_%$obj296987%_ _%signature296988%_)
      (let* ((_%$obj296997%_ _%$obj296987%_)
             (_%signature297002%_ _%signature296988%_))
        (##unchecked-structure-set!
         _%$obj296997%_
         _%signature297002%_
         '2
         '#f
         '#f))))
  (define gxc#!predicate-signature-set!
    (lambda (_%$obj296949%_ _%signature296951%_)
      (let* ((_%$obj296964%_
              (let ((_%val296961%_ _%$obj296949%_))
                (if (##structure-instance-of? _%val296961%_ 'gxc#!predicate::t)
                    _%val296961%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!predicate? val)
                         _%val296961%_))
                      '#!void))))
             (_%signature296977%_
              (let ((_%val296969%_ _%signature296951%_))
                (if (or (not _%val296969%_)
                        (##structure-direct-instance-of?
                         _%val296969%_
                         'gxc#!signature::t))
                    _%val296969%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296969%_))
                      '#!void)))))
        (gxc#__!predicate-signature-set! _%$obj296964%_ _%signature296977%_))))
  (define gxc#!instance-predicate::t
    (let ((__tmp299110 (list gxc#!predicate::t))
          (__tmp299109 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!instance-predicate::t
       '!instance-predicate
       __tmp299110
       '()
       __tmp299109
       ':init!)))
  (define gxc#!instance-predicate?
    (let () (##fast-call __make-class-predicate gxc#!instance-predicate::t)))
  (define gxc#make-!instance-predicate
    (lambda _%$args296946%_
      (##apply make-instance gxc#!instance-predicate::t _%$args296946%_)))
  (define gxc#!instance-predicate-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!instance-predicate::t 'id)))
  (define gxc#!instance-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#!instance-predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!instance-predicate::t 'id)))
  (define gxc#!instance-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#&!instance-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!instance-predicate::t
       'id)))
  (define gxc#&!instance-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#&!instance-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!instance-predicate::t
       'id)))
  (define gxc#&!instance-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#__!instance-predicate-signature-set!
    (lambda (_%$obj296921%_ _%signature296922%_)
      (let* ((_%$obj296931%_ _%$obj296921%_)
             (_%signature296936%_ _%signature296922%_))
        (##unchecked-structure-set!
         _%$obj296931%_
         _%signature296936%_
         '2
         '#f
         '#f))))
  (define gxc#!instance-predicate-signature-set!
    (lambda (_%$obj296883%_ _%signature296885%_)
      (let* ((_%$obj296898%_
              (let ((_%val296895%_ _%$obj296883%_))
                (if (##structure-instance-of?
                     _%val296895%_
                     'gxc#!instance-predicate::t)
                    _%val296895%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!instance-predicate? val)
                         _%val296895%_))
                      '#!void))))
             (_%signature296911%_
              (let ((_%val296903%_ _%signature296885%_))
                (if (or (not _%val296903%_)
                        (##structure-direct-instance-of?
                         _%val296903%_
                         'gxc#!signature::t))
                    _%val296903%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296903%_))
                      '#!void)))))
        (gxc#__!instance-predicate-signature-set!
         _%$obj296898%_
         _%signature296911%_))))
  (define gxc#!interface-satisfiability-predicate::t
    (let ((__tmp299112 (list gxc#!procedure::t))
          (__tmp299111 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!interface-satisfiability-predicate::t
       '!interface-satisfiability-predicate
       __tmp299112
       '()
       __tmp299111
       ':init!)))
  (define gxc#!interface-satisfiability-predicate?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#!interface-satisfiability-predicate::t)))
  (define gxc#make-!interface-satisfiability-predicate
    (lambda _%$args296880%_
      (##apply make-instance
               gxc#!interface-satisfiability-predicate::t
               _%$args296880%_)))
  (define gxc#!interface-satisfiability-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#!interface-satisfiability-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#!interface-satisfiability-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#!interface-satisfiability-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#&!interface-satisfiability-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#&!interface-satisfiability-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#&!interface-satisfiability-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#&!interface-satisfiability-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#__!interface-satisfiability-predicate-signature-set!
    (lambda (_%$obj296855%_ _%signature296856%_)
      (let* ((_%$obj296865%_ _%$obj296855%_)
             (_%signature296870%_ _%signature296856%_))
        (##unchecked-structure-set!
         _%$obj296865%_
         _%signature296870%_
         '2
         '#f
         '#f))))
  (define gxc#!interface-satisfiability-predicate-signature-set!
    (lambda (_%$obj296817%_ _%signature296819%_)
      (let* ((_%$obj296832%_
              (let ((_%val296829%_ _%$obj296817%_))
                (if (##structure-instance-of?
                     _%val296829%_
                     'gxc#!interface-satisfiability-predicate::t)
                    _%val296829%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!interface-satisfiability-predicate? val)
                         _%val296829%_))
                      '#!void))))
             (_%signature296845%_
              (let ((_%val296837%_ _%signature296819%_))
                (if (or (not _%val296837%_)
                        (##structure-direct-instance-of?
                         _%val296837%_
                         'gxc#!signature::t))
                    _%val296837%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296837%_))
                      '#!void)))))
        (gxc#__!interface-satisfiability-predicate-signature-set!
         _%$obj296832%_
         _%signature296845%_))))
  (define gxc#!constructor::t
    (let ((__tmp299114 (list gxc#!procedure::t))
          (__tmp299113 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!constructor::t
       '!constructor
       __tmp299114
       '()
       __tmp299113
       ':init!)))
  (define gxc#!constructor?
    (let () (##fast-call __make-class-predicate gxc#!constructor::t)))
  (define gxc#make-!constructor
    (lambda _%$args296814%_
      (##apply make-instance gxc#!constructor::t _%$args296814%_)))
  (define gxc#!constructor-id
    (let () (##fast-call __make-class-slot-accessor gxc#!constructor::t 'id)))
  (define gxc#!constructor-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!constructor::t 'signature)))
  (define gxc#!constructor-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!constructor::t 'id)))
  (define gxc#!constructor-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!constructor::t 'signature)))
  (define gxc#&!constructor-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!constructor::t
       'id)))
  (define gxc#&!constructor-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!constructor::t
       'signature)))
  (define gxc#&!constructor-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!constructor::t
       'id)))
  (define gxc#&!constructor-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!constructor::t
       'signature)))
  (define gxc#__!constructor-signature-set!
    (lambda (_%$obj296789%_ _%signature296790%_)
      (let* ((_%$obj296799%_ _%$obj296789%_)
             (_%signature296804%_ _%signature296790%_))
        (##unchecked-structure-set!
         _%$obj296799%_
         _%signature296804%_
         '2
         '#f
         '#f))))
  (define gxc#!constructor-signature-set!
    (lambda (_%$obj296751%_ _%signature296753%_)
      (let* ((_%$obj296766%_
              (let ((_%val296763%_ _%$obj296751%_))
                (if (##structure-instance-of?
                     _%val296763%_
                     'gxc#!constructor::t)
                    _%val296763%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!constructor? val)
                         _%val296763%_))
                      '#!void))))
             (_%signature296779%_
              (let ((_%val296771%_ _%signature296753%_))
                (if (or (not _%val296771%_)
                        (##structure-direct-instance-of?
                         _%val296771%_
                         'gxc#!signature::t))
                    _%val296771%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296771%_))
                      '#!void)))))
        (gxc#__!constructor-signature-set!
         _%$obj296766%_
         _%signature296779%_))))
  (define gxc#!accessor::t
    (let ((__tmp299116 (list gxc#!procedure::t))
          (__tmp299115 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!accessor::t
       '!accessor
       __tmp299116
       '(slot checked?)
       __tmp299115
       ':init!)))
  (define gxc#!accessor?
    (let () (##fast-call __make-class-predicate gxc#!accessor::t)))
  (define gxc#make-!accessor
    (lambda _%$args296748%_
      (##apply make-instance gxc#!accessor::t _%$args296748%_)))
  (define gxc#!accessor-slot
    (let () (##fast-call __make-class-slot-accessor gxc#!accessor::t 'slot)))
  (define gxc#!accessor-checked?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!accessor::t 'checked?)))
  (define gxc#!accessor-id
    (let () (##fast-call __make-class-slot-accessor gxc#!accessor::t 'id)))
  (define gxc#!accessor-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!accessor::t 'signature)))
  (define gxc#!accessor-slot-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!accessor::t 'slot)))
  (define gxc#!accessor-checked?-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!accessor::t 'checked?)))
  (define gxc#!accessor-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!accessor::t 'id)))
  (define gxc#!accessor-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!accessor::t 'signature)))
  (define gxc#&!accessor-slot
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'slot)))
  (define gxc#&!accessor-checked?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'checked?)))
  (define gxc#&!accessor-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!accessor::t 'id)))
  (define gxc#&!accessor-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'signature)))
  (define gxc#&!accessor-slot-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'slot)))
  (define gxc#&!accessor-checked?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'checked?)))
  (define gxc#&!accessor-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!accessor::t 'id)))
  (define gxc#&!accessor-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'signature)))
  (define gxc#__!accessor-signature-set!
    (lambda (_%$obj296723%_ _%signature296724%_)
      (let* ((_%$obj296733%_ _%$obj296723%_)
             (_%signature296738%_ _%signature296724%_))
        (##unchecked-structure-set!
         _%$obj296733%_
         _%signature296738%_
         '2
         '#f
         '#f))))
  (define gxc#!accessor-signature-set!
    (lambda (_%$obj296685%_ _%signature296687%_)
      (let* ((_%$obj296700%_
              (let ((_%val296697%_ _%$obj296685%_))
                (if (##structure-instance-of? _%val296697%_ 'gxc#!accessor::t)
                    _%val296697%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!accessor? val)
                         _%val296697%_))
                      '#!void))))
             (_%signature296713%_
              (let ((_%val296705%_ _%signature296687%_))
                (if (or (not _%val296705%_)
                        (##structure-direct-instance-of?
                         _%val296705%_
                         'gxc#!signature::t))
                    _%val296705%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296705%_))
                      '#!void)))))
        (gxc#__!accessor-signature-set! _%$obj296700%_ _%signature296713%_))))
  (define gxc#!mutator::t
    (let ((__tmp299118 (list gxc#!procedure::t))
          (__tmp299117 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!mutator::t
       '!mutator
       __tmp299118
       '(slot checked?)
       __tmp299117
       ':init!)))
  (define gxc#!mutator?
    (let () (##fast-call __make-class-predicate gxc#!mutator::t)))
  (define gxc#make-!mutator
    (lambda _%$args296682%_
      (##apply make-instance gxc#!mutator::t _%$args296682%_)))
  (define gxc#!mutator-slot
    (let () (##fast-call __make-class-slot-accessor gxc#!mutator::t 'slot)))
  (define gxc#!mutator-checked?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!mutator::t 'checked?)))
  (define gxc#!mutator-id
    (let () (##fast-call __make-class-slot-accessor gxc#!mutator::t 'id)))
  (define gxc#!mutator-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!mutator::t 'signature)))
  (define gxc#!mutator-slot-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'slot)))
  (define gxc#!mutator-checked?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'checked?)))
  (define gxc#!mutator-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'id)))
  (define gxc#!mutator-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!mutator::t 'signature)))
  (define gxc#&!mutator-slot
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'slot)))
  (define gxc#&!mutator-checked?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'checked?)))
  (define gxc#&!mutator-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!mutator::t 'id)))
  (define gxc#&!mutator-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'signature)))
  (define gxc#&!mutator-slot-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!mutator::t 'slot)))
  (define gxc#&!mutator-checked?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!mutator::t
       'checked?)))
  (define gxc#&!mutator-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!mutator::t 'id)))
  (define gxc#&!mutator-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!mutator::t
       'signature)))
  (define gxc#__!mutator-signature-set!
    (lambda (_%$obj296657%_ _%signature296658%_)
      (let* ((_%$obj296667%_ _%$obj296657%_)
             (_%signature296672%_ _%signature296658%_))
        (##unchecked-structure-set!
         _%$obj296667%_
         _%signature296672%_
         '2
         '#f
         '#f))))
  (define gxc#!mutator-signature-set!
    (lambda (_%$obj296619%_ _%signature296621%_)
      (let* ((_%$obj296634%_
              (let ((_%val296631%_ _%$obj296619%_))
                (if (##structure-instance-of? _%val296631%_ 'gxc#!mutator::t)
                    _%val296631%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!mutator? val)
                         _%val296631%_))
                      '#!void))))
             (_%signature296647%_
              (let ((_%val296639%_ _%signature296621%_))
                (if (or (not _%val296639%_)
                        (##structure-direct-instance-of?
                         _%val296639%_
                         'gxc#!signature::t))
                    _%val296639%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296639%_))
                      '#!void)))))
        (gxc#__!mutator-signature-set! _%$obj296634%_ _%signature296647%_))))
  (define gxc#!fn::t
    (let ((__tmp299120 (list gxc#!procedure::t))
          (__tmp299119 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn::t
       '!fn
       __tmp299120
       '(arms verified?)
       __tmp299119
       '#f)))
  (define gxc#!fn? (let () (##fast-call __make-class-predicate gxc#!fn::t)))
  (define gxc#!fn-arms
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'arms)))
  (define gxc#!fn-verified?
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'verified?)))
  (define gxc#!fn-id
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'id)))
  (define gxc#!fn-signature
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'signature)))
  (define gxc#!fn-arms-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'arms)))
  (define gxc#!fn-verified?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'verified?)))
  (define gxc#!fn-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'id)))
  (define gxc#!fn-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'signature)))
  (define gxc#&!fn-arms
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!fn::t 'arms)))
  (define gxc#&!fn-verified?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn::t
       'verified?)))
  (define gxc#&!fn-id
    (let () (##fast-call __make-class-slot-unchecked-accessor gxc#!fn::t 'id)))
  (define gxc#&!fn-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn::t
       'signature)))
  (define gxc#&!fn-arms-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'arms)))
  (define gxc#&!fn-verified?-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'verified?)))
  (define gxc#&!fn-id-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'id)))
  (define gxc#&!fn-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'signature)))
  (define gxc#__make-!fn
    (lambda (_%id296595%_
             _%signature296596%_
             _%arms296597%_
             _%verified?296598%_)
      (let ((_%signature296607%_ _%signature296596%_))
        (##structure
         gxc#!fn::t
         _%id296595%_
         _%signature296607%_
         _%arms296597%_
         _%verified?296598%_))))
  (define gxc#make-!fn
    (lambda (_%id296560%_
             _%signature296562%_
             _%arms296563%_
             _%verified?296565%_)
      (let ((_%signature296583%_
             (let ((_%val296575%_ _%signature296562%_))
               (if (or (not _%val296575%_)
                       (##structure-direct-instance-of?
                        _%val296575%_
                        'gxc#!signature::t))
                   _%val296575%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/optimize-base
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        _%val296575%_))
                     '#!void)))))
        (gxc#__make-!fn
         _%id296560%_
         _%signature296583%_
         _%arms296563%_
         _%verified?296565%_))))
  (define gxc#__!fn-signature-set!
    (lambda (_%$obj296535%_ _%signature296536%_)
      (let* ((_%$obj296545%_ _%$obj296535%_)
             (_%signature296550%_ _%signature296536%_))
        (##unchecked-structure-set!
         _%$obj296545%_
         _%signature296550%_
         '2
         '#f
         '#f))))
  (define gxc#!fn-signature-set!
    (lambda (_%$obj296497%_ _%signature296499%_)
      (let* ((_%$obj296512%_
              (let ((_%val296509%_ _%$obj296497%_))
                (if (##structure-instance-of? _%val296509%_ 'gxc#!fn::t)
                    _%val296509%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!fn? val)
                         _%val296509%_))
                      '#!void))))
             (_%signature296525%_
              (let ((_%val296517%_ _%signature296499%_))
                (if (or (not _%val296517%_)
                        (##structure-direct-instance-of?
                         _%val296517%_
                         'gxc#!signature::t))
                    _%val296517%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296517%_))
                      '#!void)))))
        (gxc#__!fn-signature-set! _%$obj296512%_ _%signature296525%_))))
  (define gxc#!fn-arm::t
    (let ((__tmp299122 (list))
          (__tmp299121 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn-arm::t
       '!fn-arm
       __tmp299122
       '(minimum positional rest keywords other-keys? result)
       __tmp299121
       '#f)))
  (define gxc#!fn-arm?
    (let () (##fast-call __make-class-predicate gxc#!fn-arm::t)))
  (define gxc#make-!fn-arm
    (lambda _%$args296494%_
      (##apply make-instance gxc#!fn-arm::t _%$args296494%_)))
  (define gxc#!fn-arm-minimum
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'minimum)))
  (define gxc#!fn-arm-positional
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'positional)))
  (define gxc#!fn-arm-rest
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'rest)))
  (define gxc#!fn-arm-keywords
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'keywords)))
  (define gxc#!fn-arm-other-keys?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'other-keys?)))
  (define gxc#!fn-arm-result
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'result)))
  (define gxc#!fn-arm-minimum-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'minimum)))
  (define gxc#!fn-arm-positional-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'positional)))
  (define gxc#!fn-arm-rest-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'rest)))
  (define gxc#!fn-arm-keywords-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'keywords)))
  (define gxc#!fn-arm-other-keys?-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'other-keys?)))
  (define gxc#!fn-arm-result-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'result)))
  (define gxc#&!fn-arm-minimum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'minimum)))
  (define gxc#&!fn-arm-positional
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'positional)))
  (define gxc#&!fn-arm-rest
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!fn-arm::t 'rest)))
  (define gxc#&!fn-arm-keywords
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'keywords)))
  (define gxc#&!fn-arm-other-keys?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'other-keys?)))
  (define gxc#&!fn-arm-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'result)))
  (define gxc#&!fn-arm-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'minimum)))
  (define gxc#&!fn-arm-positional-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'positional)))
  (define gxc#&!fn-arm-rest-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn-arm::t 'rest)))
  (define gxc#&!fn-arm-keywords-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'keywords)))
  (define gxc#&!fn-arm-other-keys?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'other-keys?)))
  (define gxc#&!fn-arm-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'result)))
  (define gxc#!parameter::t
    (let ((__tmp299124 (list gxc#!type::t))
          (__tmp299123 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!parameter::t
       '!parameter
       __tmp299124
       '()
       __tmp299123
       '#f)))
  (define gxc#!parameter?
    (let () (##fast-call __make-class-predicate gxc#!parameter::t)))
  (define gxc#make-!parameter
    (lambda _%$args296491%_
      (##apply make-instance gxc#!parameter::t _%$args296491%_)))
  (define gxc#!parameter-id
    (let () (##fast-call __make-class-slot-accessor gxc#!parameter::t 'id)))
  (define gxc#!parameter-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!parameter::t 'id)))
  (define gxc#&!parameter-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!parameter::t
       'id)))
  (define gxc#&!parameter-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!parameter::t 'id)))
  (define gxc#!forall::t
    (let ((__tmp299126 (list gxc#!procedure::t))
          (__tmp299125 (cons (cons 'struct: '#t) '((equal: comparison-key)))))
      (##fast-call
       make-class-type
       'gxc#!forall::t
       '!forall
       __tmp299126
       '(parameters body comparison-key)
       __tmp299125
       '#f)))
  (define gxc#!forall?
    (let () (##fast-call __make-class-predicate gxc#!forall::t)))
  (define gxc#!forall-parameters
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'parameters)))
  (define gxc#!forall-body
    (let () (##fast-call __make-class-slot-accessor gxc#!forall::t 'body)))
  (define gxc#!forall-comparison-key
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'comparison-key)))
  (define gxc#!forall-id
    (let () (##fast-call __make-class-slot-accessor gxc#!forall::t 'id)))
  (define gxc#!forall-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'signature)))
  (define gxc#!forall-parameters-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!forall::t 'parameters)))
  (define gxc#!forall-body-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'body)))
  (define gxc#!forall-comparison-key-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!forall::t 'comparison-key)))
  (define gxc#!forall-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'id)))
  (define gxc#!forall-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'signature)))
  (define gxc#&!forall-parameters
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'parameters)))
  (define gxc#&!forall-body
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!forall::t 'body)))
  (define gxc#&!forall-comparison-key
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'comparison-key)))
  (define gxc#&!forall-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!forall::t 'id)))
  (define gxc#&!forall-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'signature)))
  (define gxc#&!forall-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'parameters)))
  (define gxc#&!forall-body-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!forall::t 'body)))
  (define gxc#&!forall-comparison-key-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'comparison-key)))
  (define gxc#&!forall-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!forall::t 'id)))
  (define gxc#&!forall-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'signature)))
  (define gxc#__make-!forall
    (lambda (_%id296466%_
             _%signature296467%_
             _%parameters296468%_
             _%body296469%_
             _%comparison-key296470%_)
      (let ((_%signature296479%_ _%signature296467%_))
        (##structure
         gxc#!forall::t
         _%id296466%_
         _%signature296479%_
         _%parameters296468%_
         _%body296469%_
         _%comparison-key296470%_))))
  (define gxc#make-!forall
    (lambda (_%id296429%_
             _%signature296431%_
             _%parameters296432%_
             _%body296434%_
             _%comparison-key296436%_)
      (let ((_%signature296454%_
             (let ((_%val296446%_ _%signature296431%_))
               (if (or (not _%val296446%_)
                       (##structure-direct-instance-of?
                        _%val296446%_
                        'gxc#!signature::t))
                   _%val296446%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/optimize-base
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        _%val296446%_))
                     '#!void)))))
        (gxc#__make-!forall
         _%id296429%_
         _%signature296454%_
         _%parameters296432%_
         _%body296434%_
         _%comparison-key296436%_))))
  (define gxc#__!forall-signature-set!
    (lambda (_%$obj296404%_ _%signature296405%_)
      (let* ((_%$obj296414%_ _%$obj296404%_)
             (_%signature296419%_ _%signature296405%_))
        (##unchecked-structure-set!
         _%$obj296414%_
         _%signature296419%_
         '2
         '#f
         '#f))))
  (define gxc#!forall-signature-set!
    (lambda (_%$obj296366%_ _%signature296368%_)
      (let* ((_%$obj296381%_
              (let ((_%val296378%_ _%$obj296366%_))
                (if (##structure-instance-of? _%val296378%_ 'gxc#!forall::t)
                    _%val296378%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!forall? val)
                         _%val296378%_))
                      '#!void))))
             (_%signature296394%_
              (let ((_%val296386%_ _%signature296368%_))
                (if (or (not _%val296386%_)
                        (##structure-direct-instance-of?
                         _%val296386%_
                         'gxc#!signature::t))
                    _%val296386%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val296386%_))
                      '#!void)))))
        (gxc#__!forall-signature-set! _%$obj296381%_ _%signature296394%_))))
  (define gxc#map-fn-type-operands__%
    (lambda (_%transform296230%_ _%arm296231%_ _%transform-result296232%_)
      (let* ((_%$%arm296233296250%_ _%arm296231%_)
             (_%$%E296235296253%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%arm296233296250%_
                         '([minimum
                            positional
                            rest
                            keywords
                            other-keys?
                            result])))
                '#!void))
             (_%$%K296236296309%_
              (lambda (_%result296256%_
                       _%other-keys?296257%_
                       _%keywords296258%_
                       _%rest296259%_
                       _%positional296260%_
                       _%minimum296261%_)
                (cons _%minimum296261%_
                      (cons (map _%transform296230%_ _%positional296260%_)
                            (cons (if _%rest296259%_
                                      (_%transform296230%_ _%rest296259%_)
                                      '#f)
                                  (cons (map (lambda (_%entry296263%_)
                                               (let* ((_%$%entry296264296275%_
                                                       _%entry296263%_)
                                                      (_%$%E296266296278%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%entry296264296275%_
                          '([key required? type])))
                 '#!void))
              (_%$%K296267296285%_
               (lambda (_%type296281%_ _%required?296282%_ _%key296283%_)
                 (cons _%key296283%_
                       (cons _%required?296282%_
                             (cons (_%transform296230%_ _%type296281%_)
                                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%entry296264296275%_)
                                                     (let ((_%$%hd296268296288%_
                                                            (##car _%$%entry296264296275%_))
                                                           (_%$%tl296269296290%_
                                                            (##cdr _%$%entry296264296275%_)))
                                                       (let ((_%key296293%_
                                                              _%$%hd296268296288%_))
                                                         (if (pair? _%$%tl296269296290%_)
                                                             (let ((_%$%hd296270296295%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl296269296290%_))
                           (_%$%tl296271296297%_ (##cdr _%$%tl296269296290%_)))
                       (let ((_%required?296300%_ _%$%hd296270296295%_))
                         (if (pair? _%$%tl296271296297%_)
                             (let ((_%$%hd296272296302%_
                                    (##car _%$%tl296271296297%_))
                                   (_%$%tl296273296304%_
                                    (##cdr _%$%tl296271296297%_)))
                               (let ((_%type296307%_ _%$%hd296272296302%_))
                                 (if (null? _%$%tl296273296304%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K296267296285%_
                                        _%type296307%_
                                        _%required?296300%_
                                        _%key296293%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E296266296278%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E296266296278%_)))))
                     (let () (declare (not safe)) (_%$%E296266296278%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E296266296278%_)))))
                                             _%keywords296258%_)
                                        (cons _%other-keys?296257%_
                                              (cons (if _%result296256%_
                                                        (_%transform-result296232%_
                                                         _%result296256%_)
                                                        '#f)
                                                    '())))))))))
        (if (pair? _%$%arm296233296250%_)
            (let ((_%$%hd296237296312%_ (##car _%$%arm296233296250%_))
                  (_%$%tl296238296314%_ (##cdr _%$%arm296233296250%_)))
              (let ((_%minimum296317%_ _%$%hd296237296312%_))
                (if (pair? _%$%tl296238296314%_)
                    (let ((_%$%hd296239296319%_ (##car _%$%tl296238296314%_))
                          (_%$%tl296240296321%_ (##cdr _%$%tl296238296314%_)))
                      (let ((_%positional296324%_ _%$%hd296239296319%_))
                        (if (pair? _%$%tl296240296321%_)
                            (let ((_%$%hd296241296326%_
                                   (##car _%$%tl296240296321%_))
                                  (_%$%tl296242296328%_
                                   (##cdr _%$%tl296240296321%_)))
                              (let ((_%rest296331%_ _%$%hd296241296326%_))
                                (if (pair? _%$%tl296242296328%_)
                                    (let ((_%$%hd296243296333%_
                                           (##car _%$%tl296242296328%_))
                                          (_%$%tl296244296335%_
                                           (##cdr _%$%tl296242296328%_)))
                                      (let ((_%keywords296338%_
                                             _%$%hd296243296333%_))
                                        (if (pair? _%$%tl296244296335%_)
                                            (let ((_%$%hd296245296340%_
                                                   (##car _%$%tl296244296335%_))
                                                  (_%$%tl296246296342%_
                                                   (##cdr _%$%tl296244296335%_)))
                                              (let ((_%other-keys?296345%_
                                                     _%$%hd296245296340%_))
                                                (if (pair? _%$%tl296246296342%_)
                                                    (let ((_%$%hd296247296347%_
                                                           (##car _%$%tl296246296342%_))
                                                          (_%$%tl296248296349%_
                                                           (##cdr _%$%tl296246296342%_)))
                                                      (let ((_%result296352%_
                                                             _%$%hd296247296347%_))
                                                        (if (null? _%$%tl296248296349%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%K296236296309%_
                                                               _%result296352%_
                                                               _%other-keys?296345%_
                                                               _%keywords296338%_
                                                               _%rest296331%_
                                                               _%positional296324%_
                                                               _%minimum296317%_))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%E296235296253%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E296235296253%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E296235296253%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E296235296253%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%E296235296253%_)))))
                    (let () (declare (not safe)) (_%$%E296235296253%_)))))
            (let () (declare (not safe)) (_%$%E296235296253%_))))))
  (define gxc#map-fn-type-operands__0
    (lambda (_%transform296357%_ _%arm296358%_)
      (let ((_%transform-result296360%_ _%transform296357%_))
        (gxc#map-fn-type-operands__%
         _%transform296357%_
         _%arm296358%_
         _%transform-result296360%_))))
  (define gxc#map-fn-type-operands
    (lambda (_g299127_ _g299128_ #!optional (_g299129_ '#!missing-argument))
      (cond ((##eq? _g299129_ '#!missing-argument)
             (gxc#map-fn-type-operands__0 _g299127_ _g299128_))
            (else
             (gxc#map-fn-type-operands__% _g299127_ _g299128_ _g299129_)))))
  (define gxc#map-signature-type
    (lambda (_%transform296120%_ _%expr296121%_)
      (let* ((_%$%expr296122296142%_ _%expr296121%_)
             (_%$%else296126296150%_ (lambda () _%expr296121%_)))
        (let ((_%$%K296134296205%_
               (lambda (_%args296201%_ _%runtime296202%_ _%name296203%_)
                 (cons 'application
                       (cons _%name296203%_
                             (cons (_%transform296120%_ _%runtime296202%_)
                                   (map _%transform296120%_
                                        _%args296201%_))))))
              (_%$%K296131296184%_
               (lambda (_%arms296177%_ _%tag296178%_)
                 (cons _%tag296178%_
                       (map (lambda (_%$%g296179296181%_)
                              (gxc#map-fn-type-operands__0
                               _%transform296120%_
                               _%$%g296179296181%_))
                            _%arms296177%_))))
              (_%$%K296128296157%_
               (lambda (_%types296154%_ _%tag296155%_)
                 (cons _%tag296155%_
                       (map _%transform296120%_ _%types296154%_)))))
          (let ((_%__match298488298489%_
                 (lambda (_%$%hd296132296187%_ _%$%tl296133296189%_)
                   (if (##eq? _%$%hd296132296187%_ 'verified-fn)
                       (let ((_%tag296192%_ _%$%hd296132296187%_)
                             (_%arms296196%_ _%$%tl296133296189%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K296131296184%_ _%arms296196%_ _%tag296192%_)))
                       (if (memq _%$%hd296132296187%_
                                 '(union nullable values refined soft repeat))
                           (let ((_%tag296165%_ _%$%hd296132296187%_)
                                 (_%types296171%_ _%$%tl296133296189%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K296128296157%_
                                _%types296171%_
                                _%tag296165%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else296126296150%_)))))))
            (if (pair? _%$%expr296122296142%_)
                (let ((_%$%tl296136296210%_ (##cdr _%$%expr296122296142%_))
                      (_%$%hd296135296208%_ (##car _%$%expr296122296142%_)))
                  (if (##eq? _%$%hd296135296208%_ 'application)
                      (if (pair? _%$%tl296136296210%_)
                          (let ((_%$%tl296138296215%_
                                 (##cdr _%$%tl296136296210%_))
                                (_%$%hd296137296213%_
                                 (##car _%$%tl296136296210%_)))
                            (if (pair? _%$%tl296138296215%_)
                                (let ((_%$%tl296140296222%_
                                       (##cdr _%$%tl296138296215%_))
                                      (_%$%hd296139296220%_
                                       (##car _%$%tl296138296215%_)))
                                  (let ((_%name296218%_ _%$%hd296137296213%_)
                                        (_%runtime296225%_
                                         _%$%hd296139296220%_)
                                        (_%args296227%_ _%$%tl296140296222%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K296134296205%_
                                       _%args296227%_
                                       _%runtime296225%_
                                       _%name296218%_))))
                                (if (memq _%$%hd296135296208%_
                                          '(union nullable
                                                  values
                                                  refined
                                                  soft
                                                  repeat))
                                    (let ((_%tag296165%_ _%$%hd296135296208%_)
                                          (_%types296171%_
                                           _%$%tl296136296210%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K296128296157%_
                                         _%types296171%_
                                         _%tag296165%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else296126296150%_)))))
                          (if (memq _%$%hd296135296208%_
                                    '(union nullable
                                            values
                                            refined
                                            soft
                                            repeat))
                              (let ((_%tag296165%_ _%$%hd296135296208%_)
                                    (_%types296171%_ _%$%tl296136296210%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K296128296157%_
                                   _%types296171%_
                                   _%tag296165%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else296126296150%_))))
                      (if (##eq? _%$%hd296135296208%_ 'fn)
                          (let ((_%tag296192%_ _%$%hd296135296208%_)
                                (_%arms296194%_ _%$%tl296136296210%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K296131296184%_
                               _%arms296194%_
                               _%tag296192%_)))
                          (_%__match298488298489%_
                           _%$%hd296135296208%_
                           _%$%tl296136296210%_))))
                (let () (declare (not safe)) (_%$%else296126296150%_))))))))
  (define gxc#read-quantified-type
    (lambda (_%where296000%_ _%expr296001%_)
      (letrec ((_%read-type296003%_
                (lambda (_%expr296005%_ _%scopes296006%_)
                  (let* ((_%$%expr296007296033%_ _%expr296005%_)
                         (_%$%else296011296045%_
                          (lambda ()
                            (gxc#map-signature-type
                             (lambda (_%$%g296040296042%_)
                               (let ()
                                 (declare (not safe))
                                 (_%read-type296003%_
                                  _%$%g296040296042%_
                                  _%scopes296006%_)))
                             _%expr296005%_))))
                    (let ((_%$%K296023296095%_
                           (lambda (_%body296088%_ _%count296089%_)
                             (if (and (fixnum? _%count296089%_)
                                      (##fxpositive? _%count296089%_))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Expected a positive type parameter count"
                                    _%where296000%_
                                    _%expr296005%_)))
                             (let ((_%parameters296093%_
                                    (map (lambda (_%_296091%_)
                                           (##structure
                                            gxc#!parameter::t
                                            (##gensym 'parameter)))
                                         (##iota _%count296089%_))))
                               (gxc#make-quantified-type
                                _%parameters296093%_
                                (let ((__tmp299130
                                       (cons _%parameters296093%_
                                             _%scopes296006%_)))
                                  (declare (not safe))
                                  (_%read-type296003%_
                                   _%body296088%_
                                   __tmp299130))))))
                          (_%$%K296016296063%_
                           (lambda (_%index296060%_ _%depth296061%_)
                             (if (and (fixnum? _%depth296061%_)
                                      (##fx<= '0 _%depth296061%_)
                                      (##fx< _%depth296061%_
                                             (length _%scopes296006%_))
                                      (fixnum? _%index296060%_)
                                      (##fx<= '0 _%index296060%_)
                                      (##fx< _%index296060%_
                                             (length (list-ref
                                                      _%scopes296006%_
                                                      _%depth296061%_))))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Type parameter is outside its binder"
                                    _%where296000%_
                                    _%expr296005%_)))
                             (list-ref
                              (list-ref _%scopes296006%_ _%depth296061%_)
                              _%index296060%_)))
                          (_%$%K296013296050%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gxc#raise-compile-error
                                '"Malformed quantified type"
                                _%where296000%_
                                _%expr296005%_)))))
                      (if (pair? _%$%expr296007296033%_)
                          (let ((_%$%tl296025296100%_
                                 (##cdr _%$%expr296007296033%_))
                                (_%$%hd296024296098%_
                                 (##car _%$%expr296007296033%_)))
                            (if (##eq? _%$%hd296024296098%_ 'forall)
                                (if (pair? _%$%tl296025296100%_)
                                    (let ((_%$%tl296027296105%_
                                           (##cdr _%$%tl296025296100%_))
                                          (_%$%hd296026296103%_
                                           (##car _%$%tl296025296100%_)))
                                      (if (pair? _%$%tl296027296105%_)
                                          (let ((_%$%tl296029296112%_
                                                 (##cdr _%$%tl296027296105%_))
                                                (_%$%hd296028296110%_
                                                 (##car _%$%tl296027296105%_)))
                                            (if (pair? _%$%hd296028296110%_)
                                                (let ((_%$%hd296030296117%_
                                                       (##car _%$%hd296028296110%_)))
                                                  (if (##eq? _%$%hd296030296117%_
                                                             'fn)
                                                      (if (null? _%$%tl296029296112%_)
                                                          (let ((_%count296108%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd296026296103%_)
                        (_%body296115%_ _%$%hd296028296110%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K296023296095%_ _%body296115%_ _%count296108%_)))
                  (let () (declare (not safe)) (_%$%K296013296050%_)))
              (let () (declare (not safe)) (_%$%K296013296050%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K296013296050%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K296013296050%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K296013296050%_)))
                                (if (##eq? _%$%hd296024296098%_ 'parameter)
                                    (if (pair? _%$%tl296025296100%_)
                                        (let ((_%$%tl296020296073%_
                                               (##cdr _%$%tl296025296100%_))
                                              (_%$%hd296019296071%_
                                               (##car _%$%tl296025296100%_)))
                                          (if (pair? _%$%tl296020296073%_)
                                              (let ((_%$%tl296022296080%_
                                                     (##cdr _%$%tl296020296073%_))
                                                    (_%$%hd296021296078%_
                                                     (##car _%$%tl296020296073%_)))
                                                (if (null? _%$%tl296022296080%_)
                                                    (let ((_%depth296076%_
                                                           _%$%hd296019296071%_)
                                                          (_%index296083%_
                                                           _%$%hd296021296078%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K296016296063%_
                                                         _%index296083%_
                                                         _%depth296076%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K296013296050%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K296013296050%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K296013296050%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else296011296045%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%else296011296045%_))))))))
        (let ()
          (declare (not safe))
          (_%read-type296003%_ _%expr296001%_ '())))))
  (define gxc#parameter-reference
    (lambda (_%parameter295948%_ _%scopes295949%_)
      (let _%loop295951%_ ((_%scopes295953%_ _%scopes295949%_)
                           (_%depth295954%_ '0))
        (let* ((_%$%scopes295955295964%_ _%scopes295953%_)
               (_%$%E295958295968%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%scopes295955295964%_
                           '([parameters . outer])
                           '([])))
                  '#!void)))
          (let ((_%$%K295960295988%_
                 (lambda (_%outer295979%_ _%parameters295980%_)
                   (let ((_%$e295982%_
                          (memq _%parameter295948%_ _%parameters295980%_)))
                     (if _%$e295982%_
                         (let ((_%tail295985%_ _%$e295982%_))
                           (cons 'parameter
                                 (cons _%depth295954%_
                                       (cons (let ((_g298455_
                                                    (length _%parameters295980%_))
                                                   (_g298456_
                                                    (length _%tail295985%_)))
                                               (let ((_g298457_
                                                      (##fx-? _g298455_
                                                              _g298456_)))
                                                 (if _g298457_
                                                     _g298457_
                                                     (- _g298455_ _g298456_))))
                                             '()))))
                         (let ((__tmp299131 (fx+ _%depth295954%_ '1)))
                           (declare (not safe))
                           (_%loop295951%_ _%outer295979%_ __tmp299131))))))
                (_%$%K295959295973%_ (lambda () '#f)))
            (let ((_%$%try-match295957295976%_
                   (lambda ()
                     (if (null? _%$%scopes295955295964%_)
                         (let () (declare (not safe)) (_%$%K295959295973%_))
                         (let ()
                           (declare (not safe))
                           (_%$%E295958295968%_))))))
              (if (pair? _%$%scopes295955295964%_)
                  (let ((_%$%tl295962295993%_ (##cdr _%$%scopes295955295964%_))
                        (_%$%hd295961295991%_
                         (##car _%$%scopes295955295964%_)))
                    (let ((_%parameters295996%_ _%$%hd295961295991%_)
                          (_%outer295998%_ _%$%tl295962295993%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K295960295988%_
                         _%outer295998%_
                         _%parameters295996%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match295957295976%_)))))))))
  (define gxc#write-quantified-type__%
    (lambda (_%type295915%_ _%local?295916%_)
      (letrec ((_%write-type295918%_
                (lambda (_%expr295920%_ _%scopes295921%_)
                  (if (##structure-instance-of? _%expr295920%_ 'gxc#!forall::t)
                      (let ((_%parameters295924%_
                             (##unchecked-structure-ref
                              _%expr295920%_
                              '3
                              '#f
                              '#f)))
                        (cons 'forall
                              (cons (length _%parameters295924%_)
                                    (cons (let ((__tmp299133
                                                 (##unchecked-structure-ref
                                                  _%expr295920%_
                                                  '4
                                                  '#f
                                                  '#f))
                                                (__tmp299132
                                                 (cons _%parameters295924%_
                                                       _%scopes295921%_)))
                                            (declare (not safe))
                                            (_%write-type295918%_
                                             __tmp299133
                                             __tmp299132))
                                          '()))))
                      (if (##structure-instance-of?
                           _%expr295920%_
                           'gxc#!parameter::t)
                          (let ((_%$e295927%_
                                 (gxc#parameter-reference
                                  _%expr295920%_
                                  _%scopes295921%_)))
                            (if _%$e295927%_
                                _%$e295927%_
                                (let ((_%$e295930%_
                                       (if _%local?295916%_
                                           _%expr295920%_
                                           '#f)))
                                  (if _%$e295930%_
                                      _%$e295930%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#raise-compile-error
                                         '"Cannot publish a free type parameter"
                                         _%expr295920%_))))))
                          (gxc#map-signature-type
                           (lambda (_%$%g295933295935%_)
                             (let ()
                               (declare (not safe))
                               (_%write-type295918%_
                                _%$%g295933295935%_
                                _%scopes295921%_)))
                           _%expr295920%_))))))
        (let ()
          (declare (not safe))
          (_%write-type295918%_ _%type295915%_ '())))))
  (define gxc#write-quantified-type__0
    (lambda (_%type295941%_)
      (let ((_%local?295943%_ '#f))
        (gxc#write-quantified-type__% _%type295941%_ _%local?295943%_))))
  (define gxc#write-quantified-type
    (lambda (_g299134_ #!optional (_g299135_ '#!missing-argument))
      (cond ((##eq? _g299135_ '#!missing-argument)
             (gxc#write-quantified-type__0 _g299134_))
            (else (gxc#write-quantified-type__% _g299134_ _g299135_)))))
  (define gxc#make-quantified-type
    (lambda (_%parameters295873%_ _%body295874%_)
      (let ((_%type295911%_
             (let* ((_%id295876%_ 'procedure)
                    (_%signature295879%_ '#f)
                    (_%parameters295882%_ _%parameters295873%_)
                    (_%body295885%_ _%body295874%_)
                    (_%comparison-key295888%_ '#f)
                    (_%signature295900%_ _%signature295879%_))
               (gxc#__make-!forall
                _%id295876%_
                _%signature295900%_
                _%parameters295882%_
                _%body295885%_
                _%comparison-key295888%_))))
        (##unchecked-structure-set!
         _%type295911%_
         (gxc#write-quantified-type__% _%type295911%_ '#t)
         '5
         '#f
         '#f)
        _%type295911%_)))
  (define gxc#repeated-input?
    (lambda (_%term295871%_)
      (if (pair? _%term295871%_) (eq? (##car _%term295871%_) 'repeat) '#f)))
  (define gxc#__variadic-quantified-type?
    (lambda (_%type295848%_)
      (let ((_%type295857%_ _%type295848%_))
        (let ((__tmp299137
               (lambda (_%arm295869%_)
                 (let ((__tmp299138 (cadr _%arm295869%_)))
                   (##fast-call ormap__0 gxc#repeated-input? __tmp299138))))
              (__tmp299136
               (cdr (##unchecked-structure-ref _%type295857%_ '4 '#f '#f))))
          (##fast-call ormap__0 __tmp299137 __tmp299136)))))
  (define gxc#variadic-quantified-type?
    (lambda (_%type295827%_)
      (let ((_%type295836%_ _%type295827%_))
        (gxc#__variadic-quantified-type? _%type295836%_))))
  (define gxc#__expand-variadic-arm
    (lambda (_%arm295677%_ _%parameter295678%_ _%count295679%_)
      (let ((_%arm295688%_ _%arm295677%_))
        (letrec* ((_%positions295700%_
                   (map (lambda (_%_295825%_)
                          (##structure
                           gxc#!parameter::t
                           (##gensym 'parameter)))
                        (iota _%count295679%_)))
                  (_%expand295703%_
                   (lambda (_%type295793%_)
                     (let* ((_%$%type295794295802%_ _%type295793%_)
                            (_%$%else295796295810%_
                             (lambda ()
                               (gxc#map-signature-type
                                _%expand295703%_
                                _%type295793%_)))
                            (_%$%K295798295815%_
                             (lambda (_%arms295813%_)
                               (cons 'fn
                                     (map _%expand-arm295705%_
                                          _%arms295813%_)))))
                       (if (pair? _%$%type295794295802%_)
                           (let ((_%$%hd295799295818%_
                                  (##car _%$%type295794295802%_))
                                 (_%$%tl295800295820%_
                                  (##cdr _%$%type295794295802%_)))
                             (if (##eq? _%$%hd295799295818%_ 'fn)
                                 (let ((_%arms295823%_ _%$%tl295800295820%_))
                                   (declare (not safe))
                                   (_%$%K295798295815%_ _%arms295823%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else295796295810%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%else295796295810%_))))))
                  (_%expand-input295704%_
                   (lambda (_%input295783%_ _%rest295784%_)
                     (if (gxc#repeated-input? _%input295783%_)
                         (let ((__tmp299139
                                (lambda (_%position295786%_ _%tail295787%_)
                                  (letrec ((_%subst295789%_
                                            (lambda (_%type295791%_)
                                              (if (eq? _%type295791%_
                                                       _%parameter295678%_)
                                                  _%position295786%_
                                                  (gxc#map-signature-type
                                                   _%subst295789%_
                                                   _%type295791%_)))))
                                    (cons (let ((__tmp299140
                                                 (cadr _%input295783%_)))
                                            (declare (not safe))
                                            (_%subst295789%_ __tmp299140))
                                          _%tail295787%_)))))
                           (##fast-call
                            foldr__0
                            __tmp299139
                            _%rest295784%_
                            _%positions295700%_))
                         (cons (let ()
                                 (declare (not safe))
                                 (_%expand295703%_ _%input295783%_))
                               _%rest295784%_))))
                  (_%expand-arm295705%_
                   (lambda (_%fields295707%_)
                     (let* ((_%$%fields295708295725%_ _%fields295707%_)
                            (_%$%E295710295728%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%fields295708295725%_
                                        '([minimum
                                           inputs
                                           rest
                                           keys
                                           others?
                                           result])))
                               '#!void))
                            (_%$%K295711295738%_
                             (lambda (_%result295731%_
                                      _%others?295732%_
                                      _%keys295733%_
                                      _%rest295734%_
                                      _%inputs295735%_
                                      _%minimum295736%_)
                               (cons (if (let ()
                                           (##fast-call
                                            ormap__0
                                            gxc#repeated-input?
                                            _%inputs295735%_))
                                         (+ _%minimum295736%_ _%count295679%_)
                                         _%minimum295736%_)
                                     (cons (let ()
                                             (##fast-call
                                              foldr__0
                                              _%expand-input295704%_
                                              '()
                                              _%inputs295735%_))
                                           (cons _%rest295734%_
                                                 (cons _%keys295733%_
                                                       (cons _%others?295732%_
                                                             (cons (if _%result295731%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%expand295703%_ _%result295731%_))
                               '#f)
                           '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%fields295708295725%_)
                           (let ((_%$%hd295712295741%_
                                  (##car _%$%fields295708295725%_))
                                 (_%$%tl295713295743%_
                                  (##cdr _%$%fields295708295725%_)))
                             (let ((_%minimum295746%_ _%$%hd295712295741%_))
                               (if (pair? _%$%tl295713295743%_)
                                   (let ((_%$%hd295714295748%_
                                          (##car _%$%tl295713295743%_))
                                         (_%$%tl295715295750%_
                                          (##cdr _%$%tl295713295743%_)))
                                     (let ((_%inputs295753%_
                                            _%$%hd295714295748%_))
                                       (if (pair? _%$%tl295715295750%_)
                                           (let ((_%$%hd295716295755%_
                                                  (##car _%$%tl295715295750%_))
                                                 (_%$%tl295717295757%_
                                                  (##cdr _%$%tl295715295750%_)))
                                             (let ((_%rest295760%_
                                                    _%$%hd295716295755%_))
                                               (if (pair? _%$%tl295717295757%_)
                                                   (let ((_%$%hd295718295762%_
                                                          (##car _%$%tl295717295757%_))
                                                         (_%$%tl295719295764%_
                                                          (##cdr _%$%tl295717295757%_)))
                                                     (let ((_%keys295767%_
                                                            _%$%hd295718295762%_))
                                                       (if (pair? _%$%tl295719295764%_)
                                                           (let ((_%$%hd295720295769%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl295719295764%_))
                         (_%$%tl295721295771%_ (##cdr _%$%tl295719295764%_)))
                     (let ((_%others?295774%_ _%$%hd295720295769%_))
                       (if (pair? _%$%tl295721295771%_)
                           (let ((_%$%hd295722295776%_
                                  (##car _%$%tl295721295771%_))
                                 (_%$%tl295723295778%_
                                  (##cdr _%$%tl295721295771%_)))
                             (let ((_%result295781%_ _%$%hd295722295776%_))
                               (if (null? _%$%tl295723295778%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K295711295738%_
                                      _%result295781%_
                                      _%others?295774%_
                                      _%keys295767%_
                                      _%rest295760%_
                                      _%inputs295753%_
                                      _%minimum295746%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E295710295728%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E295710295728%_)))))
                   (let () (declare (not safe)) (_%$%E295710295728%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E295710295728%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E295710295728%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E295710295728%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E295710295728%_)))))))
          (let ((_g299040_ gxc#make-!fn-arm)
                (_g299041_
                 (let ((__tmp299141
                        (cdr (let ()
                               (##fast-call __struct->list _%arm295688%_)))))
                   (declare (not safe))
                   (_%expand-arm295705%_ __tmp299141))))
            (if (list? _g299041_)
                (##apply _g299040_ _g299041_)
                (apply _g299040_ _g299041_)))))))
  (define gxc#expand-variadic-arm
    (lambda (_%arm295654%_ _%parameter295655%_ _%count295656%_)
      (let ((_%arm295665%_ _%arm295654%_))
        (gxc#__expand-variadic-arm
         _%arm295665%_
         _%parameter295655%_
         _%count295656%_))))
  (define gxc#__instantiate-quantified-type
    (lambda (_%where295622%_ _%type295623%_ _%actuals295624%_)
      (let ((_%type295633%_ _%type295623%_))
        (if (##fx= (length (##unchecked-structure-ref
                            _%type295633%_
                            '3
                            '#f
                            '#f))
                   (length _%actuals295624%_))
            '#!void
            (let ((__tmp299142
                   (length (##unchecked-structure-ref
                            _%type295633%_
                            '3
                            '#f
                            '#f))))
              (declare (not safe))
              (gxc#raise-compile-error
               '"Wrong number of type arguments"
               _%where295622%_
               __tmp299142
               _%actuals295624%_)))
        (let ((_%bindings295645%_
               (map cons
                    (##unchecked-structure-ref _%type295633%_ '3 '#f '#f)
                    _%actuals295624%_)))
          (letrec ((_%subst295647%_
                    (lambda (_%expr295649%_)
                      (if (##structure-instance-of?
                           _%expr295649%_
                           'gxc#!parameter::t)
                          (let ()
                            (##fast-call
                             agetq__case1
                             _%expr295649%_
                             _%bindings295645%_
                             _%expr295649%_))
                          (if (##structure-instance-of?
                               _%expr295649%_
                               'gxc#!forall::t)
                              (gxc#make-quantified-type
                               (##unchecked-structure-ref
                                _%expr295649%_
                                '3
                                '#f
                                '#f)
                               (let ((__tmp299143
                                      (##unchecked-structure-ref
                                       _%expr295649%_
                                       '4
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%subst295647%_ __tmp299143)))
                              (gxc#map-signature-type
                               _%subst295647%_
                               _%expr295649%_))))))
            (gxc#optimizer-resolve-type-expression
             _%where295622%_
             (let ((__tmp299144
                    (##unchecked-structure-ref _%type295633%_ '4 '#f '#f)))
               (declare (not safe))
               (_%subst295647%_ __tmp299144))))))))
  (define gxc#instantiate-quantified-type
    (lambda (_%where295599%_ _%type295600%_ _%actuals295601%_)
      (let ((_%type295610%_ _%type295600%_))
        (gxc#__instantiate-quantified-type
         _%where295599%_
         _%type295610%_
         _%actuals295601%_))))
  (define gxc#!interface::t
    (let ((__tmp299146 (list gxc#!type::t))
          (__tmp299145 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!interface::t
       '!interface
       __tmp299146
       '(methods)
       __tmp299145
       '#f)))
  (define gxc#!interface?
    (let () (##fast-call __make-class-predicate gxc#!interface::t)))
  (define gxc#make-!interface
    (lambda _%$args295596%_
      (##apply make-instance gxc#!interface::t _%$args295596%_)))
  (define gxc#!interface-methods
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!interface::t 'methods)))
  (define gxc#!interface-id
    (let () (##fast-call __make-class-slot-accessor gxc#!interface::t 'id)))
  (define gxc#!interface-methods-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!interface::t 'methods)))
  (define gxc#!interface-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!interface::t 'id)))
  (define gxc#&!interface-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface::t
       'methods)))
  (define gxc#&!interface-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface::t
       'id)))
  (define gxc#&!interface-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface::t
       'methods)))
  (define gxc#&!interface-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!interface::t 'id)))
  (define gxc#!lambda::t
    (let ((__tmp299148 (list gxc#!procedure::t))
          (__tmp299147 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!lambda::t
       '!lambda
       __tmp299148
       '(arity dispatch inline inline-typedecl)
       __tmp299147
       ':init!)))
  (define gxc#!lambda?
    (let () (##fast-call __make-class-predicate gxc#!lambda::t)))
  (define gxc#make-!lambda
    (lambda _%$args295593%_
      (##apply make-instance gxc#!lambda::t _%$args295593%_)))
  (define gxc#!lambda-arity
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'arity)))
  (define gxc#!lambda-dispatch
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'dispatch)))
  (define gxc#!lambda-inline
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'inline)))
  (define gxc#!lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#!lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'id)))
  (define gxc#!lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!lambda::t 'signature)))
  (define gxc#!lambda-arity-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'arity)))
  (define gxc#!lambda-dispatch-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'dispatch)))
  (define gxc#!lambda-inline-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'inline)))
  (define gxc#!lambda-inline-typedecl-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!lambda::t 'inline-typedecl)))
  (define gxc#!lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'id)))
  (define gxc#!lambda-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'signature)))
  (define gxc#&!lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'arity)))
  (define gxc#&!lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'dispatch)))
  (define gxc#&!lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'inline)))
  (define gxc#&!lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#&!lambda-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!lambda::t 'id)))
  (define gxc#&!lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'signature)))
  (define gxc#&!lambda-arity-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!lambda::t 'arity)))
  (define gxc#&!lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'dispatch)))
  (define gxc#&!lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'inline)))
  (define gxc#&!lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#&!lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!lambda::t 'id)))
  (define gxc#&!lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'signature)))
  (define gxc#__!lambda-signature-set!
    (lambda (_%$obj295568%_ _%signature295569%_)
      (let* ((_%$obj295578%_ _%$obj295568%_)
             (_%signature295583%_ _%signature295569%_))
        (##unchecked-structure-set!
         _%$obj295578%_
         _%signature295583%_
         '2
         '#f
         '#f))))
  (define gxc#!lambda-signature-set!
    (lambda (_%$obj295530%_ _%signature295532%_)
      (let* ((_%$obj295545%_
              (let ((_%val295542%_ _%$obj295530%_))
                (if (##structure-instance-of? _%val295542%_ 'gxc#!lambda::t)
                    _%val295542%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!lambda? val)
                         _%val295542%_))
                      '#!void))))
             (_%signature295558%_
              (let ((_%val295550%_ _%signature295532%_))
                (if (or (not _%val295550%_)
                        (##structure-direct-instance-of?
                         _%val295550%_
                         'gxc#!signature::t))
                    _%val295550%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val295550%_))
                      '#!void)))))
        (gxc#__!lambda-signature-set! _%$obj295545%_ _%signature295558%_))))
  (define gxc#!case-lambda::t
    (let ((__tmp299150 (list gxc#!procedure::t))
          (__tmp299149 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!case-lambda::t
       '!case-lambda
       __tmp299150
       '(clauses)
       __tmp299149
       ':init!)))
  (define gxc#!case-lambda?
    (let () (##fast-call __make-class-predicate gxc#!case-lambda::t)))
  (define gxc#make-!case-lambda
    (lambda _%$args295527%_
      (##apply make-instance gxc#!case-lambda::t _%$args295527%_)))
  (define gxc#!case-lambda-clauses
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'clauses)))
  (define gxc#!case-lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'id)))
  (define gxc#!case-lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'signature)))
  (define gxc#!case-lambda-clauses-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'clauses)))
  (define gxc#!case-lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'id)))
  (define gxc#!case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'signature)))
  (define gxc#&!case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'clauses)))
  (define gxc#&!case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'id)))
  (define gxc#&!case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'signature)))
  (define gxc#&!case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'clauses)))
  (define gxc#&!case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'id)))
  (define gxc#&!case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'signature)))
  (define gxc#__!case-lambda-signature-set!
    (lambda (_%$obj295502%_ _%signature295503%_)
      (let* ((_%$obj295512%_ _%$obj295502%_)
             (_%signature295517%_ _%signature295503%_))
        (##unchecked-structure-set!
         _%$obj295512%_
         _%signature295517%_
         '2
         '#f
         '#f))))
  (define gxc#!case-lambda-signature-set!
    (lambda (_%$obj295464%_ _%signature295466%_)
      (let* ((_%$obj295479%_
              (let ((_%val295476%_ _%$obj295464%_))
                (if (##structure-instance-of?
                     _%val295476%_
                     'gxc#!case-lambda::t)
                    _%val295476%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!case-lambda? val)
                         _%val295476%_))
                      '#!void))))
             (_%signature295492%_
              (let ((_%val295484%_ _%signature295466%_))
                (if (or (not _%val295484%_)
                        (##structure-direct-instance-of?
                         _%val295484%_
                         'gxc#!signature::t))
                    _%val295484%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val295484%_))
                      '#!void)))))
        (gxc#__!case-lambda-signature-set!
         _%$obj295479%_
         _%signature295492%_))))
  (define gxc#!kw-lambda::t
    (let ((__tmp299152 (list gxc#!procedure::t))
          (__tmp299151 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda::t
       '!kw-lambda
       __tmp299152
       '(table dispatch)
       __tmp299151
       ':init!)))
  (define gxc#!kw-lambda?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda::t)))
  (define gxc#make-!kw-lambda
    (lambda _%$args295461%_
      (##apply make-instance gxc#!kw-lambda::t _%$args295461%_)))
  (define gxc#!kw-lambda-table
    (let () (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'table)))
  (define gxc#!kw-lambda-dispatch
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'dispatch)))
  (define gxc#!kw-lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'id)))
  (define gxc#!kw-lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'signature)))
  (define gxc#!kw-lambda-table-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'table)))
  (define gxc#!kw-lambda-dispatch-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'dispatch)))
  (define gxc#!kw-lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'id)))
  (define gxc#!kw-lambda-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'signature)))
  (define gxc#&!kw-lambda-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'table)))
  (define gxc#&!kw-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'dispatch)))
  (define gxc#&!kw-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'id)))
  (define gxc#&!kw-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'signature)))
  (define gxc#&!kw-lambda-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'table)))
  (define gxc#&!kw-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'dispatch)))
  (define gxc#&!kw-lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!kw-lambda::t 'id)))
  (define gxc#&!kw-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'signature)))
  (define gxc#__!kw-lambda-signature-set!
    (lambda (_%$obj295436%_ _%signature295437%_)
      (let* ((_%$obj295446%_ _%$obj295436%_)
             (_%signature295451%_ _%signature295437%_))
        (##unchecked-structure-set!
         _%$obj295446%_
         _%signature295451%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-signature-set!
    (lambda (_%$obj295398%_ _%signature295400%_)
      (let* ((_%$obj295413%_
              (let ((_%val295410%_ _%$obj295398%_))
                (if (##structure-instance-of? _%val295410%_ 'gxc#!kw-lambda::t)
                    _%val295410%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!kw-lambda? val)
                         _%val295410%_))
                      '#!void))))
             (_%signature295426%_
              (let ((_%val295418%_ _%signature295400%_))
                (if (or (not _%val295418%_)
                        (##structure-direct-instance-of?
                         _%val295418%_
                         'gxc#!signature::t))
                    _%val295418%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val295418%_))
                      '#!void)))))
        (gxc#__!kw-lambda-signature-set! _%$obj295413%_ _%signature295426%_))))
  (define gxc#!kw-lambda-primary::t
    (let ((__tmp299154 (list gxc#!procedure::t))
          (__tmp299153 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda-primary::t
       '!kw-lambda-primary
       __tmp299154
       '(keys main)
       __tmp299153
       ':init!)))
  (define gxc#!kw-lambda-primary?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda-primary::t)))
  (define gxc#make-!kw-lambda-primary
    (lambda _%$args295395%_
      (##apply make-instance gxc#!kw-lambda-primary::t _%$args295395%_)))
  (define gxc#!kw-lambda-primary-keys
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#!kw-lambda-primary-main
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#!kw-lambda-primary-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda-primary::t 'id)))
  (define gxc#!kw-lambda-primary-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#!kw-lambda-primary-keys-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'keys)))
  (define gxc#!kw-lambda-primary-main-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'main)))
  (define gxc#!kw-lambda-primary-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'id)))
  (define gxc#!kw-lambda-primary-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#&!kw-lambda-primary-keys
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#&!kw-lambda-primary-main
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#&!kw-lambda-primary-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'id)))
  (define gxc#&!kw-lambda-primary-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#&!kw-lambda-primary-keys-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#&!kw-lambda-primary-main-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#&!kw-lambda-primary-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'id)))
  (define gxc#&!kw-lambda-primary-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#__!kw-lambda-primary-signature-set!
    (lambda (_%$obj295370%_ _%signature295371%_)
      (let* ((_%$obj295380%_ _%$obj295370%_)
             (_%signature295385%_ _%signature295371%_))
        (##unchecked-structure-set!
         _%$obj295380%_
         _%signature295385%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-primary-signature-set!
    (lambda (_%$obj295332%_ _%signature295334%_)
      (let* ((_%$obj295347%_
              (let ((_%val295344%_ _%$obj295332%_))
                (if (##structure-instance-of?
                     _%val295344%_
                     'gxc#!kw-lambda-primary::t)
                    _%val295344%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!kw-lambda-primary? val)
                         _%val295344%_))
                      '#!void))))
             (_%signature295360%_
              (let ((_%val295352%_ _%signature295334%_))
                (if (or (not _%val295352%_)
                        (##structure-direct-instance-of?
                         _%val295352%_
                         'gxc#!signature::t))
                    _%val295352%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val295352%_))
                      '#!void)))))
        (gxc#__!kw-lambda-primary-signature-set!
         _%$obj295347%_
         _%signature295360%_))))
  (define gxc#!primitive::t
    (let ((__tmp299155 (list)))
      (##fast-call
       make-class-type
       'gxc#!primitive::t
       '!primitive
       __tmp299155
       '()
       '((equal: . #t))
       '#f)))
  (define gxc#!primitive?
    (let () (##fast-call __make-class-predicate gxc#!primitive::t)))
  (define gxc#make-!primitive
    (lambda _%$args295329%_
      (##apply make-instance gxc#!primitive::t _%$args295329%_)))
  (define gxc#!primitive-predicate::t
    (let ((__tmp299157 (list gxc#!primitive::t gxc#!procedure::t))
          (__tmp299156 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-predicate::t
       '!primitive-predicate
       __tmp299157
       '()
       __tmp299156
       ':init!)))
  (define gxc#!primitive-predicate?
    (let () (##fast-call __make-class-predicate gxc#!primitive-predicate::t)))
  (define gxc#make-!primitive-predicate
    (lambda _%$args295326%_
      (##apply make-instance gxc#!primitive-predicate::t _%$args295326%_)))
  (define gxc#!primitive-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#!primitive-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#!primitive-predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-predicate::t 'id)))
  (define gxc#!primitive-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#&!primitive-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#&!primitive-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#&!primitive-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#&!primitive-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#__!primitive-predicate-signature-set!
    (lambda (_%$obj295301%_ _%signature295302%_)
      (let* ((_%$obj295311%_ _%$obj295301%_)
             (_%signature295316%_ _%signature295302%_))
        (##unchecked-structure-set!
         _%$obj295311%_
         _%signature295316%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-predicate-signature-set!
    (lambda (_%$obj295263%_ _%signature295265%_)
      (let* ((_%$obj295278%_
              (let ((_%val295275%_ _%$obj295263%_))
                (if (##structure-instance-of?
                     _%val295275%_
                     'gxc#!primitive-predicate::t)
                    _%val295275%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!primitive-predicate? val)
                         _%val295275%_))
                      '#!void))))
             (_%signature295291%_
              (let ((_%val295283%_ _%signature295265%_))
                (if (or (not _%val295283%_)
                        (##structure-direct-instance-of?
                         _%val295283%_
                         'gxc#!signature::t))
                    _%val295283%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val295283%_))
                      '#!void)))))
        (gxc#__!primitive-predicate-signature-set!
         _%$obj295278%_
         _%signature295291%_))))
  (define gxc#!primitive-lambda::t
    (let ((__tmp299159 (list gxc#!primitive::t gxc#!lambda::t))
          (__tmp299158 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-lambda::t
       '!primitive-lambda
       __tmp299159
       '()
       __tmp299158
       ':init!)))
  (define gxc#!primitive-lambda?
    (let () (##fast-call __make-class-predicate gxc#!primitive-lambda::t)))
  (define gxc#make-!primitive-lambda
    (lambda _%$args295260%_
      (##apply make-instance gxc#!primitive-lambda::t _%$args295260%_)))
  (define gxc#!primitive-lambda-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!primitive-lambda::t 'id)))
  (define gxc#!primitive-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#!primitive-lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#!primitive-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#!primitive-lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#!primitive-lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#!primitive-lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-lambda::t 'id)))
  (define gxc#!primitive-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#!primitive-lambda-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-lambda::t 'arity)))
  (define gxc#!primitive-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#!primitive-lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#!primitive-lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#&!primitive-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'id)))
  (define gxc#&!primitive-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#&!primitive-lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#&!primitive-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#&!primitive-lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#&!primitive-lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#&!primitive-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'id)))
  (define gxc#&!primitive-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#&!primitive-lambda-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#&!primitive-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#&!primitive-lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#&!primitive-lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#__!primitive-lambda-signature-set!
    (lambda (_%$obj295235%_ _%signature295236%_)
      (let* ((_%$obj295245%_ _%$obj295235%_)
             (_%signature295250%_ _%signature295236%_))
        (##unchecked-structure-set!
         _%$obj295245%_
         _%signature295250%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-lambda-signature-set!
    (lambda (_%$obj295197%_ _%signature295199%_)
      (let* ((_%$obj295212%_
              (let ((_%val295209%_ _%$obj295197%_))
                (if (##structure-instance-of?
                     _%val295209%_
                     'gxc#!primitive-lambda::t)
                    _%val295209%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!primitive-lambda? val)
                         _%val295209%_))
                      '#!void))))
             (_%signature295225%_
              (let ((_%val295217%_ _%signature295199%_))
                (if (or (not _%val295217%_)
                        (##structure-direct-instance-of?
                         _%val295217%_
                         'gxc#!signature::t))
                    _%val295217%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val295217%_))
                      '#!void)))))
        (gxc#__!primitive-lambda-signature-set!
         _%$obj295212%_
         _%signature295225%_))))
  (define gxc#!primitive-case-lambda::t
    (let ((__tmp299161 (list gxc#!primitive::t gxc#!case-lambda::t))
          (__tmp299160 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-case-lambda::t
       '!primitive-case-lambda
       __tmp299161
       '()
       __tmp299160
       ':init!)))
  (define gxc#!primitive-case-lambda?
    (let ()
      (##fast-call __make-class-predicate gxc#!primitive-case-lambda::t)))
  (define gxc#make-!primitive-case-lambda
    (lambda _%$args295194%_
      (##apply make-instance gxc#!primitive-case-lambda::t _%$args295194%_)))
  (define gxc#!primitive-case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#!primitive-case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#!primitive-case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#!primitive-case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#!primitive-case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#!primitive-case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#&!primitive-case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#&!primitive-case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#&!primitive-case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#&!primitive-case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#&!primitive-case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#&!primitive-case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#__!primitive-case-lambda-signature-set!
    (lambda (_%$obj295169%_ _%signature295170%_)
      (let* ((_%$obj295179%_ _%$obj295169%_)
             (_%signature295184%_ _%signature295170%_))
        (##unchecked-structure-set!
         _%$obj295179%_
         _%signature295184%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-case-lambda-signature-set!
    (lambda (_%$obj295131%_ _%signature295133%_)
      (let* ((_%$obj295146%_
              (let ((_%val295143%_ _%$obj295131%_))
                (if (##structure-instance-of?
                     _%val295143%_
                     'gxc#!primitive-case-lambda::t)
                    _%val295143%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '(!primitive-case-lambda? val)
                         _%val295143%_))
                      '#!void))))
             (_%signature295159%_
              (let ((_%val295151%_ _%signature295133%_))
                (if (or (not _%val295151%_)
                        (##structure-direct-instance-of?
                         _%val295151%_
                         'gxc#!signature::t))
                    _%val295151%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-base
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         _%val295151%_))
                      '#!void)))))
        (gxc#__!primitive-case-lambda-signature-set!
         _%$obj295146%_
         _%signature295159%_))))
  (define gxc#!abort:::init!
    (lambda (_%self295109%_)
      (let ((_%self295119%_ _%self295109%_))
        (##unchecked-structure-set! _%self295119%_ 'abort '1 '#f '#f))))
  (let ()
    (##fast-call bind-method!__% gxc#!abort::t ':init! gxc#!abort:::init! '#f))
  (define gxc#!class-meta:::init!
    (lambda (_%self294963%_ _%klass294964%_)
      (let ((_%self294974%_ _%self294963%_))
        (##unchecked-structure-set! _%self294974%_ 'class '1 '#f '#f)
        (##unchecked-structure-set!
         _%self294974%_
         _%klass294964%_
         '2
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class-meta::t
     ':init!
     gxc#!class-meta:::init!
     '#f))
  (define gxc#!class:::init!__0
    (lambda (_%self294595%_
             _%id294596%_
             _%super294597%_
             _%slots294598%_
             _%ctor-method294599%_
             _%struct?294600%_
             _%final?294601%_
             _%system?294602%_
             _%metaclass294603%_)
      (let ((_%self294613%_ _%self294595%_))
        (let _%lp294626%_ ((_%rest294628%_ _%super294597%_))
          (let* ((_%$%rest294629294637%_ _%rest294628%_)
                 (_%$%else294631294645%_ (lambda () '#!void))
                 (_%$%K294633294651%_
                  (lambda (_%rest294648%_ _%super-id294649%_)
                    (if (##unchecked-structure-ref
                         (gxc#optimizer-resolve-class
                          (list '!class _%id294596%_)
                          _%super-id294649%_)
                         '8
                         '#f
                         '#f)
                        (let ((__tmp299162 (list '!class _%id294596%_)))
                          (declare (not safe))
                          (gxc#raise-compile-error
                           '"cannot extend final class"
                           __tmp299162
                           _%super-id294649%_))
                        '#!void)
                    (let ()
                      (declare (not safe))
                      (_%lp294626%_ _%rest294648%_)))))
            (if (pair? _%$%rest294629294637%_)
                (let ((_%$%hd294634294654%_ (##car _%$%rest294629294637%_))
                      (_%$%tl294635294656%_ (##cdr _%$%rest294629294637%_)))
                  (let* ((_%super-id294659%_ _%$%hd294634294654%_)
                         (_%rest294661%_ _%$%tl294635294656%_))
                    (declare (not safe))
                    (_%$%K294633294651%_ _%rest294661%_ _%super-id294659%_)))
                '#!void)))
        (let* ((_%ctor-method294722%_
                (let ((_%$e294663%_ _%ctor-method294599%_))
                  (if _%$e294663%_
                      _%$e294663%_
                      (let _%lp294666%_ ((_%rest294668%_ _%super294597%_)
                                         (_%method294669%_ '#f))
                        (let* ((_%$%rest294670294678%_ _%rest294668%_)
                               (_%$%else294672294686%_
                                (lambda () _%method294669%_))
                               (_%$%K294674294710%_
                                (lambda (_%rest294689%_ _%super-id294690%_)
                                  (let* ((_%klass294692%_
                                          (gxc#optimizer-resolve-class
                                           (list '!class _%id294596%_)
                                           _%super-id294690%_))
                                         (_%$e294704%_
                                          (##unchecked-structure-ref
                                           _%klass294692%_
                                           '6
                                           '#f
                                           '#f)))
                                    (if _%$e294704%_
                                        (let ((_%ctor-method294707%_
                                               _%$e294704%_))
                                          (if _%method294669%_
                                              (if (eq? _%ctor-method294707%_
                                                       _%method294669%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%lp294666%_
                                                     _%rest294689%_
                                                     _%ctor-method294707%_))
                                                  (let ((__tmp299163
                                                         (list '!class
                                                               _%id294596%_)))
                                                    (declare (not safe))
                                                    (gxc#raise-compile-error
                                                     '"conflicting implicit constructor methods"
                                                     __tmp299163
                                                     _%method294669%_
                                                     _%ctor-method294707%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%lp294666%_
                                                 _%rest294689%_
                                                 _%ctor-method294707%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%lp294666%_
                                           _%rest294689%_
                                           _%method294669%_)))))))
                          (if (pair? _%$%rest294670294678%_)
                              (let ((_%$%hd294675294713%_
                                     (##car _%$%rest294670294678%_))
                                    (_%$%tl294676294715%_
                                     (##cdr _%$%rest294670294678%_)))
                                (let* ((_%super-id294718%_
                                        _%$%hd294675294713%_)
                                       (_%rest294720%_ _%$%tl294676294715%_))
                                  (declare (not safe))
                                  (_%$%K294674294710%_
                                   _%rest294720%_
                                   _%super-id294718%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else294672294686%_))))))))
               (_g299164_
                (let ((__tmp299166
                       (lambda (_%klass-id294724%_)
                         (cons _%klass-id294724%_
                               (##unchecked-structure-ref
                                (gxc#optimizer-resolve-class
                                 (list '!class _%id294596%_)
                                 _%klass-id294724%_)
                                '3
                                '#f
                                '#f))))
                      (__tmp299165
                       (lambda (_%klass-id294726%_)
                         (##unchecked-structure-ref
                          (gxc#optimizer-resolve-class
                           (list '!class _%id294596%_)
                           _%klass-id294726%_)
                          '7
                          '#f
                          '#f))))
                  (##fast-call
                   c4-linearize__%
                   '#f
                   __tmp299166
                   __tmp299165
                   eq?
                   identity
                   '()
                   _%super294597%_))))
          (begin
            #!void
            (let ((_%precedence-list294728%_ (##values-ref _g299164_ 0))
                  (_%base-struct294729%_ (##values-ref _g299164_ 1)))
              (let* ((_%precedence-list294773%_
                      (if (memq _%id294596%_ '(t object class))
                          _%precedence-list294728%_
                          (if (memq 'object::t _%precedence-list294728%_)
                              _%precedence-list294728%_
                              (if _%system?294602%_
                                  (if (memq 't::t _%precedence-list294728%_)
                                      _%precedence-list294728%_
                                      (append _%precedence-list294728%_
                                              '(t::t)))
                                  (let _%loop294735%_ ((_%tail294737%_
                                                        _%precedence-list294728%_)
                                                       (_%head294738%_ '()))
                                    (let* ((_%$%tail294739294747%_
                                            _%tail294737%_)
                                           (_%$%else294741294755%_
                                            (lambda ()
                                              (let ()
                                                (##fast-call
                                                 foldl__0
                                                 cons
                                                 '(object::t t::t)
                                                 _%head294738%_))))
                                           (_%$%K294743294761%_
                                            (lambda (_%rest294758%_
                                                     _%hd294759%_)
                                              (if (eq? _%hd294759%_ 't::t)
                                                  (let ((__tmp299167
                                                         (cons 'object::t
                                                               _%tail294737%_)))
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     __tmp299167
                                                     _%head294738%_))
                                                  (let ((__tmp299168
                                                         (cons _%hd294759%_
                                                               _%head294738%_)))
                                                    (declare (not safe))
                                                    (_%loop294735%_
                                                     _%rest294758%_
                                                     __tmp299168))))))
                                      (if (pair? _%$%tail294739294747%_)
                                          (let ((_%$%hd294744294764%_
                                                 (##car _%$%tail294739294747%_))
                                                (_%$%tl294745294766%_
                                                 (##cdr _%$%tail294739294747%_)))
                                            (let* ((_%hd294769%_
                                                    _%$%hd294744294764%_)
                                                   (_%rest294771%_
                                                    _%$%tl294745294766%_))
                                              (declare (not safe))
                                              (_%$%K294743294761%_
                                               _%rest294771%_
                                               _%hd294769%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else294741294755%_)))))))))
                     (_%fields294775%_
                      (gxc#compute-class-fields
                       (list '!class _%id294596%_)
                       _%precedence-list294773%_
                       _%slots294598%_)))
                (##unchecked-structure-set!
                 _%self294613%_
                 _%id294596%_
                 '1
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%super294597%_
                 '2
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%precedence-list294773%_
                 '3
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%slots294598%_
                 '4
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%fields294775%_
                 '5
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%ctor-method294722%_
                 '6
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%struct?294600%_
                 '7
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%final?294601%_
                 '8
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%system?294602%_
                 '9
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self294613%_
                 _%metaclass294603%_
                 '10
                 '#f
                 '#f))))))))
  (define gxc#!class:::init!__1
    (lambda (_%self294778%_
             _%id294779%_
             _%super294780%_
             _%precedence-list294781%_
             _%slots294782%_
             _%fields294783%_
             _%constructor294784%_
             _%struct?294785%_
             _%final?294786%_
             _%system?294787%_
             _%metaclass294788%_
             _%methods294789%_)
      (let ((_%self294798%_ _%self294778%_))
        (##unchecked-structure-set! _%self294798%_ _%id294779%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self294798%_ _%super294780%_ '2 '#f '#f)
        (##unchecked-structure-set!
         _%self294798%_
         _%precedence-list294781%_
         '3
         '#f
         '#f)
        (##unchecked-structure-set! _%self294798%_ _%slots294782%_ '4 '#f '#f)
        (##unchecked-structure-set! _%self294798%_ _%fields294783%_ '5 '#f '#f)
        (##unchecked-structure-set!
         _%self294798%_
         _%constructor294784%_
         '6
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self294798%_
         _%struct?294785%_
         '7
         '#f
         '#f)
        (##unchecked-structure-set! _%self294798%_ _%final?294786%_ '8 '#f '#f)
        (##unchecked-structure-set!
         _%self294798%_
         _%system?294787%_
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self294798%_
         _%metaclass294788%_
         '10
         '#f
         '#f)
        (if _%methods294789%_
            (let* ((_%$obj294811%_ _%self294798%_)
                   (_%methods294814%_
                    (let ()
                      (declare (not safe))
                      (list->hash-table-eq _%methods294789%_ 'seed: '0)))
                   (_%$obj294821%_
                    (let ((_%val294818%_ _%$obj294811%_)) _%val294818%_))
                   (_%methods294837%_ _%methods294814%_))
              (##unchecked-structure-set!
               _%$obj294821%_
               _%methods294837%_
               '11
               '#f
               '#f))
            '#!void))))
  (define gxc#!class:::init!
    (lambda _g299169_
      (let ((_g299170_ (##length _g299169_)))
        (cond ((##fx= _g299170_ 9) (apply gxc#!class:::init!__0 _g299169_))
              ((##fx= _g299170_ 12) (apply gxc#!class:::init!__1 _g299169_))
              (else
               (##raise-wrong-number-of-arguments-exception
                gxc#!class:::init!
                _g299169_))))))
  (let ()
    (##fast-call bind-method!__% gxc#!class::t ':init! gxc#!class:::init! '#f))
  (define gxc#compute-class-fields
    (lambda (_%where294464%_ _%precedence-list294465%_ _%direct-slots294466%_)
      (let ((__tmp299172
             (lambda (_%mixin294468%_)
               (##unchecked-structure-ref
                (gxc#optimizer-resolve-class _%where294464%_ _%mixin294468%_)
                '5
                '#f
                '#f)))
            (__tmp299171
             (lambda (_%slot-list294470%_ _%slot-table294471%_)
               (cdr _%slot-list294470%_))))
        (##fast-call
         c4-compute-class-slots
         _%precedence-list294465%_
         _%direct-slots294466%_
         __tmp299172
         __tmp299171))))
  (define gxc#!class-slot->field-offset
    (lambda (_%klass294423%_ _%slot294424%_)
      (let _%lp294426%_ ((_%rest294428%_
                          (##structure-ref
                           _%klass294423%_
                           '5
                           gxc#!class::t
                           '#f))
                         (_%offset294429%_ '1))
        (let* ((_%$%rest294430294438%_ _%rest294428%_)
               (_%$%else294432294446%_
                (lambda ()
                  (let ((__tmp299174
                         (##structure-ref _%klass294423%_ '1 gxc#!type::t '#f))
                        (__tmp299173
                         (##structure-ref
                          _%klass294423%_
                          '5
                          gxc#!class::t
                          '#f)))
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"unknown class slot"
                     __tmp299174
                     __tmp299173
                     _%slot294424%_))))
               (_%$%K294434294452%_
                (lambda (_%rest294449%_ _%s294450%_)
                  (if (eq? _%s294450%_ _%slot294424%_)
                      _%offset294429%_
                      (let ((__tmp299175 (fx+ _%offset294429%_ '1)))
                        (declare (not safe))
                        (_%lp294426%_ _%rest294449%_ __tmp299175))))))
          (if (pair? _%$%rest294430294438%_)
              (let ((_%$%hd294435294455%_ (##car _%$%rest294430294438%_))
                    (_%$%tl294436294457%_ (##cdr _%$%rest294430294438%_)))
                (let* ((_%s294460%_ _%$%hd294435294455%_)
                       (_%rest294462%_ _%$%tl294436294457%_))
                  (declare (not safe))
                  (_%$%K294434294452%_ _%rest294462%_ _%s294460%_)))
              (let () (declare (not safe)) (_%$%else294432294446%_)))))))
  (define gxc#!class-slot-find-struct
    (lambda (_%klass294373%_ _%slot294374%_)
      (if (gxc#!class-struct-slot? _%klass294373%_ _%slot294374%_)
          _%klass294373%_
          (let _%lp294376%_ ((_%rest294378%_
                              (##structure-ref
                               _%klass294373%_
                               '3
                               gxc#!class::t
                               '#f)))
            (let* ((_%$%rest294379294387%_ _%rest294378%_)
                   (_%$%else294381294395%_ (lambda () '#f))
                   (_%$%K294383294411%_
                    (lambda (_%rest294398%_ _%super294399%_)
                      (let ((_%super-class294401%_
                             (gxc#optimizer-resolve-class
                              (list '!class-slot-find-struct
                                    (##structure-ref
                                     _%klass294373%_
                                     '1
                                     gxc#!type::t
                                     '#f)
                                    _%slot294374%_)
                              _%super294399%_)))
                        (if (gxc#!class-struct-slot?
                             _%super-class294401%_
                             _%slot294374%_)
                            _%super-class294401%_
                            (let ()
                              (declare (not safe))
                              (_%lp294376%_ _%rest294398%_)))))))
              (if (pair? _%$%rest294379294387%_)
                  (let ((_%$%hd294384294414%_ (##car _%$%rest294379294387%_))
                        (_%$%tl294385294416%_ (##cdr _%$%rest294379294387%_)))
                    (let* ((_%super294419%_ _%$%hd294384294414%_)
                           (_%rest294421%_ _%$%tl294385294416%_))
                      (declare (not safe))
                      (_%$%K294383294411%_ _%rest294421%_ _%super294419%_)))
                  (let () (declare (not safe)) (_%$%else294381294395%_))))))))
  (define gxc#!class-struct-slot?
    (lambda (_%klass294370%_ _%slot294371%_)
      (if (##structure-ref _%klass294370%_ '7 gxc#!class::t '#f)
          (memq _%slot294371%_
                (##structure-ref _%klass294370%_ '5 gxc#!class::t '#f))
          '#f)))
  (define gxc#!predicate:::init!
    (lambda (_%self294316%_ _%id294317%_)
      (let ((_%self294327%_ _%self294316%_))
        (##unchecked-structure-set! _%self294327%_ _%id294317%_ '1 '#f '#f)
        (let* ((_%$obj294340%_ _%self294327%_)
               (_%signature294343%_
                (let ((__obj299051
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj299051
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj299051
                   '(pure predicate)
                   '2
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj299051 '(t::t) '3 '#f '#f)
                  __obj299051))
               (_%$obj294350%_
                (let ((_%val294347%_ _%$obj294340%_)) _%val294347%_))
               (_%signature294366%_ _%signature294343%_))
          (##unchecked-structure-set!
           _%$obj294350%_
           _%signature294366%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     ':init!
     gxc#!predicate:::init!
     '#f))
  (define gxc#!instance-predicate:::init! gxc#!predicate:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     ':init!
     gxc#!instance-predicate:::init!
     '#f))
  (define gxc#!constructor:::init!
    (lambda (_%self294018%_ _%id294019%_)
      (let ((_%self294029%_ _%self294018%_))
        (##unchecked-structure-set! _%self294029%_ _%id294019%_ '1 '#f '#f)
        (let* ((_%$obj294042%_ _%self294029%_)
               (_%signature294045%_
                (let ((__obj299052
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj299052
                   _%id294019%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj299052 '(alloc) '2 '#f '#f)
                  __obj299052))
               (_%$obj294052%_
                (let ((_%val294049%_ _%$obj294042%_)) _%val294049%_))
               (_%signature294068%_ _%signature294045%_))
          (##unchecked-structure-set!
           _%$obj294052%_
           _%signature294068%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     ':init!
     gxc#!constructor:::init!
     '#f))
  (define gxc#!interface-satisfiability-predicate:::init!
    (lambda (_%self293842%_ _%id293843%_)
      (let ((_%self293853%_ _%self293842%_))
        (##unchecked-structure-set! _%self293853%_ _%id293843%_ '1 '#f '#f)
        (let* ((_%$obj293866%_ _%self293853%_)
               (_%signature293869%_
                (let ((__obj299053
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj299053
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj299053 '(t::t) '3 '#f '#f)
                  __obj299053))
               (_%$obj293876%_
                (let ((_%val293873%_ _%$obj293866%_)) _%val293873%_))
               (_%signature293892%_ _%signature293869%_))
          (##unchecked-structure-set!
           _%$obj293876%_
           _%signature293892%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     ':init!
     gxc#!interface-satisfiability-predicate:::init!
     '#f))
  (define gxc#!accessor:::init!
    (lambda (_%self293664%_ _%id293665%_ _%slot293666%_ _%checked?293667%_)
      (let ((_%self293677%_ _%self293664%_))
        (##unchecked-structure-set! _%self293677%_ _%id293665%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self293677%_ _%slot293666%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self293677%_
         _%checked?293667%_
         '4
         '#f
         '#f)
        (let* ((_%$obj293690%_ _%self293677%_)
               (_%signature293693%_
                (let ((__obj299054
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj299054 't::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj299054 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj299054
                   (cons _%id293665%_ '())
                   '3
                   '#f
                   '#f)
                  __obj299054))
               (_%$obj293700%_
                (let ((_%val293697%_ _%$obj293690%_)) _%val293697%_))
               (_%signature293716%_ _%signature293693%_))
          (##unchecked-structure-set!
           _%$obj293700%_
           _%signature293716%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!accessor::t
     ':init!
     gxc#!accessor:::init!
     '#f))
  (define gxc#!mutator:::init!
    (lambda (_%self293486%_ _%id293487%_ _%slot293488%_ _%checked?293489%_)
      (let ((_%self293499%_ _%self293486%_))
        (##unchecked-structure-set! _%self293499%_ _%id293487%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self293499%_ _%slot293488%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self293499%_
         _%checked?293489%_
         '4
         '#f
         '#f)
        (let* ((_%$obj293512%_ _%self293499%_)
               (_%signature293515%_
                (let ((__obj299055
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj299055 'void::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj299055 '(mut) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj299055
                   (cons _%id293487%_ (cons 't::t '()))
                   '3
                   '#f
                   '#f)
                  __obj299055))
               (_%$obj293522%_
                (let ((_%val293519%_ _%$obj293512%_)) _%val293519%_))
               (_%signature293538%_ _%signature293515%_))
          (##unchecked-structure-set!
           _%$obj293522%_
           _%signature293538%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!mutator::t
     ':init!
     gxc#!mutator:::init!
     '#f))
  (define gxc#!lambda:::init!__%
    (lambda (_%@@keywords293291%_
             _%$%signature293288293292%_
             _%self293293%_
             _%arity293294%_
             _%dispatch293295%_)
      (let* ((_%signature293297%_
              (if (eq? _%$%signature293288293292%_ absent-value)
                  '#f
                  _%$%signature293288293292%_))
             (_%self293308%_ _%self293293%_))
        (##unchecked-structure-set! _%self293308%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self293308%_ _%arity293294%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self293308%_
         _%dispatch293295%_
         '4
         '#f
         '#f)
        (let* ((_%$obj293321%_ _%self293308%_)
               (_%signature293324%_ _%signature293297%_)
               (_%$obj293331%_
                (let ((_%val293328%_ _%$obj293321%_)) _%val293328%_))
               (_%signature293347%_
                (let ((_%val293339%_ _%signature293324%_))
                  (if (or (not _%val293339%_)
                          (##structure-direct-instance-of?
                           _%val293339%_
                           'gxc#!signature::t))
                      _%val293339%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (__raise-contract-violation
                           'gerbil/compiler/optimize-base
                           '((lambda (val) (or (not val) (!signature? val)))
                             val)
                           _%val293339%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj293331%_
           _%signature293347%_
           '2
           '#f
           '#f)))))
  (define gxc#!lambda:::init!__@
    (letrec ((_g299177_
              (lambda (_g299178_
                       #!optional
                       (_g299180_ '#!missing-argument)
                       #!rest
                       _g299179_)
                (if (##vector? _g299178_)
                    (let _g299181_ ((_g299183_ _g299180_) (_g299184_ #f))
                      (cond ((##not (##pair? _g299183_))
                             (##apply gxc#!lambda:::init!__%
                                      #f
                                      absent-value
                                      _g299180_))
                            ((##keyword? (##car _g299183_))
                             (let _g299182_ ((_g299183_ _g299183_)
                                             (_g299176_ absent-value))
                               (if (##pair? _g299183_)
                                   (let ((_g299185_ (##car _g299183_))
                                         (_g299186_ (##cdr _g299183_)))
                                     (cond ((##not (##pair? _g299186_))
                                            (##apply keyword-dispatch
                                                     _g299178_
                                                     _g299177_
                                                     _g299180_))
                                           ((and (##eq? _g299185_ 'signature:)
                                                 (##eq? _g299176_
                                                        absent-value))
                                            (_g299182_
                                             (##cdr _g299186_)
                                             (##car _g299186_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g299178_
                                                     _g299177_
                                                     _g299180_))))
                                   (if _g299184_
                                       (begin
                                         (##set-cdr! _g299184_ '())
                                         (##apply gxc#!lambda:::init!__%
                                                  #f
                                                  _g299176_
                                                  _g299180_))
                                       (gxc#!lambda:::init!__%
                                        #f
                                        _g299176_)))))
                            ((or (##eq? (##car _g299183_) '#!key)
                                 (##eq? (##car _g299183_) '#!rest))
                             (##apply keyword-dispatch
                                      _g299178_
                                      _g299177_
                                      _g299180_))
                            (else (_g299181_ (##cdr _g299183_) _g299183_))))
                    (##apply gxc#!lambda:::init!__%
                             _g299178_
                             (symbolic-table-ref
                              _g299178_
                              'signature:
                              absent-value)
                             (if (##eq? _g299180_ '#!missing-argument)
                                 _g299179_
                                 (##cons _g299180_ _g299179_)))))))
      _g299177_))
  (define gxc#!lambda:::init!
    (lambda _%$%args293289293361%_
      (gxc#!lambda:::init!__@ '#(signature:) _%$%args293289293361%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     ':init!
     gxc#!lambda:::init!
     '#f))
  (define gxc#!case-lambda:::init!__%
    (lambda (_%@@keywords293093%_
             _%$%signature293090293094%_
             _%self293095%_
             _%clauses293096%_)
      (let* ((_%signature293098%_
              (if (eq? _%$%signature293090293094%_ absent-value)
                  '#f
                  _%$%signature293090293094%_))
             (_%self293109%_ _%self293095%_))
        (##unchecked-structure-set! _%self293109%_ 'procedure '1 '#f '#f)
        (let* ((_%$obj293122%_ _%self293109%_)
               (_%signature293125%_ _%signature293098%_)
               (_%$obj293132%_
                (let ((_%val293129%_ _%$obj293122%_)) _%val293129%_))
               (_%signature293148%_
                (let ((_%val293140%_ _%signature293125%_))
                  (if (or (not _%val293140%_)
                          (##structure-direct-instance-of?
                           _%val293140%_
                           'gxc#!signature::t))
                      _%val293140%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (__raise-contract-violation
                           'gerbil/compiler/optimize-base
                           '((lambda (val) (or (not val) (!signature? val)))
                             val)
                           _%val293140%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj293132%_
           _%signature293148%_
           '2
           '#f
           '#f))
        (##unchecked-structure-set!
         _%self293109%_
         _%clauses293096%_
         '3
         '#f
         '#f))))
  (define gxc#!case-lambda:::init!__@
    (letrec ((_g299188_
              (lambda (_g299189_
                       #!optional
                       (_g299191_ '#!missing-argument)
                       #!rest
                       _g299190_)
                (if (##vector? _g299189_)
                    (let _g299192_ ((_g299194_ _g299191_) (_g299195_ #f))
                      (cond ((##not (##pair? _g299194_))
                             (##apply gxc#!case-lambda:::init!__%
                                      #f
                                      absent-value
                                      _g299191_))
                            ((##keyword? (##car _g299194_))
                             (let _g299193_ ((_g299194_ _g299194_)
                                             (_g299187_ absent-value))
                               (if (##pair? _g299194_)
                                   (let ((_g299196_ (##car _g299194_))
                                         (_g299197_ (##cdr _g299194_)))
                                     (cond ((##not (##pair? _g299197_))
                                            (##apply keyword-dispatch
                                                     _g299189_
                                                     _g299188_
                                                     _g299191_))
                                           ((and (##eq? _g299196_ 'signature:)
                                                 (##eq? _g299187_
                                                        absent-value))
                                            (_g299193_
                                             (##cdr _g299197_)
                                             (##car _g299197_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g299189_
                                                     _g299188_
                                                     _g299191_))))
                                   (if _g299195_
                                       (begin
                                         (##set-cdr! _g299195_ '())
                                         (##apply gxc#!case-lambda:::init!__%
                                                  #f
                                                  _g299187_
                                                  _g299191_))
                                       (gxc#!case-lambda:::init!__%
                                        #f
                                        _g299187_)))))
                            ((or (##eq? (##car _g299194_) '#!key)
                                 (##eq? (##car _g299194_) '#!rest))
                             (##apply keyword-dispatch
                                      _g299189_
                                      _g299188_
                                      _g299191_))
                            (else (_g299192_ (##cdr _g299194_) _g299194_))))
                    (##apply gxc#!case-lambda:::init!__%
                             _g299189_
                             (symbolic-table-ref
                              _g299189_
                              'signature:
                              absent-value)
                             (if (##eq? _g299191_ '#!missing-argument)
                                 _g299190_
                                 (##cons _g299191_ _g299190_)))))))
      _g299188_))
  (define gxc#!case-lambda:::init!
    (lambda _%$%args293091293162%_
      (gxc#!case-lambda:::init!__@ '#(signature:) _%$%args293091293162%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!case-lambda::t
     ':init!
     gxc#!case-lambda:::init!
     '#f))
  (define gxc#!kw-lambda:::init!
    (lambda (_%self292942%_ _%tab292943%_ _%dispatch292944%_)
      (let ((_%self292954%_ _%self292942%_))
        (##unchecked-structure-set! _%self292954%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self292954%_ _%tab292943%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self292954%_
         _%dispatch292944%_
         '4
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     ':init!
     gxc#!kw-lambda:::init!
     '#f))
  (define gxc#!kw-lambda-primary:::init!
    (lambda (_%self292795%_ _%keys292796%_ _%main292797%_)
      (let ((_%self292807%_ _%self292795%_))
        (##unchecked-structure-set! _%self292807%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self292807%_ _%keys292796%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self292807%_
         _%main292797%_
         '4
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     ':init!
     gxc#!kw-lambda-primary:::init!
     '#f))
  (define gxc#!primitive-lambda:::init! gxc#!lambda:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     ':init!
     gxc#!primitive-lambda:::init!
     '#f))
  (define gxc#!primitive-case-lambda:::init! gxc#!case-lambda:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     ':init!
     gxc#!primitive-case-lambda:::init!
     '#f))
  (define gxc#!primitive-predicate:::init!
    (lambda (_%self292375%_ _%id292376%_)
      (let ((_%self292386%_ _%self292375%_))
        (##unchecked-structure-set! _%self292386%_ _%id292376%_ '1 '#f '#f)
        (let* ((_%$obj292399%_ _%self292386%_)
               (_%signature292402%_
                (let ((__obj299056
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj299056
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj299056 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set! __obj299056 '(t::t) '3 '#f '#f)
                  __obj299056))
               (_%$obj292409%_
                (let ((_%val292406%_ _%$obj292399%_)) _%val292406%_))
               (_%signature292425%_ _%signature292402%_))
          (##unchecked-structure-set!
           _%$obj292409%_
           _%signature292425%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     ':init!
     gxc#!primitive-predicate:::init!
     '#f))
  (define gxc#!class-method-table
    (lambda (_%klass292212%_)
      (let ((_%$e292214%_
             (##structure-ref _%klass292212%_ '11 gxc#!class::t '#f)))
        (if _%$e292214%_
            _%$e292214%_
            (let ((_%tab292218%_
                   (let ()
                     (declare (not safe))
                     (make-hash-table-eq 'seed: '0))))
              (let* ((_%$obj292220%_ _%klass292212%_)
                     (_%methods292223%_ _%tab292218%_)
                     (_%$obj292230%_
                      (let ((_%val292227%_ _%$obj292220%_))
                        (if (##structure-instance-of?
                             _%val292227%_
                             'gxc#!class::t)
                            _%val292227%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 'gerbil/compiler/optimize-base
                                 '(!class? val)
                                 _%val292227%_))
                              '#!void))))
                     (_%methods292248%_ _%methods292223%_))
                (##unchecked-structure-set!
                 _%$obj292230%_
                 _%methods292248%_
                 '11
                 '#f
                 '#f))
              _%tab292218%_)))))
  (define gxc#!class-lookup-method
    (lambda (_%klass292170%_ _%method292171%_)
      (let ((_%$%tab292172292174%_
             (##structure-ref _%klass292170%_ '11 gxc#!class::t '#f)))
        (if _%$%tab292172292174%_
            (let* ((_%tab292178%_ _%$%tab292172292174%_)
                   (_%h292186%_ _%tab292178%_)
                   (_%key292189%_ _%method292171%_)
                   (_%key292210%_
                    (let ((_%owner292202%_ _%h292186%_)
                          (_%candidate292204%_ _%key292189%_))
                      _%candidate292204%_)))
              (##fast-call __hash-get _%h292186%_ _%key292210%_))
            '#f))))
  (define gxc#!application-view
    (lambda (_%type292156%_ _%family292157%_)
      (letrec ((_%view292159%_
                (lambda (_%type292168%_)
                  (if (##structure-instance-of?
                       _%type292168%_
                       'gxc#!application::t)
                      (if (equal? _%family292157%_
                                  (##unchecked-structure-ref
                                   _%type292168%_
                                   '2
                                   '#f
                                   '#f))
                          _%type292168%_
                          (let ((__tmp299198
                                 (##unchecked-structure-ref
                                  _%type292168%_
                                  '3
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%view292159%_ __tmp299198)))
                      '#f))))
        (if (##structure-instance-of? _%type292156%_ 'gxc#!class::t)
            (let ((_%$e292162%_
                   (let ((__tmp299199
                          (##unchecked-structure-ref
                           _%type292156%_
                           '12
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%view292159%_ __tmp299199))))
              (if _%$e292162%_
                  _%$e292162%_
                  (let ((__tmp299201
                         (lambda (_%super292165%_)
                           (let ((__tmp299202
                                  (##unchecked-structure-ref
                                   (gxc#optimizer-resolve-class
                                    'template
                                    _%super292165%_)
                                   '12
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%view292159%_ __tmp299202))))
                        (__tmp299200
                         (##unchecked-structure-ref
                          _%type292156%_
                          '3
                          '#f
                          '#f)))
                    (##fast-call ormap__0 __tmp299201 __tmp299200))))
            (let () (declare (not safe)) (_%view292159%_ _%type292156%_))))))
  (define gxc#!type-subtype?
    (lambda (_%type-a292101%_ _%type-b292102%_)
      (if _%type-a292101%_
          (if _%type-b292102%_
              (let ((_%$e292104%_ (eq? _%type-a292101%_ _%type-b292102%_)))
                (if _%$e292104%_
                    _%$e292104%_
                    (let ((_%$e292107%_
                           (eq? (##structure-ref
                                 _%type-b292102%_
                                 '1
                                 gxc#!type::t
                                 '#f)
                                't)))
                      (if _%$e292107%_
                          _%$e292107%_
                          (let ((_%$e292115%_
                                 (if (##structure-instance-of?
                                      _%type-a292101%_
                                      'gxc#!class::t)
                                     (if (##structure-instance-of?
                                          _%type-b292102%_
                                          'gxc#!application::t)
                                         (let ((_%$%view292109292111%_
                                                (gxc#!application-view
                                                 _%type-a292101%_
                                                 (##unchecked-structure-ref
                                                  _%type-b292102%_
                                                  '2
                                                  '#f
                                                  '#f))))
                                           (if _%$%view292109292111%_
                                               (let ((_%view292113%_
                                                      _%$%view292109292111%_))
                                                 (gxc#!type-subtype?
                                                  _%view292113%_
                                                  _%type-b292102%_))
                                               '#f))
                                         '#f)
                                     '#f)))
                            (if _%$e292115%_
                                _%$e292115%_
                                (let ((_%$e292118%_
                                       (if (##structure-instance-of?
                                            _%type-a292101%_
                                            'gxc#!application::t)
                                           (if (##structure-instance-of?
                                                _%type-b292102%_
                                                'gxc#!application::t)
                                               (if (equal? (##unchecked-structure-ref
                                                            _%type-a292101%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           (##unchecked-structure-ref
                                                            _%type-b292102%_
                                                            '2
                                                            '#f
                                                            '#f))
                                                   (if (##fx= (length (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-a292101%_
                               '4
                               '#f
                               '#f))
                      (length (##unchecked-structure-ref
                               _%type-b292102%_
                               '4
                               '#f
                               '#f)))
               (let ((__tmp299204
                      (##unchecked-structure-ref _%type-a292101%_ '4 '#f '#f))
                     (__tmp299203
                      (##unchecked-structure-ref _%type-b292102%_ '4 '#f '#f)))
                 (##fast-call
                  andmap__1
                  gxc#!invariant-argument=?
                  __tmp299204
                  __tmp299203))
               '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f)
                                               (gxc#!type-subtype?
                                                (##unchecked-structure-ref
                                                 _%type-a292101%_
                                                 '3
                                                 '#f
                                                 '#f)
                                                _%type-b292102%_))
                                           '#f)))
                                  (if _%$e292118%_
                                      _%$e292118%_
                                      (let ((_%$e292124%_
                                             (if (##structure-instance-of?
                                                  _%type-a292101%_
                                                  'gxc#!values::t)
                                                 (if (##structure-instance-of?
                                                      _%type-b292102%_
                                                      'gxc#!values::t)
                                                     (let ((_%a292121%_
                                                            (##unchecked-structure-ref
                                                             _%type-a292101%_
                                                             '2
                                                             '#f
                                                             '#f))
                                                           (_%b292122%_
                                                            (##unchecked-structure-ref
                                                             _%type-b292102%_
                                                             '2
                                                             '#f
                                                             '#f)))
                                                       (if (##fx= (length _%a292121%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (length _%b292122%_))
                   (let ()
                     (##fast-call
                      andmap__1
                      gxc#!type-subtype?
                      _%a292121%_
                      _%b292122%_))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##structure-instance-of?
                                                          _%type-b292102%_
                                                          'gxc#!class::t)
                                                         (gxc#!class-subclass?
                                                          (gxc#optimizer-resolve-class
                                                           'subtype
                                                           'values::t)
                                                          _%type-b292102%_)
                                                         '#f))
                                                 '#f)))
                                        (if _%$e292124%_
                                            _%$e292124%_
                                            (let ((_%$e292131%_
                                                   (if (##structure-instance-of?
                                                        _%type-a292101%_
                                                        'gxc#!union::t)
                                                       (let ((__tmp299206
                                                              (lambda (_%$%g292126292128%_)
                                                                (gxc#!type-subtype?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g292126292128%_
                         _%type-b292102%_)))
                     (__tmp299205
                      (##unchecked-structure-ref _%type-a292101%_ '2 '#f '#f)))
                 (##fast-call andmap__0 __tmp299206 __tmp299205))
               '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$e292131%_
                                                  _%$e292131%_
                                                  (let ((_%$e292138%_
                                                         (if (##structure-instance-of?
                                                              _%type-b292102%_
                                                              'gxc#!union::t)
                                                             (let ((__tmp299208
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g292133292135%_)
                              (gxc#!type-subtype?
                               _%type-a292101%_
                               _%$%g292133292135%_)))
                           (__tmp299207
                            (##unchecked-structure-ref
                             _%type-b292102%_
                             '2
                             '#f
                             '#f)))
                       (##fast-call ormap__0 __tmp299208 __tmp299207))
                     '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e292138%_
                                                        _%$e292138%_
                                                        (let ((_%$e292141%_
                                                               (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%type-a292101%_
                            'gxc#!nullable::t)
                           (if (##structure-instance-of?
                                _%type-b292102%_
                                'gxc#!nullable::t)
                               '#f
                               (if (gxc#!type-subtype?
                                    (##unchecked-structure-ref
                                     _%type-a292101%_
                                     '2
                                     '#f
                                     '#f)
                                    _%type-b292102%_)
                                   (gxc#!type-subtype?
                                    (gxc#optimizer-resolve-class
                                     'subtype
                                     'false::t)
                                    _%type-b292102%_)
                                   '#f))
                           '#f)))
                  (if _%$e292141%_
                      _%$e292141%_
                      (let ((_%$e292147%_
                             (if (##structure-instance-of?
                                  _%type-b292102%_
                                  'gxc#!nullable::t)
                                 (let ((_%$e292144%_
                                        (eq? (##structure-ref
                                              _%type-a292101%_
                                              '1
                                              gxc#!type::t
                                              '#f)
                                             'false)))
                                   (if _%$e292144%_
                                       _%$e292144%_
                                       (gxc#!type-subtype?
                                        (if (##structure-instance-of?
                                             _%type-a292101%_
                                             'gxc#!nullable::t)
                                            (##unchecked-structure-ref
                                             _%type-a292101%_
                                             '2
                                             '#f
                                             '#f)
                                            _%type-a292101%_)
                                        (##unchecked-structure-ref
                                         _%type-b292102%_
                                         '2
                                         '#f
                                         '#f))))
                                 '#f)))
                        (if _%$e292147%_
                            _%$e292147%_
                            (let ((_%$e292150%_
                                   (if (##structure-instance-of?
                                        _%type-a292101%_
                                        'gxc#!procedure::t)
                                       (if (##structure-instance-of?
                                            _%type-b292102%_
                                            'gxc#!class::t)
                                           (eq? (##unchecked-structure-ref
                                                 _%type-b292102%_
                                                 '1
                                                 '#f
                                                 '#f)
                                                'procedure)
                                           '#f)
                                       '#f)))
                              (if _%$e292150%_
                                  _%$e292150%_
                                  (let ((_%$e292153%_
                                         (if (##structure-instance-of?
                                              _%type-a292101%_
                                              'gxc#!class::t)
                                             (if (##structure-instance-of?
                                                  _%type-b292102%_
                                                  'gxc#!class::t)
                                                 (gxc#!class-subclass?
                                                  _%type-a292101%_
                                                  _%type-b292102%_)
                                                 '#f)
                                             '#f)))
                                    (if _%$e292153%_
                                        _%$e292153%_
                                        (if (##structure-instance-of?
                                             _%type-a292101%_
                                             'gxc#!interface::t)
                                            (eq? (##structure-ref
                                                  _%type-b292102%_
                                                  '1
                                                  gxc#!type::t
                                                  '#f)
                                                 'interface-descriptor::t)
                                            '#f)))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              '#f)
          '#f)))
  (define gxc#!invariant-argument=?
    (lambda (_%a292092%_ _%b292093%_)
      (if (gxc#!type-subtype? _%a292092%_ _%b292093%_)
          (let ((_%$e292095%_ (eq? _%a292092%_ _%b292093%_)))
            (if _%$e292095%_
                _%$e292095%_
                (let ((_%$e292098%_
                       (if (##structure-instance-of?
                            _%a292092%_
                            'gxc#!application::t)
                           (##structure-instance-of?
                            _%b292093%_
                            'gxc#!application::t)
                           '#f)))
                  (if _%$e292098%_
                      _%$e292098%_
                      (gxc#!type-subtype? _%b292093%_ _%a292092%_)))))
          '#f)))
  (define gxc#!class-subclass?
    (lambda (_%klass-a292043%_ _%klass-b292044%_)
      (let ((_%$e292046%_
             (eq? (##structure-ref _%klass-a292043%_ '1 gxc#!type::t '#f)
                  (##structure-ref _%klass-b292044%_ '1 gxc#!type::t '#f))))
        (if _%$e292046%_
            _%$e292046%_
            (let ((_%klass-id-b292049%_
                   (##structure-ref _%klass-b292044%_ '1 gxc#!type::t '#f))
                  (_%precedence-list292050%_
                   (##structure-ref _%klass-a292043%_ '3 gxc#!class::t '#f)))
              (let _%loop292052%_ ((_%rest292054%_ _%precedence-list292050%_))
                (let* ((_%$%rest292055292063%_ _%rest292054%_)
                       (_%$%else292057292071%_ (lambda () '#f))
                       (_%$%K292059292080%_
                        (lambda (_%rest292074%_ _%klass-name292075%_)
                          (let ((_%$e292077%_
                                 (eq? (##unchecked-structure-ref
                                       (gxc#optimizer-resolve-class
                                        (list 'subclass?
                                              _%klass-a292043%_
                                              _%klass-b292044%_)
                                        _%klass-name292075%_)
                                       '1
                                       '#f
                                       '#f)
                                      _%klass-id-b292049%_)))
                            (if _%$e292077%_
                                _%$e292077%_
                                (let ()
                                  (declare (not safe))
                                  (_%loop292052%_ _%rest292074%_)))))))
                  (if (pair? _%$%rest292055292063%_)
                      (let ((_%$%hd292060292083%_
                             (##car _%$%rest292055292063%_))
                            (_%$%tl292061292085%_
                             (##cdr _%$%rest292055292063%_)))
                        (let* ((_%klass-name292088%_ _%$%hd292060292083%_)
                               (_%rest292090%_ _%$%tl292061292085%_))
                          (declare (not safe))
                          (_%$%K292059292080%_
                           _%rest292090%_
                           _%klass-name292088%_)))
                      (let ()
                        (declare (not safe))
                        (_%$%else292057292071%_))))))))))
  (define gxc#!class-primitive-leaf?
    (lambda (_%klass292041%_)
      (memq (##structure-ref _%klass292041%_ '1 gxc#!type::t '#f)
            '(char true
                   false
                   eof
                   void
                   null
                   fixnum
                   bignum
                   ratnum
                   cpxnum
                   stflonum
                   haflonum
                   symbol
                   keyword
                   pair
                   vector
                   string
                   values
                   u8vector
                   s8vector
                   u16vector
                   s16vector
                   u32vector
                   s32vector
                   u64vector
                   s64vector
                   f32vector
                   f64vector))))
  (define gxc#!class-struct-base
    (lambda (_%klass291992%_)
      (if (##structure-ref _%klass291992%_ '7 gxc#!class::t '#f)
          _%klass291992%_
          (let _%loop291994%_ ((_%rest291996%_
                                (##structure-ref
                                 _%klass291992%_
                                 '3
                                 gxc#!class::t
                                 '#f)))
            (let* ((_%$%rest291997292005%_ _%rest291996%_)
                   (_%$%else291999292013%_ (lambda () '#f))
                   (_%$%K292001292029%_
                    (lambda (_%rest292016%_ _%name292017%_)
                      (let ((_%super292019%_
                             (gxc#optimizer-resolve-class
                              'struct-base
                              _%name292017%_)))
                        (if (##unchecked-structure-ref
                             _%super292019%_
                             '7
                             '#f
                             '#f)
                            _%super292019%_
                            (let ()
                              (declare (not safe))
                              (_%loop291994%_ _%rest292016%_)))))))
              (if (pair? _%$%rest291997292005%_)
                  (let ((_%$%hd292002292032%_ (##car _%$%rest291997292005%_))
                        (_%$%tl292003292034%_ (##cdr _%$%rest291997292005%_)))
                    (let* ((_%name292037%_ _%$%hd292002292032%_)
                           (_%rest292039%_ _%$%tl292003292034%_))
                      (declare (not safe))
                      (_%$%K292001292029%_ _%rest292039%_ _%name292037%_)))
                  (let () (declare (not safe)) (_%$%else291999292013%_))))))))
  (define gxc#!type-disjoint?
    (lambda (_%type-a291930%_ _%type-b291931%_)
      (if (or (not _%type-a291930%_)
              (not _%type-b291931%_)
              (##structure-instance-of? _%type-a291930%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-b291931%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-a291930%_ 'gxc#!nullable::t)
              (##structure-instance-of? _%type-b291931%_ 'gxc#!nullable::t))
          '#f
          (if (##structure-instance-of? _%type-a291930%_ 'gxc#!union::t)
              (let ((__tmp299210
                     (lambda (_%$%g291949291951%_)
                       (gxc#!type-disjoint?
                        _%$%g291949291951%_
                        _%type-b291931%_)))
                    (__tmp299209
                     (##unchecked-structure-ref _%type-a291930%_ '2 '#f '#f)))
                (##fast-call andmap__0 __tmp299210 __tmp299209))
              (if (##structure-instance-of? _%type-b291931%_ 'gxc#!union::t)
                  (let ((__tmp299212
                         (lambda (_%$%g291954291956%_)
                           (gxc#!type-disjoint?
                            _%type-a291930%_
                            _%$%g291954291956%_)))
                        (__tmp299211
                         (##unchecked-structure-ref
                          _%type-b291931%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp299212 __tmp299211))
                  (if (or (gxc#!type-subtype?
                           _%type-a291930%_
                           _%type-b291931%_)
                          (gxc#!type-subtype?
                           _%type-b291931%_
                           _%type-a291930%_))
                      '#f
                      (if (##structure-instance-of?
                           _%type-a291930%_
                           'gxc#!application::t)
                          (gxc#!type-disjoint?
                           (##unchecked-structure-ref
                            _%type-a291930%_
                            '3
                            '#f
                            '#f)
                           _%type-b291931%_)
                          (if (##structure-instance-of?
                               _%type-b291931%_
                               'gxc#!application::t)
                              (gxc#!type-disjoint?
                               _%type-a291930%_
                               (##unchecked-structure-ref
                                _%type-b291931%_
                                '3
                                '#f
                                '#f))
                              (if (and (##structure-instance-of?
                                        _%type-a291930%_
                                        'gxc#!values::t)
                                       (##structure-instance-of?
                                        _%type-b291931%_
                                        'gxc#!values::t))
                                  (let ((_%a291966%_
                                         (##unchecked-structure-ref
                                          _%type-a291930%_
                                          '2
                                          '#f
                                          '#f))
                                        (_%b291967%_
                                         (##unchecked-structure-ref
                                          _%type-b291931%_
                                          '2
                                          '#f
                                          '#f)))
                                    (let ((_%$e291969%_
                                           (not (##fx= (length _%a291966%_)
                                                       (length _%b291967%_)))))
                                      (if _%$e291969%_
                                          _%$e291969%_
                                          (let ()
                                            (##fast-call
                                             ormap__1
                                             gxc#!type-disjoint?
                                             _%a291966%_
                                             _%b291967%_)))))
                                  (if (##structure-instance-of?
                                       _%type-a291930%_
                                       'gxc#!values::t)
                                      (gxc#!type-disjoint?
                                       (gxc#optimizer-resolve-class
                                        'disjoint
                                        'values::t)
                                       _%type-b291931%_)
                                      (if (##structure-instance-of?
                                           _%type-b291931%_
                                           'gxc#!values::t)
                                          (gxc#!type-disjoint?
                                           _%type-b291931%_
                                           _%type-a291930%_)
                                          (if (##structure-instance-of?
                                               _%type-a291930%_
                                               'gxc#!procedure::t)
                                              (gxc#!type-disjoint?
                                               (gxc#optimizer-resolve-class
                                                'disjoint
                                                'procedure::t)
                                               _%type-b291931%_)
                                              (if (##structure-instance-of?
                                                   _%type-b291931%_
                                                   'gxc#!procedure::t)
                                                  (gxc#!type-disjoint?
                                                   _%type-a291930%_
                                                   (gxc#optimizer-resolve-class
                                                    'disjoint
                                                    'procedure::t))
                                                  (if (and (##structure-instance-of?
                                                            _%type-a291930%_
                                                            'gxc#!class::t)
                                                           (##structure-instance-of?
                                                            _%type-b291931%_
                                                            'gxc#!class::t))
                                                      (if (or (##unchecked-structure-ref
                                                               _%type-a291930%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (##unchecked-structure-ref
                                                               _%type-b291931%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-a291930%_)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-b291931%_))
                                                          '#t
                                                          (let ((_%base-a291988%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#!class-struct-base _%type-a291930%_))
                        (_%base-b291989%_
                         (gxc#!class-struct-base _%type-b291931%_)))
                    (if _%base-a291988%_
                        (if _%base-b291989%_
                            (if (gxc#!class-subclass?
                                 _%base-a291988%_
                                 _%base-b291989%_)
                                '#f
                                (not (gxc#!class-subclass?
                                      _%base-b291989%_
                                      _%base-a291988%_)))
                            '#f)
                        '#f)))
              '#f))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#!interface-instance?
    (lambda (_%type291928%_)
      (if (##structure-instance-of? _%type291928%_ 'gxc#!class::t)
          (memq 'interface-instance::t
                (##unchecked-structure-ref _%type291928%_ '3 '#f '#f))
          '#f)))
  (define gxc#!procedure-origin
    (lambda (_%proc291919%_)
      (let ((_%proc291924%_
             (let ((_%val291921%_ _%proc291919%_))
               (if (##structure-instance-of? _%val291921%_ 'gxc#!procedure::t)
                   _%val291921%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-base.ss\"@767.11-767.15"
                        '(!procedure? val)
                        _%val291921%_))
                     '#!void)))))
        (if (##unchecked-structure-ref _%proc291924%_ '2 '#f '#f)
            (##direct-structure-ref
             (##unchecked-structure-ref _%proc291924%_ '2 '#f '#f)
             '5
             gxc#!signature::t
             '#f)
            '#f))))
  (define gxc#optimizer-type-table
    (lambda (_%local?291917%_)
      (if _%local?291917%_
          (let () (declare (not safe)) (gxc#current-compile-local-type))
          (##structure-ref
           (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
           '1
           gxc#optimizer-info::t
           '#f))))
  (define gxc#optimizer-declare-type!__%
    (lambda (_%sym291855%_ _%type291856%_ _%local?291857%_)
      (if (##structure-instance-of? _%type291856%_ 'gxc#!type::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !type"
                   _%sym291855%_
                   _%type291856%_)))
      (let ()
        (declare (not safe))
        (gxc#verbose '"declare-type " _%sym291855%_ '" " _%type291856%_))
      (let* ((_%h291865%_ (gxc#optimizer-type-table _%local?291857%_))
             (_%key291868%_ _%sym291855%_)
             (_%value291871%_ _%type291856%_))
        (if (##structure-instance-of? _%h291865%_ 'Table::template::t)
            (let* ((_%key291893%_
                    (let ((_%owner291885%_ _%h291865%_)
                          (_%candidate291887%_ _%key291868%_))
                      ((let* ((_%obj291890%_ _%owner291885%_)
                              (__method299057
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj291890%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method299057
                             (let ()
                               (declare (not safe))
                               (__method299057 _%obj291890%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj291890%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate291887%_)))
                   (_%value291903%_
                    (let ((_%owner291895%_ _%h291865%_)
                          (_%candidate291897%_ _%value291871%_))
                      ((let* ((_%obj291900%_ _%owner291895%_)
                              (__method299058
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj291900%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method299058
                             (let ()
                               (declare (not safe))
                               (__method299058 _%obj291900%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj291900%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate291897%_))))
              (##fast-call
               __hash-put!
               _%h291865%_
               _%key291893%_
               _%value291903%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/compiler/optimize-base
                 '(Table::template? h)
                 _%h291865%_))
              '#!void)))))
  (define gxc#optimizer-declare-type!__0
    (lambda (_%sym291908%_ _%type291909%_)
      (let ((_%local?291911%_ '#f))
        (gxc#optimizer-declare-type!__%
         _%sym291908%_
         _%type291909%_
         _%local?291911%_))))
  (define gxc#optimizer-declare-type!
    (lambda (_g299213_ _g299214_ #!optional (_g299215_ '#!missing-argument))
      (cond ((##eq? _g299215_ '#!missing-argument)
             (gxc#optimizer-declare-type!__0 _g299213_ _g299214_))
            (else
             (gxc#optimizer-declare-type!__% _g299213_ _g299214_ _g299215_)))))
  (define gxc#optimizer-declare-class!
    (lambda (_%sym291712%_ _%type291713%_)
      (if (##structure-instance-of? _%type291713%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym291712%_
                   _%type291713%_)))
      (let ((_%table291715%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp299216
               (let () (##fast-call __struct->list _%type291713%_))))
          (declare (not safe))
          (gxc#verbose '"declare-class " _%sym291712%_ '" " __tmp299216))
        (let* ((_%h291724%_
                (##structure-ref
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))
                 '5
                 gxc#optimizer-info::t
                 '#f))
               (_%key291727%_
                (##unchecked-structure-ref _%type291713%_ '1 '#f '#f))
               (_%value291730%_ _%type291713%_)
               (_%key291752%_
                (let ((_%owner291744%_ _%h291724%_)
                      (_%candidate291746%_ _%key291727%_))
                  _%candidate291746%_))
               (_%value291762%_
                (let ((_%owner291754%_ _%h291724%_)
                      (_%candidate291756%_ _%value291730%_))
                  _%candidate291756%_)))
          (##fast-call __hash-put! _%h291724%_ _%key291752%_ _%value291762%_))
        (let* ((_%h291769%_ _%table291715%_)
               (_%key291772%_ _%sym291712%_)
               (_%value291775%_ _%type291713%_)
               (_%key291797%_
                (let ((_%owner291789%_ _%h291769%_)
                      (_%candidate291791%_ _%key291772%_))
                  _%candidate291791%_))
               (_%value291807%_
                (let ((_%owner291799%_ _%h291769%_)
                      (_%candidate291801%_ _%value291775%_))
                  _%candidate291801%_)))
          (##fast-call __hash-put! _%h291769%_ _%key291797%_ _%value291807%_))
        (let* ((_%h291814%_ _%table291715%_)
               (_%key291817%_ _%type291713%_)
               (_%value291820%_ _%sym291712%_)
               (_%key291842%_
                (let ((_%owner291834%_ _%h291814%_)
                      (_%candidate291836%_ _%key291817%_))
                  _%candidate291836%_))
               (_%value291852%_
                (let ((_%owner291844%_ _%h291814%_)
                      (_%candidate291846%_ _%value291820%_))
                  _%candidate291846%_)))
          (##fast-call
           __hash-put!
           _%h291814%_
           _%key291842%_
           _%value291852%_)))))
  (define gxc#optimizer-declare-builtin-class!
    (lambda (_%sym291674%_ _%type291675%_)
      (if (##structure-instance-of? _%type291675%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym291674%_
                   _%type291675%_)))
      (let ((_%table291677%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (if (let* ((_%h291686%_ _%table291677%_)
                   (_%key291689%_ _%sym291674%_)
                   (_%key291710%_
                    (let ((_%owner291702%_ _%h291686%_)
                          (_%candidate291704%_ _%key291689%_))
                      _%candidate291704%_)))
              (##fast-call __hash-get _%h291686%_ _%key291710%_))
            '#!void
            (gxc#optimizer-declare-class! _%sym291674%_ _%type291675%_)))))
  (define gxc#optimizer-clear-type!
    (lambda (_%sym291609%_)
      (let () (declare (not safe)) (gxc#verbose '"clear-type " _%sym291609%_))
      (let* ((_%h291617%_
              (let () (declare (not safe)) (gxc#current-compile-local-type)))
             (_%key291620%_ _%sym291609%_))
        (if (##structure-instance-of? _%h291617%_ 'Table::template::t)
            (let ((_%key291641%_
                   (let ((_%owner291633%_ _%h291617%_)
                         (_%candidate291635%_ _%key291620%_))
                     ((let* ((_%obj291638%_ _%owner291633%_)
                             (__method299059
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj291638%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method299059
                            (let ()
                              (declare (not safe))
                              (__method299059 _%obj291638%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj291638%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate291635%_))))
              (##fast-call __hash-remove! _%h291617%_ _%key291641%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/compiler/optimize-base
                 '(Table::template? h)
                 _%h291617%_))
              '#!void)))
      (let* ((_%h291648%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '1
               gxc#optimizer-info::t
               '#f))
             (_%key291651%_ _%sym291609%_)
             (_%key291672%_
              (let ((_%owner291664%_ _%h291648%_)
                    (_%candidate291666%_ _%key291651%_))
                _%candidate291666%_)))
        (##fast-call __hash-remove! _%h291648%_ _%key291672%_))))
  (define gxc#optimizer-declare-method!__%
    (lambda (_%type-t291404%_ _%method291405%_ _%sym291406%_ _%rebind?291407%_)
      (let* ((_%h291415%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key291418%_ _%sym291406%_)
             (_%value291421%_ '#t)
             (_%key291443%_
              (let ((_%owner291435%_ _%h291415%_)
                    (_%candidate291437%_ _%key291418%_))
                _%candidate291437%_))
             (_%value291453%_
              (let ((_%owner291445%_ _%h291415%_)
                    (_%candidate291447%_ _%value291421%_))
                _%candidate291447%_)))
        (##fast-call __hash-put! _%h291415%_ _%key291443%_ _%value291453%_))
      (let ((_%klass291455%_ (gxc#optimizer-lookup-class _%type-t291404%_)))
        (if _%klass291455%_
            (let* ((_%vtab291457%_ (gxc#!class-method-table _%klass291455%_))
                   (_%$e291492%_
                    (let* ((_%h291466%_ _%vtab291457%_)
                           (_%key291469%_ _%method291405%_)
                           (_%key291490%_
                            (let ((_%owner291482%_ _%h291466%_)
                                  (_%candidate291484%_ _%key291469%_))
                              _%candidate291484%_)))
                      (##fast-call __hash-get _%h291466%_ _%key291490%_))))
              (if _%$e291492%_
                  (let ((_%existing291495%_ _%$e291492%_))
                    (if _%rebind?291407%_
                        (let ()
                          (let ()
                            (declare (not safe))
                            (gxc#verbose
                             '"declare-method: rebind existing method"
                             _%type-t291404%_
                             '" "
                             _%method291405%_))
                          (let* ((_%h291506%_ _%vtab291457%_)
                                 (_%key291509%_ _%method291405%_)
                                 (_%value291512%_ _%sym291406%_)
                                 (_%key291534%_
                                  (let ((_%owner291526%_ _%h291506%_)
                                        (_%candidate291528%_ _%key291509%_))
                                    _%candidate291528%_))
                                 (_%value291544%_
                                  (let ((_%owner291536%_ _%h291506%_)
                                        (_%candidate291538%_ _%value291512%_))
                                    _%candidate291538%_)))
                            (##fast-call
                             __hash-put!
                             _%h291506%_
                             _%key291534%_
                             _%value291544%_)))
                        (if (eq? _%existing291495%_ _%sym291406%_)
                            '#!void
                            (let ((__tmp299217
                                   (list 'bind-method!
                                         _%type-t291404%_
                                         _%method291405%_
                                         _%sym291406%_)))
                              (declare (not safe))
                              (gxc#raise-compile-error
                               '"declare-method: duplicate method declaration"
                               __tmp299217
                               _%method291405%_)))))
                  (let ()
                    (let ()
                      (declare (not safe))
                      (gxc#verbose
                       '"declare-method "
                       _%type-t291404%_
                       '" "
                       _%method291405%_
                       '" => "
                       _%sym291406%_))
                    (let* ((_%h291555%_ _%vtab291457%_)
                           (_%key291558%_ _%method291405%_)
                           (_%value291561%_ _%sym291406%_)
                           (_%key291583%_
                            (let ((_%owner291575%_ _%h291555%_)
                                  (_%candidate291577%_ _%key291558%_))
                              _%candidate291577%_))
                           (_%value291593%_
                            (let ((_%owner291585%_ _%h291555%_)
                                  (_%candidate291587%_ _%value291561%_))
                              _%candidate291587%_)))
                      (##fast-call
                       __hash-put!
                       _%h291555%_
                       _%key291583%_
                       _%value291593%_)))))
            (let ()
              (declare (not safe))
              (gxc#verbose
               '"declare-method: unknown class"
               _%type-t291404%_))))))
  (define gxc#optimizer-declare-method!__0
    (lambda (_%type-t291598%_ _%method291599%_ _%sym291600%_)
      (let ((_%rebind?291602%_ '#f))
        (gxc#optimizer-declare-method!__%
         _%type-t291598%_
         _%method291599%_
         _%sym291600%_
         _%rebind?291602%_))))
  (define gxc#optimizer-declare-method!
    (lambda (_g299218_
             _g299219_
             _g299220_
             #!optional
             (_g299221_ '#!missing-argument))
      (cond ((##eq? _g299221_ '#!missing-argument)
             (gxc#optimizer-declare-method!__0 _g299218_ _g299219_ _g299220_))
            (else
             (gxc#optimizer-declare-method!__%
              _g299218_
              _g299219_
              _g299220_
              _g299221_)))))
  (define gxc#optimizer-lookup-type
    (lambda (_%sym291323%_)
      (let ((_%$e291325%_
             (let ((__tmp299222
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-path-type))))
               (##fast-call agetq__0 _%sym291323%_ __tmp299222))))
        (if _%$e291325%_
            _%$e291325%_
            (let ((_%$e291368%_
                   (let ((_%$%ht291327291329%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-local-type))))
                     (if _%$%ht291327291329%_
                         (let* ((_%ht291331%_ _%$%ht291327291329%_)
                                (_%h291342%_ _%ht291331%_)
                                (_%key291345%_ _%sym291323%_))
                           (if (##structure-instance-of?
                                _%h291342%_
                                'Table::template::t)
                               (let ((_%key291366%_
                                      (let ((_%owner291358%_ _%h291342%_)
                                            (_%candidate291360%_
                                             _%key291345%_))
                                        ((let* ((_%obj291363%_ _%owner291358%_)
                                                (__method299060
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj291363%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method299060
                                               (let ()
                                                 (declare (not safe))
                                                 (__method299060
                                                  _%obj291363%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj291363%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate291360%_))))
                                 (##fast-call
                                  __hash-get
                                  _%h291342%_
                                  _%key291366%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (__raise-contract-violation
                                    'gerbil/compiler/optimize-base
                                    '(Table::template? h)
                                    _%h291342%_))
                                 '#!void)))
                         '#f))))
              (if _%$e291368%_
                  _%$e291368%_
                  (let* ((_%h291377%_
                          (##structure-ref
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimizer-info))
                           '1
                           gxc#optimizer-info::t
                           '#f))
                         (_%key291380%_ _%sym291323%_)
                         (_%key291401%_
                          (let ((_%owner291393%_ _%h291377%_)
                                (_%candidate291395%_ _%key291380%_))
                            _%candidate291395%_)))
                    (##fast-call __hash-get _%h291377%_ _%key291401%_))))))))
  (define gxc#optimizer-resolve-type
    (lambda (_%sym291316%_)
      (let ((_%$%type291317291319%_ (gxc#optimizer-lookup-type _%sym291316%_)))
        (if _%$%type291317291319%_
            (let ((_%type291321%_ _%$%type291317291319%_))
              (if (##structure-instance-of? _%type291321%_ 'gxc#!alias::t)
                  (gxc#optimizer-resolve-type
                   (##unchecked-structure-ref _%type291321%_ '1 '#f '#f))
                  _%type291321%_))
            '#f))))
  (define gxc#optimizer-lookup-class
    (lambda (_%sym291279%_)
      (let* ((_%table291281%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%h291290%_ _%table291281%_)
             (_%key291293%_ _%sym291279%_)
             (_%key291314%_
              (let ((_%owner291306%_ _%h291290%_)
                    (_%candidate291308%_ _%key291293%_))
                _%candidate291308%_)))
        (##fast-call __hash-get _%h291290%_ _%key291314%_))))
  (define gxc#optimizer-resolve-class
    (lambda (_%where291264%_ _%sym291265%_)
      (let ((_%$e291268%_ (gxc#optimizer-lookup-class _%sym291265%_)))
        (if _%$e291268%_
            (let ((_%val291275%_ _%$e291268%_))
              (if (##structure-instance-of? _%val291275%_ 'gxc#!class::t)
                  _%val291275%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       'gerbil/compiler/optimize-base
                       '(!class? val)
                       _%val291275%_))
                    '#!void)))
            (let ()
              (let ()
                (declare (not safe))
                (gxc#raise-compile-error
                 '"unknown class"
                 _%where291264%_
                 _%sym291265%_))
              '#!void)))))
  (define gxc#proof-arm::t
    (let ((__tmp299224 (list))
          (__tmp299223
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#proof-arm::t
       'proof-arm
       __tmp299224
       '(arity atoms)
       __tmp299223
       '#f)))
  (define gxc#proof-arm?
    (let () (##fast-call __make-class-predicate gxc#proof-arm::t)))
  (define gxc#make-proof-arm
    (lambda _%$args291261%_
      (##apply make-instance gxc#proof-arm::t _%$args291261%_)))
  (define gxc#proof-arm-arity
    (let () (##fast-call __make-class-slot-accessor gxc#proof-arm::t 'arity)))
  (define gxc#proof-arm-atoms
    (let () (##fast-call __make-class-slot-accessor gxc#proof-arm::t 'atoms)))
  (define gxc#proof-arm-arity-set!
    (let () (##fast-call __make-class-slot-mutator gxc#proof-arm::t 'arity)))
  (define gxc#proof-arm-atoms-set!
    (let () (##fast-call __make-class-slot-mutator gxc#proof-arm::t 'atoms)))
  (define gxc#&proof-arm-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#proof-arm::t
       'arity)))
  (define gxc#&proof-arm-atoms
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#proof-arm::t
       'atoms)))
  (define gxc#&proof-arm-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#proof-arm::t
       'arity)))
  (define gxc#&proof-arm-atoms-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#proof-arm::t
       'atoms)))
  (define gxc#proof-arm-accepts?
    (lambda (_%arm291256%_ _%n291257%_)
      (let ((_%arity291259%_
             (##direct-structure-ref _%arm291256%_ '1 gxc#proof-arm::t '#f)))
        (if (fixnum? _%arity291259%_)
            (fx= _%n291257%_ _%arity291259%_)
            (fx>= _%n291257%_ (car _%arity291259%_))))))
  (define gxc#nominal-predicate-class
    (lambda (_%name291246%_)
      (let ((_%$%type291247291249%_
             (gxc#optimizer-resolve-type _%name291246%_)))
        (if _%$%type291247291249%_
            (let ((_%type291251%_ _%$%type291247291249%_))
              (if (or (##structure-instance-of?
                       _%type291251%_
                       'gxc#!predicate::t)
                      (##structure-instance-of?
                       _%type291251%_
                       'gxc#!primitive-predicate::t))
                  (gxc#optimizer-lookup-class
                   (##structure-ref _%type291251%_ '1 gxc#!type::t '#f))
                  '#f))
            '#f))))
  (define gxc#narrower-known-type
    (lambda (_%known291237%_ _%learned291238%_)
      (if (or (not _%learned291238%_)
              (##structure-instance-of? _%known291237%_ 'gxc#!parameter::t)
              (and _%known291237%_
                   (gxc#!type-subtype? _%known291237%_ _%learned291238%_)))
          _%known291237%_
          _%learned291238%_)))
  (define gxc#predicate-domain-types
    (lambda (_%name290952%_ _%arity290953%_)
      (letrec* ((_%info290955%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))))
        (let ((_%$e290959%_
               (if (= _%arity290953%_ '1)
                   (gxc#nominal-predicate-class _%name290952%_)
                   '#f)))
          (if _%$e290959%_
              (let ((_%klass290962%_ _%$e290959%_))
                (cons (cons '0 _%klass290962%_) '()))
              (let ((_%$e291007%_
                     (let ((_%$%arms290963290997%_
                            (let* ((_%h290971%_
                                    (##structure-ref
                                     _%info290955%_
                                     '10
                                     gxc#optimizer-info::t
                                     '#f))
                                   (_%key290974%_ _%name290952%_)
                                   (_%key290995%_
                                    (let ((_%owner290987%_ _%h290971%_)
                                          (_%candidate290989%_ _%key290974%_))
                                      _%candidate290989%_)))
                              (##fast-call
                               __hash-get
                               _%h290971%_
                               _%key290995%_))))
                       (if _%$%arms290963290997%_
                           (let* ((_%arms291000%_ _%$%arms290963290997%_)
                                  (__tmp299225
                                   (lambda (_%$%g291002291004%_)
                                     (gxc#proof-arm-accepts?
                                      _%$%g291002291004%_
                                      _%arity290953%_))))
                             (##fast-call find __tmp299225 _%arms291000%_))
                           '#f))))
                (if _%$e291007%_
                    (let ((_%arm291010%_ _%$e291007%_))
                      (let ((__tmp299227
                             (lambda (_%atom291012%_)
                               (let* ((_%$%atom291013291027%_ _%atom291012%_)
                                      (_%$%else291015291035%_ (lambda () '#f))
                                      (_%$%K291017291046%_
                                       (lambda (_%index291038%_ _%pred291039%_)
                                         (let ((_%$%klass291040291042%_
                                                (gxc#nominal-predicate-class
                                                 _%pred291039%_)))
                                           (if _%$%klass291040291042%_
                                               (let ((_%klass291044%_
                                                      _%$%klass291040291042%_))
                                                 (cons _%index291038%_
                                                       _%klass291044%_))
                                               '#f)))))
                                 (if (pair? _%$%atom291013291027%_)
                                     (let ((_%$%hd291018291049%_
                                            (##car _%$%atom291013291027%_))
                                           (_%$%tl291019291051%_
                                            (##cdr _%$%atom291013291027%_)))
                                       (let ((_%pred291054%_
                                              _%$%hd291018291049%_))
                                         (if (pair? _%$%tl291019291051%_)
                                             (let ((_%$%hd291020291056%_
                                                    (##car _%$%tl291019291051%_))
                                                   (_%$%tl291021291058%_
                                                    (##cdr _%$%tl291019291051%_)))
                                               (if (pair? _%$%hd291020291056%_)
                                                   (let ((_%$%hd291022291061%_
                                                          (##car _%$%hd291020291056%_))
                                                         (_%$%tl291023291063%_
                                                          (##cdr _%$%hd291020291056%_)))
                                                     (if (##eq? _%$%hd291022291061%_
                                                                'arg)
                                                         (if (pair? _%$%tl291023291063%_)
                                                             (let ((_%$%hd291024291066%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl291023291063%_))
                           (_%$%tl291025291068%_ (##cdr _%$%tl291023291063%_)))
                       (let ((_%index291071%_ _%$%hd291024291066%_))
                         (if (null? _%$%tl291025291068%_)
                             (if (null? _%$%tl291021291058%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K291017291046%_
                                    _%index291071%_
                                    _%pred291054%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else291015291035%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else291015291035%_)))))
                     (let () (declare (not safe)) (_%$%else291015291035%_)))
                 (let () (declare (not safe)) (_%$%else291015291035%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else291015291035%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else291015291035%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else291015291035%_))))))
                            (__tmp299226
                             (let ((_%$e291073%_
                                    (##direct-structure-ref
                                     _%arm291010%_
                                     '2
                                     gxc#proof-arm::t
                                     '#f)))
                               (if _%$e291073%_ _%$e291073%_ '()))))
                        (##fast-call filter-map__0 __tmp299227 __tmp299226)))
                    (let ((_%$e291231%_
                           (if (= _%arity290953%_ '1)
                               (let ((__tmp299229
                                      (lambda (_%rule291076%_)
                                        (let* ((_%$%rule291077291107%_
                                                _%rule291076%_)
                                               (_%$%else291080291115%_
                                                (lambda () '#f)))
                                          (let ((_%$%K291093291158%_
                                                 (lambda (_%klass291155%_
                                                          _%p291156%_)
                                                   (if (eq? _%p291156%_
                                                            _%name290952%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name290952%_
                                                        _%klass291155%_)
                                                       '#f)))
                                                (_%$%K291082291122%_
                                                 (lambda (_%term291119%_
                                                          _%p291120%_)
                                                   (if (eq? _%p291120%_
                                                            _%name290952%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name290952%_
                                                        _%term291119%_)
                                                       '#f))))
                                            (if (pair? _%$%rule291077291107%_)
                                                (let ((_%$%tl291095291161%_
                                                       (##cdr _%$%rule291077291107%_)))
                                                  (if (pair? _%$%tl291095291161%_)
                                                      (let ((_%$%tl291097291166%_
                                                             (##cdr _%$%tl291095291161%_))
                                                            (_%$%hd291096291164%_
                                                             (##car _%$%tl291095291161%_)))
                                                        (if (pair? _%$%hd291096291164%_)
                                                            (let ((_%$%tl291101291171%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%hd291096291164%_))
                          (_%$%hd291100291169%_ (##car _%$%hd291096291164%_)))
                      (if (##eq? _%$%hd291100291169%_ 'predicate-domain)
                          (if (pair? _%$%tl291101291171%_)
                              (let ((_%$%tl291103291176%_
                                     (##cdr _%$%tl291101291171%_))
                                    (_%$%hd291102291174%_
                                     (##car _%$%tl291101291171%_)))
                                (if (pair? _%$%tl291103291176%_)
                                    (let ((_%$%tl291105291183%_
                                           (##cdr _%$%tl291103291176%_))
                                          (_%$%hd291104291181%_
                                           (##car _%$%tl291103291176%_)))
                                      (if (null? _%$%tl291105291183%_)
                                          (if (pair? _%$%tl291097291166%_)
                                              (let ((_%$%tl291099291190%_
                                                     (##cdr _%$%tl291097291166%_))
                                                    (_%$%hd291098291188%_
                                                     (##car _%$%tl291097291166%_)))
                                                (if (null? _%$%hd291098291188%_)
                                                    (if (null? _%$%tl291099291190%_)
                                                        (let ((_%p291179%_
                                                               _%$%hd291102291174%_)
                                                              (_%klass291186%_
                                                               _%$%hd291104291181%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K291093291158%_
                                                             _%klass291186%_
                                                             _%p291179%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else291080291115%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else291080291115%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else291080291115%_)))
                                          (if (pair? _%$%tl291097291166%_)
                                              (let ((_%$%tl291088291149%_
                                                     (##cdr _%$%tl291097291166%_))
                                                    (_%$%hd291087291147%_
                                                     (##car _%$%tl291097291166%_)))
                                                (if (null? _%$%hd291087291147%_)
                                                    (if (null? _%$%tl291088291149%_)
                                                        (let ((_%p291143%_
                                                               _%$%hd291102291174%_)
                                                              (_%term291145%_
                                                               _%$%tl291103291176%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K291082291122%_
                                                             _%term291145%_
                                                             _%p291143%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else291080291115%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else291080291115%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else291080291115%_)))))
                                    (if (pair? _%$%tl291097291166%_)
                                        (let ((_%$%tl291088291149%_
                                               (##cdr _%$%tl291097291166%_))
                                              (_%$%hd291087291147%_
                                               (##car _%$%tl291097291166%_)))
                                          (if (null? _%$%hd291087291147%_)
                                              (if (null? _%$%tl291088291149%_)
                                                  (let ((_%p291143%_
                                                         _%$%hd291102291174%_)
                                                        (_%term291145%_
                                                         _%$%tl291103291176%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K291082291122%_
                                                       _%term291145%_
                                                       _%p291143%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else291080291115%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else291080291115%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else291080291115%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else291080291115%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else291080291115%_))))
                    (let () (declare (not safe)) (_%$%else291080291115%_))))
              (let () (declare (not safe)) (_%$%else291080291115%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else291080291115%_)))))))
                                     (__tmp299228
                                      (let* ((_%h291201%_
                                              (##structure-ref
                                               _%info290955%_
                                               '9
                                               gxc#optimizer-info::t
                                               '#f))
                                             (_%key291204%_ 'predicate-domain)
                                             (_%default291207%_ '())
                                             (_%key291229%_
                                              (let ((_%owner291221%_
                                                     _%h291201%_)
                                                    (_%candidate291223%_
                                                     _%key291204%_))
                                                _%candidate291223%_)))
                                        (##fast-call
                                         __hash-ref__case1
                                         _%h291201%_
                                         _%key291229%_
                                         _%default291207%_))))
                                 (##fast-call
                                  ormap__0
                                  __tmp299229
                                  __tmp299228))
                               '#f)))
                      (if _%$e291231%_
                          (let ((_%klass291234%_ _%$e291231%_))
                            (cons (cons '0 _%klass291234%_) '()))
                          '())))))))))
  (define gxc#unary-predicate-domain
    (lambda (_%name290947%_)
      (let ((__tmp299231
             (lambda (_%entry290949%_ _%type290950%_)
               (gxc#narrower-known-type _%type290950%_ (cdr _%entry290949%_))))
            (__tmp299230 (gxc#predicate-domain-types _%name290947%_ '1)))
        (##fast-call foldl__0 __tmp299231 '#f __tmp299230))))
  (define gxc#optimizer-lookup-class-name
    (lambda (_%klass290913%_)
      (let* ((_%h290921%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%key290924%_ _%klass290913%_)
             (_%key290945%_
              (let ((_%owner290937%_ _%h290921%_)
                    (_%candidate290939%_ _%key290924%_))
                _%candidate290939%_)))
        (##fast-call __hash-get _%h290921%_ _%key290945%_))))
  (define gxc#admit-type-operation-rules!
    (lambda (_%name290629%_ _%meta290630%_)
      (letrec* ((_%info290632%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info)))
                (_%family290635%_
                 (if (pair? _%name290629%_)
                     (##last _%name290629%_)
                     _%name290629%_)))
        (if (let* ((_%h290642%_
                    (##structure-ref
                     _%info290632%_
                     '12
                     gxc#optimizer-info::t
                     '#f))
                   (_%key290645%_ _%family290635%_)
                   (_%key290666%_
                    (let ((_%owner290658%_ _%h290642%_)
                          (_%candidate290660%_ _%key290645%_))
                      _%candidate290660%_)))
              (##fast-call __hash-get _%h290642%_ _%key290666%_))
            '#!void
            (let ((_%$%project290667290669%_
                   (let ()
                     (##fast-call
                      method-ref
                      _%meta290630%_
                      ':type-operation-rules))))
              (if _%$%project290667290669%_
                  (let ((_%project290671%_ _%$%project290667290669%_))
                    (for-each
                     (lambda (_%rule290673%_)
                       (let* ((_%$%rule290674290693%_ _%rule290673%_)
                              (_%$%E290676290696%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%rule290674290693%_
                                          '([_
                                             relation
                                             arity
                                             'component
                                             family
                                             receiver
                                             field
                                             .
                                             value])))
                                 '#!void))
                              (_%$%K290677290820%_
                               (lambda (_%value290699%_
                                        _%field290700%_
                                        _%receiver290701%_
                                        _%family290702%_
                                        _%arity290703%_
                                        _%relation290704%_)
                                 (let ((_%op290706%_
                                        (let ((__tmp299232
                                               (car _%rule290673%_)))
                                          (##fast-call
                                           gxc#identifier-symbol
                                           __tmp299232)))
                                       (_%table290707%_
                                        (##structure-ref
                                         _%info290632%_
                                         '13
                                         gxc#optimizer-info::t
                                         '#f)))
                                   (let* ((_%h290721%_ _%table290707%_)
                                          (_%key290724%_ _%op290706%_)
                                          (_%value290767%_
                                           (cons (cons _%arity290703%_
                                                       (cons _%family290702%_
                                                             (cons _%receiver290701%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%field290700%_ _%value290699%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%h290737%_
                                                         _%table290707%_)
                                                        (_%key290740%_
                                                         _%op290706%_)
                                                        (_%default290743%_ '())
                                                        (_%key290765%_
                                                         (let ((_%owner290757%_
                                                                _%h290737%_)
                                                               (_%candidate290759%_
                                                                _%key290740%_))
                                                           _%candidate290759%_)))
                                                   (##fast-call
                                                    __hash-ref__case1
                                                    _%h290737%_
                                                    _%key290765%_
                                                    _%default290743%_))))
                                          (_%key290786%_
                                           (let ((_%owner290778%_ _%h290721%_)
                                                 (_%candidate290780%_
                                                  _%key290724%_))
                                             _%candidate290780%_))
                                          (_%value290796%_
                                           (let ((_%owner290788%_ _%h290721%_)
                                                 (_%candidate290790%_
                                                  _%value290767%_))
                                             _%candidate290790%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h290721%_
                                      _%key290786%_
                                      _%value290796%_))
                                   (let* ((_%rules290798%_
                                           (##structure-ref
                                            _%info290632%_
                                            '9
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%name290801%_ _%op290706%_)
                                          (_%head290804%_
                                           (cons _%op290706%_
                                                 (cdr _%rule290673%_)))
                                          (_%premises290807%_ '())
                                          (_%rules290811%_ _%rules290798%_))
                                     (##fast-call
                                      gxc#__inference-add-rule!
                                      _%rules290811%_
                                      _%name290801%_
                                      _%head290804%_
                                      _%premises290807%_))))))
                         (if (pair? _%$%rule290674290693%_)
                             (let ((_%$%tl290679290823%_
                                    (##cdr _%$%rule290674290693%_)))
                               (if (pair? _%$%tl290679290823%_)
                                   (let ((_%$%hd290680290826%_
                                          (##car _%$%tl290679290823%_))
                                         (_%$%tl290681290828%_
                                          (##cdr _%$%tl290679290823%_)))
                                     (let ((_%relation290831%_
                                            _%$%hd290680290826%_))
                                       (if (pair? _%$%tl290681290828%_)
                                           (let ((_%$%hd290682290833%_
                                                  (##car _%$%tl290681290828%_))
                                                 (_%$%tl290683290835%_
                                                  (##cdr _%$%tl290681290828%_)))
                                             (let ((_%arity290838%_
                                                    _%$%hd290682290833%_))
                                               (if (pair? _%$%tl290683290835%_)
                                                   (let ((_%$%hd290684290840%_
                                                          (##car _%$%tl290683290835%_))
                                                         (_%$%tl290685290842%_
                                                          (##cdr _%$%tl290683290835%_)))
                                                     (if (##eq? _%$%hd290684290840%_
                                                                'component)
                                                         (if (pair? _%$%tl290685290842%_)
                                                             (let ((_%$%hd290686290845%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl290685290842%_))
                           (_%$%tl290687290847%_ (##cdr _%$%tl290685290842%_)))
                       (let ((_%family290850%_ _%$%hd290686290845%_))
                         (if (pair? _%$%tl290687290847%_)
                             (let ((_%$%hd290688290852%_
                                    (##car _%$%tl290687290847%_))
                                   (_%$%tl290689290854%_
                                    (##cdr _%$%tl290687290847%_)))
                               (let ((_%receiver290857%_ _%$%hd290688290852%_))
                                 (if (pair? _%$%tl290689290854%_)
                                     (let ((_%$%hd290690290859%_
                                            (##car _%$%tl290689290854%_))
                                           (_%$%tl290691290861%_
                                            (##cdr _%$%tl290689290854%_)))
                                       (let* ((_%field290864%_
                                               _%$%hd290690290859%_)
                                              (_%value290866%_
                                               _%$%tl290691290861%_))
                                         (declare (not safe))
                                         (_%$%K290677290820%_
                                          _%value290866%_
                                          _%field290864%_
                                          _%receiver290857%_
                                          _%family290850%_
                                          _%arity290838%_
                                          _%relation290831%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E290676290696%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E290676290696%_)))))
                     (let () (declare (not safe)) (_%$%E290676290696%_)))
                 (let () (declare (not safe)) (_%$%E290676290696%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E290676290696%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E290676290696%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E290676290696%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%E290676290696%_)))))
                     (let ()
                       (declare (not safe))
                       (_%project290671%_ _%meta290630%_)))
                    (let* ((_%h290873%_
                            (##structure-ref
                             _%info290632%_
                             '12
                             gxc#optimizer-info::t
                             '#f))
                           (_%key290876%_ _%family290635%_)
                           (_%value290879%_ '#t)
                           (_%key290901%_
                            (let ((_%owner290893%_ _%h290873%_)
                                  (_%candidate290895%_ _%key290876%_))
                              _%candidate290895%_))
                           (_%value290911%_
                            (let ((_%owner290903%_ _%h290873%_)
                                  (_%candidate290905%_ _%value290879%_))
                              _%candidate290905%_)))
                      (##fast-call
                       __hash-put!
                       _%h290873%_
                       _%key290901%_
                       _%value290911%_)))
                  '#f))))))
  (define gxc#optimizer-admit-type
    (lambda (_%where289903%_ _%meta289904%_)
      (letrec ((_%super-descriptor289906%_
                (lambda (_%id290625%_)
                  (let ((_%super290627%_
                         (let ()
                           (##fast-call
                            gxc#compile-syntax-local-value
                            _%id290625%_
                            false))))
                    (if _%super290627%_
                        (gxc#optimizer-lookup-class-name
                         (gxc#optimizer-admit-type
                          _%where289903%_
                          _%super290627%_))
                        (let ()
                          (##fast-call gxc#identifier-symbol _%id290625%_))))))
               (_%intern-class289907%_
                (lambda (_%id290548%_ _%descriptor290549%_ _%make290550%_)
                  (let ((_%name290552%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%descriptor290549%_)))
                        (_%info290553%_
                         (let ()
                           (declare (not safe))
                           (gxc#current-compile-optimizer-info))))
                    (let ((_%klass290597%_
                           (let ((_%$e290555%_
                                  (gxc#optimizer-lookup-class _%name290552%_)))
                             (if _%$e290555%_
                                 _%$e290555%_
                                 (let ((_%klass290595%_
                                        (let ((_%$e290592%_
                                               (let* ((_%h290566%_
                                                       (##structure-ref
                                                        _%info290553%_
                                                        '5
                                                        gxc#optimizer-info::t
                                                        '#f))
                                                      (_%key290569%_
                                                       _%id290548%_)
                                                      (_%key290590%_
                                                       (let ((_%owner290582%_
                                                              _%h290566%_)
                                                             (_%candidate290584%_
                                                              _%key290569%_))
                                                         _%candidate290584%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h290566%_
                                                  _%key290590%_))))
                                          (if _%$e290592%_
                                              _%$e290592%_
                                              (_%make290550%_)))))
                                   (gxc#optimizer-declare-class!
                                    _%name290552%_
                                    _%klass290595%_)
                                   _%klass290595%_)))))
                      (let ((_%$%_290598290600%_
                             (not (##structure-ref
                                   _%klass290597%_
                                   '12
                                   gxc#!class::t
                                   '#f))))
                        (if _%$%_290598290600%_
                            (let* ((_%_290602%_ _%$%_290598290600%_)
                                   (_%$%binding290603290605%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%descriptor290549%_))))
                              (if _%$%binding290603290605%_
                                  (let* ((_%binding290611%_
                                          _%$%binding290603290605%_)
                                         (_%$%properties290613290615%_
                                          (##unchecked-structure-ref
                                           _%binding290611%_
                                           '4
                                           '#f
                                           '#f)))
                                    (if _%$%properties290613290615%_
                                        (let* ((_%properties290617%_
                                                _%$%properties290613290615%_)
                                               (_%$%application290618290620%_
                                                (let ()
                                                  (##fast-call
                                                   pgetq__0
                                                   'template-type:
                                                   _%properties290617%_))))
                                          (if _%$%application290618290620%_
                                              (let ((_%application290622%_
                                                     _%$%application290618290620%_))
                                                (##structure-set!
                                                 _%klass290597%_
                                                 (gxc#optimizer-admit-type
                                                  _%where289903%_
                                                  _%application290622%_)
                                                 '12
                                                 gxc#!class::t
                                                 '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      _%klass290597%_)))))
        (let* ((_%$%g289908290013%_
                (let ((__method299062
                       (let ()
                         (##fast-call method-ref _%meta289904%_ ':type))))
                  (if __method299062
                      (let ()
                        (declare (not safe))
                        (__method299062 _%meta289904%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method" _%meta289904%_ ':type))
                        '#!void))))
               (_%$%E289921290017%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%g289908290013%_
                           '(['application name runtime . args])
                           '(['rigid])
                           '(['forall parameters signature])
                           '(['class
                              id
                              descriptor
                              supers
                              slots
                              constructor
                              struct?
                              final?
                              system?
                              metaclass])
                           '(['interface id wrapper descriptor base methods])
                           '([(and kind
                                   (? (cut memq <> '(union nullable values))))
                              .
                              members])
                           '(['predicate klass])
                           '(['instance-predicate klass])
                           '(['interface-satisfiability-predicate klass])
                           '(['accessor klass slot checked?])
                           '(['mutator klass slot checked? contract?])
                           '(decl)))
                  '#!void)))
          (let ((_%$%K290005290524%_
                 (lambda (_%args290516%_ _%runtime290517%_ _%name290518%_)
                   (gxc#admit-type-operation-rules!
                    _%name290518%_
                    _%meta289904%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where289903%_
                    (cons 'application
                          (cons _%name290518%_
                                (cons (gxc#optimizer-meta-type-expression
                                       _%where289903%_
                                       _%runtime290517%_)
                                      (map (lambda (_%$%g290519290521%_)
                                             (gxc#optimizer-meta-type-expression
                                              _%where289903%_
                                              _%$%g290519290521%_))
                                           _%args290516%_)))))))
                (_%$%K290002290505%_
                 (lambda ()
                   (let* ((_%parameters290414%_
                           (##structure-ref
                            (let ()
                              (declare (not safe))
                              (gxc#current-compile-optimizer-info))
                            '6
                            gxc#optimizer-info::t
                            '#f))
                          (_%$e290453%_
                           (let* ((_%h290427%_ _%parameters290414%_)
                                  (_%key290430%_ _%meta289904%_)
                                  (_%key290451%_
                                   (let ((_%owner290443%_ _%h290427%_)
                                         (_%candidate290445%_ _%key290430%_))
                                     _%candidate290445%_)))
                             (##fast-call
                              __hash-get
                              _%h290427%_
                              _%key290451%_))))
                     (if _%$e290453%_
                         _%$e290453%_
                         (let ((_%type290456%_
                                (##structure
                                 gxc#!parameter::t
                                 (##gensym 'parameter))))
                           (let* ((_%h290465%_ _%parameters290414%_)
                                  (_%key290468%_ _%meta289904%_)
                                  (_%value290471%_ _%type290456%_)
                                  (_%key290493%_
                                   (let ((_%owner290485%_ _%h290465%_)
                                         (_%candidate290487%_ _%key290468%_))
                                     _%candidate290487%_))
                                  (_%value290503%_
                                   (let ((_%owner290495%_ _%h290465%_)
                                         (_%candidate290497%_ _%value290471%_))
                                     _%candidate290497%_)))
                             (##fast-call
                              __hash-put!
                              _%h290465%_
                              _%key290493%_
                              _%value290503%_))
                           _%type290456%_)))))
                (_%$%K289995290387%_
                 (lambda (_%signature290384%_ _%parameters290385%_)
                   (gxc#read-quantified-type
                    _%where289903%_
                    (gxc#quantified-signature-expression
                     _%where289903%_
                     _%parameters290385%_
                     _%signature290384%_
                     '()))))
                (_%$%K289974290309%_
                 (lambda (_%metaclass290298%_
                          _%system?290299%_
                          _%final?290300%_
                          _%struct?290301%_
                          _%constructor290302%_
                          _%slots290303%_
                          _%supers290304%_
                          _%descriptor290305%_
                          _%id290306%_)
                   (let ((__tmp299233
                          (lambda ()
                            (let ((__obj299063
                                   (##structure
                                    gxc#!class::t
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f)))
                              (gxc#!class:::init!__0
                               __obj299063
                               _%id290306%_
                               (map _%super-descriptor289906%_
                                    _%supers290304%_)
                               _%slots290303%_
                               _%constructor290302%_
                               _%struct?290301%_
                               _%final?290300%_
                               _%system?290299%_
                               (if _%metaclass290298%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%metaclass290298%_))
                                   '#f))
                              __obj299063))))
                     (declare (not safe))
                     (_%intern-class289907%_
                      _%id290306%_
                      _%descriptor290305%_
                      __tmp299233))))
                (_%$%K289961290251%_
                 (lambda (_%methods290228%_
                          _%base290229%_
                          _%descriptor290230%_
                          _%wrapper290231%_
                          _%id290232%_)
                   (let ((_%name290234%_
                          (let ()
                            (##fast-call
                             gxc#identifier-symbol
                             _%descriptor290230%_))))
                     (if (##structure-instance-of?
                          (gxc#optimizer-lookup-type _%name290234%_)
                          'gxc#!interface::t)
                         '#!void
                         (gxc#optimizer-declare-type!__0
                          _%name290234%_
                          (##structure
                           gxc#!interface::t
                           (let ()
                             (##fast-call
                              gxc#identifier-symbol
                              _%wrapper290231%_))
                           _%methods290228%_)))
                     (let ((_%klass290237%_
                            (let ((__tmp299234
                                   (lambda ()
                                     (let ((__obj299064
                                            (##structure
                                             gxc#!class::t
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f
                                             '#f)))
                                       (gxc#!class:::init!__0
                                        __obj299064
                                        _%id290232%_
                                        (cons (let ()
                                                (##fast-call
                                                 gxc#identifier-symbol
                                                 _%base290229%_))
                                              '())
                                        _%methods290228%_
                                        '#f
                                        '#t
                                        '#t
                                        '#f
                                        '#f)
                                       __obj299064))))
                              (declare (not safe))
                              (_%intern-class289907%_
                               _%id290232%_
                               _%wrapper290231%_
                               __tmp299234))))
                       (let ((_%binding290239%_
                              (let ()
                                (##fast-call
                                 gxc#compile-resolve-identifier
                                 _%descriptor290230%_))))
                         (if (and (##structure-instance-of?
                                   _%binding290239%_
                                   'gx#module-binding::t)
                                  (not (##unchecked-structure-ref
                                        _%binding290239%_
                                        '7
                                        '#f
                                        '#f)))
                             (##structure-set!
                              _%klass290237%_
                              _%name290234%_
                              '13
                              gxc#!class::t
                              '#f)
                             '#!void))
                       _%klass290237%_))))
                (_%$%K289958290208%_
                 (lambda (_%members290201%_ _%kind290202%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where289903%_
                    (cons _%kind290202%_
                          (map (lambda (_%$%g290203290205%_)
                                 (gxc#optimizer-meta-type-expression
                                  _%where289903%_
                                  _%$%g290203290205%_))
                               _%members290201%_)))))
                (_%$%K289953290182%_
                 (lambda (_%klass290180%_)
                   (let ((__obj299065 (##structure gxc#!predicate::t '#f '#f)))
                     (gxc#!predicate:::init!
                      __obj299065
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where289903%_
                        _%klass290180%_)))
                     __obj299065)))
                (_%$%K289948290161%_
                 (lambda (_%klass290159%_)
                   (let ((__obj299066
                          (##structure gxc#!instance-predicate::t '#f '#f)))
                     (gxc#!instance-predicate:::init!
                      __obj299066
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where289903%_
                        _%klass290159%_)))
                     __obj299066)))
                (_%$%K289943290140%_
                 (lambda (_%klass290138%_)
                   (let ((__obj299067
                          (##structure
                           gxc#!interface-satisfiability-predicate::t
                           '#f
                           '#f)))
                     (gxc#!interface-satisfiability-predicate:::init!
                      __obj299067
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where289903%_
                        _%klass290138%_)))
                     __obj299067)))
                (_%$%K289934290105%_
                 (lambda (_%checked?290079%_ _%slot290080%_ _%klass290081%_)
                   (let ((_%accessor290083%_
                          (let ((__obj299068
                                 (##structure
                                  gxc#!accessor::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gxc#!accessor:::init!
                             __obj299068
                             (gxc#optimizer-lookup-class-name
                              (gxc#optimizer-admit-type
                               _%where289903%_
                               _%klass290081%_))
                             _%slot290080%_
                             _%checked?290079%_)
                            __obj299068)))
                     (let ((_%$%results290093290095%_
                            (let ()
                              (##fast-call
                               method-ref
                               _%meta289904%_
                               ':declared-results))))
                       (if _%$%results290093290095%_
                           (let* ((_%results290097%_ _%$%results290093290095%_)
                                  (_%$%types290098290100%_
                                   (let ()
                                     (declare (not safe))
                                     (_%results290097%_ _%meta289904%_))))
                             (if _%$%types290098290100%_
                                 (let ((_%types290102%_
                                        _%$%types290098290100%_))
                                   (##direct-structure-set!
                                    (##unchecked-structure-ref
                                     _%accessor290083%_
                                     '2
                                     '#f
                                     '#f)
                                    (gxc#optimizer-meta-type-expression
                                     _%where289903%_
                                     (car _%types290102%_))
                                    '1
                                    gxc#!signature::t
                                    '#f))
                                 '#f))
                           '#f))
                     _%accessor290083%_)))
                (_%$%K289923290039%_
                 (lambda (_%contract?290032%_
                          _%checked?290033%_
                          _%slot290034%_
                          _%klass290035%_)
                   (let ((_%name290037%_
                          (gxc#optimizer-lookup-class-name
                           (gxc#optimizer-admit-type
                            _%where289903%_
                            _%klass290035%_))))
                     (if _%contract?290032%_
                         (let ((__obj299071
                                (##structure
                                 gxc#!lambda::t
                                 '#f
                                 '#f
                                 '#f
                                 '#f
                                 '#f
                                 '#f)))
                           (gxc#!lambda:::init!__%
                            '#f
                            (let ((__obj299070
                                   (##structure
                                    gxc#!signature::t
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f)))
                              (##unchecked-structure-set!
                               __obj299070
                               'void::t
                               '1
                               '#f
                               '#f)
                              (##unchecked-structure-set!
                               __obj299070
                               (cons _%name290037%_ (cons 't::t '()))
                               '3
                               '#f
                               '#f)
                              __obj299070)
                            __obj299071
                            '2
                            '#f)
                           __obj299071)
                         (let ((__obj299069
                                (##structure gxc#!mutator::t '#f '#f '#f '#f)))
                           (gxc#!mutator:::init!
                            __obj299069
                            _%name290037%_
                            _%slot290034%_
                            _%checked?290033%_)
                           __obj299069)))))
                (_%$%K289922290023%_
                 (lambda (_%decl290021%_)
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Unsupported type declaration"
                      _%where289903%_
                      _%decl290021%_)))))
            (if (pair? _%$%g289908290013%_)
                (let ((_%$%tl290007290529%_ (##cdr _%$%g289908290013%_))
                      (_%$%hd290006290527%_ (##car _%$%g289908290013%_)))
                  (if (##eq? _%$%hd290006290527%_ 'application)
                      (if (pair? _%$%tl290007290529%_)
                          (let ((_%$%tl290009290534%_
                                 (##cdr _%$%tl290007290529%_))
                                (_%$%hd290008290532%_
                                 (##car _%$%tl290007290529%_)))
                            (if (pair? _%$%tl290009290534%_)
                                (let ((_%$%tl290011290541%_
                                       (##cdr _%$%tl290009290534%_))
                                      (_%$%hd290010290539%_
                                       (##car _%$%tl290009290534%_)))
                                  (let ((_%name290537%_ _%$%hd290008290532%_)
                                        (_%runtime290544%_
                                         _%$%hd290010290539%_)
                                        (_%args290546%_ _%$%tl290011290541%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K290005290524%_
                                       _%args290546%_
                                       _%runtime290544%_
                                       _%name290537%_))))
                                (if (memq _%$%hd290006290527%_
                                          '(union nullable values))
                                    (let ((_%kind290216%_ _%$%hd290006290527%_)
                                          (_%members290222%_
                                           _%$%tl290007290529%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K289958290208%_
                                         _%members290222%_
                                         _%kind290216%_)))
                                    (let ((_%decl290026%_ _%$%g289908290013%_))
                                      (declare (not safe))
                                      (_%$%K289922290023%_ _%decl290026%_)))))
                          (if (memq _%$%hd290006290527%_
                                    '(union nullable values))
                              (let ((_%kind290216%_ _%$%hd290006290527%_)
                                    (_%members290222%_ _%$%tl290007290529%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K289958290208%_
                                   _%members290222%_
                                   _%kind290216%_)))
                              (let ((_%decl290026%_ _%$%g289908290013%_))
                                (declare (not safe))
                                (_%$%K289922290023%_ _%decl290026%_))))
                      (if (##eq? _%$%hd290006290527%_ 'rigid)
                          (if (null? _%$%tl290007290529%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K290002290505%_))
                              (if (memq _%$%hd290006290527%_
                                        '(union nullable values))
                                  (let ((_%kind290216%_ _%$%hd290006290527%_)
                                        (_%members290222%_
                                         _%$%tl290007290529%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289958290208%_
                                       _%members290222%_
                                       _%kind290216%_)))
                                  (let ((_%decl290026%_ _%$%g289908290013%_))
                                    (declare (not safe))
                                    (_%$%K289922290023%_ _%decl290026%_))))
                          (if (##eq? _%$%hd290006290527%_ 'forall)
                              (if (pair? _%$%tl290007290529%_)
                                  (let ((_%$%tl289999290397%_
                                         (##cdr _%$%tl290007290529%_))
                                        (_%$%hd289998290395%_
                                         (##car _%$%tl290007290529%_)))
                                    (if (pair? _%$%tl289999290397%_)
                                        (let ((_%$%tl290001290404%_
                                               (##cdr _%$%tl289999290397%_))
                                              (_%$%hd290000290402%_
                                               (##car _%$%tl289999290397%_)))
                                          (if (null? _%$%tl290001290404%_)
                                              (let ((_%parameters290400%_
                                                     _%$%hd289998290395%_)
                                                    (_%signature290407%_
                                                     _%$%hd290000290402%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K289995290387%_
                                                   _%signature290407%_
                                                   _%parameters290400%_)))
                                              (if (memq _%$%hd290006290527%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind290216%_
                                                         _%$%hd290006290527%_)
                                                        (_%members290222%_
                                                         _%$%tl290007290529%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K289958290208%_
                                                       _%members290222%_
                                                       _%kind290216%_)))
                                                  (let ((_%decl290026%_
                                                         _%$%g289908290013%_))
                                                    (declare (not safe))
                                                    (_%$%K289922290023%_
                                                     _%decl290026%_)))))
                                        (if (memq _%$%hd290006290527%_
                                                  '(union nullable values))
                                            (let ((_%kind290216%_
                                                   _%$%hd290006290527%_)
                                                  (_%members290222%_
                                                   _%$%tl290007290529%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K289958290208%_
                                                 _%members290222%_
                                                 _%kind290216%_)))
                                            (let ((_%decl290026%_
                                                   _%$%g289908290013%_))
                                              (declare (not safe))
                                              (_%$%K289922290023%_
                                               _%decl290026%_)))))
                                  (if (memq _%$%hd290006290527%_
                                            '(union nullable values))
                                      (let ((_%kind290216%_
                                             _%$%hd290006290527%_)
                                            (_%members290222%_
                                             _%$%tl290007290529%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K289958290208%_
                                           _%members290222%_
                                           _%kind290216%_)))
                                      (let ((_%decl290026%_
                                             _%$%g289908290013%_))
                                        (declare (not safe))
                                        (_%$%K289922290023%_ _%decl290026%_))))
                              (if (##eq? _%$%hd290006290527%_ 'class)
                                  (if (pair? _%$%tl290007290529%_)
                                      (let ((_%$%tl289978290319%_
                                             (##cdr _%$%tl290007290529%_))
                                            (_%$%hd289977290317%_
                                             (##car _%$%tl290007290529%_)))
                                        (if (pair? _%$%tl289978290319%_)
                                            (let ((_%$%tl289980290326%_
                                                   (##cdr _%$%tl289978290319%_))
                                                  (_%$%hd289979290324%_
                                                   (##car _%$%tl289978290319%_)))
                                              (if (pair? _%$%tl289980290326%_)
                                                  (let ((_%$%tl289982290333%_
                                                         (##cdr _%$%tl289980290326%_))
                                                        (_%$%hd289981290331%_
                                                         (##car _%$%tl289980290326%_)))
                                                    (if (pair? _%$%tl289982290333%_)
                                                        (let ((_%$%tl289984290340%_
                                                               (##cdr _%$%tl289982290333%_))
                                                              (_%$%hd289983290338%_
                                                               (##car _%$%tl289982290333%_)))
                                                          (if (pair? _%$%tl289984290340%_)
                                                              (let ((_%$%tl289986290347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl289984290340%_))
                            (_%$%hd289985290345%_
                             (##car _%$%tl289984290340%_)))
                        (if (pair? _%$%tl289986290347%_)
                            (let ((_%$%tl289988290354%_
                                   (##cdr _%$%tl289986290347%_))
                                  (_%$%hd289987290352%_
                                   (##car _%$%tl289986290347%_)))
                              (if (pair? _%$%tl289988290354%_)
                                  (let ((_%$%tl289990290361%_
                                         (##cdr _%$%tl289988290354%_))
                                        (_%$%hd289989290359%_
                                         (##car _%$%tl289988290354%_)))
                                    (if (pair? _%$%tl289990290361%_)
                                        (let ((_%$%tl289992290368%_
                                               (##cdr _%$%tl289990290361%_))
                                              (_%$%hd289991290366%_
                                               (##car _%$%tl289990290361%_)))
                                          (if (pair? _%$%tl289992290368%_)
                                              (let ((_%$%tl289994290375%_
                                                     (##cdr _%$%tl289992290368%_))
                                                    (_%$%hd289993290373%_
                                                     (##car _%$%tl289992290368%_)))
                                                (if (null? _%$%tl289994290375%_)
                                                    (let ((_%id290322%_
                                                           _%$%hd289977290317%_)
                                                          (_%descriptor290329%_
                                                           _%$%hd289979290324%_)
                                                          (_%supers290336%_
                                                           _%$%hd289981290331%_)
                                                          (_%slots290343%_
                                                           _%$%hd289983290338%_)
                                                          (_%constructor290350%_
                                                           _%$%hd289985290345%_)
                                                          (_%struct?290357%_
                                                           _%$%hd289987290352%_)
                                                          (_%final?290364%_
                                                           _%$%hd289989290359%_)
                                                          (_%system?290371%_
                                                           _%$%hd289991290366%_)
                                                          (_%metaclass290378%_
                                                           _%$%hd289993290373%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K289974290309%_
                                                         _%metaclass290378%_
                                                         _%system?290371%_
                                                         _%final?290364%_
                                                         _%struct?290357%_
                                                         _%constructor290350%_
                                                         _%slots290343%_
                                                         _%supers290336%_
                                                         _%descriptor290329%_
                                                         _%id290322%_)))
                                                    (if (memq _%$%hd290006290527%_
                                                              '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              values))
                (let ((_%kind290216%_ _%$%hd290006290527%_)
                      (_%members290222%_ _%$%tl290007290529%_))
                  (let ()
                    (declare (not safe))
                    (_%$%K289958290208%_ _%members290222%_ _%kind290216%_)))
                (let ((_%decl290026%_ _%$%g289908290013%_))
                  (declare (not safe))
                  (_%$%K289922290023%_ _%decl290026%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (memq _%$%hd290006290527%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind290216%_
                                                         _%$%hd290006290527%_)
                                                        (_%members290222%_
                                                         _%$%tl290007290529%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K289958290208%_
                                                       _%members290222%_
                                                       _%kind290216%_)))
                                                  (let ((_%decl290026%_
                                                         _%$%g289908290013%_))
                                                    (declare (not safe))
                                                    (_%$%K289922290023%_
                                                     _%decl290026%_)))))
                                        (if (memq _%$%hd290006290527%_
                                                  '(union nullable values))
                                            (let ((_%kind290216%_
                                                   _%$%hd290006290527%_)
                                                  (_%members290222%_
                                                   _%$%tl290007290529%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K289958290208%_
                                                 _%members290222%_
                                                 _%kind290216%_)))
                                            (let ((_%decl290026%_
                                                   _%$%g289908290013%_))
                                              (declare (not safe))
                                              (_%$%K289922290023%_
                                               _%decl290026%_)))))
                                  (if (memq _%$%hd290006290527%_
                                            '(union nullable values))
                                      (let ((_%kind290216%_
                                             _%$%hd290006290527%_)
                                            (_%members290222%_
                                             _%$%tl290007290529%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K289958290208%_
                                           _%members290222%_
                                           _%kind290216%_)))
                                      (let ((_%decl290026%_
                                             _%$%g289908290013%_))
                                        (declare (not safe))
                                        (_%$%K289922290023%_
                                         _%decl290026%_)))))
                            (if (memq _%$%hd290006290527%_
                                      '(union nullable values))
                                (let ((_%kind290216%_ _%$%hd290006290527%_)
                                      (_%members290222%_ _%$%tl290007290529%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K289958290208%_
                                     _%members290222%_
                                     _%kind290216%_)))
                                (let ((_%decl290026%_ _%$%g289908290013%_))
                                  (declare (not safe))
                                  (_%$%K289922290023%_ _%decl290026%_)))))
                      (if (memq _%$%hd290006290527%_ '(union nullable values))
                          (let ((_%kind290216%_ _%$%hd290006290527%_)
                                (_%members290222%_ _%$%tl290007290529%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K289958290208%_
                               _%members290222%_
                               _%kind290216%_)))
                          (let ((_%decl290026%_ _%$%g289908290013%_))
                            (declare (not safe))
                            (_%$%K289922290023%_ _%decl290026%_)))))
                (if (memq _%$%hd290006290527%_ '(union nullable values))
                    (let ((_%kind290216%_ _%$%hd290006290527%_)
                          (_%members290222%_ _%$%tl290007290529%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K289958290208%_
                         _%members290222%_
                         _%kind290216%_)))
                    (let ((_%decl290026%_ _%$%g289908290013%_))
                      (declare (not safe))
                      (_%$%K289922290023%_ _%decl290026%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd290006290527%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%kind290216%_ _%$%hd290006290527%_)
                    (_%members290222%_ _%$%tl290007290529%_))
                (let ()
                  (declare (not safe))
                  (_%$%K289958290208%_ _%members290222%_ _%kind290216%_)))
              (let ((_%decl290026%_ _%$%g289908290013%_))
                (declare (not safe))
                (_%$%K289922290023%_ _%decl290026%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (memq _%$%hd290006290527%_
                                                      '(union nullable values))
                                                (let ((_%kind290216%_
                                                       _%$%hd290006290527%_)
                                                      (_%members290222%_
                                                       _%$%tl290007290529%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K289958290208%_
                                                     _%members290222%_
                                                     _%kind290216%_)))
                                                (let ((_%decl290026%_
                                                       _%$%g289908290013%_))
                                                  (declare (not safe))
                                                  (_%$%K289922290023%_
                                                   _%decl290026%_)))))
                                      (if (memq _%$%hd290006290527%_
                                                '(union nullable values))
                                          (let ((_%kind290216%_
                                                 _%$%hd290006290527%_)
                                                (_%members290222%_
                                                 _%$%tl290007290529%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K289958290208%_
                                               _%members290222%_
                                               _%kind290216%_)))
                                          (let ((_%decl290026%_
                                                 _%$%g289908290013%_))
                                            (declare (not safe))
                                            (_%$%K289922290023%_
                                             _%decl290026%_))))
                                  (if (##eq? _%$%hd290006290527%_ 'interface)
                                      (if (pair? _%$%tl290007290529%_)
                                          (let ((_%$%tl289965290261%_
                                                 (##cdr _%$%tl290007290529%_))
                                                (_%$%hd289964290259%_
                                                 (##car _%$%tl290007290529%_)))
                                            (if (pair? _%$%tl289965290261%_)
                                                (let ((_%$%tl289967290268%_
                                                       (##cdr _%$%tl289965290261%_))
                                                      (_%$%hd289966290266%_
                                                       (##car _%$%tl289965290261%_)))
                                                  (if (pair? _%$%tl289967290268%_)
                                                      (let ((_%$%tl289969290275%_
                                                             (##cdr _%$%tl289967290268%_))
                                                            (_%$%hd289968290273%_
                                                             (##car _%$%tl289967290268%_)))
                                                        (if (pair? _%$%tl289969290275%_)
                                                            (let ((_%$%tl289971290282%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl289969290275%_))
                          (_%$%hd289970290280%_ (##car _%$%tl289969290275%_)))
                      (if (pair? _%$%tl289971290282%_)
                          (let ((_%$%tl289973290289%_
                                 (##cdr _%$%tl289971290282%_))
                                (_%$%hd289972290287%_
                                 (##car _%$%tl289971290282%_)))
                            (if (null? _%$%tl289973290289%_)
                                (let ((_%id290264%_ _%$%hd289964290259%_)
                                      (_%wrapper290271%_ _%$%hd289966290266%_)
                                      (_%descriptor290278%_
                                       _%$%hd289968290273%_)
                                      (_%base290285%_ _%$%hd289970290280%_)
                                      (_%methods290292%_ _%$%hd289972290287%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K289961290251%_
                                     _%methods290292%_
                                     _%base290285%_
                                     _%descriptor290278%_
                                     _%wrapper290271%_
                                     _%id290264%_)))
                                (if (memq _%$%hd290006290527%_
                                          '(union nullable values))
                                    (let ((_%kind290216%_ _%$%hd290006290527%_)
                                          (_%members290222%_
                                           _%$%tl290007290529%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K289958290208%_
                                         _%members290222%_
                                         _%kind290216%_)))
                                    (let ((_%decl290026%_ _%$%g289908290013%_))
                                      (declare (not safe))
                                      (_%$%K289922290023%_ _%decl290026%_)))))
                          (if (memq _%$%hd290006290527%_
                                    '(union nullable values))
                              (let ((_%kind290216%_ _%$%hd290006290527%_)
                                    (_%members290222%_ _%$%tl290007290529%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K289958290208%_
                                   _%members290222%_
                                   _%kind290216%_)))
                              (let ((_%decl290026%_ _%$%g289908290013%_))
                                (declare (not safe))
                                (_%$%K289922290023%_ _%decl290026%_)))))
                    (if (memq _%$%hd290006290527%_ '(union nullable values))
                        (let ((_%kind290216%_ _%$%hd290006290527%_)
                              (_%members290222%_ _%$%tl290007290529%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K289958290208%_
                             _%members290222%_
                             _%kind290216%_)))
                        (let ((_%decl290026%_ _%$%g289908290013%_))
                          (declare (not safe))
                          (_%$%K289922290023%_ _%decl290026%_)))))
              (if (memq _%$%hd290006290527%_ '(union nullable values))
                  (let ((_%kind290216%_ _%$%hd290006290527%_)
                        (_%members290222%_ _%$%tl290007290529%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K289958290208%_ _%members290222%_ _%kind290216%_)))
                  (let ((_%decl290026%_ _%$%g289908290013%_))
                    (declare (not safe))
                    (_%$%K289922290023%_ _%decl290026%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (memq _%$%hd290006290527%_
                                                          '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          values))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%kind290216%_
                                                           _%$%hd290006290527%_)
                                                          (_%members290222%_
                                                           _%$%tl290007290529%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K289958290208%_
                                                         _%members290222%_
                                                         _%kind290216%_)))
                                                    (let ((_%decl290026%_
                                                           _%$%g289908290013%_))
                                                      (declare (not safe))
                                                      (_%$%K289922290023%_
                                                       _%decl290026%_)))))
                                          (if (memq _%$%hd290006290527%_
                                                    '(union nullable values))
                                              (let ((_%kind290216%_
                                                     _%$%hd290006290527%_)
                                                    (_%members290222%_
                                                     _%$%tl290007290529%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K289958290208%_
                                                   _%members290222%_
                                                   _%kind290216%_)))
                                              (let ((_%decl290026%_
                                                     _%$%g289908290013%_))
                                                (declare (not safe))
                                                (_%$%K289922290023%_
                                                 _%decl290026%_))))
                                      (if (memq _%$%hd290006290527%_
                                                '(union nullable values))
                                          (let ((_%kind290216%_
                                                 _%$%hd290006290527%_)
                                                (_%members290222%_
                                                 _%$%tl290007290529%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K289958290208%_
                                               _%members290222%_
                                               _%kind290216%_)))
                                          (if (##eq? _%$%hd290006290527%_
                                                     'predicate)
                                              (if (pair? _%$%tl290007290529%_)
                                                  (let ((_%$%tl289957290192%_
                                                         (##cdr _%$%tl290007290529%_))
                                                        (_%$%hd289956290190%_
                                                         (##car _%$%tl290007290529%_)))
                                                    (if (null? _%$%tl289957290192%_)
                                                        (let ((_%klass290195%_
                                                               _%$%hd289956290190%_))
                                                          (declare (not safe))
                                                          (_%$%K289953290182%_
                                                           _%klass290195%_))
                                                        (let ((_%decl290026%_
                                                               _%$%g289908290013%_))
                                                          (declare (not safe))
                                                          (_%$%K289922290023%_
                                                           _%decl290026%_))))
                                                  (let ((_%decl290026%_
                                                         _%$%g289908290013%_))
                                                    (declare (not safe))
                                                    (_%$%K289922290023%_
                                                     _%decl290026%_)))
                                              (if (##eq? _%$%hd290006290527%_
                                                         'instance-predicate)
                                                  (if (pair? _%$%tl290007290529%_)
                                                      (let ((_%$%tl289952290171%_
                                                             (##cdr _%$%tl290007290529%_))
                                                            (_%$%hd289951290169%_
                                                             (##car _%$%tl290007290529%_)))
                                                        (if (null? _%$%tl289952290171%_)
                                                            (let ((_%klass290174%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd289951290169%_))
                      (declare (not safe))
                      (_%$%K289948290161%_ _%klass290174%_))
                    (let ((_%decl290026%_ _%$%g289908290013%_))
                      (declare (not safe))
                      (_%$%K289922290023%_ _%decl290026%_))))
              (let ((_%decl290026%_ _%$%g289908290013%_))
                (declare (not safe))
                (_%$%K289922290023%_ _%decl290026%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##eq? _%$%hd290006290527%_
                                                             'interface-satisfiability-predicate)
                                                      (if (pair? _%$%tl290007290529%_)
                                                          (let ((_%$%tl289947290150%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl290007290529%_))
                        (_%$%hd289946290148%_ (##car _%$%tl290007290529%_)))
                    (if (null? _%$%tl289947290150%_)
                        (let ((_%klass290153%_ _%$%hd289946290148%_))
                          (declare (not safe))
                          (_%$%K289943290140%_ _%klass290153%_))
                        (let ((_%decl290026%_ _%$%g289908290013%_))
                          (declare (not safe))
                          (_%$%K289922290023%_ _%decl290026%_))))
                  (let ((_%decl290026%_ _%$%g289908290013%_))
                    (declare (not safe))
                    (_%$%K289922290023%_ _%decl290026%_)))
              (if (##eq? _%$%hd290006290527%_ 'accessor)
                  (if (pair? _%$%tl290007290529%_)
                      (let ((_%$%tl289938290115%_ (##cdr _%$%tl290007290529%_))
                            (_%$%hd289937290113%_
                             (##car _%$%tl290007290529%_)))
                        (if (pair? _%$%tl289938290115%_)
                            (let ((_%$%tl289940290122%_
                                   (##cdr _%$%tl289938290115%_))
                                  (_%$%hd289939290120%_
                                   (##car _%$%tl289938290115%_)))
                              (if (pair? _%$%tl289940290122%_)
                                  (let ((_%$%tl289942290129%_
                                         (##cdr _%$%tl289940290122%_))
                                        (_%$%hd289941290127%_
                                         (##car _%$%tl289940290122%_)))
                                    (if (null? _%$%tl289942290129%_)
                                        (let ((_%klass290118%_
                                               _%$%hd289937290113%_)
                                              (_%slot290125%_
                                               _%$%hd289939290120%_)
                                              (_%checked?290132%_
                                               _%$%hd289941290127%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K289934290105%_
                                             _%checked?290132%_
                                             _%slot290125%_
                                             _%klass290118%_)))
                                        (let ((_%decl290026%_
                                               _%$%g289908290013%_))
                                          (declare (not safe))
                                          (_%$%K289922290023%_
                                           _%decl290026%_))))
                                  (let ((_%decl290026%_ _%$%g289908290013%_))
                                    (declare (not safe))
                                    (_%$%K289922290023%_ _%decl290026%_))))
                            (let ((_%decl290026%_ _%$%g289908290013%_))
                              (declare (not safe))
                              (_%$%K289922290023%_ _%decl290026%_))))
                      (let ((_%decl290026%_ _%$%g289908290013%_))
                        (declare (not safe))
                        (_%$%K289922290023%_ _%decl290026%_)))
                  (if (##eq? _%$%hd290006290527%_ 'mutator)
                      (if (pair? _%$%tl290007290529%_)
                          (let ((_%$%tl289927290049%_
                                 (##cdr _%$%tl290007290529%_))
                                (_%$%hd289926290047%_
                                 (##car _%$%tl290007290529%_)))
                            (if (pair? _%$%tl289927290049%_)
                                (let ((_%$%tl289929290056%_
                                       (##cdr _%$%tl289927290049%_))
                                      (_%$%hd289928290054%_
                                       (##car _%$%tl289927290049%_)))
                                  (if (pair? _%$%tl289929290056%_)
                                      (let ((_%$%tl289931290063%_
                                             (##cdr _%$%tl289929290056%_))
                                            (_%$%hd289930290061%_
                                             (##car _%$%tl289929290056%_)))
                                        (if (pair? _%$%tl289931290063%_)
                                            (let ((_%$%tl289933290070%_
                                                   (##cdr _%$%tl289931290063%_))
                                                  (_%$%hd289932290068%_
                                                   (##car _%$%tl289931290063%_)))
                                              (if (null? _%$%tl289933290070%_)
                                                  (let ((_%klass290052%_
                                                         _%$%hd289926290047%_)
                                                        (_%slot290059%_
                                                         _%$%hd289928290054%_)
                                                        (_%checked?290066%_
                                                         _%$%hd289930290061%_)
                                                        (_%contract?290073%_
                                                         _%$%hd289932290068%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K289923290039%_
                                                       _%contract?290073%_
                                                       _%checked?290066%_
                                                       _%slot290059%_
                                                       _%klass290052%_)))
                                                  (let ((_%decl290026%_
                                                         _%$%g289908290013%_))
                                                    (declare (not safe))
                                                    (_%$%K289922290023%_
                                                     _%decl290026%_))))
                                            (let ((_%decl290026%_
                                                   _%$%g289908290013%_))
                                              (declare (not safe))
                                              (_%$%K289922290023%_
                                               _%decl290026%_))))
                                      (let ((_%decl290026%_
                                             _%$%g289908290013%_))
                                        (declare (not safe))
                                        (_%$%K289922290023%_ _%decl290026%_))))
                                (let ((_%decl290026%_ _%$%g289908290013%_))
                                  (declare (not safe))
                                  (_%$%K289922290023%_ _%decl290026%_))))
                          (let ((_%decl290026%_ _%$%g289908290013%_))
                            (declare (not safe))
                            (_%$%K289922290023%_ _%decl290026%_)))
                      (let ((_%decl290026%_ _%$%g289908290013%_))
                        (declare (not safe))
                        (_%$%K289922290023%_ _%decl290026%_))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (let ((_%decl290026%_ _%$%g289908290013%_))
                  (declare (not safe))
                  (_%$%K289922290023%_ _%decl290026%_))))))))
  (define gxc#application-type
    (lambda (_%name289899%_ _%runtime289900%_ _%args289901%_)
      (if (and (pair? _%name289899%_)
               (eq? (##car _%name289899%_) 'flatten)
               (##structure-instance-of?
                (car _%args289901%_)
                'gxc#!application::t)
               (equal? _%name289899%_
                       (##structure-ref
                        (car _%args289901%_)
                        '2
                        gxc#!application::t
                        '#f)))
          (car _%args289901%_)
          (##structure
           gxc#!application::t
           'application
           _%name289899%_
           _%runtime289900%_
           _%args289901%_))))
  (define gxc#optimizer-resolve-type-expression
    (lambda (_%where289594%_ _%expr289595%_)
      (let* ((_%$%expr289596289650%_ _%expr289595%_)
             (_%$%else289609289658%_
              (lambda ()
                (gxc#optimizer-resolve-class _%where289594%_ _%expr289595%_))))
        (let ((_%$%K289642289875%_
               (lambda (_%args289867%_ _%runtime289868%_ _%name289869%_)
                 (gxc#application-type
                  _%name289869%_
                  (gxc#optimizer-resolve-type-expression
                   _%where289594%_
                   _%runtime289868%_)
                  (map (lambda (_%$%g289870289872%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where289594%_
                          _%$%g289870289872%_))
                       _%args289867%_))))
              (_%$%K289639289858%_
               (lambda ()
                 (gxc#read-quantified-type _%where289594%_ _%expr289595%_)))
              (_%$%K289638289850%_ (lambda () _%expr289595%_))
              (_%$%K289637289842%_ (lambda () _%expr289595%_))
              (_%$%K289634289823%_
               (lambda (_%arms289773%_ _%tag289774%_)
                 (let* ((_%id289776%_ 'procedure)
                        (_%signature289779%_ '#f)
                        (_%arms289786%_
                         (map (lambda (_%$%g289781289783%_)
                                (let ((_g299072_ gxc#make-!fn-arm)
                                      (_g299073_ _%$%g289781289783%_))
                                  (if (list? _g299073_)
                                      (##apply _g299072_ _g299073_)
                                      (apply _g299072_ _g299073_))))
                              _%arms289773%_))
                        (_%verified?289789%_ (eq? _%tag289774%_ 'verified-fn))
                        (_%signature289801%_ _%signature289779%_))
                   (gxc#__make-!fn
                    _%id289776%_
                    _%signature289801%_
                    _%arms289786%_
                    _%verified?289789%_))))
              (_%$%K289631289761%_
               (lambda ()
                 (let ((__obj299074 (##structure gxc#!abort::t '#f)))
                   (gxc#!abort:::init! __obj299074)
                   __obj299074)))
              (_%$%K289628289748%_ (lambda () gxc#unspecified-result))
              (_%$%K289623289732%_ (lambda () '#f))
              (_%$%K289620289717%_
               (lambda (_%components289711%_)
                 (gxc#values-type
                  (map (lambda (_%$%g289712289714%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where289594%_
                          _%$%g289712289714%_))
                       _%components289711%_))))
              (_%$%K289617289697%_
               (lambda (_%members289691%_)
                 (gxc#union-type
                  (map (lambda (_%$%g289692289694%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where289594%_
                          _%$%g289692289694%_))
                       _%members289691%_))))
              (_%$%K289612289672%_
               (lambda (_%base289670%_)
                 (gxc#nullable-type
                  (gxc#optimizer-resolve-type-expression
                   _%where289594%_
                   _%base289670%_))))
              (_%$%K289611289663%_ (lambda () '#f)))
          (let* ((_%$%try-match289608289666%_
                  (lambda ()
                    (if (##eq? _%$%expr289596289650%_ '#f)
                        (let () (declare (not safe)) (_%$%K289611289663%_))
                        (let ()
                          (declare (not safe))
                          (_%$%else289609289658%_)))))
                 (_%__match298847298848%_
                  (lambda (_%$%hd289635289826%_ _%$%tl289636289828%_)
                    (if (##eq? _%$%hd289635289826%_ 'verified-fn)
                        (let ((_%tag289831%_ _%$%hd289635289826%_)
                              (_%arms289835%_ _%$%tl289636289828%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K289634289823%_
                             _%arms289835%_
                             _%tag289831%_)))
                        (if (##eq? _%$%hd289635289826%_ 'abort)
                            (if (null? _%$%tl289636289828%_)
                                (let ((__obj299075
                                       (##structure gxc#!abort::t '#f)))
                                  (gxc#!abort:::init! __obj299075)
                                  __obj299075)
                                (if (##eq? _%$%expr289596289650%_ '#f)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289611289663%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else289609289658%_))))
                            (if (##eq? _%$%hd289635289826%_ 'unspecified)
                                (if (null? _%$%tl289636289828%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289628289748%_))
                                    (if (##eq? _%$%expr289596289650%_ '#f)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K289611289663%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else289609289658%_))))
                                (if (##eq? _%$%hd289635289826%_ 'soft)
                                    (if (pair? _%$%tl289636289828%_)
                                        (let ((_%$%tl289627289740%_
                                               (##cdr _%$%tl289636289828%_)))
                                          (if (null? _%$%tl289627289740%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K289623289732%_))
                                              (if (##eq? _%$%expr289596289650%_
                                                         '#f)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K289611289663%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else289609289658%_)))))
                                        (if (##eq? _%$%expr289596289650%_ '#f)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K289611289663%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else289609289658%_))))
                                    (if (##eq? _%$%hd289635289826%_ 'values)
                                        (let ((_%components289725%_
                                               _%$%tl289636289828%_))
                                          (declare (not safe))
                                          (_%$%K289620289717%_
                                           _%components289725%_))
                                        (if (##eq? _%$%hd289635289826%_ 'union)
                                            (let ((_%members289705%_
                                                   _%$%tl289636289828%_))
                                              (declare (not safe))
                                              (_%$%K289617289697%_
                                               _%members289705%_))
                                            (if (##eq? _%$%hd289635289826%_
                                                       'nullable)
                                                (if (pair? _%$%tl289636289828%_)
                                                    (let ((_%$%tl289616289682%_
                                                           (##cdr _%$%tl289636289828%_))
                                                          (_%$%hd289615289680%_
                                                           (##car _%$%tl289636289828%_)))
                                                      (if (null? _%$%tl289616289682%_)
                                                          (let ((_%base289685%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd289615289680%_))
                    (declare (not safe))
                    (_%$%K289612289672%_ _%base289685%_))
                  (let () (declare (not safe)) (_%$%try-match289608289666%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%try-match289608289666%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match289608289666%_)))))))))))
                 (_%$%try-match289601289837%_
                  (lambda ()
                    (if (pair? _%$%expr289596289650%_)
                        (let ((_%$%tl289636289828%_
                               (##cdr _%$%expr289596289650%_))
                              (_%$%hd289635289826%_
                               (##car _%$%expr289596289650%_)))
                          (if (##eq? _%$%hd289635289826%_ 'fn)
                              (let ((_%tag289831%_ _%$%hd289635289826%_)
                                    (_%arms289833%_ _%$%tl289636289828%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K289634289823%_
                                   _%arms289833%_
                                   _%tag289831%_)))
                              (_%__match298847298848%_
                               _%$%hd289635289826%_
                               _%$%tl289636289828%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match289608289666%_)))))
                 (_%$%try-match289600289845%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr289596289650%_
                         'gxc#!forall::t)
                        (let () (declare (not safe)) (_%$%K289637289842%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match289601289837%_)))))
                 (_%$%try-match289599289853%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr289596289650%_
                         'gxc#!parameter::t)
                        (let () (declare (not safe)) (_%$%K289638289850%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match289600289845%_)))))
                 (_%__match298833298834%_
                  (lambda (_%$%hd289640289861%_)
                    (if (##eq? _%$%hd289640289861%_ 'parameter)
                        (let () (declare (not safe)) (_%$%K289639289858%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match289599289853%_))))))
            (if (pair? _%$%expr289596289650%_)
                (let ((_%$%tl289644289880%_ (##cdr _%$%expr289596289650%_))
                      (_%$%hd289643289878%_ (##car _%$%expr289596289650%_)))
                  (if (##eq? _%$%hd289643289878%_ 'application)
                      (if (pair? _%$%tl289644289880%_)
                          (let ((_%$%tl289646289885%_
                                 (##cdr _%$%tl289644289880%_))
                                (_%$%hd289645289883%_
                                 (##car _%$%tl289644289880%_)))
                            (if (pair? _%$%tl289646289885%_)
                                (let ((_%$%tl289648289892%_
                                       (##cdr _%$%tl289646289885%_))
                                      (_%$%hd289647289890%_
                                       (##car _%$%tl289646289885%_)))
                                  (let ((_%name289888%_ _%$%hd289645289883%_)
                                        (_%runtime289895%_
                                         _%$%hd289647289890%_)
                                        (_%args289897%_ _%$%tl289648289892%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289642289875%_
                                       _%args289897%_
                                       _%runtime289895%_
                                       _%name289888%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match289600289845%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match289600289845%_)))
                      (if (##eq? _%$%hd289643289878%_ 'forall)
                          (let () (declare (not safe)) (_%$%K289639289858%_))
                          (_%__match298833298834%_ _%$%hd289643289878%_))))
                (let ()
                  (declare (not safe))
                  (_%$%try-match289599289853%_))))))))
  (define gxc#optimizer-type-expression__%
    (lambda (_%type289545%_ _%local?289546%_)
      (if (or (##structure-instance-of? _%type289545%_ 'gxc#!parameter::t)
              (##structure-instance-of? _%type289545%_ 'gxc#!forall::t))
          (gxc#write-quantified-type__% _%type289545%_ _%local?289546%_)
          (if (##structure-instance-of? _%type289545%_ 'gxc#!abort::t)
              '(abort)
              (if (##structure-direct-instance-of?
                   _%type289545%_
                   'gxc#!unspecified::t)
                  '(unspecified)
                  (if (##structure-instance-of?
                       _%type289545%_
                       'gxc#!application::t)
                      (cons 'application
                            (cons (##unchecked-structure-ref
                                   _%type289545%_
                                   '2
                                   '#f
                                   '#f)
                                  (cons (gxc#optimizer-type-expression__%
                                         (##unchecked-structure-ref
                                          _%type289545%_
                                          '3
                                          '#f
                                          '#f)
                                         _%local?289546%_)
                                        (map (lambda (_%$%g289554289556%_)
                                               (gxc#optimizer-type-expression__%
                                                _%$%g289554289556%_
                                                _%local?289546%_))
                                             (##unchecked-structure-ref
                                              _%type289545%_
                                              '4
                                              '#f
                                              '#f)))))
                      (if (##structure-instance-of?
                           _%type289545%_
                           'gxc#!values::t)
                          (cons 'values
                                (map (lambda (_%$%g289559289561%_)
                                       (gxc#optimizer-type-expression__%
                                        _%$%g289559289561%_
                                        _%local?289546%_))
                                     (##unchecked-structure-ref
                                      _%type289545%_
                                      '2
                                      '#f
                                      '#f)))
                          (if (##structure-instance-of?
                               _%type289545%_
                               'gxc#!union::t)
                              (cons 'union
                                    (map (lambda (_%$%g289564289566%_)
                                           (gxc#optimizer-type-expression__%
                                            _%$%g289564289566%_
                                            _%local?289546%_))
                                         (##unchecked-structure-ref
                                          _%type289545%_
                                          '2
                                          '#f
                                          '#f)))
                              (if (##structure-instance-of?
                                   _%type289545%_
                                   'gxc#!nullable::t)
                                  (let ((_%$%base289569289571%_
                                         (gxc#optimizer-type-expression__%
                                          (##unchecked-structure-ref
                                           _%type289545%_
                                           '2
                                           '#f
                                           '#f)
                                          _%local?289546%_)))
                                    (if _%$%base289569289571%_
                                        (let ((_%base289573%_
                                               _%$%base289569289571%_))
                                          (cons 'nullable
                                                (cons _%base289573%_ '())))
                                        '#f))
                                  (if (##structure-instance-of?
                                       _%type289545%_
                                       'gxc#!fn::t)
                                      (cons (if (##unchecked-structure-ref
                                                 _%type289545%_
                                                 '4
                                                 '#f
                                                 '#f)
                                                'verified-fn
                                                'fn)
                                            (map (lambda (_%arm289576%_)
                                                   (gxc#map-fn-type-operands__0
                                                    (lambda (_%$%g289577289579%_)
                                                      (gxc#write-quantified-type__%
                                                       _%$%g289577289579%_
                                                       _%local?289546%_))
                                                    (cdr (let ()
                                                           (##fast-call
                                                            struct->list
                                                            _%arm289576%_)))))
                                                 (##unchecked-structure-ref
                                                  _%type289545%_
                                                  '3
                                                  '#f
                                                  '#f)))
                                      (if (##structure-instance-of?
                                           _%type289545%_
                                           'gxc#!procedure::t)
                                          'procedure::t
                                          (gxc#optimizer-lookup-class-name
                                           _%type289545%_))))))))))))
  (define gxc#optimizer-type-expression__0
    (lambda (_%type289587%_)
      (let ((_%local?289589%_ '#f))
        (gxc#optimizer-type-expression__% _%type289587%_ _%local?289589%_))))
  (define gxc#optimizer-type-expression
    (lambda (_g299235_ #!optional (_g299236_ '#!missing-argument))
      (cond ((##eq? _g299236_ '#!missing-argument)
             (gxc#optimizer-type-expression__0 _g299235_))
            (else (gxc#optimizer-type-expression__% _g299235_ _g299236_)))))
  (define gxc#quantified-signature-expression
    (lambda (_%where289410%_
             _%parameters289411%_
             _%signature289412%_
             _%outer289413%_)
      (let ((_%scopes289415%_ (cons _%parameters289411%_ _%outer289413%_)))
        (letrec ((_%project289417%_
                  (lambda (_%meta289419%_)
                    (let ((_%$e289421%_
                           (gxc#parameter-reference
                            _%meta289419%_
                            _%scopes289415%_)))
                      (if _%$e289421%_
                          _%$e289421%_
                          (let ((_%$e289424%_
                                 (let ()
                                   (##fast-call
                                    method-ref
                                    _%meta289419%_
                                    ':cast-signature))))
                            (if _%$e289424%_
                                (let ((_%arms289427%_ _%$e289424%_))
                                  (cons 'fn
                                        (let ()
                                          (declare (not safe))
                                          (_%arms289427%_
                                           _%meta289419%_
                                           _%project289417%_))))
                                (let* ((_%$%g289429289453%_
                                        (let ((__method299076
                                               (let ()
                                                 (##fast-call
                                                  method-ref
                                                  _%meta289419%_
                                                  ':type))))
                                          (if __method299076
                                              (let ()
                                                (declare (not safe))
                                                (__method299076
                                                 _%meta289419%_))
                                              (begin
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"Missing method"
                                                         _%meta289419%_
                                                         ':type))
                                                '#!void))))
                                       (_%$%else289433289461%_
                                        (lambda ()
                                          (gxc#optimizer-meta-type-expression
                                           _%where289410%_
                                           _%meta289419%_))))
                                  (let ((_%$%K289445289520%_
                                         (lambda (_%args289516%_
                                                  _%runtime289517%_
                                                  _%name289518%_)
                                           (gxc#admit-type-operation-rules!
                                            _%name289518%_
                                            _%meta289419%_)
                                           (cons 'application
                                                 (cons _%name289518%_
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%project289417%_ _%runtime289517%_))
                     (map _%project289417%_ _%args289516%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (_%$%K289438289491%_
                                         (lambda (_%body289488%_
                                                  _%params289489%_)
                                           (gxc#quantified-signature-expression
                                            _%where289410%_
                                            _%params289489%_
                                            _%body289488%_
                                            _%scopes289415%_)))
                                        (_%$%K289435289468%_
                                         (lambda (_%members289465%_
                                                  _%tag289466%_)
                                           (cons _%tag289466%_
                                                 (map _%project289417%_
                                                      _%members289465%_)))))
                                    (if (pair? _%$%g289429289453%_)
                                        (let ((_%$%tl289447289525%_
                                               (##cdr _%$%g289429289453%_))
                                              (_%$%hd289446289523%_
                                               (##car _%$%g289429289453%_)))
                                          (if (##eq? _%$%hd289446289523%_
                                                     'application)
                                              (if (pair? _%$%tl289447289525%_)
                                                  (let ((_%$%tl289449289530%_
                                                         (##cdr _%$%tl289447289525%_))
                                                        (_%$%hd289448289528%_
                                                         (##car _%$%tl289447289525%_)))
                                                    (if (pair? _%$%tl289449289530%_)
                                                        (let ((_%$%tl289451289537%_
                                                               (##cdr _%$%tl289449289530%_))
                                                              (_%$%hd289450289535%_
                                                               (##car _%$%tl289449289530%_)))
                                                          (let ((_%name289533%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd289448289528%_)
                        (_%runtime289540%_ _%$%hd289450289535%_)
                        (_%args289542%_ _%$%tl289451289537%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K289445289520%_
                       _%args289542%_
                       _%runtime289540%_
                       _%name289533%_))))
                (if (memq _%$%hd289446289523%_ '(union nullable values))
                    (let ((_%tag289476%_ _%$%hd289446289523%_)
                          (_%members289482%_ _%$%tl289447289525%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K289435289468%_ _%members289482%_ _%tag289476%_)))
                    (let () (declare (not safe)) (_%$%else289433289461%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd289446289523%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag289476%_ _%$%hd289446289523%_)
                    (_%members289482%_ _%$%tl289447289525%_))
                (let ()
                  (declare (not safe))
                  (_%$%K289435289468%_ _%members289482%_ _%tag289476%_)))
              (let () (declare (not safe)) (_%$%else289433289461%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (##eq? _%$%hd289446289523%_
                                                         'forall)
                                                  (if (pair? _%$%tl289447289525%_)
                                                      (let ((_%$%tl289442289501%_
                                                             (##cdr _%$%tl289447289525%_))
                                                            (_%$%hd289441289499%_
                                                             (##car _%$%tl289447289525%_)))
                                                        (if (pair? _%$%tl289442289501%_)
                                                            (let ((_%$%tl289444289508%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl289442289501%_))
                          (_%$%hd289443289506%_ (##car _%$%tl289442289501%_)))
                      (if (null? _%$%tl289444289508%_)
                          (let ((_%params289504%_ _%$%hd289441289499%_)
                                (_%body289511%_ _%$%hd289443289506%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K289438289491%_
                               _%body289511%_
                               _%params289504%_)))
                          (if (memq _%$%hd289446289523%_
                                    '(union nullable values))
                              (let ((_%tag289476%_ _%$%hd289446289523%_)
                                    (_%members289482%_ _%$%tl289447289525%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K289435289468%_
                                   _%members289482%_
                                   _%tag289476%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else289433289461%_)))))
                    (if (memq _%$%hd289446289523%_ '(union nullable values))
                        (let ((_%tag289476%_ _%$%hd289446289523%_)
                              (_%members289482%_ _%$%tl289447289525%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K289435289468%_
                             _%members289482%_
                             _%tag289476%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else289433289461%_)))))
              (if (memq _%$%hd289446289523%_ '(union nullable values))
                  (let ((_%tag289476%_ _%$%hd289446289523%_)
                        (_%members289482%_ _%$%tl289447289525%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K289435289468%_ _%members289482%_ _%tag289476%_)))
                  (let () (declare (not safe)) (_%$%else289433289461%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd289446289523%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag289476%_ _%$%hd289446289523%_)
                    (_%members289482%_ _%$%tl289447289525%_))
                (let ()
                  (declare (not safe))
                  (_%$%K289435289468%_ _%members289482%_ _%tag289476%_)))
              (let () (declare (not safe)) (_%$%else289433289461%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else289433289461%_))))))))))))
          (cons 'forall
                (cons (length _%parameters289411%_)
                      (cons (let ()
                              (declare (not safe))
                              (_%project289417%_ _%signature289412%_))
                            '())))))))
  (define gxc#optimizer-meta-type-expression
    (lambda (_%where289395%_ _%meta289396%_)
      (let ((_%$e289398%_
             (let ()
               (##fast-call method-ref _%meta289396%_ ':cast-signature))))
        (if _%$e289398%_
            (let ((_%project289401%_ _%$e289398%_))
              (cons 'fn
                    (let ((__tmp299237
                           (lambda (_%$%g289402289404%_)
                             (gxc#optimizer-meta-type-expression
                              _%where289395%_
                              _%$%g289402289404%_))))
                      (declare (not safe))
                      (_%project289401%_ _%meta289396%_ __tmp299237))))
            (let ((_%type289408%_
                   (gxc#optimizer-admit-type _%where289395%_ _%meta289396%_)))
              (gxc#optimizer-type-expression__% _%type289408%_ '#t))))))
  (define gxc#type-expression->datum
    (lambda (_%stx289208%_)
      (let* ((_%__stx298943298944%_ _%stx289208%_)
             (_%$%g289214289250%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx298943298944%_)))))
        (let ((_%__kont298945298946%_
               (lambda (_%$%g289216289373%_
                        _%$%g289217289374%_
                        _%$%g289218289375%_
                        _%$%g289219289376%_)
                 (cons 'application
                       (cons (let ()
                               (##fast-call
                                gx#syntax->datum
                                _%$%g289218289375%_))
                             (cons (gxc#type-expression->datum
                                    _%$%g289217289374%_)
                                   (let ()
                                     (##fast-call
                                      gx#stx-map1
                                      gxc#type-expression->datum
                                      _%$%g289216289373%_)))))))
              (_%__kont298947298948%_ (lambda (_%$%g289229289335%_) '(abort)))
              (_%__kont298949298950%_
               (lambda (_%$%g289233289311%_ _%$%g289234289312%_)
                 (cons (let () (##fast-call gx#stx-e _%$%g289234289312%_))
                       (let ()
                         (##fast-call
                          gx#stx-map1
                          gxc#type-expression->datum
                          _%$%g289233289311%_)))))
              (_%__kont298951298952%_
               (lambda (_%$%g289238289283%_ _%$%g289239289284%_)
                 (cons 'nullable
                       (cons (gxc#type-expression->datum _%$%g289238289283%_)
                             '()))))
              (_%__kont298953298954%_
               (lambda ()
                 (let ((_%value289257%_
                        (let ()
                          (##fast-call gxc#identifier-symbol _%stx289208%_))))
                   (if (and (let () (##fast-call object? _%value289257%_))
                            (or (let ()
                                  (##fast-call
                                   method-ref
                                   _%value289257%_
                                   ':type))
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%value289257%_
                                   ':cast-signature))))
                       (gxc#optimizer-meta-type-expression
                        _%stx289208%_
                        _%value289257%_)
                       _%value289257%_)))))
          (let* ((_%__match299000299001%_
                  (lambda (_%$%e289240289267%_
                           _%$%hd289241289270%_
                           _%$%tl289242289272%_
                           _%$%e289243289275%_
                           _%$%hd289244289278%_
                           _%$%tl289245289280%_)
                    (let ((_%$%g289238289283%_ _%$%hd289244289278%_)
                          (_%$%g289239289284%_ _%$%hd289241289270%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g289239289284%_))
                               'nullable)
                          (_%__kont298951298952%_
                           _%$%g289238289283%_
                           _%$%g289239289284%_)
                          (_%__kont298953298954%_)))))
                 (_%__match298992298993%_
                  (lambda (_%$%e289240289267%_
                           _%$%hd289241289270%_
                           _%$%tl289242289272%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl289242289272%_))
                        (let ((_%$%e289243289275%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl289242289272%_))))
                          (let ((_%$%tl289245289280%_
                                 (##cdr _%$%e289243289275%_))
                                (_%$%hd289244289278%_
                                 (##car _%$%e289243289275%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl289245289280%_))
                                (_%__match299000299001%_
                                 _%$%e289240289267%_
                                 _%$%hd289241289270%_
                                 _%$%tl289242289272%_
                                 _%$%e289243289275%_
                                 _%$%hd289244289278%_
                                 _%$%tl289245289280%_)
                                (_%__kont298953298954%_))))
                        (_%__kont298953298954%_))))
                 (_%__match298986298987%_
                  (lambda (_%$%e289235289303%_
                           _%$%hd289236289306%_
                           _%$%tl289237289308%_)
                    (let ((_%$%g289233289311%_ _%$%tl289237289308%_)
                          (_%$%g289234289312%_ _%$%hd289236289306%_))
                      (if (memq (let ()
                                  (##fast-call gx#stx-e _%$%g289234289312%_))
                                '(union values))
                          (_%__kont298949298950%_
                           _%$%g289233289311%_
                           _%$%g289234289312%_)
                          (_%__match298992298993%_
                           _%$%e289235289303%_
                           _%$%hd289236289306%_
                           _%$%tl289237289308%_)))))
                 (_%__match298980298981%_
                  (lambda (_%$%e289230289327%_
                           _%$%hd289231289330%_
                           _%$%tl289232289332%_)
                    (let ((_%$%g289229289335%_ _%$%hd289231289330%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g289229289335%_))
                               'abort)
                          (_%__kont298947298948%_ _%$%g289229289335%_)
                          (_%__match298986298987%_
                           _%$%e289230289327%_
                           _%$%hd289231289330%_
                           _%$%tl289232289332%_)))))
                 (_%__match298978298979%_
                  (lambda (_%$%e289230289327%_
                           _%$%hd289231289330%_
                           _%$%tl289232289332%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl289232289332%_))
                        (_%__match298980298981%_
                         _%$%e289230289327%_
                         _%$%hd289231289330%_
                         _%$%tl289232289332%_)
                        (_%__match298986298987%_
                         _%$%e289230289327%_
                         _%$%hd289231289330%_
                         _%$%tl289232289332%_))))
                 (_%__match298972298973%_
                  (lambda (_%$%e289220289349%_
                           _%$%hd289221289352%_
                           _%$%tl289222289354%_
                           _%$%e289223289357%_
                           _%$%hd289224289360%_
                           _%$%tl289225289362%_
                           _%$%e289226289365%_
                           _%$%hd289227289368%_
                           _%$%tl289228289370%_)
                    (let ((_%$%g289216289373%_ _%$%tl289228289370%_)
                          (_%$%g289217289374%_ _%$%hd289227289368%_)
                          (_%$%g289218289375%_ _%$%hd289224289360%_)
                          (_%$%g289219289376%_ _%$%hd289221289352%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g289219289376%_))
                               'application)
                          (_%__kont298945298946%_
                           _%$%g289216289373%_
                           _%$%g289217289374%_
                           _%$%g289218289375%_
                           _%$%g289219289376%_)
                          (_%__match298986298987%_
                           _%$%e289220289349%_
                           _%$%hd289221289352%_
                           _%$%tl289222289354%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx298943298944%_))
                (let ((_%$%e289220289349%_
                       (let () (##fast-call gx#stx-e _%__stx298943298944%_))))
                  (let ((_%$%tl289222289354%_ (##cdr _%$%e289220289349%_))
                        (_%$%hd289221289352%_ (##car _%$%e289220289349%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl289222289354%_))
                        (let ((_%$%e289223289357%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl289222289354%_))))
                          (let ((_%$%tl289225289362%_
                                 (##cdr _%$%e289223289357%_))
                                (_%$%hd289224289360%_
                                 (##car _%$%e289223289357%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl289225289362%_))
                                (let ((_%$%e289226289365%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl289225289362%_))))
                                  (let ((_%$%tl289228289370%_
                                         (##cdr _%$%e289226289365%_))
                                        (_%$%hd289227289368%_
                                         (##car _%$%e289226289365%_)))
                                    (_%__match298972298973%_
                                     _%$%e289220289349%_
                                     _%$%hd289221289352%_
                                     _%$%tl289222289354%_
                                     _%$%e289223289357%_
                                     _%$%hd289224289360%_
                                     _%$%tl289225289362%_
                                     _%$%e289226289365%_
                                     _%$%hd289227289368%_
                                     _%$%tl289228289370%_)))
                                (_%__match298986298987%_
                                 _%$%e289220289349%_
                                 _%$%hd289221289352%_
                                 _%$%tl289222289354%_))))
                        (_%__match298978298979%_
                         _%$%e289220289349%_
                         _%$%hd289221289352%_
                         _%$%tl289222289354%_))))
                (_%__kont298953298954%_)))))))
  (define gxc#optimizer-result-type
    (lambda (_%where289205%_ _%declared289206%_)
      (if (eq? _%declared289206%_ 'void::t)
          gxc#unspecified-result
          (gxc#optimizer-resolve-type-expression
           _%where289205%_
           _%declared289206%_))))
  (define gxc#optimizer-result-type-expression
    (lambda (_%type289203%_)
      (if (##structure-direct-instance-of? _%type289203%_ 'gxc#!unspecified::t)
          'void::t
          (gxc#optimizer-type-expression__% _%type289203%_ '#t))))
  (define gxc#__optimizer-signature-return-type
    (lambda (_%where289174%_ _%signature289175%_)
      (let ((_%signature289184%_ _%signature289175%_))
        (if _%signature289184%_
            (if (memq 'abort
                      (or (##unchecked-structure-ref
                           _%signature289184%_
                           '2
                           '#f
                           '#f)
                          '()))
                (let ((__obj299077 (##structure gxc#!abort::t '#f)))
                  (gxc#!abort:::init! __obj299077)
                  __obj299077)
                (if (eq? (##unchecked-structure-ref
                          _%signature289184%_
                          '5
                          '#f
                          '#f)
                         'builtin)
                    (gxc#optimizer-resolve-type-expression
                     _%where289174%_
                     (##unchecked-structure-ref
                      _%signature289184%_
                      '1
                      '#f
                      '#f))
                    (if (and (##unchecked-structure-ref
                              _%signature289184%_
                              '6
                              '#f
                              '#f)
                             (pair? (##unchecked-structure-ref
                                     _%signature289184%_
                                     '1
                                     '#f
                                     '#f))
                             (eq? (car (##unchecked-structure-ref
                                        _%signature289184%_
                                        '1
                                        '#f
                                        '#f))
                                  'fn))
                        (gxc#optimizer-resolve-type-expression
                         _%where289174%_
                         (cons 'verified-fn
                               (cdr (##unchecked-structure-ref
                                     _%signature289184%_
                                     '1
                                     '#f
                                     '#f))))
                        (gxc#optimizer-result-type
                         _%where289174%_
                         (##unchecked-structure-ref
                          _%signature289184%_
                          '1
                          '#f
                          '#f)))))
            '#f))))
  (define gxc#optimizer-signature-return-type
    (lambda (_%where289144%_ _%signature289145%_)
      (let ((_%signature289162%_
             (let ((_%val289154%_ _%signature289145%_))
               (if (or (not _%val289154%_)
                       (##structure-direct-instance-of?
                        _%val289154%_
                        'gxc#!signature::t))
                   _%val289154%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-base.ss\"@1118.46-1118.55"
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        _%val289154%_))
                     '#!void)))))
        (gxc#__optimizer-signature-return-type
         _%where289144%_
         _%signature289162%_))))
  (define gxc#optimizer-lookup-method
    (lambda (_%type-t289141%_ _%method289142%_)
      (gxc#!class-lookup-method
       (gxc#optimizer-resolve-class 'lookup-method _%type-t289141%_)
       _%method289142%_)))
  (define gxc#optimizer-top-level-method?
    (lambda (_%sym289107%_)
      (let* ((_%h289115%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key289118%_ _%sym289107%_)
             (_%key289139%_
              (let ((_%owner289131%_ _%h289115%_)
                    (_%candidate289133%_ _%key289118%_))
                _%candidate289133%_)))
        (##fast-call __hash-get _%h289115%_ _%key289139%_)))))
