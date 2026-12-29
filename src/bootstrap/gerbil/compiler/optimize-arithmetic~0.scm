(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#arithmetic-entry::t
    (let ((__tmp424706 (list))
          (__tmp424705
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-entry::t
       'arithmetic-entry
       __tmp424706
       '(operator minimum maximum domain direct guarded result obligation)
       __tmp424705
       '#f)))
  (define gxc#arithmetic-entry?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-entry::t)))
  (define gxc#arithmetic-entry-operator
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#arithmetic-entry-minimum
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#arithmetic-entry-maximum
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#arithmetic-entry-domain
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#arithmetic-entry-direct
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#arithmetic-entry-guarded
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#arithmetic-entry-result
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#arithmetic-entry-obligation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#arithmetic-entry-unchecked-operator-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#arithmetic-entry-unchecked-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#arithmetic-entry-unchecked-maximum-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#arithmetic-entry-unchecked-domain-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'domain)))
  (define gxc#arithmetic-entry-unchecked-direct-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'direct)))
  (define gxc#arithmetic-entry-unchecked-guarded-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#arithmetic-entry-unchecked-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'result)))
  (define gxc#arithmetic-entry-unchecked-obligation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#&arithmetic-entry-operator
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#&arithmetic-entry-minimum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#&arithmetic-entry-maximum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#&arithmetic-entry-domain
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#&arithmetic-entry-direct
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#&arithmetic-entry-guarded
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#&arithmetic-entry-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#&arithmetic-entry-obligation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#&arithmetic-entry-unchecked-operator-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#&arithmetic-entry-unchecked-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#&arithmetic-entry-unchecked-maximum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#&arithmetic-entry-unchecked-domain-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#&arithmetic-entry-unchecked-direct-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#&arithmetic-entry-unchecked-guarded-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#&arithmetic-entry-unchecked-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#&arithmetic-entry-unchecked-obligation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#__make-arithmetic-entry
    (lambda (_%operator424006%_
             _%minimum424007%_
             _%maximum424008%_
             _%domain424009%_
             _%direct424010%_
             _%guarded424011%_
             _%result424012%_
             _%obligation424013%_)
      (let* ((_%operator424022%_ _%operator424006%_)
             (_%minimum424027%_ _%minimum424007%_)
             (_%maximum424030%_ _%maximum424008%_)
             (_%domain424033%_ _%domain424009%_)
             (_%direct424036%_ _%direct424010%_)
             (_%guarded424039%_ _%guarded424011%_)
             (_%result424042%_ _%result424012%_)
             (_%obligation424045%_ _%obligation424013%_))
        (##structure
         gxc#arithmetic-entry::t
         _%operator424022%_
         _%minimum424027%_
         _%maximum424030%_
         _%domain424033%_
         _%direct424036%_
         _%guarded424039%_
         _%result424042%_
         _%obligation424045%_))))
  (define gxc#make-arithmetic-entry
    (lambda (_%operator423918%_
             _%minimum423919%_
             _%maximum423920%_
             _%domain423921%_
             _%direct423922%_
             _%guarded423923%_
             _%result423924%_
             _%obligation423925%_)
      (let* ((_%operator423937%_
              (let ((_%val423934%_ _%operator423918%_))
                (if (symbol? _%val423934%_)
                    _%val423934%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423934%_))
                      '#!void))))
             (_%minimum423945%_
              (let ((_%val423942%_ _%minimum423919%_))
                (if (fixnum? _%val423942%_)
                    _%val423942%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(fixnum? val)
                         _%val423942%_))
                      '#!void))))
             (_%maximum423956%_
              (let ((_%val423948%_ _%maximum423920%_))
                (if (or (not _%val423948%_) (fixnum? _%val423948%_))
                    _%val423948%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val423948%_))
                      '#!void))))
             (_%domain423962%_
              (let ((_%val423959%_ _%domain423921%_))
                (if (symbol? _%val423959%_)
                    _%val423959%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423959%_))
                      '#!void))))
             (_%direct423968%_
              (let ((_%val423965%_ _%direct423922%_))
                (if (symbol? _%val423965%_)
                    _%val423965%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423965%_))
                      '#!void))))
             (_%guarded423979%_
              (let ((_%val423971%_ _%guarded423923%_))
                (if (or (not _%val423971%_) (symbol? _%val423971%_))
                    _%val423971%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val423971%_))
                      '#!void))))
             (_%result423985%_
              (let ((_%val423982%_ _%result423924%_))
                (if (symbol? _%val423982%_)
                    _%val423982%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423982%_))
                      '#!void))))
             (_%obligation423996%_
              (let ((_%val423988%_ _%obligation423925%_))
                (if (or (not _%val423988%_) (symbol? _%val423988%_))
                    _%val423988%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val423988%_))
                      '#!void)))))
        (gxc#__make-arithmetic-entry
         _%operator423937%_
         _%minimum423945%_
         _%maximum423956%_
         _%domain423962%_
         _%direct423968%_
         _%guarded423979%_
         _%result423985%_
         _%obligation423996%_))))
  (define gxc#__arithmetic-entry-operator-set!
    (lambda (_%$obj423893%_ _%operator423894%_)
      (let* ((_%$obj423903%_ _%$obj423893%_)
             (_%operator423908%_ _%operator423894%_))
        (##unchecked-structure-set!
         _%$obj423903%_
         _%operator423908%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-entry-operator-set!
    (lambda (_%$obj423861%_ _%operator423862%_)
      (let* ((_%$obj423875%_
              (let ((_%val423872%_ _%$obj423861%_))
                (if (##structure-direct-instance-of?
                     _%val423872%_
                     'gxc#arithmetic-entry::t)
                    _%val423872%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423872%_))
                      '#!void))))
             (_%operator423883%_
              (let ((_%val423880%_ _%operator423862%_))
                (if (symbol? _%val423880%_)
                    _%val423880%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423880%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-operator-set!
         _%$obj423875%_
         _%operator423883%_))))
  (define gxc#__arithmetic-entry-minimum-set!
    (lambda (_%$obj423836%_ _%minimum423837%_)
      (let* ((_%$obj423846%_ _%$obj423836%_)
             (_%minimum423851%_ _%minimum423837%_))
        (##unchecked-structure-set!
         _%$obj423846%_
         _%minimum423851%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-entry-minimum-set!
    (lambda (_%$obj423804%_ _%minimum423805%_)
      (let* ((_%$obj423818%_
              (let ((_%val423815%_ _%$obj423804%_))
                (if (##structure-direct-instance-of?
                     _%val423815%_
                     'gxc#arithmetic-entry::t)
                    _%val423815%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423815%_))
                      '#!void))))
             (_%minimum423826%_
              (let ((_%val423823%_ _%minimum423805%_))
                (if (fixnum? _%val423823%_)
                    _%val423823%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(fixnum? val)
                         _%val423823%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-minimum-set!
         _%$obj423818%_
         _%minimum423826%_))))
  (define gxc#__arithmetic-entry-maximum-set!
    (lambda (_%$obj423779%_ _%maximum423780%_)
      (let* ((_%$obj423789%_ _%$obj423779%_)
             (_%maximum423794%_ _%maximum423780%_))
        (##unchecked-structure-set!
         _%$obj423789%_
         _%maximum423794%_
         '3
         '#f
         '#f))))
  (define gxc#arithmetic-entry-maximum-set!
    (lambda (_%$obj423742%_ _%maximum423743%_)
      (let* ((_%$obj423756%_
              (let ((_%val423753%_ _%$obj423742%_))
                (if (##structure-direct-instance-of?
                     _%val423753%_
                     'gxc#arithmetic-entry::t)
                    _%val423753%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423753%_))
                      '#!void))))
             (_%maximum423769%_
              (let ((_%val423761%_ _%maximum423743%_))
                (if (or (not _%val423761%_) (fixnum? _%val423761%_))
                    _%val423761%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val423761%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-maximum-set!
         _%$obj423756%_
         _%maximum423769%_))))
  (define gxc#__arithmetic-entry-domain-set!
    (lambda (_%$obj423717%_ _%domain423718%_)
      (let* ((_%$obj423727%_ _%$obj423717%_)
             (_%domain423732%_ _%domain423718%_))
        (##unchecked-structure-set!
         _%$obj423727%_
         _%domain423732%_
         '4
         '#f
         '#f))))
  (define gxc#arithmetic-entry-domain-set!
    (lambda (_%$obj423685%_ _%domain423686%_)
      (let* ((_%$obj423699%_
              (let ((_%val423696%_ _%$obj423685%_))
                (if (##structure-direct-instance-of?
                     _%val423696%_
                     'gxc#arithmetic-entry::t)
                    _%val423696%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423696%_))
                      '#!void))))
             (_%domain423707%_
              (let ((_%val423704%_ _%domain423686%_))
                (if (symbol? _%val423704%_)
                    _%val423704%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423704%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-domain-set! _%$obj423699%_ _%domain423707%_))))
  (define gxc#__arithmetic-entry-direct-set!
    (lambda (_%$obj423660%_ _%direct423661%_)
      (let* ((_%$obj423670%_ _%$obj423660%_)
             (_%direct423675%_ _%direct423661%_))
        (##unchecked-structure-set!
         _%$obj423670%_
         _%direct423675%_
         '5
         '#f
         '#f))))
  (define gxc#arithmetic-entry-direct-set!
    (lambda (_%$obj423628%_ _%direct423629%_)
      (let* ((_%$obj423642%_
              (let ((_%val423639%_ _%$obj423628%_))
                (if (##structure-direct-instance-of?
                     _%val423639%_
                     'gxc#arithmetic-entry::t)
                    _%val423639%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423639%_))
                      '#!void))))
             (_%direct423650%_
              (let ((_%val423647%_ _%direct423629%_))
                (if (symbol? _%val423647%_)
                    _%val423647%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423647%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-direct-set! _%$obj423642%_ _%direct423650%_))))
  (define gxc#__arithmetic-entry-guarded-set!
    (lambda (_%$obj423603%_ _%guarded423604%_)
      (let* ((_%$obj423613%_ _%$obj423603%_)
             (_%guarded423618%_ _%guarded423604%_))
        (##unchecked-structure-set!
         _%$obj423613%_
         _%guarded423618%_
         '6
         '#f
         '#f))))
  (define gxc#arithmetic-entry-guarded-set!
    (lambda (_%$obj423566%_ _%guarded423567%_)
      (let* ((_%$obj423580%_
              (let ((_%val423577%_ _%$obj423566%_))
                (if (##structure-direct-instance-of?
                     _%val423577%_
                     'gxc#arithmetic-entry::t)
                    _%val423577%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423577%_))
                      '#!void))))
             (_%guarded423593%_
              (let ((_%val423585%_ _%guarded423567%_))
                (if (or (not _%val423585%_) (symbol? _%val423585%_))
                    _%val423585%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val423585%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-guarded-set!
         _%$obj423580%_
         _%guarded423593%_))))
  (define gxc#__arithmetic-entry-result-set!
    (lambda (_%$obj423541%_ _%result423542%_)
      (let* ((_%$obj423551%_ _%$obj423541%_)
             (_%result423556%_ _%result423542%_))
        (##unchecked-structure-set!
         _%$obj423551%_
         _%result423556%_
         '7
         '#f
         '#f))))
  (define gxc#arithmetic-entry-result-set!
    (lambda (_%$obj423509%_ _%result423510%_)
      (let* ((_%$obj423523%_
              (let ((_%val423520%_ _%$obj423509%_))
                (if (##structure-direct-instance-of?
                     _%val423520%_
                     'gxc#arithmetic-entry::t)
                    _%val423520%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423520%_))
                      '#!void))))
             (_%result423531%_
              (let ((_%val423528%_ _%result423510%_))
                (if (symbol? _%val423528%_)
                    _%val423528%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(symbol? val)
                         _%val423528%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-result-set! _%$obj423523%_ _%result423531%_))))
  (define gxc#__arithmetic-entry-obligation-set!
    (lambda (_%$obj423484%_ _%obligation423485%_)
      (let* ((_%$obj423494%_ _%$obj423484%_)
             (_%obligation423499%_ _%obligation423485%_))
        (##unchecked-structure-set!
         _%$obj423494%_
         _%obligation423499%_
         '8
         '#f
         '#f))))
  (define gxc#arithmetic-entry-obligation-set!
    (lambda (_%$obj423446%_ _%obligation423448%_)
      (let* ((_%$obj423461%_
              (let ((_%val423458%_ _%$obj423446%_))
                (if (##structure-direct-instance-of?
                     _%val423458%_
                     'gxc#arithmetic-entry::t)
                    _%val423458%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-entry? val)
                         _%val423458%_))
                      '#!void))))
             (_%obligation423474%_
              (let ((_%val423466%_ _%obligation423448%_))
                (if (or (not _%val423466%_) (symbol? _%val423466%_))
                    _%val423466%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val423466%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-obligation-set!
         _%$obj423461%_
         _%obligation423474%_))))
  (define gxc#arithmetic-table::t
    (let ((__tmp424708 (list))
          (__tmp424707
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-table::t
       'arithmetic-table
       __tmp424708
       '(calls results domains sums equalities)
       __tmp424707
       '#f)))
  (define gxc#arithmetic-table?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-table::t)))
  (define gxc#arithmetic-table-calls
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-table::t 'calls)))
  (define gxc#arithmetic-table-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'results)))
  (define gxc#arithmetic-table-domains
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#arithmetic-table-sums
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-table::t 'sums)))
  (define gxc#arithmetic-table-equalities
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#arithmetic-table-unchecked-calls-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-table::t 'calls)))
  (define gxc#arithmetic-table-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'results)))
  (define gxc#arithmetic-table-domains-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#arithmetic-table-sums-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-table::t 'sums)))
  (define gxc#arithmetic-table-equalities-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#&arithmetic-table-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'calls)))
  (define gxc#&arithmetic-table-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'results)))
  (define gxc#&arithmetic-table-domains
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#&arithmetic-table-sums
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'sums)))
  (define gxc#&arithmetic-table-equalities
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#&arithmetic-table-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'calls)))
  (define gxc#&arithmetic-table-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'results)))
  (define gxc#&arithmetic-table-domains-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#&arithmetic-table-sums-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'sums)))
  (define gxc#&arithmetic-table-equalities-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#__make-arithmetic-table
    (lambda (_%calls423418%_
             _%results423419%_
             _%domains423420%_
             _%sums423421%_
             _%equalities423422%_)
      (let* ((_%calls423431%_ _%calls423418%_)
             (_%results423436%_ _%results423419%_))
        (##structure
         gxc#arithmetic-table::t
         _%calls423431%_
         _%results423436%_
         _%domains423420%_
         _%sums423421%_
         _%equalities423422%_))))
  (define gxc#make-arithmetic-table
    (lambda (_%calls423387%_
             _%results423388%_
             _%domains423389%_
             _%sums423391%_
             _%equalities423393%_)
      (let* ((_%calls423403%_
              (let ((_g424690_ _%calls423387%_))
                (if (##structure-direct-instance-of? _g424690_ 'HashTable::t)
                    _g424690_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g424690_)))))
             (_%results423408%_
              (let ((_g424691_ _%results423388%_))
                (if (##structure-direct-instance-of? _g424691_ 'HashTable::t)
                    _g424691_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g424691_))))))
        (gxc#__make-arithmetic-table
         _%calls423403%_
         _%results423408%_
         _%domains423389%_
         _%sums423391%_
         _%equalities423393%_))))
  (define gxc#__arithmetic-table-calls-set!
    (lambda (_%$obj423362%_ _%calls423363%_)
      (let* ((_%$obj423372%_ _%$obj423362%_) (_%calls423377%_ _%calls423363%_))
        (##unchecked-structure-set!
         _%$obj423372%_
         _%calls423377%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-table-calls-set!
    (lambda (_%$obj423333%_ _%calls423334%_)
      (let* ((_%$obj423347%_
              (let ((_%val423344%_ _%$obj423333%_))
                (if (##structure-direct-instance-of?
                     _%val423344%_
                     'gxc#arithmetic-table::t)
                    _%val423344%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-table? val)
                         _%val423344%_))
                      '#!void))))
             (_%calls423352%_
              (let ((_g424692_ _%calls423334%_))
                (if (##structure-direct-instance-of? _g424692_ 'HashTable::t)
                    _g424692_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g424692_))))))
        (gxc#__arithmetic-table-calls-set! _%$obj423347%_ _%calls423352%_))))
  (define gxc#__arithmetic-table-results-set!
    (lambda (_%$obj423308%_ _%results423309%_)
      (let* ((_%$obj423318%_ _%$obj423308%_)
             (_%results423323%_ _%results423309%_))
        (##unchecked-structure-set!
         _%$obj423318%_
         _%results423323%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-table-results-set!
    (lambda (_%$obj423278%_ _%results423280%_)
      (let* ((_%$obj423293%_
              (let ((_%val423290%_ _%$obj423278%_))
                (if (##structure-direct-instance-of?
                     _%val423290%_
                     'gxc#arithmetic-table::t)
                    _%val423290%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-table? val)
                         _%val423290%_))
                      '#!void))))
             (_%results423298%_
              (let ((_g424693_ _%results423280%_))
                (if (##structure-direct-instance-of? _g424693_ 'HashTable::t)
                    _g424693_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g424693_))))))
        (gxc#__arithmetic-table-results-set!
         _%$obj423293%_
         _%results423298%_))))
  (define gxc#arithmetic-loop::t
    (let ((__tmp424710 (list))
          (__tmp424709
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-loop::t
       'arithmetic-loop
       __tmp424710
       '(id assertions)
       __tmp424709
       '#f)))
  (define gxc#arithmetic-loop?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-loop::t)))
  (define gxc#make-arithmetic-loop
    (lambda _%$args423275%_
      (##apply make-instance gxc#arithmetic-loop::t _%$args423275%_)))
  (define gxc#arithmetic-loop-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-loop::t 'id)))
  (define gxc#arithmetic-loop-assertions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#arithmetic-loop-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-loop::t 'id)))
  (define gxc#arithmetic-loop-assertions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#&arithmetic-loop-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-loop::t
       'id)))
  (define gxc#&arithmetic-loop-assertions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#&arithmetic-loop-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-loop::t
       'id)))
  (define gxc#&arithmetic-loop-assertions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#::arithmetic::t
    (let ((__tmp424712 (list gxc#::basic-xform::t))
          (__tmp424711 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::arithmetic::t
       '::arithmetic
       __tmp424712
       '(table rules predicates sources facts loops)
       __tmp424711
       '#f)))
  (define gxc#::arithmetic?
    (let () (##fast-call __make-class-predicate gxc#::arithmetic::t)))
  (define gxc#::arithmetic-table
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'table)))
  (define gxc#::arithmetic-rules
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'rules)))
  (define gxc#::arithmetic-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#::arithmetic-sources
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'sources)))
  (define gxc#::arithmetic-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'facts)))
  (define gxc#::arithmetic-loops
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'loops)))
  (define gxc#::arithmetic-unchecked-table-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'table)))
  (define gxc#::arithmetic-unchecked-rules-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'rules)))
  (define gxc#::arithmetic-unchecked-predicates-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'predicates)))
  (define gxc#::arithmetic-unchecked-sources-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'sources)))
  (define gxc#::arithmetic-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'facts)))
  (define gxc#::arithmetic-loops-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'loops)))
  (define gxc#&::arithmetic-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'table)))
  (define gxc#&::arithmetic-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'rules)))
  (define gxc#&::arithmetic-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#&::arithmetic-sources
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'sources)))
  (define gxc#&::arithmetic-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'facts)))
  (define gxc#&::arithmetic-loops
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'loops)))
  (define gxc#&::arithmetic-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'table)))
  (define gxc#&::arithmetic-unchecked-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'rules)))
  (define gxc#&::arithmetic-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#&::arithmetic-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'sources)))
  (define gxc#&::arithmetic-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'facts)))
  (define gxc#&::arithmetic-loops-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'loops)))
  (define gxc#__make-::arithmetic__%
    (lambda (_%@@keywords423202%_
             _%$%table423194423203%_
             _%$%rules423195423205%_
             _%$%predicates423196423207%_
             _%$%sources423197423209%_
             _%$%facts423198423211%_
             _%$%loops423199423213%_)
      (let* ((_%table423216%_
              (if (eq? _%$%table423194423203%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table423194423203%_))
             (_%rules423218%_
              (if (eq? _%$%rules423195423205%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules423195423205%_))
             (_%predicates423220%_
              (if (eq? _%$%predicates423196423207%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates423196423207%_))
             (_%sources423222%_
              (if (eq? _%$%sources423197423209%_ absent-value)
                  '#f
                  _%$%sources423197423209%_))
             (_%facts423224%_
              (if (eq? _%$%facts423198423211%_ absent-value)
                  '()
                  _%$%facts423198423211%_))
             (_%loops423226%_
              (if (eq? _%$%loops423199423213%_ absent-value)
                  '()
                  _%$%loops423199423213%_))
             (_%table423241%_ _%table423216%_)
             (_%rules423246%_ _%rules423218%_)
             (_%predicates423249%_ _%predicates423220%_)
             (_%sources423252%_ _%sources423222%_))
        (##structure
         gxc#::arithmetic::t
         _%table423241%_
         _%rules423246%_
         _%predicates423249%_
         _%sources423252%_
         _%facts423224%_
         _%loops423226%_))))
  (define gxc#__make-::arithmetic__@
    (letrec ((_g424719_
              (lambda (_g424720_
                       #!optional
                       (_g424722_ '#!missing-argument)
                       #!rest
                       _g424721_)
                (if (##vector? _g424720_)
                    (let _g424723_ ((_g424725_ _g424722_) (_g424726_ #f))
                      (cond ((##not (##pair? _g424725_))
                             (##apply gxc#__make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g424722_))
                            ((##keyword? (##car _g424725_))
                             (let _g424724_ ((_g424725_ _g424725_)
                                             (_g424713_ absent-value)
                                             (_g424714_ absent-value)
                                             (_g424715_ absent-value)
                                             (_g424716_ absent-value)
                                             (_g424717_ absent-value)
                                             (_g424718_ absent-value))
                               (if (##pair? _g424725_)
                                   (let ((_g424727_ (##car _g424725_))
                                         (_g424728_ (##cdr _g424725_)))
                                     (cond ((##not (##pair? _g424728_))
                                            (##apply keyword-dispatch
                                                     _g424720_
                                                     _g424719_
                                                     _g424722_))
                                           ((and (##eq? _g424727_ 'table:)
                                                 (##eq? _g424713_
                                                        absent-value))
                                            (_g424724_
                                             (##cdr _g424728_)
                                             (##car _g424728_)
                                             _g424714_
                                             _g424715_
                                             _g424716_
                                             _g424717_
                                             _g424718_))
                                           ((and (##eq? _g424727_ 'rules:)
                                                 (##eq? _g424714_
                                                        absent-value))
                                            (_g424724_
                                             (##cdr _g424728_)
                                             _g424713_
                                             (##car _g424728_)
                                             _g424715_
                                             _g424716_
                                             _g424717_
                                             _g424718_))
                                           ((and (##eq? _g424727_ 'predicates:)
                                                 (##eq? _g424715_
                                                        absent-value))
                                            (_g424724_
                                             (##cdr _g424728_)
                                             _g424713_
                                             _g424714_
                                             (##car _g424728_)
                                             _g424716_
                                             _g424717_
                                             _g424718_))
                                           ((and (##eq? _g424727_ 'sources:)
                                                 (##eq? _g424716_
                                                        absent-value))
                                            (_g424724_
                                             (##cdr _g424728_)
                                             _g424713_
                                             _g424714_
                                             _g424715_
                                             (##car _g424728_)
                                             _g424717_
                                             _g424718_))
                                           ((and (##eq? _g424727_ 'facts:)
                                                 (##eq? _g424717_
                                                        absent-value))
                                            (_g424724_
                                             (##cdr _g424728_)
                                             _g424713_
                                             _g424714_
                                             _g424715_
                                             _g424716_
                                             (##car _g424728_)
                                             _g424718_))
                                           ((and (##eq? _g424727_ 'loops:)
                                                 (##eq? _g424718_
                                                        absent-value))
                                            (_g424724_
                                             (##cdr _g424728_)
                                             _g424713_
                                             _g424714_
                                             _g424715_
                                             _g424716_
                                             _g424717_
                                             (##car _g424728_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g424720_
                                                     _g424719_
                                                     _g424722_))))
                                   (if _g424726_
                                       (begin
                                         (##set-cdr! _g424726_ '())
                                         (##apply gxc#__make-::arithmetic__%
                                                  #f
                                                  _g424713_
                                                  _g424714_
                                                  _g424715_
                                                  _g424716_
                                                  _g424717_
                                                  _g424718_
                                                  _g424722_))
                                       (gxc#__make-::arithmetic__%
                                        #f
                                        _g424713_
                                        _g424714_
                                        _g424715_
                                        _g424716_
                                        _g424717_
                                        _g424718_)))))
                            ((or (##eq? (##car _g424725_) '#!key)
                                 (##eq? (##car _g424725_) '#!rest))
                             (##apply keyword-dispatch
                                      _g424720_
                                      _g424719_
                                      _g424722_))
                            (else (_g424723_ (##cdr _g424725_) _g424725_))))
                    (##apply gxc#__make-::arithmetic__%
                             _g424720_
                             (symbolic-table-ref
                              _g424720_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g424720_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g424720_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g424720_
                              'sources:
                              absent-value)
                             (symbolic-table-ref
                              _g424720_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g424720_
                              'loops:
                              absent-value)
                             (if (##eq? _g424722_ '#!missing-argument)
                                 _g424721_
                                 (##cons _g424722_ _g424721_)))))))
      _g424719_))
  (define gxc#__make-::arithmetic
    (lambda _%$%args423200423272%_
      (gxc#__make-::arithmetic__@
       '#(loops: table: facts: sources: rules: predicates:)
       _%$%args423200423272%_)))
  (define gxc#make-::arithmetic__%
    (lambda (_%@@keywords423104%_
             _%$%table423096423105%_
             _%$%rules423097423107%_
             _%$%predicates423098423109%_
             _%$%sources423099423111%_
             _%$%facts423100423113%_
             _%$%loops423101423115%_)
      (let* ((_%table423118%_
              (if (eq? _%$%table423096423105%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table423096423105%_))
             (_%rules423120%_
              (if (eq? _%$%rules423097423107%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules423097423107%_))
             (_%predicates423122%_
              (if (eq? _%$%predicates423098423109%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates423098423109%_))
             (_%sources423124%_
              (if (eq? _%$%sources423099423111%_ absent-value)
                  '#f
                  _%$%sources423099423111%_))
             (_%facts423126%_
              (if (eq? _%$%facts423100423113%_ absent-value)
                  '()
                  _%$%facts423100423113%_))
             (_%loops423129%_
              (if (eq? _%$%loops423101423115%_ absent-value)
                  '()
                  _%$%loops423101423115%_))
             (_%table423148%_
              (let ((_%val423145%_ _%table423118%_))
                (if (##structure-direct-instance-of?
                     _%val423145%_
                     'gxc#arithmetic-table::t)
                    _%val423145%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-table? val)
                         _%val423145%_))
                      '#!void))))
             (_%rules423153%_
              (let ((_g424696_ _%rules423120%_))
                (if (##structure-direct-instance-of? _g424696_ 'HashTable::t)
                    _g424696_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g424696_)))))
             (_%predicates423159%_
              (let ((_%val423156%_ _%predicates423122%_))
                (if (procedure? _%val423156%_)
                    _%val423156%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(procedure? val)
                         _%val423156%_))
                      '#!void))))
             (_%sources423170%_
              (let ((_%val423162%_ _%sources423124%_))
                (if (or (not _%val423162%_)
                        (##structure-direct-instance-of?
                         _%val423162%_
                         'HashTable::t))
                    _%val423162%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         _%val423162%_))
                      '#!void)))))
        (gxc#__make-::arithmetic__%
         '#f
         _%table423148%_
         _%rules423153%_
         _%predicates423159%_
         _%sources423170%_
         _%facts423126%_
         _%loops423129%_))))
  (define gxc#make-::arithmetic__@
    (letrec ((_g424735_
              (lambda (_g424736_
                       #!optional
                       (_g424738_ '#!missing-argument)
                       #!rest
                       _g424737_)
                (if (##vector? _g424736_)
                    (let _g424739_ ((_g424741_ _g424738_) (_g424742_ #f))
                      (cond ((##not (##pair? _g424741_))
                             (##apply gxc#make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g424738_))
                            ((##keyword? (##car _g424741_))
                             (let _g424740_ ((_g424741_ _g424741_)
                                             (_g424729_ absent-value)
                                             (_g424730_ absent-value)
                                             (_g424731_ absent-value)
                                             (_g424732_ absent-value)
                                             (_g424733_ absent-value)
                                             (_g424734_ absent-value))
                               (if (##pair? _g424741_)
                                   (let ((_g424743_ (##car _g424741_))
                                         (_g424744_ (##cdr _g424741_)))
                                     (cond ((##not (##pair? _g424744_))
                                            (##apply keyword-dispatch
                                                     _g424736_
                                                     _g424735_
                                                     _g424738_))
                                           ((and (##eq? _g424743_ 'table:)
                                                 (##eq? _g424729_
                                                        absent-value))
                                            (_g424740_
                                             (##cdr _g424744_)
                                             (##car _g424744_)
                                             _g424730_
                                             _g424731_
                                             _g424732_
                                             _g424733_
                                             _g424734_))
                                           ((and (##eq? _g424743_ 'rules:)
                                                 (##eq? _g424730_
                                                        absent-value))
                                            (_g424740_
                                             (##cdr _g424744_)
                                             _g424729_
                                             (##car _g424744_)
                                             _g424731_
                                             _g424732_
                                             _g424733_
                                             _g424734_))
                                           ((and (##eq? _g424743_ 'predicates:)
                                                 (##eq? _g424731_
                                                        absent-value))
                                            (_g424740_
                                             (##cdr _g424744_)
                                             _g424729_
                                             _g424730_
                                             (##car _g424744_)
                                             _g424732_
                                             _g424733_
                                             _g424734_))
                                           ((and (##eq? _g424743_ 'sources:)
                                                 (##eq? _g424732_
                                                        absent-value))
                                            (_g424740_
                                             (##cdr _g424744_)
                                             _g424729_
                                             _g424730_
                                             _g424731_
                                             (##car _g424744_)
                                             _g424733_
                                             _g424734_))
                                           ((and (##eq? _g424743_ 'facts:)
                                                 (##eq? _g424733_
                                                        absent-value))
                                            (_g424740_
                                             (##cdr _g424744_)
                                             _g424729_
                                             _g424730_
                                             _g424731_
                                             _g424732_
                                             (##car _g424744_)
                                             _g424734_))
                                           ((and (##eq? _g424743_ 'loops:)
                                                 (##eq? _g424734_
                                                        absent-value))
                                            (_g424740_
                                             (##cdr _g424744_)
                                             _g424729_
                                             _g424730_
                                             _g424731_
                                             _g424732_
                                             _g424733_
                                             (##car _g424744_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g424736_
                                                     _g424735_
                                                     _g424738_))))
                                   (if _g424742_
                                       (begin
                                         (##set-cdr! _g424742_ '())
                                         (##apply gxc#make-::arithmetic__%
                                                  #f
                                                  _g424729_
                                                  _g424730_
                                                  _g424731_
                                                  _g424732_
                                                  _g424733_
                                                  _g424734_
                                                  _g424738_))
                                       (gxc#make-::arithmetic__%
                                        #f
                                        _g424729_
                                        _g424730_
                                        _g424731_
                                        _g424732_
                                        _g424733_
                                        _g424734_)))))
                            ((or (##eq? (##car _g424741_) '#!key)
                                 (##eq? (##car _g424741_) '#!rest))
                             (##apply keyword-dispatch
                                      _g424736_
                                      _g424735_
                                      _g424738_))
                            (else (_g424739_ (##cdr _g424741_) _g424741_))))
                    (##apply gxc#make-::arithmetic__%
                             _g424736_
                             (symbolic-table-ref
                              _g424736_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g424736_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g424736_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g424736_
                              'sources:
                              absent-value)
                             (symbolic-table-ref
                              _g424736_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g424736_
                              'loops:
                              absent-value)
                             (if (##eq? _g424738_ '#!missing-argument)
                                 _g424737_
                                 (##cons _g424738_ _g424737_)))))))
      _g424735_))
  (define gxc#make-::arithmetic
    (lambda _%$%args423102423190%_
      (gxc#make-::arithmetic__@
       '#(loops: table: facts: sources: rules: predicates:)
       _%$%args423102423190%_)))
  (define gxc#__::arithmetic-table-set!
    (lambda (_%$obj423070%_ _%table423071%_)
      (let* ((_%$obj423080%_ _%$obj423070%_) (_%table423085%_ _%table423071%_))
        (##unchecked-structure-set!
         _%$obj423080%_
         _%table423085%_
         '1
         '#f
         '#f))))
  (define gxc#::arithmetic-table-set!
    (lambda (_%$obj423038%_ _%table423039%_)
      (let* ((_%$obj423052%_
              (let ((_%val423049%_ _%$obj423038%_))
                (if (##structure-direct-instance-of?
                     _%val423049%_
                     'gxc#::arithmetic::t)
                    _%val423049%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(::arithmetic? val)
                         _%val423049%_))
                      '#!void))))
             (_%table423060%_
              (let ((_%val423057%_ _%table423039%_))
                (if (##structure-direct-instance-of?
                     _%val423057%_
                     'gxc#arithmetic-table::t)
                    _%val423057%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(arithmetic-table? val)
                         _%val423057%_))
                      '#!void)))))
        (gxc#__::arithmetic-table-set! _%$obj423052%_ _%table423060%_))))
  (define gxc#__::arithmetic-rules-set!
    (lambda (_%$obj423013%_ _%rules423014%_)
      (let* ((_%$obj423023%_ _%$obj423013%_) (_%rules423028%_ _%rules423014%_))
        (##unchecked-structure-set!
         _%$obj423023%_
         _%rules423028%_
         '2
         '#f
         '#f))))
  (define gxc#::arithmetic-rules-set!
    (lambda (_%$obj422984%_ _%rules422985%_)
      (let* ((_%$obj422998%_
              (let ((_%val422995%_ _%$obj422984%_))
                (if (##structure-direct-instance-of?
                     _%val422995%_
                     'gxc#::arithmetic::t)
                    _%val422995%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(::arithmetic? val)
                         _%val422995%_))
                      '#!void))))
             (_%rules423003%_
              (let ((_g424697_ _%rules422985%_))
                (if (##structure-direct-instance-of? _g424697_ 'HashTable::t)
                    _g424697_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g424697_))))))
        (gxc#__::arithmetic-rules-set! _%$obj422998%_ _%rules423003%_))))
  (define gxc#__::arithmetic-predicates-set!
    (lambda (_%$obj422959%_ _%predicates422960%_)
      (let* ((_%$obj422969%_ _%$obj422959%_)
             (_%predicates422974%_ _%predicates422960%_))
        (##unchecked-structure-set!
         _%$obj422969%_
         _%predicates422974%_
         '3
         '#f
         '#f))))
  (define gxc#::arithmetic-predicates-set!
    (lambda (_%$obj422927%_ _%predicates422928%_)
      (let* ((_%$obj422941%_
              (let ((_%val422938%_ _%$obj422927%_))
                (if (##structure-direct-instance-of?
                     _%val422938%_
                     'gxc#::arithmetic::t)
                    _%val422938%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(::arithmetic? val)
                         _%val422938%_))
                      '#!void))))
             (_%predicates422949%_
              (let ((_%val422946%_ _%predicates422928%_))
                (if (procedure? _%val422946%_)
                    _%val422946%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(procedure? val)
                         _%val422946%_))
                      '#!void)))))
        (gxc#__::arithmetic-predicates-set!
         _%$obj422941%_
         _%predicates422949%_))))
  (define gxc#__::arithmetic-sources-set!
    (lambda (_%$obj422902%_ _%sources422903%_)
      (let* ((_%$obj422912%_ _%$obj422902%_)
             (_%sources422917%_ _%sources422903%_))
        (##unchecked-structure-set!
         _%$obj422912%_
         _%sources422917%_
         '4
         '#f
         '#f))))
  (define gxc#::arithmetic-sources-set!
    (lambda (_%$obj422864%_ _%sources422866%_)
      (let* ((_%$obj422879%_
              (let ((_%val422876%_ _%$obj422864%_))
                (if (##structure-direct-instance-of?
                     _%val422876%_
                     'gxc#::arithmetic::t)
                    _%val422876%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(::arithmetic? val)
                         _%val422876%_))
                      '#!void))))
             (_%sources422892%_
              (let ((_%val422884%_ _%sources422866%_))
                (if (or (not _%val422884%_)
                        (##structure-direct-instance-of?
                         _%val422884%_
                         'HashTable::t))
                    _%val422884%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         _%val422884%_))
                      '#!void)))))
        (gxc#__::arithmetic-sources-set! _%$obj422879%_ _%sources422892%_))))
  (define gxc#::arithmetic-bind-methods!
    (let ((__tmp424745
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#if
                gxc#arithmetic-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#call
                gxc#arithmetic-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#begin-annotation
                gxc#arithmetic-annotation%))
             (let () (##fast-call __seal-class! gxc#::arithmetic::t)))))
      (##fast-call make-atomic-promise __tmp424745)))
  (define gxc#__apply-arithmetic__%
    (lambda (_%@@keywords422744%_
             _%$%table422738422745%_
             _%$%rules422739422746%_
             _%$%predicates422740422747%_
             _%$%sources422741422748%_
             _%stx422749%_)
      (let* ((_%table422751%_
              (if (eq? _%$%table422738422745%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table422738422745%_))
             (_%rules422753%_
              (if (eq? _%$%rules422739422746%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules422739422746%_))
             (_%predicates422755%_
              (if (eq? _%$%predicates422740422747%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates422740422747%_))
             (_%sources422757%_
              (if (eq? _%$%sources422741422748%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources422741422748%_))
             (_%table422770%_ _%table422751%_)
             (_%rules422775%_ _%rules422753%_)
             (_%predicates422778%_ _%predicates422755%_)
             (_%sources422781%_ _%sources422757%_))
        (force gxc#::arithmetic-bind-methods!)
        (let* ((_%self422845%_
                (let* ((_%table422791%_ _%table422770%_)
                       (_%rules422794%_ _%rules422775%_)
                       (_%predicates422797%_ _%predicates422778%_)
                       (_%sources422800%_ _%sources422781%_)
                       (_%facts422803%_ '())
                       (_%loops422806%_ '())
                       (_%table422813%_
                        (let ((_%val422810%_ _%table422791%_)) _%val422810%_))
                       (_%rules422824%_ _%rules422794%_)
                       (_%predicates422830%_
                        (let ((_%val422827%_ _%predicates422797%_))
                          _%val422827%_))
                       (_%sources422841%_ _%sources422800%_))
                  (gxc#__make-::arithmetic__%
                   '#f
                   _%table422813%_
                   _%rules422824%_
                   _%predicates422830%_
                   _%sources422841%_
                   _%facts422803%_
                   _%loops422806%_)))
               (__tmp424746
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self422845%_
                     _%stx422749%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp424746
           gxc#current-compile-method
           _%self422845%_)))))
  (define gxc#__apply-arithmetic__@
    (letrec ((_g424751_
              (lambda (_g424752_
                       #!optional
                       (_g424754_ '#!missing-argument)
                       #!rest
                       _g424753_)
                (if (##vector? _g424752_)
                    (let _g424755_ ((_g424757_ _g424754_) (_g424758_ #f))
                      (cond ((##not (##pair? _g424757_))
                             (##apply gxc#__apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g424754_))
                            ((##keyword? (##car _g424757_))
                             (let _g424756_ ((_g424757_ _g424757_)
                                             (_g424747_ absent-value)
                                             (_g424748_ absent-value)
                                             (_g424749_ absent-value)
                                             (_g424750_ absent-value))
                               (if (##pair? _g424757_)
                                   (let ((_g424759_ (##car _g424757_))
                                         (_g424760_ (##cdr _g424757_)))
                                     (cond ((##not (##pair? _g424760_))
                                            (##apply keyword-dispatch
                                                     _g424752_
                                                     _g424751_
                                                     _g424754_))
                                           ((and (##eq? _g424759_ 'table:)
                                                 (##eq? _g424747_
                                                        absent-value))
                                            (_g424756_
                                             (##cdr _g424760_)
                                             (##car _g424760_)
                                             _g424748_
                                             _g424749_
                                             _g424750_))
                                           ((and (##eq? _g424759_ 'rules:)
                                                 (##eq? _g424748_
                                                        absent-value))
                                            (_g424756_
                                             (##cdr _g424760_)
                                             _g424747_
                                             (##car _g424760_)
                                             _g424749_
                                             _g424750_))
                                           ((and (##eq? _g424759_ 'predicates:)
                                                 (##eq? _g424749_
                                                        absent-value))
                                            (_g424756_
                                             (##cdr _g424760_)
                                             _g424747_
                                             _g424748_
                                             (##car _g424760_)
                                             _g424750_))
                                           ((and (##eq? _g424759_ 'sources:)
                                                 (##eq? _g424750_
                                                        absent-value))
                                            (_g424756_
                                             (##cdr _g424760_)
                                             _g424747_
                                             _g424748_
                                             _g424749_
                                             (##car _g424760_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g424752_
                                                     _g424751_
                                                     _g424754_))))
                                   (if _g424758_
                                       (begin
                                         (##set-cdr! _g424758_ '())
                                         (##apply gxc#__apply-arithmetic__%
                                                  #f
                                                  _g424747_
                                                  _g424748_
                                                  _g424749_
                                                  _g424750_
                                                  _g424754_))
                                       (gxc#__apply-arithmetic__%
                                        #f
                                        _g424747_
                                        _g424748_
                                        _g424749_
                                        _g424750_)))))
                            ((or (##eq? (##car _g424757_) '#!key)
                                 (##eq? (##car _g424757_) '#!rest))
                             (##apply keyword-dispatch
                                      _g424752_
                                      _g424751_
                                      _g424754_))
                            (else (_g424755_ (##cdr _g424757_) _g424757_))))
                    (##apply gxc#__apply-arithmetic__%
                             _g424752_
                             (symbolic-table-ref
                              _g424752_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g424752_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g424752_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g424752_
                              'sources:
                              absent-value)
                             (if (##eq? _g424754_ '#!missing-argument)
                                 _g424753_
                                 (##cons _g424754_ _g424753_)))))))
      _g424751_))
  (define gxc#__apply-arithmetic
    (lambda _%$%args422742422860%_
      (gxc#__apply-arithmetic__@
       '#(#f table: #f sources: rules: predicates:)
       _%$%args422742422860%_)))
  (define gxc#apply-arithmetic__%
    (lambda (_%@@keywords422662%_
             _%$%table422656422663%_
             _%$%rules422657422664%_
             _%$%predicates422658422665%_
             _%$%sources422659422666%_
             _%stx422667%_)
      (let* ((_%table422670%_
              (if (eq? _%$%table422656422663%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table422656422663%_))
             (_%rules422672%_
              (if (eq? _%$%rules422657422664%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules422657422664%_))
             (_%predicates422674%_
              (if (eq? _%$%predicates422658422665%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates422658422665%_))
             (_%sources422676%_
              (if (eq? _%$%sources422659422666%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources422659422666%_))
             (_%table422692%_
              (let ((_%val422689%_ _%table422670%_))
                (if (##structure-direct-instance-of?
                     _%val422689%_
                     'gxc#arithmetic-table::t)
                    _%val422689%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-arithmetic.ss\"@36.45-36.50"
                         '(arithmetic-table? val)
                         _%val422689%_))
                      '#!void))))
             (_%rules422697%_
              (let ((_g424698_ _%rules422672%_))
                (if (##structure-direct-instance-of? _g424698_ 'HashTable::t)
                    _g424698_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g424698_)))))
             (_%predicates422703%_
              (let ((_%val422700%_ _%predicates422674%_))
                (if (procedure? _%val422700%_)
                    _%val422700%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-arithmetic
                         '(procedure? val)
                         _%val422700%_))
                      '#!void))))
             (_%sources422714%_
              (let ((_%val422706%_ _%sources422676%_))
                (if (or (not _%val422706%_)
                        (##structure-direct-instance-of?
                         _%val422706%_
                         'HashTable::t))
                    _%val422706%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-arithmetic.ss\"@36.96-36.103"
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         _%val422706%_))
                      '#!void)))))
        (gxc#__apply-arithmetic__%
         '#f
         _%table422692%_
         _%rules422697%_
         _%predicates422703%_
         _%sources422714%_
         _%stx422667%_))))
  (define gxc#apply-arithmetic__@
    (letrec ((_g424765_
              (lambda (_g424766_
                       #!optional
                       (_g424768_ '#!missing-argument)
                       #!rest
                       _g424767_)
                (if (##vector? _g424766_)
                    (let _g424769_ ((_g424771_ _g424768_) (_g424772_ #f))
                      (cond ((##not (##pair? _g424771_))
                             (##apply gxc#apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g424768_))
                            ((##keyword? (##car _g424771_))
                             (let _g424770_ ((_g424771_ _g424771_)
                                             (_g424761_ absent-value)
                                             (_g424762_ absent-value)
                                             (_g424763_ absent-value)
                                             (_g424764_ absent-value))
                               (if (##pair? _g424771_)
                                   (let ((_g424773_ (##car _g424771_))
                                         (_g424774_ (##cdr _g424771_)))
                                     (cond ((##not (##pair? _g424774_))
                                            (##apply keyword-dispatch
                                                     _g424766_
                                                     _g424765_
                                                     _g424768_))
                                           ((and (##eq? _g424773_ 'table:)
                                                 (##eq? _g424761_
                                                        absent-value))
                                            (_g424770_
                                             (##cdr _g424774_)
                                             (##car _g424774_)
                                             _g424762_
                                             _g424763_
                                             _g424764_))
                                           ((and (##eq? _g424773_ 'rules:)
                                                 (##eq? _g424762_
                                                        absent-value))
                                            (_g424770_
                                             (##cdr _g424774_)
                                             _g424761_
                                             (##car _g424774_)
                                             _g424763_
                                             _g424764_))
                                           ((and (##eq? _g424773_ 'predicates:)
                                                 (##eq? _g424763_
                                                        absent-value))
                                            (_g424770_
                                             (##cdr _g424774_)
                                             _g424761_
                                             _g424762_
                                             (##car _g424774_)
                                             _g424764_))
                                           ((and (##eq? _g424773_ 'sources:)
                                                 (##eq? _g424764_
                                                        absent-value))
                                            (_g424770_
                                             (##cdr _g424774_)
                                             _g424761_
                                             _g424762_
                                             _g424763_
                                             (##car _g424774_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g424766_
                                                     _g424765_
                                                     _g424768_))))
                                   (if _g424772_
                                       (begin
                                         (##set-cdr! _g424772_ '())
                                         (##apply gxc#apply-arithmetic__%
                                                  #f
                                                  _g424761_
                                                  _g424762_
                                                  _g424763_
                                                  _g424764_
                                                  _g424768_))
                                       (gxc#apply-arithmetic__%
                                        #f
                                        _g424761_
                                        _g424762_
                                        _g424763_
                                        _g424764_)))))
                            ((or (##eq? (##car _g424771_) '#!key)
                                 (##eq? (##car _g424771_) '#!rest))
                             (##apply keyword-dispatch
                                      _g424766_
                                      _g424765_
                                      _g424768_))
                            (else (_g424769_ (##cdr _g424771_) _g424771_))))
                    (##apply gxc#apply-arithmetic__%
                             _g424766_
                             (symbolic-table-ref
                              _g424766_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g424766_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g424766_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g424766_
                              'sources:
                              absent-value)
                             (if (##eq? _g424768_ '#!missing-argument)
                                 _g424767_
                                 (##cons _g424768_ _g424767_)))))))
      _g424765_))
  (define gxc#apply-arithmetic
    (lambda _%$%args422660422734%_
      (gxc#apply-arithmetic__@
       '#(#f table: #f sources: rules: predicates:)
       _%$%args422660422734%_)))
  (define gxc#__make-arithmetic-context__%
    (lambda (_%rules421823%_ _%predicates421824%_ _%sources421825%_)
      (let ((_%rules421834%_ _%rules421823%_))
        (letrec* ((_%sums421846%_
                   (let* ((_%rules422633%_ _%rules421834%_)
                          (_%rules422637%_ _%rules422633%_))
                     (##fast-call gxc#__loop-index-sums _%rules422637%_)))
                  (_%equalities421849%_
                   (let ((__tmp424776
                          (lambda (_%rule422538%_)
                            (let* ((_%$%rule422539422555%_ _%rule422538%_)
                                   (_%$%else422541422563%_ (lambda () '#f))
                                   (_%$%K422543422568%_
                                    (lambda (_%op422566%_) _%op422566%_)))
                              (if (pair? _%$%rule422539422555%_)
                                  (let ((_%$%tl422545422571%_
                                         (##cdr _%$%rule422539422555%_)))
                                    (if (pair? _%$%tl422545422571%_)
                                        (let ((_%$%hd422546422574%_
                                               (##car _%$%tl422545422571%_))
                                              (_%$%tl422547422576%_
                                               (##cdr _%$%tl422545422571%_)))
                                          (if (pair? _%$%hd422546422574%_)
                                              (let ((_%$%hd422550422579%_
                                                     (##car _%$%hd422546422574%_))
                                                    (_%$%tl422551422581%_
                                                     (##cdr _%$%hd422546422574%_)))
                                                (if (##eq? _%$%hd422550422579%_
                                                           'index-equality)
                                                    (if (pair? _%$%tl422551422581%_)
                                                        (let ((_%$%hd422552422584%_
                                                               (##car _%$%tl422551422581%_))
                                                              (_%$%tl422553422586%_
                                                               (##cdr _%$%tl422551422581%_)))
                                                          (let ((_%op422589%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd422552422584%_))
                    (if (null? _%$%tl422553422586%_)
                        (if (pair? _%$%tl422547422576%_)
                            (let ((_%$%hd422548422591%_
                                   (##car _%$%tl422547422576%_))
                                  (_%$%tl422549422593%_
                                   (##cdr _%$%tl422547422576%_)))
                              (if (null? _%$%hd422548422591%_)
                                  (if (null? _%$%tl422549422593%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K422543422568%_ _%op422589%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else422541422563%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else422541422563%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else422541422563%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else422541422563%_)))))
                (let () (declare (not safe)) (_%$%else422541422563%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else422541422563%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else422541422563%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else422541422563%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else422541422563%_))))))
                         (__tmp424775
                          (let* ((_%h422603%_ _%rules421834%_)
                                 (_%key422606%_ 'index-equality)
                                 (_%default422609%_ '())
                                 (_%key422631%_
                                  (let ((_%owner422623%_ _%h422603%_)
                                        (_%candidate422625%_ _%key422606%_))
                                    _%candidate422625%_)))
                            (##fast-call
                             __hash-ref__case1
                             _%h422603%_
                             _%key422631%_
                             _%default422609%_))))
                     (##fast-call filter-map__0 __tmp424776 __tmp424775))))
          (let ((_%calls421851%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results421852%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%domains421853%_ '()))
            (for-each
             (lambda (_%rule421855%_)
               (let* ((_%$%rule421856421886%_ _%rule421855%_)
                      (_%$%else421858421894%_ (lambda () '#!void))
                      (_%$%K421860422119%_
                       (lambda (_%obligation421897%_
                                _%result421898%_
                                _%guarded421899%_
                                _%direct421900%_
                                _%domain421901%_
                                _%maximum421902%_
                                _%minimum421903%_
                                _%name421904%_)
                         (let* ((_%h421919%_ _%calls421851%_)
                                (_%key421922%_ _%name421904%_)
                                (_%update422031%_
                                 (lambda (_%$%g421924421926%_)
                                   (cons (let* ((_%operator421929%_
                                                 _%name421904%_)
                                                (_%minimum421932%_
                                                 _%minimum421903%_)
                                                (_%maximum421935%_
                                                 _%maximum421902%_)
                                                (_%domain421938%_
                                                 _%domain421901%_)
                                                (_%direct421941%_
                                                 _%direct421900%_)
                                                (_%guarded421944%_
                                                 _%guarded421899%_)
                                                (_%result421947%_
                                                 _%result421898%_)
                                                (_%obligation421950%_
                                                 _%obligation421897%_)
                                                (_%operator421957%_
                                                 (let ((_%val421954%_
                                                        _%operator421929%_))
                                                   (if (symbol? _%val421954%_)
                                                       _%val421954%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '(symbol? val)
                                                            _%val421954%_))
                                                         '#!void))))
                                                (_%minimum421976%_
                                                 (let ((_%val421973%_
                                                        _%minimum421932%_))
                                                   (if (fixnum? _%val421973%_)
                                                       _%val421973%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '(fixnum? val)
                                                            _%val421973%_))
                                                         '#!void))))
                                                (_%maximum421987%_
                                                 (let ((_%val421979%_
                                                        _%maximum421935%_))
                                                   (if (or (not _%val421979%_)
                                                           (fixnum? _%val421979%_))
                                                       _%val421979%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '((lambda (val)
                                                                (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (fixnum? val)))
                      val)
                    _%val421979%_))
                 '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%domain421993%_
                                                 (let ((_%val421990%_
                                                        _%domain421938%_))
                                                   (if (symbol? _%val421990%_)
                                                       _%val421990%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '(symbol? val)
                                                            _%val421990%_))
                                                         '#!void))))
                                                (_%direct421999%_
                                                 (let ((_%val421996%_
                                                        _%direct421941%_))
                                                   (if (symbol? _%val421996%_)
                                                       _%val421996%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '(symbol? val)
                                                            _%val421996%_))
                                                         '#!void))))
                                                (_%guarded422010%_
                                                 (let ((_%val422002%_
                                                        _%guarded421944%_))
                                                   (if (or (not _%val422002%_)
                                                           (symbol? _%val422002%_))
                                                       _%val422002%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '((lambda (val)
                                                                (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (symbol? val)))
                      val)
                    _%val422002%_))
                 '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%result422016%_
                                                 (let ((_%val422013%_
                                                        _%result421947%_))
                                                   (if (symbol? _%val422013%_)
                                                       _%val422013%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '(symbol? val)
                                                            _%val422013%_))
                                                         '#!void))))
                                                (_%obligation422027%_
                                                 (let ((_%val422019%_
                                                        _%obligation421950%_))
                                                   (if (or (not _%val422019%_)
                                                           (symbol? _%val422019%_))
                                                       _%val422019%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (__raise-contract-violation
                                                            'gerbil/compiler/optimize-arithmetic
                                                            '((lambda (val)
                                                                (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (symbol? val)))
                      val)
                    _%val422019%_))
                 '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gxc#__make-arithmetic-entry
                                            _%operator421957%_
                                            _%minimum421976%_
                                            _%maximum421987%_
                                            _%domain421993%_
                                            _%direct421999%_
                                            _%guarded422010%_
                                            _%result422016%_
                                            _%obligation422027%_))
                                         _%$%g421924421926%_)))
                                (_%default422034%_ '())
                                (_%key422056%_
                                 (let ((_%owner422048%_ _%h421919%_)
                                       (_%candidate422050%_ _%key421922%_))
                                   _%candidate422050%_))
                                (_%update422072%_
                                 (let ((_%owner422058%_ _%h421919%_)
                                       (_%candidate422060%_ _%update422031%_))
                                   _%candidate422060%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h421919%_
                            _%key422056%_
                            _%update422072%_
                            _%default422034%_))
                         (let* ((_%h422079%_ _%results421852%_)
                                (_%key422082%_ _%direct421900%_)
                                (_%value422085%_ _%result421898%_)
                                (_%key422107%_
                                 (let ((_%owner422099%_ _%h422079%_)
                                       (_%candidate422101%_ _%key422082%_))
                                   _%candidate422101%_))
                                (_%value422117%_
                                 (let ((_%owner422109%_ _%h422079%_)
                                       (_%candidate422111%_ _%value422085%_))
                                   _%candidate422111%_)))
                           (##fast-call
                            __hash-put!
                            _%h422079%_
                            _%key422107%_
                            _%value422117%_))
                         (if (memq _%domain421901%_ _%domains421853%_)
                             '#!void
                             (set! _%domains421853%_
                                   (cons _%domain421901%_
                                         _%domains421853%_))))))
                 (if (pair? _%$%rule421856421886%_)
                     (let ((_%$%tl421862422122%_
                            (##cdr _%$%rule421856421886%_)))
                       (if (pair? _%$%tl421862422122%_)
                           (let ((_%$%hd421863422125%_
                                  (##car _%$%tl421862422122%_))
                                 (_%$%tl421864422127%_
                                  (##cdr _%$%tl421862422122%_)))
                             (if (pair? _%$%hd421863422125%_)
                                 (let ((_%$%hd421867422130%_
                                        (##car _%$%hd421863422125%_))
                                       (_%$%tl421868422132%_
                                        (##cdr _%$%hd421863422125%_)))
                                   (if (##eq? _%$%hd421867422130%_
                                              'arithmetic-operation)
                                       (if (pair? _%$%tl421868422132%_)
                                           (let ((_%$%hd421869422135%_
                                                  (##car _%$%tl421868422132%_))
                                                 (_%$%tl421870422137%_
                                                  (##cdr _%$%tl421868422132%_)))
                                             (let ((_%name422140%_
                                                    _%$%hd421869422135%_))
                                               (if (pair? _%$%tl421870422137%_)
                                                   (let ((_%$%hd421871422142%_
                                                          (##car _%$%tl421870422137%_))
                                                         (_%$%tl421872422144%_
                                                          (##cdr _%$%tl421870422137%_)))
                                                     (let ((_%minimum422147%_
                                                            _%$%hd421871422142%_))
                                                       (if (pair? _%$%tl421872422144%_)
                                                           (let ((_%$%hd421873422149%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl421872422144%_))
                         (_%$%tl421874422151%_ (##cdr _%$%tl421872422144%_)))
                     (let ((_%maximum422154%_ _%$%hd421873422149%_))
                       (if (pair? _%$%tl421874422151%_)
                           (let ((_%$%hd421875422156%_
                                  (##car _%$%tl421874422151%_))
                                 (_%$%tl421876422158%_
                                  (##cdr _%$%tl421874422151%_)))
                             (let ((_%domain422161%_ _%$%hd421875422156%_))
                               (if (pair? _%$%tl421876422158%_)
                                   (let ((_%$%hd421877422163%_
                                          (##car _%$%tl421876422158%_))
                                         (_%$%tl421878422165%_
                                          (##cdr _%$%tl421876422158%_)))
                                     (let ((_%direct422168%_
                                            _%$%hd421877422163%_))
                                       (if (pair? _%$%tl421878422165%_)
                                           (let ((_%$%hd421879422170%_
                                                  (##car _%$%tl421878422165%_))
                                                 (_%$%tl421880422172%_
                                                  (##cdr _%$%tl421878422165%_)))
                                             (let ((_%guarded422175%_
                                                    _%$%hd421879422170%_))
                                               (if (pair? _%$%tl421880422172%_)
                                                   (let ((_%$%hd421881422177%_
                                                          (##car _%$%tl421880422172%_))
                                                         (_%$%tl421882422179%_
                                                          (##cdr _%$%tl421880422172%_)))
                                                     (let ((_%result422182%_
                                                            _%$%hd421881422177%_))
                                                       (if (pair? _%$%tl421882422179%_)
                                                           (let ((_%$%hd421883422184%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl421882422179%_))
                         (_%$%tl421884422186%_ (##cdr _%$%tl421882422179%_)))
                     (let ((_%obligation422189%_ _%$%hd421883422184%_))
                       (if (null? _%$%tl421884422186%_)
                           (if (pair? _%$%tl421864422127%_)
                               (let ((_%$%hd421865422191%_
                                      (##car _%$%tl421864422127%_))
                                     (_%$%tl421866422193%_
                                      (##cdr _%$%tl421864422127%_)))
                                 (if (null? _%$%hd421865422191%_)
                                     (if (null? _%$%tl421866422193%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K421860422119%_
                                            _%obligation422189%_
                                            _%result422182%_
                                            _%guarded422175%_
                                            _%direct422168%_
                                            _%domain422161%_
                                            _%maximum422154%_
                                            _%minimum422147%_
                                            _%name422140%_))
                                         '#!void)
                                     '#!void))
                               '#!void)
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)))
                                   '#!void)))
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h422203%_ _%rules421834%_)
                    (_%key422206%_ 'arithmetic-operation)
                    (_%default422209%_ '())
                    (_%key422231%_
                     (let ((_%owner422223%_ _%h422203%_)
                           (_%candidate422225%_ _%key422206%_))
                       _%candidate422225%_)))
               (##fast-call
                __hash-ref__case1
                _%h422203%_
                _%key422231%_
                _%default422209%_)))
            (for-each
             (lambda (_%rule422233%_)
               (let* ((_%$%rule422234422254%_ _%rule422233%_)
                      (_%$%else422236422262%_ (lambda () '#!void))
                      (_%$%K422238422377%_
                       (lambda (_%domain422265%_
                                _%operator422266%_
                                _%variant422267%_)
                         (for-each
                          (lambda (_%entry422269%_)
                            (if (eq? _%domain422265%_
                                     (##direct-structure-ref
                                      _%entry422269%_
                                      '4
                                      gxc#arithmetic-entry::t
                                      '#f))
                                (let* ((_%h422284%_ _%calls421851%_)
                                       (_%key422287%_ _%variant422267%_)
                                       (_%update422294%_
                                        (lambda (_%$%g422289422291%_)
                                          (cons _%entry422269%_
                                                _%$%g422289422291%_)))
                                       (_%default422297%_ '())
                                       (_%key422322%_
                                        (let ((_%owner422314%_ _%h422284%_)
                                              (_%candidate422316%_
                                               _%key422287%_))
                                          _%candidate422316%_))
                                       (_%update422338%_
                                        (let ((_%owner422324%_ _%h422284%_)
                                              (_%candidate422326%_
                                               _%update422294%_))
                                          _%candidate422326%_)))
                                  (##fast-call
                                   __hash-update!__case1
                                   _%h422284%_
                                   _%key422322%_
                                   _%update422338%_
                                   _%default422297%_))
                                '#!void))
                          (let* ((_%h422347%_ _%calls421851%_)
                                 (_%key422350%_ _%operator422266%_)
                                 (_%default422353%_ '())
                                 (_%key422375%_
                                  (let ((_%owner422367%_ _%h422347%_)
                                        (_%candidate422369%_ _%key422350%_))
                                    _%candidate422369%_)))
                            (##fast-call
                             __hash-ref__case1
                             _%h422347%_
                             _%key422375%_
                             _%default422353%_))))))
                 (if (pair? _%$%rule422234422254%_)
                     (let ((_%$%tl422240422380%_
                            (##cdr _%$%rule422234422254%_)))
                       (if (pair? _%$%tl422240422380%_)
                           (let ((_%$%hd422241422383%_
                                  (##car _%$%tl422240422380%_))
                                 (_%$%tl422242422385%_
                                  (##cdr _%$%tl422240422380%_)))
                             (if (pair? _%$%hd422241422383%_)
                                 (let ((_%$%hd422245422388%_
                                        (##car _%$%hd422241422383%_))
                                       (_%$%tl422246422390%_
                                        (##cdr _%$%hd422241422383%_)))
                                   (if (##eq? _%$%hd422245422388%_
                                              'arithmetic-variant)
                                       (if (pair? _%$%tl422246422390%_)
                                           (let ((_%$%hd422247422393%_
                                                  (##car _%$%tl422246422390%_))
                                                 (_%$%tl422248422395%_
                                                  (##cdr _%$%tl422246422390%_)))
                                             (let ((_%variant422398%_
                                                    _%$%hd422247422393%_))
                                               (if (pair? _%$%tl422248422395%_)
                                                   (let ((_%$%hd422249422400%_
                                                          (##car _%$%tl422248422395%_))
                                                         (_%$%tl422250422402%_
                                                          (##cdr _%$%tl422248422395%_)))
                                                     (let ((_%operator422405%_
                                                            _%$%hd422249422400%_))
                                                       (if (pair? _%$%tl422250422402%_)
                                                           (let ((_%$%hd422251422407%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl422250422402%_))
                         (_%$%tl422252422409%_ (##cdr _%$%tl422250422402%_)))
                     (let ((_%domain422412%_ _%$%hd422251422407%_))
                       (if (null? _%$%tl422252422409%_)
                           (if (pair? _%$%tl422242422385%_)
                               (let ((_%$%hd422243422414%_
                                      (##car _%$%tl422242422385%_))
                                     (_%$%tl422244422416%_
                                      (##cdr _%$%tl422242422385%_)))
                                 (if (null? _%$%hd422243422414%_)
                                     (if (null? _%$%tl422244422416%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K422238422377%_
                                            _%domain422412%_
                                            _%operator422405%_
                                            _%variant422398%_))
                                         '#!void)
                                     '#!void))
                               '#!void)
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h422426%_ _%rules421834%_)
                    (_%key422429%_ 'arithmetic-variant)
                    (_%default422432%_ '())
                    (_%key422454%_
                     (let ((_%owner422446%_ _%h422426%_)
                           (_%candidate422448%_ _%key422429%_))
                       _%candidate422448%_)))
               (##fast-call
                __hash-ref__case1
                _%h422426%_
                _%key422454%_
                _%default422432%_)))
            (if (pair? _%domains421853%_)
                (let* ((_%table422485%_
                        (let* ((_%calls422456%_ _%calls421851%_)
                               (_%results422459%_ _%results421852%_)
                               (_%domains422462%_ _%domains421853%_)
                               (_%sums422465%_ _%sums421846%_)
                               (_%equalities422468%_ _%equalities421849%_)
                               (_%calls422472%_ _%calls422456%_)
                               (_%results422481%_ _%results422459%_))
                          (gxc#__make-arithmetic-table
                           _%calls422472%_
                           _%results422481%_
                           _%domains422462%_
                           _%sums422465%_
                           _%equalities422468%_)))
                       (_%rules422488%_ _%rules421834%_)
                       (_%predicates422491%_ _%predicates421824%_)
                       (_%sources422494%_ _%sources421825%_)
                       (_%facts422497%_ '())
                       (_%loops422500%_ '())
                       (_%table422507%_
                        (let ((_%val422504%_ _%table422485%_)) _%val422504%_))
                       (_%rules422517%_ _%rules422488%_)
                       (_%predicates422523%_
                        (let ((_%val422520%_ _%predicates422491%_))
                          (if (procedure? _%val422520%_)
                              _%val422520%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/compiler/optimize-arithmetic
                                   '(procedure? val)
                                   _%val422520%_))
                                '#!void))))
                       (_%sources422534%_
                        (let ((_%val422526%_ _%sources422494%_))
                          (if (or (not _%val422526%_)
                                  (##structure-direct-instance-of?
                                   _%val422526%_
                                   'HashTable::t))
                              _%val422526%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/compiler/optimize-arithmetic
                                   '((lambda (val)
                                       (or (not val) (HashTable? val)))
                                     val)
                                   _%val422526%_))
                                '#!void)))))
                  (gxc#__make-::arithmetic__%
                   '#f
                   _%table422507%_
                   _%rules422517%_
                   _%predicates422523%_
                   _%sources422534%_
                   _%facts422497%_
                   _%loops422500%_))
                '#f))))))
  (define gxc#__make-arithmetic-context__0
    (lambda (_%rules422646%_ _%predicates422647%_)
      (let ((_%sources422649%_ '#f))
        (gxc#__make-arithmetic-context__%
         _%rules422646%_
         _%predicates422647%_
         _%sources422649%_))))
  (define gxc#__make-arithmetic-context
    (lambda (_g424777_ _g424778_ #!optional (_g424779_ '#!missing-argument))
      (cond ((##eq? _g424779_ '#!missing-argument)
             (gxc#__make-arithmetic-context__0 _g424777_ _g424778_))
            (else
             (gxc#__make-arithmetic-context__%
              _g424777_
              _g424778_
              _g424779_)))))
  (define gxc#make-arithmetic-context__%
    (lambda (_%rules421787%_ _%predicates421788%_ _%sources421789%_)
      (let ((_%rules421798%_
             (let ((_g424699_ _%rules421787%_))
               (if (##structure-direct-instance-of? _g424699_ 'HashTable::t)
                   _g424699_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g424699_))))))
        (gxc#__make-arithmetic-context__%
         _%rules421798%_
         _%predicates421788%_
         _%sources421789%_))))
  (define gxc#make-arithmetic-context__0
    (lambda (_%rules421813%_ _%predicates421814%_)
      (let ((_%sources421816%_ '#f))
        (gxc#make-arithmetic-context__%
         _%rules421813%_
         _%predicates421814%_
         _%sources421816%_))))
  (define gxc#make-arithmetic-context
    (lambda (_g424780_ _g424781_ #!optional (_g424782_ '#!missing-argument))
      (cond ((##eq? _g424782_ '#!missing-argument)
             (gxc#make-arithmetic-context__0 _g424780_ _g424781_))
            (else
             (gxc#make-arithmetic-context__% _g424780_ _g424781_ _g424782_)))))
  (define gxc#optimize-arithmetic__%
    (lambda (_%stx421697%_ _%rules421698%_ _%predicates421699%_ _%pass421700%_)
      (if _%pass421700%_
          (let* ((_%stx421702%_ _%stx421697%_)
                 (_%table421705%_
                  (##direct-structure-ref
                   _%pass421700%_
                   '1
                   gxc#::arithmetic::t
                   '#f))
                 (_%rules421708%_ _%rules421698%_)
                 (_%predicates421711%_ _%predicates421699%_)
                 (_%sources421714%_
                  (##direct-structure-ref
                   _%pass421700%_
                   '4
                   gxc#::arithmetic::t
                   '#f))
                 (_%table421721%_
                  (let ((_%val421718%_ _%table421705%_)) _%val421718%_))
                 (_%rules421731%_
                  (let ((_g424700_ _%rules421708%_))
                    (if (##structure-direct-instance-of?
                         _g424700_
                         'HashTable::t)
                        _g424700_
                        (let ()
                          (##fast-call
                           cast-adapt
                           HashTable::interface
                           _g424700_)))))
                 (_%predicates421737%_
                  (let ((_%val421734%_ _%predicates421711%_))
                    (if (procedure? _%val421734%_)
                        _%val421734%_
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/compiler/optimize-arithmetic
                             '(procedure? val)
                             _%val421734%_))
                          '#!void))))
                 (_%sources421748%_ _%sources421714%_))
            (gxc#__apply-arithmetic__%
             '#f
             _%table421721%_
             _%rules421731%_
             _%predicates421737%_
             _%sources421748%_
             _%stx421702%_))
          _%stx421697%_)))
  (define gxc#optimize-arithmetic__0
    (lambda (_%stx421755%_ _%rules421756%_ _%predicates421757%_)
      (let ((_%pass421779%_
             (let* ((_%rules421759%_ _%rules421756%_)
                    (_%predicates421762%_ _%predicates421757%_)
                    (_%sources421765%_ '#f)
                    (_%rules421769%_
                     (let ((_g424701_ _%rules421759%_))
                       (if (##structure-direct-instance-of?
                            _g424701_
                            'HashTable::t)
                           _g424701_
                           (let ()
                             (##fast-call
                              cast-adapt
                              HashTable::interface
                              _g424701_))))))
               (gxc#__make-arithmetic-context__%
                _%rules421769%_
                _%predicates421762%_
                _%sources421765%_))))
        (gxc#optimize-arithmetic__%
         _%stx421755%_
         _%rules421756%_
         _%predicates421757%_
         _%pass421779%_))))
  (define gxc#optimize-arithmetic
    (lambda (_g424783_
             _g424784_
             _g424785_
             #!optional
             (_g424786_ '#!missing-argument))
      (cond ((##eq? _g424786_ '#!missing-argument)
             (gxc#optimize-arithmetic__0 _g424783_ _g424784_ _g424785_))
            (else
             (gxc#optimize-arithmetic__%
              _g424783_
              _g424784_
              _g424785_
              _g424786_)))))
  (define gxc#arithmetic-class
    (lambda (_%type421694%_)
      (if (##structure-instance-of? _%type421694%_ 'gxc#!class::t)
          (##unchecked-structure-ref _%type421694%_ '1 '#f '#f)
          '#f)))
  (define gxc#__arithmetic-domain
    (lambda (_%self421542%_ _%expr421543%_)
      (let* ((_%self421552%_ _%self421542%_)
             (_%$e421680%_
              (let* ((_%__stx424081424082%_ _%expr421543%_)
                     (_%$%g421565421584%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx424081424082%_)))))
                (let ((_%__kont424083424084%_
                       (lambda (_%$%g421567421628%_)
                         (let* ((_%h421651%_
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self421552%_
                                   '1
                                   '#f
                                   '#f)
                                  '2
                                  '#f
                                  '#f))
                                (_%key421654%_
                                 (let ()
                                   (##fast-call
                                    gxc#identifier-symbol
                                    _%$%g421567421628%_)))
                                (_%key421675%_
                                 (let ((_%owner421667%_ _%h421651%_)
                                       (_%candidate421669%_ _%key421654%_))
                                   _%candidate421669%_)))
                           (##fast-call
                            __hash-get
                            _%h421651%_
                            _%key421675%_))))
                      (_%__kont424085424086%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx424081424082%_))
                      (let ((_%$%e421568421596%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx424081424082%_))))
                        (let ((_%$%tl421570421601%_
                               (##cdr _%$%e421568421596%_))
                              (_%$%hd421569421599%_
                               (##car _%$%e421568421596%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd421569421599%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd421569421599%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl421570421601%_))
                                      (let ((_%$%e421571421604%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl421570421601%_))))
                                        (let ((_%$%tl421573421609%_
                                               (##cdr _%$%e421571421604%_))
                                              (_%$%hd421572421607%_
                                               (##car _%$%e421571421604%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd421572421607%_))
                                              (let ((_%$%e421574421612%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd421572421607%_))))
                                                (let ((_%$%tl421576421617%_
                                                       (##cdr _%$%e421574421612%_))
                                                      (_%$%hd421575421615%_
                                                       (##car _%$%e421574421612%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd421575421615%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd421575421615%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl421576421617%_))
                      (let ((_%$%e421577421620%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl421576421617%_))))
                        (let ((_%$%tl421579421625%_
                               (##cdr _%$%e421577421620%_))
                              (_%$%hd421578421623%_
                               (##car _%$%e421577421620%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl421579421625%_))
                              (_%__kont424083424084%_ _%$%hd421578421623%_)
                              (_%__kont424085424086%_))))
                      (_%__kont424085424086%_))
                  (_%__kont424085424086%_))
              (_%__kont424085424086%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont424085424086%_))))
                                      (_%__kont424085424086%_))
                                  (_%__kont424085424086%_))
                              (_%__kont424085424086%_))))
                      (_%__kont424085424086%_))))))
        (if _%$e421680%_
            _%$e421680%_
            (let ((_%nominal421683%_
                   (gxc#arithmetic-class
                    (let ()
                      (##fast-call
                       gxc#apply-basic-expression-type
                       _%expr421543%_)))))
              (if (memq _%nominal421683%_
                        (##unchecked-structure-ref
                         (##unchecked-structure-ref _%self421552%_ '1 '#f '#f)
                         '3
                         '#f
                         '#f))
                  _%nominal421683%_
                  (let ((_%$%term421684421686%_
                         (let ()
                           (##fast-call gxc#proof-operand _%expr421543%_))))
                    (if _%$%term421684421686%_
                        (let ((_%term421688%_ _%$%term421684421686%_))
                          (let ((__tmp424788
                                 (lambda (_%domain421690%_)
                                   (if (let ((__tmp424790
                                              (lambda (_%p421692%_)
                                                (equal? (##unchecked-structure-ref
                                                         _%p421692%_
                                                         '1
                                                         '#f
                                                         '#f)
                                                        (cons _%domain421690%_
                                                              (cons _%term421688%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (__tmp424789
                                              (##unchecked-structure-ref
                                               _%self421552%_
                                               '5
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          find
                                          __tmp424790
                                          __tmp424789))
                                       _%domain421690%_
                                       '#f)))
                                (__tmp424787
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self421552%_
                                   '1
                                   '#f
                                   '#f)
                                  '3
                                  '#f
                                  '#f)))
                            (##fast-call ormap__0 __tmp424788 __tmp424787)))
                        '#f))))))))
  (define gxc#arithmetic-domain
    (lambda (_%self421520%_ _%expr421521%_)
      (let ((_%self421530%_ _%self421520%_))
        (gxc#__arithmetic-domain _%self421530%_ _%expr421521%_))))
  (define gxc#observe-arithmetic-operands
    (lambda (_%terms421510%_ _%domains421511%_ _%test421512%_ _%facts421513%_)
      (let ((__tmp424791
             (lambda (_%term421515%_ _%out421516%_)
               (let ((_%domain421518%_
                      (gxc#arithmetic-class
                       (if (symbol? _%term421515%_)
                           (let ()
                             (##fast-call
                              gxc#optimizer-resolve-type
                              _%term421515%_))
                           (let ((__tmp424792
                                  (cons '%#quote (cons _%term421515%_ '()))))
                             (##fast-call
                              gxc#apply-basic-expression-type
                              __tmp424792))))))
                 (if (memq _%domain421518%_ _%domains421511%_)
                     (let ((__tmp424793
                            (cons _%domain421518%_ (cons _%term421515%_ '()))))
                       (##fast-call
                        gxc#observe
                        __tmp424793
                        _%test421512%_
                        _%out421516%_))
                     _%out421516%_)))))
        (##fast-call foldl__0 __tmp424791 _%facts421513%_ _%terms421510%_))))
  (define gxc#__computed-bound-facts
    (lambda (_%self421095%_ _%test421096%_ _%edge421097%_ _%facts421098%_)
      (let ((_%self421107%_ _%self421095%_))
        (letrec ((_%bound421119%_
                  (lambda (_%op421472%_
                           _%ref421473%_
                           _%expr421474%_
                           _%left?421475%_)
                    (let ((_%$%name421476421478%_
                           (let ()
                             (##fast-call gxc#proof-reference _%ref421473%_))))
                      (if _%$%name421476421478%_
                          (let* ((_%name421480%_ _%$%name421476421478%_)
                                 (_%$%domain421481421500%_
                                  (let* ((_%self421483%_ _%self421107%_)
                                         (_%expr421486%_ _%expr421474%_)
                                         (_%self421490%_ _%self421483%_))
                                    (gxc#__arithmetic-domain
                                     _%self421490%_
                                     _%expr421486%_))))
                            (if _%$%domain421481421500%_
                                (let* ((_%domain421502%_
                                        _%$%domain421481421500%_)
                                       (_%$%value421503421505%_ (##gensym)))
                                  (if _%$%value421503421505%_
                                      (let ((_%value421507%_
                                             _%$%value421503421505%_))
                                        (let ((__tmp424796
                                               (cons _%edge421097%_
                                                     (cons _%op421472%_
                                                           (cons (if _%left?421475%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%name421480%_
                             _%value421507%_)
                         (cons (if _%left?421475%_
                                   _%value421507%_
                                   _%name421480%_)
                               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp424794
                                               (let ((__tmp424795
                                                      (cons _%domain421502%_
                                                            (cons _%value421507%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gxc#observe
                                                  __tmp424795
                                                  _%test421096%_
                                                  _%facts421098%_))))
                                          (##fast-call
                                           gxc#observe
                                           __tmp424796
                                           _%test421096%_
                                           __tmp424794)))
                                      '#f))
                                '#f))
                          '#f)))))
          (let* ((_%__stx424217424218%_ _%test421096%_)
                 (_%$%g421122421149%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx424217424218%_)))))
            (let ((_%__kont424219424220%_
                   (lambda (_%$%g421124421209%_
                            _%$%g421125421210%_
                            _%$%g421126421211%_)
                     (let ((_%$%name421234421236%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g421126421211%_))))
                       (if _%$%name421234421236%_
                           (let* ((_%name421238%_ _%$%name421234421236%_)
                                  (_%$%_421239421275%_
                                   (let* ((_%h421249%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%self421107%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f))
                                          (_%key421252%_ _%name421238%_)
                                          (_%key421273%_
                                           (let ((_%owner421265%_ _%h421249%_)
                                                 (_%candidate421267%_
                                                  _%key421252%_))
                                             _%candidate421267%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h421249%_
                                      _%key421273%_))))
                             (if _%$%_421239421275%_
                                 (let* ((_%_421278%_ _%$%_421239421275%_)
                                        (_%__stx424123424124%_
                                         (cons _%$%g421125421210%_
                                               (cons _%$%g421124421209%_ '())))
                                        (_%$%g421284421325%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%__stx424123424124%_)))))
                                   (let ((_%__kont424125424126%_
                                          (lambda (_%$%g421286421447%_
                                                   _%$%g421287421448%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound421119%_
                                               _%name421238%_
                                               _%$%g421287421448%_
                                               _%$%g421124421209%_
                                               '#t))))
                                         (_%__kont424127424128%_
                                          (lambda (_%$%g421303421383%_
                                                   _%$%g421304421384%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound421119%_
                                               _%name421238%_
                                               _%$%g421303421383%_
                                               _%$%g421125421210%_
                                               '#f))))
                                         (_%__kont424129424130%_
                                          (lambda (_%$%g421320421330%_) '#f)))
                                     (let ((_%__match424186424187%_
                                            (lambda (_%$%e421305421343%_
                                                     _%$%hd421306421346%_
                                                     _%$%tl421307421348%_
                                                     _%$%e421308421351%_
                                                     _%$%hd421309421354%_
                                                     _%$%tl421310421356%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd421309421354%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl421307421348%_))
                                                      (let ((_%$%e421311421359%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl421307421348%_))))
                                                        (let ((_%$%tl421313421364%_
                                                               (##cdr _%$%e421311421359%_))
                                                              (_%$%hd421312421362%_
                                                               (##car _%$%e421311421359%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd421312421362%_))
                      (let ((_%$%e421314421367%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd421312421362%_))))
                        (let ((_%$%tl421316421372%_
                               (##cdr _%$%e421314421367%_))
                              (_%$%hd421315421370%_
                               (##car _%$%e421314421367%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd421315421370%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd421315421370%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl421316421372%_))
                                      (let ((_%$%e421317421375%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl421316421372%_))))
                                        (let ((_%$%tl421319421380%_
                                               (##cdr _%$%e421317421375%_))
                                              (_%$%hd421318421378%_
                                               (##car _%$%e421317421375%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl421319421380%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl421313421364%_))
                                                  (_%__kont424127424128%_
                                                   _%$%hd421318421378%_
                                                   _%$%tl421310421356%_)
                                                  (_%__kont424129424130%_
                                                   _%__stx424123424124%_))
                                              (_%__kont424129424130%_
                                               _%__stx424123424124%_))))
                                      (_%__kont424129424130%_
                                       _%__stx424123424124%_))
                                  (_%__kont424129424130%_
                                   _%__stx424123424124%_))
                              (_%__kont424129424130%_ _%__stx424123424124%_))))
                      (_%__kont424129424130%_ _%__stx424123424124%_))))
              (_%__kont424129424130%_ _%__stx424123424124%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont424129424130%_
                                                   _%__stx424123424124%_)))))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx424123424124%_))
                                           (let ((_%$%e421288421407%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx424123424124%_))))
                                             (let ((_%$%tl421290421412%_
                                                    (##cdr _%$%e421288421407%_))
                                                   (_%$%hd421289421410%_
                                                    (##car _%$%e421288421407%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd421289421410%_))
                                                   (let ((_%$%e421291421415%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd421289421410%_))))
                                                     (let ((_%$%tl421293421420%_
                                                            (##cdr _%$%e421291421415%_))
                                                           (_%$%hd421292421418%_
                                                            (##car _%$%e421291421415%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd421292421418%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-eq? '%#ref _%$%hd421292421418%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl421293421420%_))
                           (let ((_%$%e421294421423%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl421293421420%_))))
                             (let ((_%$%tl421296421428%_
                                    (##cdr _%$%e421294421423%_))
                                   (_%$%hd421295421426%_
                                    (##car _%$%e421294421423%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl421296421428%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl421290421412%_))
                                       (let ((_%$%e421297421431%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl421290421412%_))))
                                         (let ((_%$%tl421299421436%_
                                                (##cdr _%$%e421297421431%_))
                                               (_%$%hd421298421434%_
                                                (##car _%$%e421297421431%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd421298421434%_))
                                               (let ((_%$%e421300421439%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd421298421434%_))))
                                                 (let ((_%$%tl421302421444%_
                                                        (##cdr _%$%e421300421439%_))
                                                       (_%$%hd421301421442%_
                                                        (##car _%$%e421300421439%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd421301421442%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#call
                                                              _%$%hd421301421442%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl421299421436%_))
                       (_%__kont424125424126%_
                        _%$%tl421302421444%_
                        _%$%hd421295421426%_)
                       (_%__kont424129424130%_ _%__stx424123424124%_))
                   (_%__kont424129424130%_ _%__stx424123424124%_))
               (_%__kont424129424130%_ _%__stx424123424124%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont424129424130%_
                                                _%__stx424123424124%_))))
                                       (_%__kont424129424130%_
                                        _%__stx424123424124%_))
                                   (_%__kont424129424130%_
                                    _%__stx424123424124%_))))
                           (_%__kont424129424130%_ _%__stx424123424124%_))
                       (_%__match424186424187%_
                        _%$%e421288421407%_
                        _%$%hd421289421410%_
                        _%$%tl421290421412%_
                        _%$%e421291421415%_
                        _%$%hd421292421418%_
                        _%$%tl421293421420%_))
                   (_%__kont424129424130%_ _%__stx424123424124%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont424129424130%_
                                                    _%__stx424123424124%_))))
                                           (_%__kont424129424130%_
                                            _%__stx424123424124%_)))))
                                 '#f))
                           '#f))))
                  (_%__kont424221424222%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx424217424218%_))
                  (let ((_%$%e421127421161%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx424217424218%_))))
                    (let ((_%$%tl421129421166%_ (##cdr _%$%e421127421161%_))
                          (_%$%hd421128421164%_ (##car _%$%e421127421161%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd421128421164%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd421128421164%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl421129421166%_))
                                  (let ((_%$%e421130421169%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl421129421166%_))))
                                    (let ((_%$%tl421132421174%_
                                           (##cdr _%$%e421130421169%_))
                                          (_%$%hd421131421172%_
                                           (##car _%$%e421130421169%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd421131421172%_))
                                          (let ((_%$%e421133421177%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd421131421172%_))))
                                            (let ((_%$%tl421135421182%_
                                                   (##cdr _%$%e421133421177%_))
                                                  (_%$%hd421134421180%_
                                                   (##car _%$%e421133421177%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd421134421180%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#ref
                                                         _%$%hd421134421180%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl421135421182%_))
                                                          (let ((_%$%e421136421185%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl421135421182%_))))
                    (let ((_%$%tl421138421190%_ (##cdr _%$%e421136421185%_))
                          (_%$%hd421137421188%_ (##car _%$%e421136421185%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl421138421190%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl421132421174%_))
                              (let ((_%$%e421139421193%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl421132421174%_))))
                                (let ((_%$%tl421141421198%_
                                       (##cdr _%$%e421139421193%_))
                                      (_%$%hd421140421196%_
                                       (##car _%$%e421139421193%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl421141421198%_))
                                      (let ((_%$%e421142421201%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl421141421198%_))))
                                        (let ((_%$%tl421144421206%_
                                               (##cdr _%$%e421142421201%_))
                                              (_%$%hd421143421204%_
                                               (##car _%$%e421142421201%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl421144421206%_))
                                              (_%__kont424219424220%_
                                               _%$%hd421143421204%_
                                               _%$%hd421140421196%_
                                               _%$%hd421137421188%_)
                                              (_%__kont424221424222%_))))
                                      (_%__kont424221424222%_))))
                              (_%__kont424221424222%_))
                          (_%__kont424221424222%_))))
                  (_%__kont424221424222%_))
              (_%__kont424221424222%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont424221424222%_))))
                                          (_%__kont424221424222%_))))
                                  (_%__kont424221424222%_))
                              (_%__kont424221424222%_))
                          (_%__kont424221424222%_))))
                  (_%__kont424221424222%_))))))))
  (define gxc#computed-bound-facts
    (lambda (_%self421071%_ _%test421072%_ _%edge421073%_ _%facts421074%_)
      (let ((_%self421083%_ _%self421071%_))
        (gxc#__computed-bound-facts
         _%self421083%_
         _%test421072%_
         _%edge421073%_
         _%facts421074%_))))
  (define gxc#__arithmetic-true-facts
    (lambda (_%self421014%_ _%test421015%_ _%facts421016%_)
      (let ((_%self421025%_ _%self421014%_))
        (let ((_%domains421037%_
               (##unchecked-structure-ref
                (##unchecked-structure-ref _%self421025%_ '1 '#f '#f)
                '3
                '#f
                '#f))
              (_%atoms421040%_
               (let ((__tmp424797
                      (##unchecked-structure-ref _%self421025%_ '3 '#f '#f)))
                 (##fast-call
                  gxc#observed-conjuncts
                  _%test421015%_
                  __tmp424797
                  '#f
                  identity))))
          (for-each
           (lambda (_%atom421042%_)
             (if (let () (##fast-call ormap__0 pair? _%atom421042%_))
                 '#!void
                 (begin
                   (set! _%facts421016%_
                         (gxc#observe-arithmetic-operands
                          (cdr _%atom421042%_)
                          _%domains421037%_
                          _%test421015%_
                          (let ((__tmp424798 (cons 'true _%atom421042%_)))
                            (##fast-call
                             gxc#observe
                             __tmp424798
                             _%test421015%_
                             _%facts421016%_))))
                   (if (##fx= (length _%atom421042%_) '2)
                       (let ((_%domain421044%_
                              (gxc#arithmetic-class
                               (let ((__tmp424799 (car _%atom421042%_)))
                                 (##fast-call
                                  gxc#nominal-predicate-class
                                  __tmp424799)))))
                         (if (memq _%domain421044%_ _%domains421037%_)
                             (set! _%facts421016%_
                                   (let ((__tmp424800
                                          (cons _%domain421044%_
                                                (cons (cadr _%atom421042%_)
                                                      '()))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp424800
                                      _%test421015%_
                                      _%facts421016%_)))
                             '#!void))
                       '#!void))))
           _%atoms421040%_)
          (let ((_%$e421068%_
                 (if (null? _%atoms421040%_)
                     (let* ((_%self421046%_ _%self421025%_)
                            (_%test421049%_ _%test421015%_)
                            (_%edge421052%_ 'true)
                            (_%facts421055%_ _%facts421016%_)
                            (_%self421059%_ _%self421046%_))
                       (gxc#__computed-bound-facts
                        _%self421059%_
                        _%test421049%_
                        _%edge421052%_
                        _%facts421055%_))
                     '#f)))
            (if _%$e421068%_ _%$e421068%_ _%facts421016%_))))))
  (define gxc#arithmetic-true-facts
    (lambda (_%self420991%_ _%test420992%_ _%facts420993%_)
      (let ((_%self421002%_ _%self420991%_))
        (gxc#__arithmetic-true-facts
         _%self421002%_
         _%test420992%_
         _%facts420993%_))))
  (define gxc#__arithmetic-false-facts
    (lambda (_%self420856%_ _%test420857%_ _%facts420858%_)
      (let* ((_%self420867%_ _%self420856%_)
             (_%$e420988%_
              (let* ((_%$%g420878420890%_
                      (let () (##fast-call gxc#proof-call__0 _%test420857%_)))
                     (_%$%else420880420924%_
                      (lambda ()
                        (let* ((_%self420898%_ _%self420867%_)
                               (_%test420901%_ _%test420857%_)
                               (_%edge420904%_ 'false)
                               (_%facts420907%_ _%facts420858%_)
                               (_%self420911%_ _%self420898%_))
                          (gxc#__computed-bound-facts
                           _%self420911%_
                           _%test420901%_
                           _%edge420904%_
                           _%facts420907%_))))
                     (_%$%K420882420964%_
                      (lambda (_%y420927%_ _%x420928%_ _%op420929%_)
                        (if (let* ((_%h420938%_
                                    (##unchecked-structure-ref
                                     (##unchecked-structure-ref
                                      _%self420867%_
                                      '1
                                      '#f
                                      '#f)
                                     '1
                                     '#f
                                     '#f))
                                   (_%key420941%_ _%op420929%_)
                                   (_%key420962%_
                                    (let ((_%owner420954%_ _%h420938%_)
                                          (_%candidate420956%_ _%key420941%_))
                                      _%candidate420956%_)))
                              (##fast-call
                               __hash-get
                               _%h420938%_
                               _%key420962%_))
                            (gxc#observe-arithmetic-operands
                             (cons _%x420928%_ (cons _%y420927%_ '()))
                             (##unchecked-structure-ref
                              (##unchecked-structure-ref
                               _%self420867%_
                               '1
                               '#f
                               '#f)
                              '3
                              '#f
                              '#f)
                             _%test420857%_
                             (let ((__tmp424801
                                    (cons 'false
                                          (cons _%op420929%_
                                                (cons _%x420928%_
                                                      (cons _%y420927%_
                                                            '()))))))
                               (##fast-call
                                gxc#observe
                                __tmp424801
                                _%test420857%_
                                _%facts420858%_)))
                            '#f))))
                (if (pair? _%$%g420878420890%_)
                    (let ((_%$%hd420883420967%_ (##car _%$%g420878420890%_))
                          (_%$%tl420884420969%_ (##cdr _%$%g420878420890%_)))
                      (let ((_%op420972%_ _%$%hd420883420967%_))
                        (if (pair? _%$%tl420884420969%_)
                            (let ((_%$%hd420885420974%_
                                   (##car _%$%tl420884420969%_))
                                  (_%$%tl420886420976%_
                                   (##cdr _%$%tl420884420969%_)))
                              (let ((_%x420979%_ _%$%hd420885420974%_))
                                (if (pair? _%$%tl420886420976%_)
                                    (let ((_%$%hd420887420981%_
                                           (##car _%$%tl420886420976%_))
                                          (_%$%tl420888420983%_
                                           (##cdr _%$%tl420886420976%_)))
                                      (let ((_%y420986%_ _%$%hd420887420981%_))
                                        (if (null? _%$%tl420888420983%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K420882420964%_
                                               _%y420986%_
                                               _%x420979%_
                                               _%op420972%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else420880420924%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else420880420924%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else420880420924%_)))))
                    (let () (declare (not safe)) (_%$%else420880420924%_))))))
        (if _%$e420988%_ _%$e420988%_ _%facts420858%_))))
  (define gxc#arithmetic-false-facts
    (lambda (_%self420833%_ _%test420834%_ _%facts420835%_)
      (let ((_%self420844%_ _%self420833%_))
        (gxc#__arithmetic-false-facts
         _%self420844%_
         _%test420834%_
         _%facts420835%_))))
  (define gxc#__arithmetic-false-context
    (lambda (_%self420786%_ _%test420787%_)
      (let* ((_%self420796%_ _%self420786%_)
             (_%facts420827%_
              (let* ((_%self420808%_ _%self420796%_)
                     (_%test420811%_ _%test420787%_)
                     (_%facts420814%_
                      (##unchecked-structure-ref _%self420796%_ '5 '#f '#f))
                     (_%self420818%_ _%self420808%_))
                (gxc#__arithmetic-false-facts
                 _%self420818%_
                 _%test420811%_
                 _%facts420814%_))))
        (if (eq? _%facts420827%_
                 (##unchecked-structure-ref _%self420796%_ '5 '#f '#f))
            _%self420796%_
            (let ((_%other420829%_
                   (let () (##fast-call __struct-copy _%self420796%_))))
              (##unchecked-structure-set!
               _%other420829%_
               _%facts420827%_
               '5
               '#f
               '#f)
              _%other420829%_)))))
  (define gxc#arithmetic-false-context
    (lambda (_%self420764%_ _%test420765%_)
      (let ((_%self420774%_ _%self420764%_))
        (gxc#__arithmetic-false-context _%self420774%_ _%test420765%_))))
  (define gxc#__arithmetic-if%
    (lambda (_%self420618%_ _%stx420619%_)
      (let* ((_%self420628%_ _%self420618%_)
             (_%$%g420640420661%_
              (lambda (_%$%g420641420658%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g420641420658%_))))
             (_%$%g420639420761%_
              (lambda (_%$%g420641420664%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g420641420664%_))
                    (let ((_%$%e420645420666%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g420641420664%_))))
                      (let ((_%$%hd420646420669%_ (##car _%$%e420645420666%_))
                            (_%$%tl420647420671%_ (##cdr _%$%e420645420666%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl420647420671%_))
                            (let ((_%$%e420648420674%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl420647420671%_))))
                              (let ((_%$%hd420649420677%_
                                     (##car _%$%e420648420674%_))
                                    (_%$%tl420650420679%_
                                     (##cdr _%$%e420648420674%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl420650420679%_))
                                    (let ((_%$%e420651420682%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl420650420679%_))))
                                      (let ((_%$%hd420652420685%_
                                             (##car _%$%e420651420682%_))
                                            (_%$%tl420653420687%_
                                             (##cdr _%$%e420651420682%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl420653420687%_))
                                            (let ((_%$%e420654420690%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl420653420687%_))))
                                              (let ((_%$%hd420655420693%_
                                                     (##car _%$%e420654420690%_))
                                                    (_%$%tl420656420695%_
                                                     (##cdr _%$%e420654420690%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl420656420695%_))
                                                    (let ((_g424802_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#expression-path-types
                                                              _%$%hd420649420677%_))))
                                                      (begin
                                                        #!void
                                                        (let ((_%yes-path420718%_
                                                               (##values-ref
                                                                _g424802_
                                                                0))
                                                              (_%no-path420719%_
                                                               (##values-ref
                                                                _g424802_
                                                                1)))
                                                          (let ((_%then420721%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call __struct-copy _%self420628%_))))
                    (##unchecked-structure-set!
                     _%then420721%_
                     (let* ((_%self420726%_ _%self420628%_)
                            (_%test420729%_ _%$%hd420649420677%_)
                            (_%facts420732%_
                             (##unchecked-structure-ref
                              _%self420628%_
                              '5
                              '#f
                              '#f))
                            (_%self420736%_ _%self420726%_))
                       (gxc#__arithmetic-true-facts
                        _%self420736%_
                        _%test420729%_
                        _%facts420732%_))
                     '5
                     '#f
                     '#f)
                    (let ((__tmp424803
                           (cons '%#if
                                 (cons (let ()
                                         (##fast-call
                                          gxc#compile-e__1
                                          _%self420628%_
                                          _%$%hd420649420677%_))
                                       (cons (let ((__tmp424804
                                                    (lambda ()
                                                      (let ()
                                                        (##fast-call
                                                         gxc#compile-e__1
                                                         _%then420721%_
                                                         _%$%hd420652420685%_)))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp424804
                                                gxc#current-compile-path-type
                                                _%yes-path420718%_))
                                             (cons (let ((__tmp424805
                                                          (lambda ()
                                                            (let ((__tmp424806
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let* ((_%self420746%_ _%self420628%_)
                                  (_%test420749%_ _%$%hd420649420677%_)
                                  (_%self420753%_ _%self420746%_))
                             (gxc#__arithmetic-false-context
                              _%self420753%_
                              _%test420749%_))))
                      (##fast-call
                       gxc#compile-e__1
                       __tmp424806
                       _%$%hd420655420693%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp424805
                                                      gxc#current-compile-path-type
                                                      _%no-path420719%_))
                                                   '()))))))
                      (##fast-call
                       gxc#xform-wrap-source
                       __tmp424803
                       _%stx420619%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g420640420661%_
                                                       _%$%g420641420664%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g420640420661%_
                                               _%$%g420641420664%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g420640420661%_
                                       _%$%g420641420664%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g420640420661%_ _%$%g420641420664%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g420640420661%_ _%$%g420641420664%_))))))
        (declare (not safe))
        (_%$%g420639420761%_ _%stx420619%_))))
  (define gxc#arithmetic-if%
    (lambda (_%self420596%_ _%stx420597%_)
      (let ((_%self420606%_ _%self420596%_))
        (gxc#__arithmetic-if% _%self420606%_ _%stx420597%_))))
  (define gxc#__proved-binary-result?
    (lambda (_%self420563%_
             _%entry420564%_
             _%x420565%_
             _%y420566%_
             _%stx420567%_
             _%facts420568%_)
      (let* ((_%self420577%_ _%self420563%_)
             (_%bounds420589%_
              (let ()
                (declare (not safe))
                (gxc#current-compile-fixnum-bounds)))
             (_%facts420591%_
              (let ((__tmp424809
                     (cons 'target-fixnum-range
                           (cons (car _%bounds420589%_)
                                 (cons (cdr _%bounds420589%_) '()))))
                    (__tmp424807
                     (let ((__tmp424808
                            (cons 'binary-operands
                                  (cons _%x420565%_ (cons _%y420566%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp424808
                        _%stx420567%_
                        _%facts420568%_))))
                (##fast-call
                 gxc#observe
                 __tmp424809
                 _%stx420567%_
                 __tmp424807))))
        (for-each
         (lambda (_%term420594%_)
           (set! _%facts420591%_
                 (let ((__tmp424810
                        (cons (##direct-structure-ref
                               _%entry420564%_
                               '4
                               gxc#arithmetic-entry::t
                               '#f)
                              (cons _%term420594%_ '()))))
                   (##fast-call
                    gxc#observe
                    __tmp424810
                    _%stx420567%_
                    _%facts420591%_)))
           (if (exact-integer? _%term420594%_)
               (set! _%facts420591%_
                     (let ((__tmp424811
                            (cons 'at-most
                                  (cons _%term420594%_
                                        (cons _%term420594%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp424811
                        _%stx420567%_
                        _%facts420591%_)))
               '#!void))
         (cons _%x420565%_ (cons _%y420566%_ '())))
        (eq? (##direct-structure-ref
              (let ((__tmp424813
                     (##unchecked-structure-ref _%self420577%_ '2 '#f '#f))
                    (__tmp424812
                     (cons (##direct-structure-ref
                            _%entry420564%_
                            '8
                            gxc#arithmetic-entry::t
                            '#f)
                           (cons _%x420565%_ (cons _%y420566%_ '())))))
                (##fast-call
                 gxc#inference-query__0
                 __tmp424813
                 _%facts420591%_
                 __tmp424812))
              '1
              gxc#inference-answer::t
              '#f)
             'proven))))
  (define gxc#proved-binary-result?
    (lambda (_%self420537%_
             _%entry420538%_
             _%x420539%_
             _%y420540%_
             _%stx420541%_
             _%facts420542%_)
      (let ((_%self420551%_ _%self420537%_))
        (gxc#__proved-binary-result?
         _%self420551%_
         _%entry420538%_
         _%x420539%_
         _%y420540%_
         _%stx420541%_
         _%facts420542%_))))
  (define gxc#__arithmetic-accepts?
    (lambda (_%entry420512%_ _%count420513%_)
      (let ((_%entry420522%_ _%entry420512%_))
        (if (fx>= _%count420513%_
                  (##unchecked-structure-ref _%entry420522%_ '2 '#f '#f))
            (let ((_%$e420534%_
                   (not (##unchecked-structure-ref
                         _%entry420522%_
                         '3
                         '#f
                         '#f))))
              (if _%$e420534%_
                  _%$e420534%_
                  (fx<= _%count420513%_
                        (##unchecked-structure-ref
                         _%entry420522%_
                         '3
                         '#f
                         '#f))))
            '#f))))
  (define gxc#arithmetic-accepts?
    (lambda (_%entry420490%_ _%count420491%_)
      (let ((_%entry420500%_ _%entry420490%_))
        (gxc#__arithmetic-accepts? _%entry420500%_ _%count420491%_))))
  (define gxc#arithmetic-proof-lowerer
    (lambda (_%pass420277%_)
      (if _%pass420277%_
          (let ((_%calls420279%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass420277%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes420282%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%name420284%_
                     _%expr420285%_
                     _%args420286%_
                     _%facts420287%_)
              (let ((_%$%entries420288420322%_
                     (let* ((_%h420296%_ _%calls420279%_)
                            (_%key420299%_ _%name420284%_)
                            (_%key420320%_
                             (let ((_%owner420312%_ _%h420296%_)
                                   (_%candidate420314%_ _%key420299%_))
                               _%candidate420314%_)))
                       (##fast-call __hash-get _%h420296%_ _%key420320%_))))
                (if _%$%entries420288420322%_
                    (let* ((_%entries420325%_ _%$%entries420288420322%_)
                           (_%$%_420327420329%_
                            (##fx= (length _%args420286%_) '2)))
                      (if _%$%_420327420329%_
                          (let* ((_%_420331%_ _%$%_420327420329%_)
                                 (_%$%entry420332420372%_
                                  (let ((__tmp424814
                                         (lambda (_%entry420334%_)
                                           (let ((_%entry420345%_
                                                  _%entry420334%_))
                                             (if (##unchecked-structure-ref
                                                  _%entry420345%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 (if (##unchecked-structure-ref
                                                      _%entry420345%_
                                                      '6
                                                      '#f
                                                      '#f)
                                                     '#f
                                                     (let* ((_%entry420357%_
                                                             _%entry420345%_)
                                                            (_%count420360%_
                                                             '2)
                                                            (_%entry420364%_
                                                             _%entry420357%_))
                                                       (gxc#__arithmetic-accepts?
                                                        _%entry420364%_
                                                        _%count420360%_)))
                                                 '#f)))))
                                    (##fast-call
                                     find
                                     __tmp424814
                                     _%entries420325%_))))
                            (if _%$%entry420332420372%_
                                (let* ((_%entry420374%_
                                        _%$%entry420332420372%_)
                                       (_%$%call420375420377%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-call__%
                                           _%expr420285%_
                                           _%facts420287%_))))
                                  (if _%$%call420375420377%_
                                      (let* ((_%call420379%_
                                              _%$%call420375420377%_)
                                             (_%$%domain420380420382%_
                                              (##direct-structure-ref
                                               _%entry420374%_
                                               '4
                                               gxc#arithmetic-entry::t
                                               '#f)))
                                        (if _%$%domain420380420382%_
                                            (let* ((_%domain420389%_
                                                    _%$%domain420380420382%_)
                                                   (_%$%_420391420410%_
                                                    (let ((__tmp424815
                                                           (lambda (_%arg420393%_)
                                                             (eq? _%domain420389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%self420395%_ _%pass420277%_)
                                 (_%expr420398%_ _%arg420393%_)
                                 (_%self420402%_ _%self420395%_))
                            (gxc#__arithmetic-domain
                             _%self420402%_
                             _%expr420398%_))))))
              (##fast-call andmap__0 __tmp424815 _%args420286%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$%_420391420410%_
                                                  (let* ((_%_420412%_
                                                          _%$%_420391420410%_)
                                                         (_%$%_420413420447%_
                                                          (let* ((_%self420415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%pass420277%_)
                         (_%entry420418%_ _%entry420374%_)
                         (_%x420421%_ (cadr _%call420379%_))
                         (_%y420424%_ (caddr _%call420379%_))
                         (_%stx420427%_ _%expr420285%_)
                         (_%facts420430%_ _%facts420287%_)
                         (_%self420434%_ _%self420415%_))
                    (gxc#__proved-binary-result?
                     _%self420434%_
                     _%entry420418%_
                     _%x420421%_
                     _%y420424%_
                     _%stx420427%_
                     _%facts420430%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$%_420413420447%_
                                                        (let ((_%_420449%_
                                                               _%$%_420413420447%_))
                                                          (let ((_%raw420452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp424816
                                (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons (##direct-structure-ref
                                                         _%entry420374%_
                                                         '5
                                                         gxc#arithmetic-entry::t
                                                         '#f)
                                                        '()))
                                            _%args420286%_))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp424816
                            _%expr420285%_)))
                        (_%result420453%_
                         (##direct-structure-ref
                          _%entry420374%_
                          '7
                          gxc#arithmetic-entry::t
                          '#f)))
                    (cons _%raw420452%_
                          (if (eq? _%result420453%_
                                   (gxc#arithmetic-class
                                    (let ()
                                      (##fast-call
                                       gxc#apply-basic-expression-type
                                       _%expr420285%_))))
                              '#f
                              (let* ((_%h420464%_ _%classes420282%_)
                                     (_%key420467%_ _%result420453%_)
                                     (_%key420488%_
                                      (let ((_%owner420480%_ _%h420464%_)
                                            (_%candidate420482%_
                                             _%key420467%_))
                                        _%candidate420482%_)))
                                (##fast-call
                                 __hash-get
                                 _%h420464%_
                                 _%key420488%_))))))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#__arithmetic-fold-steps
    (lambda (_%self420181%_
             _%stx420182%_
             _%entry420183%_
             _%operands420184%_
             _%asserted420185%_)
      (let* ((_%self420194%_ _%self420181%_) (_%entry420199%_ _%entry420183%_))
        (let _%loop420209%_ ((_%left420211%_
                              (let ((_%$e420274%_
                                     (let ((__tmp424822
                                            (car _%operands420184%_)))
                                       (##fast-call
                                        gxc#proof-operand
                                        __tmp424822))))
                                (if _%$e420274%_ _%$e420274%_ (##gensym))))
                             (_%rest420212%_ (cdr _%operands420184%_))
                             (_%steps420213%_ '()))
          (let* ((_%right420218%_
                  (let ((_%$e420215%_
                         (let ((__tmp424817 (car _%rest420212%_)))
                           (##fast-call gxc#proof-operand __tmp424817))))
                    (if _%$e420215%_ _%$e420215%_ (##gensym))))
                 (_%last?420220%_ (null? (cdr _%rest420212%_)))
                 (_%direct?420261%_
                  (let ((_%$e420222%_
                         (if _%last?420220%_
                             (if (##unchecked-structure-ref
                                  _%entry420199%_
                                  '6
                                  '#f
                                  '#f)
                                 (eq? _%asserted420185%_
                                      (##unchecked-structure-ref
                                       _%entry420199%_
                                       '7
                                       '#f
                                       '#f))
                                 '#f)
                             '#f)))
                    (if _%$e420222%_
                        _%$e420222%_
                        (let* ((_%self420225%_ _%self420194%_)
                               (_%entry420228%_ _%entry420199%_)
                               (_%x420231%_ _%left420211%_)
                               (_%y420234%_ _%right420218%_)
                               (_%stx420237%_ _%stx420182%_)
                               (_%facts420240%_
                                (##unchecked-structure-ref
                                 _%self420194%_
                                 '5
                                 '#f
                                 '#f))
                               (_%self420244%_ _%self420225%_))
                          (gxc#__proved-binary-result?
                           _%self420244%_
                           _%entry420228%_
                           _%x420231%_
                           _%y420234%_
                           _%stx420237%_
                           _%facts420240%_)))))
                 (_%op420263%_
                  (if _%direct?420261%_
                      (##unchecked-structure-ref _%entry420199%_ '5 '#f '#f)
                      (##unchecked-structure-ref _%entry420199%_ '6 '#f '#f))))
            (if _%op420263%_
                (if _%last?420220%_
                    (reverse (cons _%op420263%_ _%steps420213%_))
                    (let ((_%literal420266%_
                           (let ((__tmp424818
                                  (##unchecked-structure-ref
                                   _%entry420199%_
                                   '1
                                   '#f
                                   '#f)))
                             (##fast-call
                              gxc#inference-integer-result
                              __tmp424818
                              _%left420211%_
                              _%right420218%_))))
                      (if (or (not _%literal420266%_)
                              (let ()
                                (##fast-call
                                 gxc#compile-target-fixnum?
                                 _%literal420266%_)))
                          (let ((__tmp424821
                                 (let ((_%$e420271%_ _%literal420266%_))
                                   (if _%$e420271%_ _%$e420271%_ (##gensym))))
                                (__tmp424820 (cdr _%rest420212%_))
                                (__tmp424819
                                 (cons _%op420263%_ _%steps420213%_)))
                            (declare (not safe))
                            (_%loop420209%_
                             __tmp424821
                             __tmp424820
                             __tmp424819))
                          '#f)))
                '#f))))))
  (define gxc#arithmetic-fold-steps
    (lambda (_%self420153%_
             _%stx420154%_
             _%entry420155%_
             _%operands420156%_
             _%asserted420157%_)
      (let* ((_%self420166%_ _%self420153%_) (_%entry420171%_ _%entry420155%_))
        (gxc#__arithmetic-fold-steps
         _%self420166%_
         _%stx420154%_
         _%entry420171%_
         _%operands420156%_
         _%asserted420157%_))))
  (define gxc#__emit-arithmetic-fold
    (lambda (_%id420094%_ _%operands420095%_ _%steps420096%_ _%entry420097%_)
      (let ((_%entry420106%_ _%entry420097%_))
        (letrec ((_%fold420118%_
                  (lambda (_%left420139%_ _%rest420140%_ _%steps420141%_)
                    (let ((_%call420143%_
                           (cons '%#call
                                 (cons (cons '%#ref
                                             (cons (car _%steps420141%_) '()))
                                       (cons _%left420139%_
                                             (cons (car _%rest420140%_)
                                                   '()))))))
                      (if (null? (cdr _%steps420141%_))
                          _%call420143%_
                          (if (eq? (car _%steps420141%_)
                                   (##unchecked-structure-ref
                                    _%entry420106%_
                                    '5
                                    '#f
                                    '#f))
                              (let ((__tmp424824 (cdr _%rest420140%_))
                                    (__tmp424823 (cdr _%steps420141%_)))
                                (declare (not safe))
                                (_%fold420118%_
                                 _%call420143%_
                                 __tmp424824
                                 __tmp424823))
                              (let* ((_%value420148%_
                                      (let ()
                                        (##fast-call
                                         gxc#generate-runtime-temporary__0)))
                                     (_%ref420150%_
                                      (cons '%#ref
                                            (cons _%value420148%_ '()))))
                                (cons '%#let-values
                                      (cons (cons (cons (cons _%value420148%_
                                                              '())
                                                        (cons _%call420143%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#if
                                                        (cons _%ref420150%_
                                                              (cons (let ((__tmp424826
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (cdr _%rest420140%_))
                                  (__tmp424825 (cdr _%steps420141%_)))
                              (declare (not safe))
                              (_%fold420118%_
                               _%ref420150%_
                               __tmp424826
                               __tmp424825))
                            (cons (cons '%#quote (cons '#f '())) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))))))))
          (if (and (null? (cdr _%steps420096%_))
                   (eq? (car _%steps420096%_)
                        (##unchecked-structure-ref
                         _%entry420106%_
                         '5
                         '#f
                         '#f)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons (##unchecked-structure-ref
                                       _%entry420106%_
                                       '5
                                       '#f
                                       '#f)
                                      '()))
                          _%operands420095%_))
              (let* ((_%ids420122%_
                      (map (lambda (_%_420120%_)
                             (let ()
                               (##fast-call
                                gxc#generate-runtime-temporary__0)))
                           _%operands420095%_))
                     (_%refs420126%_
                      (map (lambda (_%id420124%_)
                             (cons '%#ref (cons _%id420124%_ '())))
                           _%ids420122%_))
                     (_%fast420128%_
                      (let ((__tmp424828 (car _%refs420126%_))
                            (__tmp424827 (cdr _%refs420126%_)))
                        (declare (not safe))
                        (_%fold420118%_
                         __tmp424828
                         __tmp424827
                         _%steps420096%_))))
                (cons '%#let-values
                      (cons (map (lambda (_%id420131%_ _%expr420132%_)
                                   (cons (cons _%id420131%_ '())
                                         (cons _%expr420132%_ '())))
                                 _%ids420122%_
                                 _%operands420095%_)
                            (cons (if (memq (##unchecked-structure-ref
                                             _%entry420106%_
                                             '6
                                             '#f
                                             '#f)
                                            _%steps420096%_)
                                      (let* ((_%value420134%_
                                              (let ()
                                                (##fast-call
                                                 gxc#generate-runtime-temporary__0)))
                                             (_%ref420136%_
                                              (cons '%#ref
                                                    (cons _%value420134%_
                                                          '()))))
                                        (cons '%#let-values
                                              (cons (cons (cons (cons _%value420134%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons _%fast420128%_ '()))
                  '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons '%#if
                                                                (cons _%ref420136%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%ref420136%_
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%id420094%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%refs420126%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      _%fast420128%_)
                                  '())))))))))
  (define gxc#emit-arithmetic-fold
    (lambda (_%id420070%_ _%operands420071%_ _%steps420072%_ _%entry420073%_)
      (let ((_%entry420082%_ _%entry420073%_))
        (gxc#__emit-arithmetic-fold
         _%id420070%_
         _%operands420071%_
         _%steps420072%_
         _%entry420082%_))))
  (define gxc#select-arithmetic
    (lambda (_%self419948%_
             _%stx419949%_
             _%id419950%_
             _%args419951%_
             _%entries419952%_
             _%asserted419953%_
             _%domain-of419954%_
             _%use419955%_)
      (let ((_%$%count419956419958%_ (length _%args419951%_)))
        (if _%$%count419956419958%_
            (let* ((_%count419960%_ _%$%count419956419958%_)
                   (_%$%_419961419963%_ (pair? _%args419951%_)))
              (if _%$%_419961419963%_
                  (let* ((_%_419965%_ _%$%_419961419963%_)
                         (_%$%domain419966419968%_
                          (_%domain-of419954%_ (car _%args419951%_))))
                    (if _%$%domain419966419968%_
                        (let* ((_%domain419970%_ _%$%domain419966419968%_)
                               (_%$%entry419971420016%_
                                (let ((__tmp424829
                                       (lambda (_%entry419973%_)
                                         (let ((_%entry419989%_
                                                _%entry419973%_))
                                           (if (eq? _%domain419970%_
                                                    (##unchecked-structure-ref
                                                     _%entry419989%_
                                                     '4
                                                     '#f
                                                     '#f))
                                               (let* ((_%entry420001%_
                                                       _%entry419989%_)
                                                      (_%count420004%_
                                                       _%count419960%_)
                                                      (_%entry420008%_
                                                       _%entry420001%_))
                                                 (gxc#__arithmetic-accepts?
                                                  _%entry420008%_
                                                  _%count420004%_))
                                               '#f)))))
                                  (##fast-call
                                   find
                                   __tmp424829
                                   _%entries419952%_))))
                          (if _%$%entry419971420016%_
                              (let* ((_%entry420018%_ _%$%entry419971420016%_)
                                     (_%$%_420019420023%_
                                      (let ((__tmp424831
                                             (lambda (_%arg420021%_)
                                               (eq? _%domain419970%_
                                                    (_%domain-of419954%_
                                                     _%arg420021%_))))
                                            (__tmp424830 (cdr _%args419951%_)))
                                        (##fast-call
                                         andmap__0
                                         __tmp424831
                                         __tmp424830))))
                                (if _%$%_420019420023%_
                                    (let* ((_%_420025%_ _%$%_420019420023%_)
                                           (_%entry420028%_ _%entry420018%_))
                                      (if (##unchecked-structure-ref
                                           _%entry420028%_
                                           '8
                                           '#f
                                           '#f)
                                          (let ((_%$%steps420035420066%_
                                                 (let* ((_%self420037%_
                                                         _%self419948%_)
                                                        (_%stx420040%_
                                                         _%stx419949%_)
                                                        (_%entry420043%_
                                                         _%entry420028%_)
                                                        (_%operands420046%_
                                                         _%args419951%_)
                                                        (_%asserted420049%_
                                                         (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call gxc#proof-operator _%id419950%_))
                          (##unchecked-structure-ref
                           _%entry420028%_
                           '1
                           '#f
                           '#f))
                     _%asserted419953%_
                     '#f))
                (_%self420053%_ _%self420037%_)
                (_%entry420062%_ _%entry420043%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (gxc#__arithmetic-fold-steps
                                                    _%self420053%_
                                                    _%stx420040%_
                                                    _%entry420062%_
                                                    _%operands420046%_
                                                    _%asserted420049%_))))
                                            (if _%$%steps420035420066%_
                                                (let ((_%steps420068%_
                                                       _%$%steps420035420066%_))
                                                  (_%use419955%_
                                                   _%entry420028%_
                                                   _%steps420068%_))
                                                '#f))
                                          (_%use419955%_ _%entry420028%_ '#f)))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__arithmetic-result-domain
    (lambda (_%entry419926%_ _%steps419927%_)
      (let ((_%entry419936%_ _%entry419926%_))
        (if (and _%steps419927%_
                 (memq (##unchecked-structure-ref _%entry419936%_ '6 '#f '#f)
                       _%steps419927%_))
            'guarded
            (##unchecked-structure-ref _%entry419936%_ '7 '#f '#f)))))
  (define gxc#arithmetic-result-domain
    (lambda (_%entry419904%_ _%steps419905%_)
      (let ((_%entry419914%_ _%entry419904%_))
        (gxc#__arithmetic-result-domain _%entry419914%_ _%steps419905%_))))
  (define gxc#arithmetic-result-refiner
    (lambda (_%pass419773%_)
      (if _%pass419773%_
          (let ((_%calls419775%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass419773%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes419778%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%stx419780%_
                     _%id419781%_
                     _%args419782%_
                     _%declared419783%_)
              (let ((_%$%entries419784419818%_
                     (let* ((_%h419792%_ _%calls419775%_)
                            (_%key419795%_
                             (let ()
                               (##fast-call
                                gxc#identifier-symbol
                                _%id419781%_)))
                            (_%key419816%_
                             (let ((_%owner419808%_ _%h419792%_)
                                   (_%candidate419810%_ _%key419795%_))
                               _%candidate419810%_)))
                       (##fast-call __hash-get _%h419792%_ _%key419816%_))))
                (if _%$%entries419784419818%_
                    (let* ((_%entries419821%_ _%$%entries419784419818%_)
                           (_%$%domain419823419825%_
                            (gxc#arithmetic-class _%declared419783%_)))
                      (if _%$%domain419823419825%_
                          (let* ((_%domain419827%_ _%$%domain419823419825%_)
                                 (_%$%_419828419830%_
                                  (not (eq? _%domain419827%_
                                            (##direct-structure-ref
                                             (car _%entries419821%_)
                                             '7
                                             gxc#arithmetic-entry::t
                                             '#f)))))
                            (if _%$%_419828419830%_
                                (let* ((_%_419832%_ _%$%_419828419830%_)
                                       (_%$%_419833419835%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%id419781%_))))
                                  (if _%$%_419833419835%_
                                      (let* ((_%_419837%_ _%$%_419833419835%_)
                                             (_%$%result419838419865%_
                                              (gxc#select-arithmetic
                                               _%pass419773%_
                                               _%stx419780%_
                                               _%id419781%_
                                               _%args419782%_
                                               _%entries419821%_
                                               '#f
                                               (lambda (_%$%g419839419841%_)
                                                 (let* ((_%self419844%_
                                                         _%pass419773%_)
                                                        (_%expr419847%_
                                                         _%$%g419839419841%_)
                                                        (_%self419851%_
                                                         _%self419844%_))
                                                   (gxc#__arithmetic-domain
                                                    _%self419851%_
                                                    _%expr419847%_)))
                                               gxc#arithmetic-result-domain)))
                                        (if _%$%result419838419865%_
                                            (let ((_%result419867%_
                                                   _%$%result419838419865%_))
                                              (if (eq? _%result419867%_
                                                       'guarded)
                                                  '#f
                                                  (let* ((_%h419878%_
                                                          _%classes419778%_)
                                                         (_%key419881%_
                                                          _%result419867%_)
                                                         (_%key419902%_
                                                          (let ((_%owner419894%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%h419878%_)
                        (_%candidate419896%_ _%key419881%_))
                    _%candidate419896%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __hash-get
                                                     _%h419878%_
                                                     _%key419902%_))))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#lower-arithmetic
    (lambda (_%self419691%_
             _%stx419692%_
             _%id419693%_
             _%args419694%_
             _%entries419695%_
             _%asserted419696%_)
      (let* ((_%args419702%_
              (map (lambda (_%$%g419697419699%_)
                     (let ()
                       (##fast-call
                        gxc#compile-e__1
                        _%self419691%_
                        _%$%g419697419699%_)))
                   _%args419694%_))
             (__tmp424832
              (let ((_%$e419770%_
                     (gxc#select-arithmetic
                      _%self419691%_
                      _%stx419692%_
                      _%id419693%_
                      _%args419702%_
                      _%entries419695%_
                      _%asserted419696%_
                      (lambda (_%$%g419703419705%_)
                        (let* ((_%self419708%_ _%self419691%_)
                               (_%expr419711%_ _%$%g419703419705%_)
                               (_%self419715%_ _%self419708%_))
                          (gxc#__arithmetic-domain
                           _%self419715%_
                           _%expr419711%_)))
                      (lambda (_%entry419725%_ _%steps419726%_)
                        (let ((_%entry419735%_ _%entry419725%_))
                          (if _%steps419726%_
                              (let* ((_%id419747%_ _%id419693%_)
                                     (_%operands419750%_ _%args419702%_)
                                     (_%steps419753%_ _%steps419726%_)
                                     (_%entry419756%_ _%entry419735%_)
                                     (_%entry419760%_ _%entry419756%_))
                                (gxc#__emit-arithmetic-fold
                                 _%id419747%_
                                 _%operands419750%_
                                 _%steps419753%_
                                 _%entry419760%_))
                              (cons '%#call
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%entry419735%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      '()))
                                          _%args419702%_))))))))
                (if _%$e419770%_
                    _%$e419770%_
                    (cons '%#call
                          (cons (cons '%#ref (cons _%id419693%_ '()))
                                _%args419702%_))))))
        (##fast-call gxc#xform-wrap-source __tmp424832 _%stx419692%_))))
  (define gxc#__arithmetic-source-domain
    (lambda (_%self419499%_ _%expr419500%_ _%asserted419501%_)
      (let* ((_%self419510%_ _%self419499%_)
             (_%domain419671%_
              (let* ((_%__stx424273424274%_ _%expr419500%_)
                     (_%$%g419523419543%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx424273424274%_)))))
                (let ((_%__kont424275424276%_
                       (lambda (_%$%g419525419587%_ _%$%g419526419588%_)
                         (let ((_%$%entries419605419639%_
                                (let* ((_%h419613%_
                                        (##unchecked-structure-ref
                                         (##unchecked-structure-ref
                                          _%self419510%_
                                          '1
                                          '#f
                                          '#f)
                                         '1
                                         '#f
                                         '#f))
                                       (_%key419616%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%$%g419526419588%_)))
                                       (_%key419637%_
                                        (let ((_%owner419629%_ _%h419613%_)
                                              (_%candidate419631%_
                                               _%key419616%_))
                                          _%candidate419631%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h419613%_
                                   _%key419637%_))))
                           (if _%$%entries419605419639%_
                               (let ((_%entries419642%_
                                      _%$%entries419605419639%_))
                                 (gxc#select-arithmetic
                                  _%self419510%_
                                  _%expr419500%_
                                  _%$%g419526419588%_
                                  _%$%g419525419587%_
                                  _%entries419642%_
                                  _%asserted419501%_
                                  (lambda (_%$%g419644419646%_)
                                    (let* ((_%self419649%_ _%self419510%_)
                                           (_%expr419652%_ _%$%g419644419646%_)
                                           (_%asserted419655%_ '#f)
                                           (_%self419659%_ _%self419649%_))
                                      (gxc#__arithmetic-source-domain
                                       _%self419659%_
                                       _%expr419652%_
                                       _%asserted419655%_)))
                                  gxc#arithmetic-result-domain))
                               '#f))))
                      (_%__kont424277424278%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx424273424274%_))
                      (let ((_%$%e419527419555%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx424273424274%_))))
                        (let ((_%$%tl419529419560%_
                               (##cdr _%$%e419527419555%_))
                              (_%$%hd419528419558%_
                               (##car _%$%e419527419555%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd419528419558%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd419528419558%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl419529419560%_))
                                      (let ((_%$%e419530419563%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl419529419560%_))))
                                        (let ((_%$%tl419532419568%_
                                               (##cdr _%$%e419530419563%_))
                                              (_%$%hd419531419566%_
                                               (##car _%$%e419530419563%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd419531419566%_))
                                              (let ((_%$%e419533419571%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd419531419566%_))))
                                                (let ((_%$%tl419535419576%_
                                                       (##cdr _%$%e419533419571%_))
                                                      (_%$%hd419534419574%_
                                                       (##car _%$%e419533419571%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd419534419574%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd419534419574%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl419535419576%_))
                      (let ((_%$%e419536419579%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl419535419576%_))))
                        (let ((_%$%tl419538419584%_
                               (##cdr _%$%e419536419579%_))
                              (_%$%hd419537419582%_
                               (##car _%$%e419536419579%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl419538419584%_))
                              (_%__kont424275424276%_
                               _%$%tl419532419568%_
                               _%$%hd419537419582%_)
                              (_%__kont424277424278%_))))
                      (_%__kont424277424278%_))
                  (_%__kont424277424278%_))
              (_%__kont424277424278%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont424277424278%_))))
                                      (_%__kont424277424278%_))
                                  (_%__kont424277424278%_))
                              (_%__kont424277424278%_))))
                      (_%__kont424277424278%_))))))
        (if (or (not _%domain419671%_) (eq? _%domain419671%_ 'guarded))
            (let* ((_%self419676%_ _%self419510%_)
                   (_%expr419679%_ _%expr419500%_)
                   (_%self419683%_ _%self419676%_))
              (gxc#__arithmetic-domain _%self419683%_ _%expr419679%_))
            _%domain419671%_))))
  (define gxc#arithmetic-source-domain
    (lambda (_%self419476%_ _%expr419477%_ _%asserted419478%_)
      (let ((_%self419487%_ _%self419476%_))
        (gxc#__arithmetic-source-domain
         _%self419487%_
         _%expr419477%_
         _%asserted419478%_))))
  (define gxc#__arithmetic-expression
    (lambda (_%self419285%_ _%stx419286%_ _%asserted419287%_)
      (let* ((_%self419296%_ _%self419285%_)
             (_%__stx424315424316%_ _%stx419286%_)
             (_%$%g419309419338%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx424315424316%_)))))
        (let ((_%__kont424317424318%_
               (lambda (_%$%g419311419404%_ _%$%g419312419405%_)
                 (let ((_%$%entries419426419460%_
                        (let* ((_%h419434%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self419296%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key419437%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g419312419405%_)))
                               (_%key419458%_
                                (let ((_%owner419450%_ _%h419434%_)
                                      (_%candidate419452%_ _%key419437%_))
                                  _%candidate419452%_)))
                          (##fast-call __hash-get _%h419434%_ _%key419458%_))))
                   (if _%$%entries419426419460%_
                       (let ((_%entries419463%_ _%$%entries419426419460%_))
                         (gxc#lower-arithmetic
                          _%self419296%_
                          _%stx419286%_
                          _%$%g419312419405%_
                          (let ((__tmp424833
                                 (lambda (_%$%g419465419468%_
                                          _%$%g419466419470%_)
                                   (cons _%$%g419465419468%_
                                         _%$%g419466419470%_))))
                            (##fast-call
                             foldr__0
                             __tmp424833
                             '()
                             _%$%g419311419404%_))
                          _%entries419463%_
                          _%asserted419287%_))
                       '#f))))
              (_%__kont424321424322%_ (lambda () '#f)))
          (let ((_%__match424364424365%_
                 (lambda (_%$%e419313419350%_
                          _%$%hd419314419353%_
                          _%$%tl419315419355%_
                          _%$%e419316419358%_
                          _%$%hd419317419361%_
                          _%$%tl419318419363%_
                          _%$%e419319419366%_
                          _%$%hd419320419369%_
                          _%$%tl419321419371%_
                          _%$%e419322419374%_
                          _%$%hd419323419377%_
                          _%$%tl419324419379%_
                          _%__splice424319424320%_
                          _%$%target419325419382%_
                          _%$%tl419327419384%_)
                   (letrec ((_%$%loop419328419387%_
                             (lambda (_%$%hd419326419390%_
                                      _%$%arg419332419392%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd419326419390%_))
                                   (let ((_%$%e419329419394%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd419326419390%_))))
                                     (let ((_%$%lp-tl419331419399%_
                                            (##cdr _%$%e419329419394%_))
                                           (_%$%lp-hd419330419397%_
                                            (##car _%$%e419329419394%_)))
                                       (let ((__tmp424834
                                              (cons _%$%lp-hd419330419397%_
                                                    _%$%arg419332419392%_)))
                                         (declare (not safe))
                                         (_%$%loop419328419387%_
                                          _%$%lp-tl419331419399%_
                                          __tmp424834))))
                                   (let ((_%$%arg419333419402%_
                                          (reverse _%$%arg419332419392%_)))
                                     (_%__kont424317424318%_
                                      _%$%arg419333419402%_
                                      _%$%hd419323419377%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop419328419387%_
                        _%$%target419325419382%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx424315424316%_))
                (let ((_%$%e419313419350%_
                       (let () (##fast-call gx#stx-e _%__stx424315424316%_))))
                  (let ((_%$%tl419315419355%_ (##cdr _%$%e419313419350%_))
                        (_%$%hd419314419353%_ (##car _%$%e419313419350%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd419314419353%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd419314419353%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl419315419355%_))
                                (let ((_%$%e419316419358%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl419315419355%_))))
                                  (let ((_%$%tl419318419363%_
                                         (##cdr _%$%e419316419358%_))
                                        (_%$%hd419317419361%_
                                         (##car _%$%e419316419358%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd419317419361%_))
                                        (let ((_%$%e419319419366%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd419317419361%_))))
                                          (let ((_%$%tl419321419371%_
                                                 (##cdr _%$%e419319419366%_))
                                                (_%$%hd419320419369%_
                                                 (##car _%$%e419319419366%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd419320419369%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd419320419369%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl419321419371%_))
                                                        (let ((_%$%e419322419374%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl419321419371%_))))
                  (let ((_%$%tl419324419379%_ (##cdr _%$%e419322419374%_))
                        (_%$%hd419323419377%_ (##car _%$%e419322419374%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl419324419379%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl419318419363%_))
                            (let ((_%__splice424319424320%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl419318419363%_
                                      '0))))
                              (let ((_%$%tl419327419384%_
                                     (##vector-ref
                                      _%__splice424319424320%_
                                      '1))
                                    (_%$%target419325419382%_
                                     (##vector-ref
                                      _%__splice424319424320%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl419327419384%_))
                                    (_%__match424364424365%_
                                     _%$%e419313419350%_
                                     _%$%hd419314419353%_
                                     _%$%tl419315419355%_
                                     _%$%e419316419358%_
                                     _%$%hd419317419361%_
                                     _%$%tl419318419363%_
                                     _%$%e419319419366%_
                                     _%$%hd419320419369%_
                                     _%$%tl419321419371%_
                                     _%$%e419322419374%_
                                     _%$%hd419323419377%_
                                     _%$%tl419324419379%_
                                     _%__splice424319424320%_
                                     _%$%target419325419382%_
                                     _%$%tl419327419384%_)
                                    (_%__kont424321424322%_))))
                            (_%__kont424321424322%_))
                        (_%__kont424321424322%_))))
                (_%__kont424321424322%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont424321424322%_))
                                                (_%__kont424321424322%_))))
                                        (_%__kont424321424322%_))))
                                (_%__kont424321424322%_))
                            (_%__kont424321424322%_))
                        (_%__kont424321424322%_))))
                (_%__kont424321424322%_)))))))
  (define gxc#arithmetic-expression
    (lambda (_%self419262%_ _%stx419263%_ _%asserted419264%_)
      (let ((_%self419273%_ _%self419262%_))
        (gxc#__arithmetic-expression
         _%self419273%_
         _%stx419263%_
         _%asserted419264%_))))
  (define gxc#__arithmetic-annotation%
    (lambda (_%self419003%_ _%stx419004%_)
      (let* ((_%self419013%_ _%self419003%_)
             (_%__stx424367424368%_ _%stx419004%_)
             (_%$%g419026419071%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx424367424368%_)))))
        (let ((_%__kont424369424370%_
               (lambda (_%$%g419028419177%_
                        _%$%g419029419178%_
                        _%$%g419030419179%_)
                 (let ((_%entries419244%_
                        (let* ((_%h419218%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self419013%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key419221%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g419029419178%_)))
                               (_%key419242%_
                                (let ((_%owner419234%_ _%h419218%_)
                                      (_%candidate419236%_ _%key419221%_))
                                  _%candidate419236%_)))
                          (##fast-call __hash-get _%h419218%_ _%key419242%_))))
                   (if _%entries419244%_
                       (let* ((_%asserted419247%_
                               (gxc#arithmetic-class
                                (let ((__tmp424835
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '@type))
                                             (cons _%$%g419030419179%_ '()))))
                                  (##fast-call
                                   gxc#basic-expression-type-annotation-typedecl
                                   _%stx419004%_
                                   __tmp424835))))
                              (_%value419256%_
                               (gxc#lower-arithmetic
                                _%self419013%_
                                (let ()
                                  (##fast-call
                                   gx#stx-list-ref
                                   _%stx419004%_
                                   '2))
                                _%$%g419029419178%_
                                (let ((__tmp424836
                                       (lambda (_%$%g419248419251%_
                                                _%$%g419249419253%_)
                                         (cons _%$%g419248419251%_
                                               _%$%g419249419253%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp424836
                                   '()
                                   _%$%g419028419177%_))
                                _%entries419244%_
                                _%asserted419247%_))
                              (__tmp424837
                               (cons '%#begin-annotation
                                     (cons (cons (let ()
                                                   (##fast-call
                                                    gx#datum->syntax__0
                                                    '#f
                                                    '@type))
                                                 (cons _%$%g419030419179%_
                                                       '()))
                                           (cons _%value419256%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp424837
                          _%stx419004%_))
                       (let ()
                         (##fast-call
                          gxc#xform-begin-annotation%
                          _%self419013%_
                          _%stx419004%_))))))
              (_%__kont424373424374%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self419013%_
                    _%stx419004%_)))))
          (let ((_%__match424452424453%_
                 (lambda (_%$%e419031419083%_
                          _%$%hd419032419086%_
                          _%$%tl419033419088%_
                          _%$%e419034419091%_
                          _%$%hd419035419094%_
                          _%$%tl419036419096%_
                          _%$%e419037419099%_
                          _%$%hd419038419102%_
                          _%$%tl419039419104%_
                          _%$%e419040419107%_
                          _%$%hd419041419110%_
                          _%$%tl419042419112%_
                          _%$%e419043419115%_
                          _%$%hd419044419118%_
                          _%$%tl419045419120%_
                          _%$%e419046419123%_
                          _%$%hd419047419126%_
                          _%$%tl419048419128%_
                          _%$%e419049419131%_
                          _%$%hd419050419134%_
                          _%$%tl419051419136%_
                          _%$%e419052419139%_
                          _%$%hd419053419142%_
                          _%$%tl419054419144%_
                          _%$%e419055419147%_
                          _%$%hd419056419150%_
                          _%$%tl419057419152%_
                          _%__splice424371424372%_
                          _%$%target419058419155%_
                          _%$%tl419060419157%_)
                   (letrec ((_%$%loop419061419160%_
                             (lambda (_%$%hd419059419163%_
                                      _%$%arg419065419165%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd419059419163%_))
                                   (let ((_%$%e419062419167%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd419059419163%_))))
                                     (let ((_%$%lp-tl419064419172%_
                                            (##cdr _%$%e419062419167%_))
                                           (_%$%lp-hd419063419170%_
                                            (##car _%$%e419062419167%_)))
                                       (let ((__tmp424838
                                              (cons _%$%lp-hd419063419170%_
                                                    _%$%arg419065419165%_)))
                                         (declare (not safe))
                                         (_%$%loop419061419160%_
                                          _%$%lp-tl419064419172%_
                                          __tmp424838))))
                                   (let ((_%$%arg419066419175%_
                                          (reverse _%$%arg419065419165%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl419045419120%_))
                                         (_%__kont424369424370%_
                                          _%$%arg419066419175%_
                                          _%$%hd419056419150%_
                                          _%$%hd419041419110%_)
                                         (_%__kont424373424374%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop419061419160%_
                        _%$%target419058419155%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx424367424368%_))
                (let ((_%$%e419031419083%_
                       (let () (##fast-call gx#stx-e _%__stx424367424368%_))))
                  (let ((_%$%tl419033419088%_ (##cdr _%$%e419031419083%_))
                        (_%$%hd419032419086%_ (##car _%$%e419031419083%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl419033419088%_))
                        (let ((_%$%e419034419091%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl419033419088%_))))
                          (let ((_%$%tl419036419096%_
                                 (##cdr _%$%e419034419091%_))
                                (_%$%hd419035419094%_
                                 (##car _%$%e419034419091%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd419035419094%_))
                                (let ((_%$%e419037419099%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd419035419094%_))))
                                  (let ((_%$%tl419039419104%_
                                         (##cdr _%$%e419037419099%_))
                                        (_%$%hd419038419102%_
                                         (##car _%$%e419037419099%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd419038419102%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd419038419102%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl419039419104%_))
                                                (let ((_%$%e419040419107%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl419039419104%_))))
                                                  (let ((_%$%tl419042419112%_
                                                         (##cdr _%$%e419040419107%_))
                                                        (_%$%hd419041419110%_
                                                         (##car _%$%e419040419107%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl419042419112%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl419036419096%_))
                                                            (let ((_%$%e419043419115%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl419036419096%_))))
                      (let ((_%$%tl419045419120%_ (##cdr _%$%e419043419115%_))
                            (_%$%hd419044419118%_ (##car _%$%e419043419115%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd419044419118%_))
                            (let ((_%$%e419046419123%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd419044419118%_))))
                              (let ((_%$%tl419048419128%_
                                     (##cdr _%$%e419046419123%_))
                                    (_%$%hd419047419126%_
                                     (##car _%$%e419046419123%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd419047419126%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#call
                                           _%$%hd419047419126%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl419048419128%_))
                                            (let ((_%$%e419049419131%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl419048419128%_))))
                                              (let ((_%$%tl419051419136%_
                                                     (##cdr _%$%e419049419131%_))
                                                    (_%$%hd419050419134%_
                                                     (##car _%$%e419049419131%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd419050419134%_))
                                                    (let ((_%$%e419052419139%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd419050419134%_))))
                                                      (let ((_%$%tl419054419144%_
                                                             (##cdr _%$%e419052419139%_))
                                                            (_%$%hd419053419142%_
                                                             (##car _%$%e419052419139%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd419053419142%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd419053419142%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl419054419144%_))
                            (let ((_%$%e419055419147%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl419054419144%_))))
                              (let ((_%$%tl419057419152%_
                                     (##cdr _%$%e419055419147%_))
                                    (_%$%hd419056419150%_
                                     (##car _%$%e419055419147%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl419057419152%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl419051419136%_))
                                        (let ((_%__splice424371424372%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl419051419136%_
                                                  '0))))
                                          (let ((_%$%tl419060419157%_
                                                 (##vector-ref
                                                  _%__splice424371424372%_
                                                  '1))
                                                (_%$%target419058419155%_
                                                 (##vector-ref
                                                  _%__splice424371424372%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl419060419157%_))
                                                (_%__match424452424453%_
                                                 _%$%e419031419083%_
                                                 _%$%hd419032419086%_
                                                 _%$%tl419033419088%_
                                                 _%$%e419034419091%_
                                                 _%$%hd419035419094%_
                                                 _%$%tl419036419096%_
                                                 _%$%e419037419099%_
                                                 _%$%hd419038419102%_
                                                 _%$%tl419039419104%_
                                                 _%$%e419040419107%_
                                                 _%$%hd419041419110%_
                                                 _%$%tl419042419112%_
                                                 _%$%e419043419115%_
                                                 _%$%hd419044419118%_
                                                 _%$%tl419045419120%_
                                                 _%$%e419046419123%_
                                                 _%$%hd419047419126%_
                                                 _%$%tl419048419128%_
                                                 _%$%e419049419131%_
                                                 _%$%hd419050419134%_
                                                 _%$%tl419051419136%_
                                                 _%$%e419052419139%_
                                                 _%$%hd419053419142%_
                                                 _%$%tl419054419144%_
                                                 _%$%e419055419147%_
                                                 _%$%hd419056419150%_
                                                 _%$%tl419057419152%_
                                                 _%__splice424371424372%_
                                                 _%$%target419058419155%_
                                                 _%$%tl419060419157%_)
                                                (_%__kont424373424374%_))))
                                        (_%__kont424373424374%_))
                                    (_%__kont424373424374%_))))
                            (_%__kont424373424374%_))
                        (_%__kont424373424374%_))
                    (_%__kont424373424374%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont424373424374%_))))
                                            (_%__kont424373424374%_))
                                        (_%__kont424373424374%_))
                                    (_%__kont424373424374%_))))
                            (_%__kont424373424374%_))))
                    (_%__kont424373424374%_))
                (_%__kont424373424374%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont424373424374%_))
                                            (_%__kont424373424374%_))
                                        (_%__kont424373424374%_))))
                                (_%__kont424373424374%_))))
                        (_%__kont424373424374%_))))
                (_%__kont424373424374%_)))))))
  (define gxc#arithmetic-annotation%
    (lambda (_%self418981%_ _%stx418982%_)
      (let ((_%self418991%_ _%self418981%_))
        (gxc#__arithmetic-annotation% _%self418991%_ _%stx418982%_))))
  (define gxc#__loop-for
    (lambda (_%self418957%_ _%id418958%_)
      (let ((_%self418967%_ _%self418957%_))
        (if (pair? (##unchecked-structure-ref _%self418967%_ '6 '#f '#f))
            (let ((__tmp424840
                   (lambda (_%loop418979%_)
                     (let ((__tmp424841
                            (##unchecked-structure-ref
                             _%loop418979%_
                             '1
                             '#f
                             '#f)))
                       (##fast-call
                        gxc#compile-free-identifier=?
                        __tmp424841
                        _%id418958%_))))
                  (__tmp424839
                   (##unchecked-structure-ref _%self418967%_ '6 '#f '#f)))
              (##fast-call find __tmp424840 __tmp424839))
            '#f))))
  (define gxc#loop-for
    (lambda (_%self418935%_ _%id418936%_)
      (let ((_%self418945%_ _%self418935%_))
        (gxc#__loop-for _%self418945%_ _%id418936%_))))
  (define gxc#arithmetic-loop-args
    (lambda (_%self418905%_ _%args418906%_ _%assertions418907%_)
      (map (lambda (_%arg418909%_ _%asserted418910%_)
             (let ((_%$e418932%_
                    (if _%asserted418910%_
                        (let* ((_%self418912%_ _%self418905%_)
                               (_%stx418915%_ _%arg418909%_)
                               (_%asserted418918%_ _%asserted418910%_)
                               (_%self418922%_ _%self418912%_))
                          (gxc#__arithmetic-expression
                           _%self418922%_
                           _%stx418915%_
                           _%asserted418918%_))
                        '#f)))
               (if _%$e418932%_
                   _%$e418932%_
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self418905%_
                      _%arg418909%_)))))
           _%args418906%_
           _%assertions418907%_)))
  (define gxc#asserted-formal-domain
    (lambda (_%id418884%_)
      (let ((_%$%binding418885418887%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id418884%_))))
        (if _%$%binding418885418887%_
            (let* ((_%binding418891%_ _%$%binding418885418887%_)
                   (_%$%_418893418895%_
                    (let ((__tmp424842
                           (##unchecked-structure-ref
                            _%binding418891%_
                            '4
                            '#f
                            '#f)))
                      (##fast-call pgetq__0 'asserted-input: __tmp424842))))
              (if _%$%_418893418895%_
                  (let* ((_%_418897%_ _%$%_418893418895%_)
                         (_%$%type418898418900%_
                          (##structure-ref
                           _%binding418891%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%type418898418900%_
                        (let ((_%type418902%_ _%$%type418898418900%_))
                          (gxc#arithmetic-class
                           (let ()
                             (##fast-call
                              gxc#optimizer-admit-type
                              _%id418884%_
                              _%type418902%_))))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#arithmetic-loop-facts
    (lambda (_%stx418875%_
             _%formals418876%_
             _%candidates418877%_
             _%facts418878%_)
      (let ((__tmp424843
             (lambda (_%id418880%_ _%type418881%_ _%facts418882%_)
               (if _%type418881%_
                   (let ((__tmp424844
                          (cons _%type418881%_
                                (cons (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id418880%_))
                                      '()))))
                     (##fast-call
                      gxc#observe
                      __tmp424844
                      _%stx418875%_
                      _%facts418882%_))
                   _%facts418882%_))))
        (##fast-call
         foldl__1
         __tmp424843
         _%facts418878%_
         _%formals418876%_
         _%candidates418877%_))))
  (define gxc#__arithmetic-constant
    (lambda (_%self418753%_ _%term418754%_)
      (let ((_%self418763%_ _%self418753%_))
        (if (exact-integer? _%term418754%_)
            _%term418754%_
            (if (and (symbol? _%term418754%_)
                     (##unchecked-structure-ref _%self418763%_ '4 '#f '#f))
                (let ((_%$%rhs418776418811%_
                       (let* ((_%h418785%_
                               (##unchecked-structure-ref
                                _%self418763%_
                                '4
                                '#f
                                '#f))
                              (_%key418788%_ _%term418754%_))
                         (if (##structure-instance-of?
                              _%h418785%_
                              'Table::template::t)
                             (let ((_%key418809%_
                                    (let ((_%owner418801%_ _%h418785%_)
                                          (_%candidate418803%_ _%key418788%_))
                                      ((let* ((_%obj418806%_ _%owner418801%_)
                                              (__method424702
                                               (let ()
                                                 (##fast-call
                                                  method-ref
                                                  _%obj418806%_
                                                  '|[:0:]#Table::check-argument-0|))))
                                         (if __method424702
                                             (let ()
                                               (declare (not safe))
                                               (__method424702 _%obj418806%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (error '"Missing method"
                                                        _%obj418806%_
                                                        '|[:0:]#Table::check-argument-0|))
                                               '#!void)))
                                       _%candidate418803%_))))
                               (##fast-call
                                __hash-get
                                _%h418785%_
                                _%key418809%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (__raise-contract-violation
                                  'gerbil/compiler/optimize-arithmetic
                                  '(Table::template? h)
                                  _%h418785%_))
                               '#!void)))))
                  (if _%$%rhs418776418811%_
                      (let* ((_%rhs418813%_ _%$%rhs418776418811%_)
                             (_%__stx424455424456%_ _%rhs418813%_)
                             (_%$%g418816418829%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx424455424456%_)))))
                        (let ((_%__kont424457424458%_
                               (lambda (_%$%g418818418857%_)
                                 (if (exact-integer?
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%g418818418857%_)))
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g418818418857%_))
                                     '#f)))
                              (_%__kont424459424460%_ (lambda () '#f)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx424455424456%_))
                              (let ((_%$%e418819418841%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx424455424456%_))))
                                (let ((_%$%tl418821418846%_
                                       (##cdr _%$%e418819418841%_))
                                      (_%$%hd418820418844%_
                                       (##car _%$%e418819418841%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd418820418844%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#quote
                                             _%$%hd418820418844%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl418821418846%_))
                                              (let ((_%$%e418822418849%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl418821418846%_))))
                                                (let ((_%$%tl418824418854%_
                                                       (##cdr _%$%e418822418849%_))
                                                      (_%$%hd418823418852%_
                                                       (##car _%$%e418822418849%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl418824418854%_))
                                                      (_%__kont424457424458%_
                                                       _%$%hd418823418852%_)
                                                      (_%__kont424459424460%_))))
                                              (_%__kont424459424460%_))
                                          (_%__kont424459424460%_))
                                      (_%__kont424459424460%_))))
                              (_%__kont424459424460%_))))
                      '#f))
                '#f)))))
  (define gxc#arithmetic-constant
    (lambda (_%self418731%_ _%term418732%_)
      (let ((_%self418741%_ _%self418731%_))
        (gxc#__arithmetic-constant _%self418741%_ _%term418732%_))))
  (define gxc#loop-counter-aliases
    (lambda (_%formals418324%_ _%body418325%_)
      (letrec* ((_%aliases418327%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
        (for-each
         (lambda (_%id418331%_)
           (let* ((_%h418339%_ _%aliases418327%_)
                  (_%key418342%_
                   (let () (##fast-call gxc#identifier-symbol _%id418331%_)))
                  (_%value418345%_
                   (let () (##fast-call gxc#identifier-symbol _%id418331%_)))
                  (_%key418367%_
                   (let ((_%owner418359%_ _%h418339%_)
                         (_%candidate418361%_ _%key418342%_))
                     _%candidate418361%_))
                  (_%value418377%_
                   (let ((_%owner418369%_ _%h418339%_)
                         (_%candidate418371%_ _%value418345%_))
                     _%candidate418371%_)))
             (##fast-call
              __hash-put!
              _%h418339%_
              _%key418367%_
              _%value418377%_)))
         _%formals418324%_)
        (let _%walk418379%_ ((_%expr418381%_ _%body418325%_))
          (let* ((_%__stx424497424498%_ _%expr418381%_)
                 (_%$%g418385418430%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx424497424498%_)))))
            (let ((_%__kont424499424500%_
                   (lambda (_%$%g418387418715%_)
                     (let ()
                       (declare (not safe))
                       (_%walk418379%_ _%$%g418387418715%_))))
                  (_%__kont424501424502%_
                   (lambda (_%$%g418397418506%_
                            _%$%g418398418507%_
                            _%$%g418399418508%_)
                     (let ()
                       (declare (not safe))
                       (_%walk418379%_ _%$%g418397418506%_))))
                  (_%__kont424505424506%_ (lambda () '#!void)))
              (let* ((_%__match424554424555%_
                      (lambda (_%$%e418400418442%_
                               _%$%hd418401418445%_
                               _%$%tl418402418447%_
                               _%$%e418403418450%_
                               _%$%hd418404418453%_
                               _%$%tl418405418455%_
                               _%__splice424503424504%_
                               _%$%target418406418458%_
                               _%$%tl418408418460%_)
                        (letrec ((_%$%loop418409418463%_
                                  (lambda (_%$%hd418407418466%_
                                           _%$%rhs418413418468%_
                                           _%$%hd418414418469%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd418407418466%_))
                                        (let ((_%$%e418410418471%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd418407418466%_))))
                                          (let ((_%$%lp-tl418412418476%_
                                                 (##cdr _%$%e418410418471%_))
                                                (_%$%lp-hd418411418474%_
                                                 (##car _%$%e418410418471%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%lp-hd418411418474%_))
                                                (let ((_%$%e418417418479%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%lp-hd418411418474%_))))
                                                  (let ((_%$%tl418419418484%_
                                                         (##cdr _%$%e418417418479%_))
                                                        (_%$%hd418418418482%_
                                                         (##car _%$%e418417418479%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl418419418484%_))
                                                        (let ((_%$%e418420418487%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl418419418484%_))))
                  (let ((_%$%tl418422418492%_ (##cdr _%$%e418420418487%_))
                        (_%$%hd418421418490%_ (##car _%$%e418420418487%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl418422418492%_))
                        (let ((__tmp424846
                               (cons _%$%hd418421418490%_
                                     _%$%rhs418413418468%_))
                              (__tmp424845
                               (cons _%$%hd418418418482%_
                                     _%$%hd418414418469%_)))
                          (declare (not safe))
                          (_%$%loop418409418463%_
                           _%$%lp-tl418412418476%_
                           __tmp424846
                           __tmp424845))
                        (_%__kont424505424506%_))))
                (_%__kont424505424506%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont424505424506%_))))
                                        (let ((_%$%hd418416418496%_
                                               (reverse _%$%hd418414418469%_))
                                              (_%$%rhs418415418495%_
                                               (reverse _%$%rhs418413418468%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl418405418455%_))
                                              (let ((_%$%e418423418498%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl418405418455%_))))
                                                (let ((_%$%tl418425418503%_
                                                       (##cdr _%$%e418423418498%_))
                                                      (_%$%hd418424418501%_
                                                       (##car _%$%e418423418498%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl418425418503%_))
                                                      (let ((_%$%g418397418506%_
                                                             _%$%hd418424418501%_)
                                                            (_%$%g418398418507%_
                                                             _%$%rhs418415418495%_)
                                                            (_%$%g418399418508%_
                                                             _%$%hd418416418496%_))
                                                        (if (for-each
                                                             (lambda (_%hd418530%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%rhs418531%_)
                       (let* ((_%__stx424481424482%_ _%hd418530%_)
                              (_%$%g418534418544%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%__stx424481424482%_)))))
                         (let ((_%__kont424483424484%_
                                (lambda (_%$%g418536418564%_)
                                  (if (and (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%g418536418564%_))
                                           (not (let ()
                                                  (##fast-call
                                                   gxc#mutable-binding?
                                                   _%$%g418536418564%_))))
                                      (let ((_%$%src418575418577%_
                                             (let ()
                                               (##fast-call
                                                gxc#proof-result-reference
                                                _%rhs418531%_))))
                                        (and _%$%src418575418577%_
                                             (let* ((_%src418579%_
                                                     _%$%src418575418577%_)
                                                    (_%$%orig418580418616%_
                                                     (let* ((_%h418590%_
                                                             _%aliases418327%_)
                                                            (_%key418593%_
                                                             _%src418579%_)
                                                            (_%key418614%_
                                                             (let ((_%owner418606%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%h418590%_)
                           (_%candidate418608%_ _%key418593%_))
                       _%candidate418608%_)))
               (##fast-call __hash-get _%h418590%_ _%key418614%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (and _%$%orig418580418616%_
                                                    (let* ((_%orig418618%_
                                                            _%$%orig418580418616%_)
                                                           (_%h418629%_
                                                            _%aliases418327%_)
                                                           (_%key418632%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#identifier-symbol
                                                               _%$%g418536418564%_)))
                                                           (_%value418635%_
                                                            _%orig418618%_)
                                                           (_%key418657%_
                                                            (let ((_%owner418649%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h418629%_)
                          (_%candidate418651%_ _%key418632%_))
                      _%candidate418651%_))
                   (_%value418667%_
                    (let ((_%owner418659%_ _%h418629%_)
                          (_%candidate418661%_ _%value418635%_))
                      _%candidate418661%_)))
              (##fast-call
               __hash-put!
               _%h418629%_
               _%key418657%_
               _%value418667%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '#!void)))
                               (_%__kont424485424486%_ (lambda () '#!void)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%__stx424481424482%_))
                               (let ((_%$%e418537418556%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%__stx424481424482%_))))
                                 (let ((_%$%tl418539418561%_
                                        (##cdr _%$%e418537418556%_))
                                       (_%$%hd418538418559%_
                                        (##car _%$%e418537418556%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl418539418561%_))
                                       (_%__kont424483424484%_
                                        _%$%hd418538418559%_)
                                       (_%__kont424485424486%_))))
                               (_%__kont424485424486%_)))))
                     (let ((__tmp424847
                            (lambda (_%$%g418671418674%_ _%$%g418672418676%_)
                              (cons _%$%g418671418674%_ _%$%g418672418676%_))))
                       (##fast-call
                        foldr__0
                        __tmp424847
                        '()
                        _%$%g418399418508%_))
                     (let ((__tmp424848
                            (lambda (_%$%g418678418681%_ _%$%g418679418683%_)
                              (cons _%$%g418678418681%_ _%$%g418679418683%_))))
                       (##fast-call
                        foldr__0
                        __tmp424848
                        '()
                        _%$%g418398418507%_)))
                    (_%__kont424501424502%_
                     _%$%g418397418506%_
                     _%$%g418398418507%_
                     _%$%g418399418508%_)
                    (_%__kont424505424506%_)))
              (_%__kont424505424506%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont424505424506%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop418409418463%_
                             _%$%target418406418458%_
                             '()
                             '())))))
                     (_%__match424538424539%_
                      (lambda (_%$%e418400418442%_
                               _%$%hd418401418445%_
                               _%$%tl418402418447%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#let-values
                               _%$%hd418401418445%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl418402418447%_))
                                (let ((_%$%e418403418450%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl418402418447%_))))
                                  (let ((_%$%tl418405418455%_
                                         (##cdr _%$%e418403418450%_))
                                        (_%$%hd418404418453%_
                                         (##car _%$%e418403418450%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%hd418404418453%_))
                                        (let ((_%__splice424503424504%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%hd418404418453%_
                                                  '0))))
                                          (let ((_%$%tl418408418460%_
                                                 (##vector-ref
                                                  _%__splice424503424504%_
                                                  '1))
                                                (_%$%target418406418458%_
                                                 (##vector-ref
                                                  _%__splice424503424504%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl418408418460%_))
                                                (_%__match424554424555%_
                                                 _%$%e418400418442%_
                                                 _%$%hd418401418445%_
                                                 _%$%tl418402418447%_
                                                 _%$%e418403418450%_
                                                 _%$%hd418404418453%_
                                                 _%$%tl418405418455%_
                                                 _%__splice424503424504%_
                                                 _%$%target418406418458%_
                                                 _%$%tl418408418460%_)
                                                (_%__kont424505424506%_))))
                                        (_%__kont424505424506%_))))
                                (_%__kont424505424506%_))
                            (_%__kont424505424506%_)))))
                (if (let () (##fast-call gx#stx-pair? _%__stx424497424498%_))
                    (let ((_%$%e418388418691%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx424497424498%_))))
                      (let ((_%$%tl418390418696%_ (##cdr _%$%e418388418691%_))
                            (_%$%hd418389418694%_ (##car _%$%e418388418691%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd418389418694%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#begin-annotation
                                   _%$%hd418389418694%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl418390418696%_))
                                    (let ((_%$%e418391418699%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl418390418696%_))))
                                      (let ((_%$%tl418393418704%_
                                             (##cdr _%$%e418391418699%_))
                                            (_%$%hd418392418702%_
                                             (##car _%$%e418391418699%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl418393418704%_))
                                            (let ((_%$%e418394418707%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl418393418704%_))))
                                              (let ((_%$%tl418396418712%_
                                                     (##cdr _%$%e418394418707%_))
                                                    (_%$%hd418395418710%_
                                                     (##car _%$%e418394418707%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl418396418712%_))
                                                    (_%__kont424499424500%_
                                                     _%$%hd418395418710%_)
                                                    (_%__kont424505424506%_))))
                                            (_%__kont424505424506%_))))
                                    (_%__kont424505424506%_))
                                (_%__match424538424539%_
                                 _%$%e418388418691%_
                                 _%$%hd418389418694%_
                                 _%$%tl418390418696%_))
                            (_%__kont424505424506%_))))
                    (_%__kont424505424506%_))))))
        _%aliases418327%_)))
  (define gxc#__eq-exit-loop-bounds
    (lambda (_%self418060%_
             _%stx418061%_
             _%formals418062%_
             _%init418063%_
             _%edges418064%_
             _%body418065%_)
      (let ((_%self418074%_ _%self418060%_))
        (letrec* ((_%aliases418086%_ '#f)
                  (_%same-counter?418087%_
                   (lambda (_%i418285%_ _%x418286%_)
                     (let ((_%$e418288%_ (eq? _%x418286%_ _%i418285%_)))
                       (if _%$e418288%_
                           _%$e418288%_
                           (if (symbol? _%x418286%_)
                               (begin
                                 (if _%aliases418086%_
                                     '#!void
                                     (set! _%aliases418086%_
                                           (gxc#loop-counter-aliases
                                            _%formals418062%_
                                            _%body418065%_)))
                                 (eq? (let* ((_%h418298%_ _%aliases418086%_)
                                             (_%key418301%_ _%x418286%_))
                                        (if (##structure-instance-of?
                                             _%h418298%_
                                             'Table::template::t)
                                            (let ((_%key418322%_
                                                   (let ((_%owner418314%_
                                                          _%h418298%_)
                                                         (_%candidate418316%_
                                                          _%key418301%_))
                                                     ((let* ((_%obj418319%_
                                                              _%owner418314%_)
                                                             (__method424703
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj418319%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method424703
                    (let ()
                      (declare (not safe))
                      (__method424703 _%obj418319%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj418319%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate418316%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h418298%_
                                               _%key418322%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (__raise-contract-violation
                                                 'gerbil/compiler/optimize-arithmetic
                                                 '(Table::template? h)
                                                 _%h418298%_))
                                              '#!void)))
                                      _%i418285%_))
                               '#f)))))
                  (_%unit-increment?418088%_
                   (lambda (_%i418229%_ _%arg418230%_)
                     (let* ((_%$%g418231418243%_
                             (let ()
                               (##fast-call gxc#proof-call__0 _%arg418230%_)))
                            (_%$%else418233418251%_ (lambda () '#f))
                            (_%$%K418235418261%_
                             (lambda (_%y418254%_ _%x418255%_ _%op418256%_)
                               (if (memq _%op418256%_
                                         (##unchecked-structure-ref
                                          (##unchecked-structure-ref
                                           _%self418074%_
                                           '1
                                           '#f
                                           '#f)
                                          '4
                                          '#f
                                          '#f))
                                   (let ((_%$e418258%_
                                          (if (eqv? _%y418254%_ '1)
                                              (let ()
                                                (declare (not safe))
                                                (_%same-counter?418087%_
                                                 _%i418229%_
                                                 _%x418255%_))
                                              '#f)))
                                     (if _%$e418258%_
                                         _%$e418258%_
                                         (if (eqv? _%x418255%_ '1)
                                             (let ()
                                               (declare (not safe))
                                               (_%same-counter?418087%_
                                                _%i418229%_
                                                _%y418254%_))
                                             '#f)))
                                   '#f))))
                       (if (pair? _%$%g418231418243%_)
                           (let ((_%$%hd418236418264%_
                                  (##car _%$%g418231418243%_))
                                 (_%$%tl418237418266%_
                                  (##cdr _%$%g418231418243%_)))
                             (let ((_%op418269%_ _%$%hd418236418264%_))
                               (if (pair? _%$%tl418237418266%_)
                                   (let ((_%$%hd418238418271%_
                                          (##car _%$%tl418237418266%_))
                                         (_%$%tl418239418273%_
                                          (##cdr _%$%tl418237418266%_)))
                                     (let ((_%x418276%_ _%$%hd418238418271%_))
                                       (if (pair? _%$%tl418239418273%_)
                                           (let ((_%$%hd418240418278%_
                                                  (##car _%$%tl418239418273%_))
                                                 (_%$%tl418241418280%_
                                                  (##cdr _%$%tl418239418273%_)))
                                             (let ((_%y418283%_
                                                    _%$%hd418240418278%_))
                                               (if (null? _%$%tl418241418280%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K418235418261%_
                                                      _%y418283%_
                                                      _%x418276%_
                                                      _%op418269%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else418233418251%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%else418233418251%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else418233418251%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%else418233418251%_))))))
                  (_%eq-guard-bound418089%_
                   (lambda (_%i418164%_ _%edge-facts418165%_)
                     (let ((__tmp424849
                            (lambda (_%p418167%_)
                              (let* ((_%$%g418168418182%_
                                      (##direct-structure-ref
                                       _%p418167%_
                                       '1
                                       gxc#inference-proof::t
                                       '#f))
                                     (_%$%else418170418190%_ (lambda () '#f))
                                     (_%$%K418172418200%_
                                      (lambda (_%b418193%_
                                               _%a418194%_
                                               _%op418195%_)
                                        (if (memq _%op418195%_
                                                  (##unchecked-structure-ref
                                                   (##unchecked-structure-ref
                                                    _%self418074%_
                                                    '1
                                                    '#f
                                                    '#f)
                                                   '5
                                                   '#f
                                                   '#f))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (_%same-counter?418087%_
                                                   _%i418164%_
                                                   _%a418194%_))
                                                (cons _%a418194%_ _%b418193%_)
                                                (if (let ()
                                                      (declare (not safe))
                                                      (_%same-counter?418087%_
                                                       _%i418164%_
                                                       _%b418193%_))
                                                    (cons _%b418193%_
                                                          _%a418194%_)
                                                    '#f))
                                            '#f))))
                                (if (pair? _%$%g418168418182%_)
                                    (let ((_%$%hd418173418203%_
                                           (##car _%$%g418168418182%_))
                                          (_%$%tl418174418205%_
                                           (##cdr _%$%g418168418182%_)))
                                      (if (##eq? _%$%hd418173418203%_ 'false)
                                          (if (pair? _%$%tl418174418205%_)
                                              (let ((_%$%hd418175418208%_
                                                     (##car _%$%tl418174418205%_))
                                                    (_%$%tl418176418210%_
                                                     (##cdr _%$%tl418174418205%_)))
                                                (let ((_%op418213%_
                                                       _%$%hd418175418208%_))
                                                  (if (pair? _%$%tl418176418210%_)
                                                      (let ((_%$%hd418177418215%_
                                                             (##car _%$%tl418176418210%_))
                                                            (_%$%tl418178418217%_
                                                             (##cdr _%$%tl418176418210%_)))
                                                        (let ((_%a418220%_
                                                               _%$%hd418177418215%_))
                                                          (if (pair? _%$%tl418178418217%_)
                                                              (let ((_%$%hd418179418222%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##car _%$%tl418178418217%_))
                            (_%$%tl418180418224%_
                             (##cdr _%$%tl418178418217%_)))
                        (let ((_%b418227%_ _%$%hd418179418222%_))
                          (if (null? _%$%tl418180418224%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K418172418200%_
                                 _%b418227%_
                                 _%a418220%_
                                 _%op418213%_))
                              (let ()
                                (declare (not safe))
                                (_%$%else418170418190%_)))))
                      (let () (declare (not safe)) (_%$%else418170418190%_)))))
              (let () (declare (not safe)) (_%$%else418170418190%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else418170418190%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else418170418190%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else418170418190%_)))))))
                       (##fast-call
                        ormap__0
                        __tmp424849
                        _%edge-facts418165%_)))))
          (if (pair? _%edges418064%_)
              (if (let ((__tmp424850
                         (lambda (_%e418091%_)
                           (##fx= (length (car _%e418091%_))
                                  (length _%formals418062%_)))))
                    (##fast-call andmap__0 __tmp424850 _%edges418064%_))
                  (let ((__tmp424852
                         (lambda (_%formal418093%_
                                  _%seed418094%_
                                  _%idx418095%_
                                  _%extra418096%_)
                           (let* ((_%s418115%_
                                   (if (let ()
                                         (##fast-call
                                          gxc#proof-reference
                                          _%formal418093%_))
                                       (let* ((_%self418098%_ _%self418074%_)
                                              (_%term418101%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#proof-operand
                                                  _%seed418094%_)))
                                              (_%self418105%_ _%self418098%_))
                                         (gxc#__arithmetic-constant
                                          _%self418105%_
                                          _%term418101%_))
                                       '#f))
                                  (_%i418117%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%formal418093%_))))
                             (if (and _%s418115%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-target-fixnum?
                                         _%s418115%_))
                                      (let ((__tmp424853
                                             (lambda (_%e418120%_)
                                               (let ((__tmp424854
                                                      (list-ref
                                                       (car _%e418120%_)
                                                       _%idx418095%_)))
                                                 (declare (not safe))
                                                 (_%unit-increment?418088%_
                                                  _%i418117%_
                                                  __tmp424854)))))
                                        (##fast-call
                                         andmap__0
                                         __tmp424853
                                         _%edges418064%_)))
                                 (let ((_%matches418155%_
                                        (map (lambda (_%e418122%_)
                                               (let ((_%$%pair418123418125%_
                                                      (let ((__tmp424855
                                                             (cdr _%e418122%_)))
                                                        (declare (not safe))
                                                        (_%eq-guard-bound418089%_
                                                         _%i418117%_
                                                         __tmp424855))))
                                                 (if _%$%pair418123418125%_
                                                     (let* ((_%pair418127%_
                                                             _%$%pair418123418125%_)
                                                            (_%$%kv418128418150%_
                                                             (let* ((_%self418130%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%self418074%_)
                            (_%term418133%_ (##cdr _%pair418127%_))
                            (_%self418137%_ _%self418130%_))
                       (gxc#__arithmetic-constant
                        _%self418137%_
                        _%term418133%_))))
               (if _%$%kv418128418150%_
                   (let ((_%kv418152%_ _%$%kv418128418150%_))
                     (if (let ()
                           (##fast-call
                            gxc#compile-target-fixnum?
                            _%kv418152%_))
                         (if (<= _%s418115%_ _%kv418152%_)
                             (list (##car _%pair418127%_)
                                   (##cdr _%pair418127%_)
                                   _%kv418152%_)
                             '#f)
                         '#f))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f)))
                                             _%edges418064%_)))
                                   (if (and (let ()
                                              (##fast-call
                                               andmap__0
                                               identity
                                               _%matches418155%_))
                                            (let ((_%kv0418157%_
                                                   (caddr (car _%matches418155%_))))
                                              (let ((__tmp424857
                                                     (lambda (_%m418159%_)
                                                       (= (caddr _%m418159%_)
                                                          _%kv0418157%_)))
                                                    (__tmp424856
                                                     (cdr _%matches418155%_)))
                                                (##fast-call
                                                 andmap__0
                                                 __tmp424857
                                                 __tmp424856))))
                                       (let ((__tmp424858
                                              (lambda (_%m418161%_
                                                       _%acc418162%_)
                                                (let ((__tmp424861
                                                       (cons 'at-most
                                                             (cons (car _%m418161%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cadr _%m418161%_) '()))))
              (__tmp424859
               (let ((__tmp424860
                      (cons 'fixnum (cons (cadr _%m418161%_) '()))))
                 (##fast-call
                  gxc#observe
                  __tmp424860
                  _%stx418061%_
                  _%acc418162%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#observe
                                                   __tmp424861
                                                   _%stx418061%_
                                                   __tmp424859)))))
                                         (##fast-call
                                          foldl__0
                                          __tmp424858
                                          _%extra418096%_
                                          _%matches418155%_))
                                       _%extra418096%_))
                                 _%extra418096%_))))
                        (__tmp424851 (##iota (length _%formals418062%_))))
                    (declare (not safe))
                    (foldl__2
                     __tmp424852
                     '()
                     _%formals418062%_
                     _%init418063%_
                     __tmp424851))
                  '#f)
              '#f)))))
  (define gxc#eq-exit-loop-bounds
    (lambda (_%self418034%_
             _%stx418035%_
             _%formals418036%_
             _%init418037%_
             _%edges418038%_
             _%body418039%_)
      (let ((_%self418048%_ _%self418034%_))
        (gxc#__eq-exit-loop-bounds
         _%self418048%_
         _%stx418035%_
         _%formals418036%_
         _%init418037%_
         _%edges418038%_
         _%body418039%_))))
  (define gxc#__infer-arithmetic-loop-facts
    (lambda (_%self417773%_
             _%stx417774%_
             _%id417775%_
             _%formals417776%_
             _%assertions417777%_
             _%init417778%_
             _%body417779%_)
      (let ((_%self417788%_ _%self417773%_))
        (let ((_%initial417819%_
               (map (lambda (_%id417800%_ _%arg417801%_)
                      (if (let ()
                            (##fast-call gxc#proof-reference _%id417800%_))
                          (let* ((_%self417803%_ _%self417788%_)
                                 (_%expr417806%_ _%arg417801%_)
                                 (_%self417810%_ _%self417803%_))
                            (gxc#__arithmetic-domain
                             _%self417810%_
                             _%expr417806%_))
                          '#f))
                    _%formals417776%_
                    _%init417778%_))
              (_%edges417820%_ '()))
          (letrec ((_%record417822%_
                    (lambda (_%args417988%_ _%tests417989%_)
                      (let ((_%facts418032%_
                             (let ((__tmp424862
                                    (lambda (_%entry417991%_ _%facts417992%_)
                                      (if (car _%entry417991%_)
                                          (let* ((_%self417994%_
                                                  _%self417788%_)
                                                 (_%test417997%_
                                                  (cdr _%entry417991%_))
                                                 (_%facts418000%_
                                                  _%facts417992%_)
                                                 (_%self418004%_
                                                  _%self417994%_))
                                            (gxc#__arithmetic-true-facts
                                             _%self418004%_
                                             _%test417997%_
                                             _%facts418000%_))
                                          (let* ((_%self418014%_
                                                  _%self417788%_)
                                                 (_%test418017%_
                                                  (cdr _%entry417991%_))
                                                 (_%facts418020%_
                                                  _%facts417992%_)
                                                 (_%self418024%_
                                                  _%self418014%_))
                                            (gxc#__arithmetic-false-facts
                                             _%self418024%_
                                             _%test418017%_
                                             _%facts418020%_))))))
                               (##fast-call
                                foldl__0
                                __tmp424862
                                '()
                                _%tests417989%_))))
                        (set! _%edges417820%_
                              (cons (cons _%args417988%_ _%facts418032%_)
                                    _%edges417820%_))))))
            (if (or (not (let ()
                           (##fast-call ormap__0 identity _%initial417819%_)))
                    (let* ((_%stx417827%_ _%body417779%_)
                           (_%id417830%_ _%id417775%_)
                           (_%record417833%_ _%record417822%_)
                           (_%record417840%_
                            (let ((_%val417837%_ _%record417833%_))
                              _%val417837%_)))
                      (##fast-call
                       gxc#__find-loop-uses__%
                       '#f
                       _%id417830%_
                       _%record417840%_
                       _%stx417827%_)))
                (##unchecked-structure-ref _%self417788%_ '5 '#f '#f)
                (let* ((_%related417851%_
                        (if (pair? (cdr _%formals417776%_))
                            (if (let ()
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   _%formals417776%_))
                                '#f
                                (let ((__tmp424864 (map car _%edges417820%_))
                                      (__tmp424863
                                       (##unchecked-structure-ref
                                        (##unchecked-structure-ref
                                         _%self417788%_
                                         '1
                                         '#f
                                         '#f)
                                        '4
                                        '#f
                                        '#f)))
                                  (##fast-call
                                   gxc#loop-index-relations
                                   _%formals417776%_
                                   _%init417778%_
                                   __tmp424864
                                   __tmp424863
                                   gxc#proof-operand
                                   gxc#proof-call)))
                            '#f))
                       (_%eq-bounds417884%_
                        (let* ((_%self417853%_ _%self417788%_)
                               (_%stx417856%_ _%stx417774%_)
                               (_%formals417859%_ _%formals417776%_)
                               (_%init417862%_ _%init417778%_)
                               (_%edges417865%_ _%edges417820%_)
                               (_%body417868%_ _%body417779%_)
                               (_%self417872%_ _%self417853%_))
                          (gxc#__eq-exit-loop-bounds
                           _%self417872%_
                           _%stx417856%_
                           _%formals417859%_
                           _%init417862%_
                           _%edges417865%_
                           _%body417868%_)))
                       (_%entry417886%_
                        (if _%related417851%_
                            (append _%related417851%_
                                    (##unchecked-structure-ref
                                     _%self417788%_
                                     '5
                                     '#f
                                     '#f))
                            (##unchecked-structure-ref
                             _%self417788%_
                             '5
                             '#f
                             '#f)))
                       (_%entry417888%_
                        (if (pair? _%eq-bounds417884%_)
                            (append _%eq-bounds417884%_ _%entry417886%_)
                            _%entry417886%_)))
                  (let _%retry417891%_ ((_%candidates417893%_
                                         _%initial417819%_))
                    (let* ((_%facts417895%_
                            (gxc#arithmetic-loop-facts
                             _%stx417774%_
                             _%formals417776%_
                             _%candidates417893%_
                             _%entry417888%_))
                           (_%kept417936%_
                            (let ((__tmp424865
                                   (lambda (_%edge417897%_ _%kept417898%_)
                                     (let ((_%at-edge417900%_
                                            (let ()
                                              (##fast-call
                                               __struct-copy
                                               _%self417788%_))))
                                       (##unchecked-structure-set!
                                        _%at-edge417900%_
                                        (append (cdr _%edge417897%_)
                                                _%facts417895%_)
                                        '5
                                        '#f
                                        '#f)
                                       (if (##fx= (length (car _%edge417897%_))
                                                  (length _%formals417776%_))
                                           (map (lambda (_%type417911%_
                                                         _%arg417912%_
                                                         _%asserted417913%_)
                                                  (if _%type417911%_
                                                      (if (eq? _%type417911%_
                                                               (let* ((_%self417915%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%at-edge417900%_)
                              (_%expr417918%_ _%arg417912%_)
                              (_%asserted417921%_ _%asserted417913%_)
                              (_%self417925%_ _%self417915%_))
                         (gxc#__arithmetic-source-domain
                          _%self417925%_
                          _%expr417918%_
                          _%asserted417921%_)))
                  _%type417911%_
                  '#f)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%kept417898%_
                                                (car _%edge417897%_)
                                                _%assertions417777%_)
                                           (map (lambda (_%_417934%_) '#f)
                                                _%kept417898%_))))))
                              (##fast-call
                               foldl__0
                               __tmp424865
                               _%candidates417893%_
                               _%edges417820%_))))
                      (if (equal? _%candidates417893%_ _%kept417936%_)
                          (let ()
                            (let ((_%classes417940%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '5
                                    gxc#optimizer-info::t
                                    '#f)))
                              (for-each
                               (lambda (_%formal417946%_ _%domain417947%_)
                                 (let ((_%$%type417948417982%_
                                        (if _%domain417947%_
                                            (let* ((_%h417956%_
                                                    _%classes417940%_)
                                                   (_%key417959%_
                                                    _%domain417947%_)
                                                   (_%key417980%_
                                                    (let ((_%owner417972%_
                                                           _%h417956%_)
                                                          (_%candidate417974%_
                                                           _%key417959%_))
                                                      _%candidate417974%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h417956%_
                                               _%key417980%_))
                                            '#f)))
                                   (if _%$%type417948417982%_
                                       (let* ((_%type417984%_
                                               _%$%type417948417982%_)
                                              (__tmp424866
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal417946%_))))
                                         (##fast-call
                                          gxc#optimizer-declare-type!__%
                                          __tmp424866
                                          _%type417984%_
                                          '#t))
                                       '#f)))
                               _%formals417776%_
                               _%kept417936%_))
                            _%facts417895%_)
                          (if (let ()
                                (##fast-call ormap__0 identity _%kept417936%_))
                              (let ()
                                (declare (not safe))
                                (_%retry417891%_ _%kept417936%_))
                              _%entry417888%_)))))))))))
  (define gxc#infer-arithmetic-loop-facts
    (lambda (_%self417746%_
             _%stx417747%_
             _%id417748%_
             _%formals417749%_
             _%assertions417750%_
             _%init417751%_
             _%body417752%_)
      (let ((_%self417761%_ _%self417746%_))
        (gxc#__infer-arithmetic-loop-facts
         _%self417761%_
         _%stx417747%_
         _%id417748%_
         _%formals417749%_
         _%assertions417750%_
         _%init417751%_
         _%body417752%_))))
  (define gxc#__arithmetic-named-let
    (lambda (_%self417665%_
             _%stx417666%_
             _%operator417667%_
             _%lambda-expr417668%_
             _%id417669%_
             _%formals417670%_
             _%body417671%_
             _%init417672%_)
      (let* ((_%self417681%_ _%self417665%_)
             (_%assertions417693%_
              (map gxc#asserted-formal-domain _%formals417670%_))
             (_%init417695%_
              (gxc#arithmetic-loop-args
               _%self417681%_
               _%init417672%_
               _%assertions417693%_))
             (_%inner417697%_
              (let () (##fast-call __struct-copy _%self417681%_))))
        (let ((__tmp424869
               (lambda ()
                 (##unchecked-structure-set!
                  _%inner417697%_
                  (let* ((_%self417705%_ _%self417681%_)
                         (_%stx417708%_ _%stx417666%_)
                         (_%id417711%_ _%id417669%_)
                         (_%formals417714%_ _%formals417670%_)
                         (_%assertions417717%_ _%assertions417693%_)
                         (_%init417720%_ _%init417695%_)
                         (_%body417723%_ _%body417671%_)
                         (_%self417727%_ _%self417705%_))
                    (gxc#__infer-arithmetic-loop-facts
                     _%self417727%_
                     _%stx417708%_
                     _%id417711%_
                     _%formals417714%_
                     _%assertions417717%_
                     _%init417720%_
                     _%body417723%_))
                  '5
                  '#f
                  '#f)
                 (##unchecked-structure-set!
                  _%inner417697%_
                  (cons (##structure
                         gxc#arithmetic-loop::t
                         _%id417669%_
                         _%assertions417693%_)
                        (##unchecked-structure-ref _%self417681%_ '6 '#f '#f))
                  '6
                  '#f
                  '#f)
                 (let* ((_%proc417741%_
                         (let ((__tmp424870
                                (cons '%#lambda
                                      (cons _%formals417670%_
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%inner417697%_
                                                     _%body417671%_))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp424870
                            _%lambda-expr417668%_)))
                        (_%entry417743%_
                         (let ((__tmp424871
                                (cons '%#letrec-values
                                      (cons (cons (cons (cons _%id417669%_ '())
                                                        (cons _%proc417741%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#ref
                                                        (cons _%id417669%_
                                                              '()))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp424871
                            _%operator417667%_)))
                        (__tmp424872
                         (cons '%#call (cons _%entry417743%_ _%init417695%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp424872
                    _%stx417666%_))))
              (__tmp424867
               (let ((__tmp424868 (cons _%id417669%_ _%formals417670%_)))
                 (##fast-call gxc#xform-let-locals __tmp424868))))
          (##fast-call
           call-with-parameters__1
           __tmp424869
           gxc#current-compile-local-env
           __tmp424867)))))
  (define gxc#arithmetic-named-let
    (lambda (_%self417637%_
             _%stx417638%_
             _%operator417639%_
             _%lambda-expr417640%_
             _%id417641%_
             _%formals417642%_
             _%body417643%_
             _%init417644%_)
      (let ((_%self417653%_ _%self417637%_))
        (gxc#__arithmetic-named-let
         _%self417653%_
         _%stx417638%_
         _%operator417639%_
         _%lambda-expr417640%_
         _%id417641%_
         _%formals417642%_
         _%body417643%_
         _%init417644%_))))
  (define gxc#arithmetic-call%
    (lambda (_%self417092%_ _%stx417093%_)
      (let* ((_%__stx424557424558%_ _%stx417093%_)
             (_%$%g417097417191%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx424557424558%_)))))
        (let ((_%__kont424559424560%_
               (lambda (_%$%g417099417502%_
                        _%$%g417100417503%_
                        _%$%g417101417504%_
                        _%$%g417102417505%_
                        _%$%g417103417506%_)
                 (let* ((_%self417574%_ _%self417092%_)
                        (_%stx417577%_ _%stx417093%_)
                        (_%operator417580%_
                         (let ()
                           (##fast-call gx#stx-list-ref _%stx417093%_ '1)))
                        (_%lambda-expr417590%_
                         (cons (let ()
                                 (##fast-call
                                  gx#datum->syntax__0
                                  '#f
                                  '%#lambda))
                               (cons (let ((__tmp424873
                                            (lambda (_%$%g417582417585%_
                                                     _%$%g417583417587%_)
                                              (cons _%$%g417582417585%_
                                                    _%$%g417583417587%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp424873
                                        '()
                                        _%$%g417102417505%_))
                                     (cons _%$%g417101417504%_ '()))))
                        (_%id417593%_ _%$%g417103417506%_)
                        (_%formals417603%_
                         (let ((__tmp424874
                                (lambda (_%$%g417595417598%_
                                         _%$%g417596417600%_)
                                  (cons _%$%g417595417598%_
                                        _%$%g417596417600%_))))
                           (##fast-call
                            foldr__0
                            __tmp424874
                            '()
                            _%$%g417102417505%_)))
                        (_%body417606%_ _%$%g417101417504%_)
                        (_%init417616%_
                         (let ((__tmp424875
                                (lambda (_%$%g417608417611%_
                                         _%$%g417609417613%_)
                                  (cons _%$%g417608417611%_
                                        _%$%g417609417613%_))))
                           (##fast-call
                            foldr__0
                            __tmp424875
                            '()
                            _%$%g417099417502%_)))
                        (_%self417620%_ _%self417574%_))
                   (gxc#__arithmetic-named-let
                    _%self417620%_
                    _%stx417577%_
                    _%operator417580%_
                    _%lambda-expr417590%_
                    _%id417593%_
                    _%formals417603%_
                    _%body417606%_
                    _%init417616%_))))
              (_%__kont424565424566%_
               (lambda (_%$%g417164417257%_ _%$%g417165417258%_)
                 (let ((_%$e417295%_
                        (let* ((_%self417280%_ _%self417092%_)
                               (_%id417283%_ _%$%g417165417258%_)
                               (_%self417287%_ _%self417280%_))
                          (gxc#__loop-for _%self417287%_ _%id417283%_))))
                   (if _%$e417295%_
                       (let* ((_%loop417298%_ _%$e417295%_)
                              (_%assertions417300%_
                               (##direct-structure-ref
                                _%loop417298%_
                                '2
                                gxc#arithmetic-loop::t
                                '#f)))
                         (if (##fx= (##length _%assertions417300%_)
                                    (length (let ((__tmp424876
                                                   (lambda (_%$%g417304417307%_
                                                            _%$%g417305417309%_)
                                                     (cons _%$%g417304417307%_
                                                           _%$%g417305417309%_))))
                                              (##fast-call
                                               foldr__0
                                               __tmp424876
                                               '()
                                               _%$%g417164417257%_))))
                             (let ((__tmp424877
                                    (cons '%#call
                                          (cons (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#ref))
                                                      (cons _%$%g417165417258%_
                                                            '()))
                                                (gxc#arithmetic-loop-args
                                                 _%self417092%_
                                                 (let ((__tmp424878
                                                        (lambda (_%$%g417311417314%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g417312417316%_)
                  (cons _%$%g417311417314%_ _%$%g417312417316%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp424878
                                                    '()
                                                    _%$%g417164417257%_))
                                                 _%assertions417300%_)))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp424877
                                _%stx417093%_))
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self417092%_
                                _%stx417093%_))))
                       (let ((_%$e417337%_
                              (let* ((_%self417319%_ _%self417092%_)
                                     (_%stx417322%_ _%stx417093%_)
                                     (_%asserted417325%_ '#f)
                                     (_%self417329%_ _%self417319%_))
                                (gxc#__arithmetic-expression
                                 _%self417329%_
                                 _%stx417322%_
                                 _%asserted417325%_))))
                         (if _%$e417337%_
                             _%$e417337%_
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self417092%_
                                _%stx417093%_))))))))
              (_%__kont424569424570%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-operands
                    _%self417092%_
                    _%stx417093%_)))))
          (let* ((_%__match424686424687%_
                  (lambda (_%$%e417166417203%_
                           _%$%hd417167417206%_
                           _%$%tl417168417208%_
                           _%$%e417169417211%_
                           _%$%hd417170417214%_
                           _%$%tl417171417216%_
                           _%$%e417172417219%_
                           _%$%hd417173417222%_
                           _%$%tl417174417224%_
                           _%$%e417175417227%_
                           _%$%hd417176417230%_
                           _%$%tl417177417232%_
                           _%__splice424567424568%_
                           _%$%target417178417235%_
                           _%$%tl417180417237%_)
                    (letrec ((_%$%loop417181417240%_
                              (lambda (_%$%hd417179417243%_
                                       _%$%arg417185417245%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd417179417243%_))
                                    (let ((_%$%e417182417247%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd417179417243%_))))
                                      (let ((_%$%lp-tl417184417252%_
                                             (##cdr _%$%e417182417247%_))
                                            (_%$%lp-hd417183417250%_
                                             (##car _%$%e417182417247%_)))
                                        (let ((__tmp424879
                                               (cons _%$%lp-hd417183417250%_
                                                     _%$%arg417185417245%_)))
                                          (declare (not safe))
                                          (_%$%loop417181417240%_
                                           _%$%lp-tl417184417252%_
                                           __tmp424879))))
                                    (let ((_%$%arg417186417255%_
                                           (reverse _%$%arg417185417245%_)))
                                      (_%__kont424565424566%_
                                       _%$%arg417186417255%_
                                       _%$%hd417176417230%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop417181417240%_
                         _%$%target417178417235%_
                         '())))))
                 (_%__match424668424669%_
                  (lambda (_%$%e417166417203%_
                           _%$%hd417167417206%_
                           _%$%tl417168417208%_
                           _%$%e417169417211%_
                           _%$%hd417170417214%_
                           _%$%tl417171417216%_
                           _%$%e417172417219%_
                           _%$%hd417173417222%_
                           _%$%tl417174417224%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd417173417222%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl417174417224%_))
                            (let ((_%$%e417175417227%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl417174417224%_))))
                              (let ((_%$%tl417177417232%_
                                     (##cdr _%$%e417175417227%_))
                                    (_%$%hd417176417230%_
                                     (##car _%$%e417175417227%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl417177417232%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl417171417216%_))
                                        (let ((_%__splice424567424568%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl417171417216%_
                                                  '0))))
                                          (let ((_%$%tl417180417237%_
                                                 (##vector-ref
                                                  _%__splice424567424568%_
                                                  '1))
                                                (_%$%target417178417235%_
                                                 (##vector-ref
                                                  _%__splice424567424568%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl417180417237%_))
                                                (_%__match424686424687%_
                                                 _%$%e417166417203%_
                                                 _%$%hd417167417206%_
                                                 _%$%tl417168417208%_
                                                 _%$%e417169417211%_
                                                 _%$%hd417170417214%_
                                                 _%$%tl417171417216%_
                                                 _%$%e417172417219%_
                                                 _%$%hd417173417222%_
                                                 _%$%tl417174417224%_
                                                 _%$%e417175417227%_
                                                 _%$%hd417176417230%_
                                                 _%$%tl417177417232%_
                                                 _%__splice424567424568%_
                                                 _%$%target417178417235%_
                                                 _%$%tl417180417237%_)
                                                (_%__kont424569424570%_))))
                                        (_%__kont424569424570%_))
                                    (_%__kont424569424570%_))))
                            (_%__kont424569424570%_))
                        (_%__kont424569424570%_))))
                 (_%__match424648424649%_
                  (lambda (_%$%e417104417346%_
                           _%$%hd417105417349%_
                           _%$%tl417106417351%_
                           _%$%e417107417354%_
                           _%$%hd417108417357%_
                           _%$%tl417109417359%_
                           _%$%e417110417362%_
                           _%$%hd417111417365%_
                           _%$%tl417112417367%_
                           _%$%e417113417370%_
                           _%$%hd417114417373%_
                           _%$%tl417115417375%_
                           _%$%e417116417378%_
                           _%$%hd417117417381%_
                           _%$%tl417118417383%_
                           _%$%e417119417386%_
                           _%$%hd417120417389%_
                           _%$%tl417121417391%_
                           _%$%e417122417394%_
                           _%$%hd417123417397%_
                           _%$%tl417124417399%_
                           _%$%e417125417402%_
                           _%$%hd417126417405%_
                           _%$%tl417127417407%_
                           _%$%e417128417410%_
                           _%$%hd417129417413%_
                           _%$%tl417130417415%_
                           _%$%e417131417418%_
                           _%$%hd417132417421%_
                           _%$%tl417133417423%_
                           _%__splice424561424562%_
                           _%$%target417134417426%_
                           _%$%tl417136417428%_)
                    (letrec ((_%$%loop417137417431%_
                              (lambda (_%$%hd417135417434%_
                                       _%$%formal417141417436%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd417135417434%_))
                                    (let ((_%$%e417138417438%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd417135417434%_))))
                                      (let ((_%$%lp-tl417140417443%_
                                             (##cdr _%$%e417138417438%_))
                                            (_%$%lp-hd417139417441%_
                                             (##car _%$%e417138417438%_)))
                                        (let ((__tmp424880
                                               (cons _%$%lp-hd417139417441%_
                                                     _%$%formal417141417436%_)))
                                          (declare (not safe))
                                          (_%$%loop417137417431%_
                                           _%$%lp-tl417140417443%_
                                           __tmp424880))))
                                    (let ((_%$%formal417142417446%_
                                           (reverse _%$%formal417141417436%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl417133417423%_))
                                          (let ((_%$%e417143417448%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl417133417423%_))))
                                            (let ((_%$%tl417145417453%_
                                                   (##cdr _%$%e417143417448%_))
                                                  (_%$%hd417144417451%_
                                                   (##car _%$%e417143417448%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl417145417453%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl417127417407%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl417118417383%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl417115417375%_))
                      (let ((_%$%e417146417456%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl417115417375%_))))
                        (let ((_%$%tl417148417461%_
                               (##cdr _%$%e417146417456%_))
                              (_%$%hd417147417459%_
                               (##car _%$%e417146417456%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd417147417459%_))
                              (let ((_%$%e417149417464%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd417147417459%_))))
                                (let ((_%$%tl417151417469%_
                                       (##cdr _%$%e417149417464%_))
                                      (_%$%hd417150417467%_
                                       (##car _%$%e417149417464%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd417150417467%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd417150417467%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl417151417469%_))
                                              (let ((_%$%e417152417472%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl417151417469%_))))
                                                (let ((_%$%tl417154417477%_
                                                       (##cdr _%$%e417152417472%_))
                                                      (_%$%hd417153417475%_
                                                       (##car _%$%e417152417472%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl417154417477%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl417148417461%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair/null?
                         _%$%tl417109417359%_))
                      (let ((_%__splice424563424564%_
                             (let ()
                               (##fast-call
                                gx#syntax-split-splice->vector
                                _%$%tl417109417359%_
                                '0))))
                        (let ((_%$%tl417157417482%_
                               (##vector-ref _%__splice424563424564%_ '1))
                              (_%$%target417155417480%_
                               (##vector-ref _%__splice424563424564%_ '0)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl417157417482%_))
                              (letrec ((_%$%loop417158417485%_
                                        (lambda (_%$%hd417156417488%_
                                                 _%$%init417162417490%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd417156417488%_))
                                              (let ((_%$%e417159417492%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd417156417488%_))))
                                                (let ((_%$%lp-tl417161417497%_
                                                       (##cdr _%$%e417159417492%_))
                                                      (_%$%lp-hd417160417495%_
                                                       (##car _%$%e417159417492%_)))
                                                  (let ((__tmp424881
                                                         (cons _%$%lp-hd417160417495%_
                                                               _%$%init417162417490%_)))
                                                    (declare (not safe))
                                                    (_%$%loop417158417485%_
                                                     _%$%lp-tl417161417497%_
                                                     __tmp424881))))
                                              (let ((_%$%init417163417500%_
                                                     (reverse _%$%init417162417490%_)))
                                                (let ((_%$%g417099417502%_
                                                       _%$%init417163417500%_)
                                                      (_%$%g417100417503%_
                                                       _%$%hd417153417475%_)
                                                      (_%$%g417101417504%_
                                                       _%$%hd417144417451%_)
                                                      (_%$%g417102417505%_
                                                       _%$%formal417142417446%_)
                                                      (_%$%g417103417506%_
                                                       _%$%hd417123417397%_))
                                                  (if (and (let ()
                                                             (##fast-call
                                                              gxc#compile-free-identifier=?
                                                              _%$%g417103417506%_
                                                              _%$%g417100417503%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gxc#mutable-binding?
                          _%$%g417103417506%_))
                       '#f
                       (and (let ((__tmp424882
                                   (let ((__tmp424883
                                          (lambda (_%$%g417552417555%_
                                                   _%$%g417553417557%_)
                                            (cons _%$%g417552417555%_
                                                  _%$%g417553417557%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp424883
                                      '()
                                      _%$%g417102417505%_))))
                              (##fast-call
                               andmap__0
                               gx#identifier?
                               __tmp424882))
                            (##fx= (length (let ((__tmp424884
                                                  (lambda (_%$%g417559417562%_
                                                           _%$%g417560417564%_)
                                                    (cons _%$%g417559417562%_
                                                          _%$%g417560417564%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp424884
                                              '()
                                              _%$%g417102417505%_)))
                                   (length (let ((__tmp424885
                                                  (lambda (_%$%g417566417569%_
                                                           _%$%g417567417571%_)
                                                    (cons _%$%g417566417569%_
                                                          _%$%g417567417571%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp424885
                                              '()
                                              _%$%g417099417502%_)))))))
              (_%__kont424559424560%_
               _%$%g417099417502%_
               _%$%g417100417503%_
               _%$%g417101417504%_
               _%$%g417102417505%_
               _%$%g417103417506%_)
              (_%__kont424569424570%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop417158417485%_
                                   _%$%target417155417480%_
                                   '())))
                              (_%__kont424569424570%_))))
                      (_%__kont424569424570%_))
                  (_%__kont424569424570%_))
              (_%__kont424569424570%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont424569424570%_))
                                          (_%__kont424569424570%_))
                                      (_%__kont424569424570%_))))
                              (_%__kont424569424570%_))))
                      (_%__kont424569424570%_))
                  (_%__kont424569424570%_))
              (_%__kont424569424570%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont424569424570%_))))
                                          (_%__kont424569424570%_)))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop417137417431%_
                         _%$%target417134417426%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx424557424558%_))
                (let ((_%$%e417104417346%_
                       (let () (##fast-call gx#stx-e _%__stx424557424558%_))))
                  (let ((_%$%tl417106417351%_ (##cdr _%$%e417104417346%_))
                        (_%$%hd417105417349%_ (##car _%$%e417104417346%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl417106417351%_))
                        (let ((_%$%e417107417354%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl417106417351%_))))
                          (let ((_%$%tl417109417359%_
                                 (##cdr _%$%e417107417354%_))
                                (_%$%hd417108417357%_
                                 (##car _%$%e417107417354%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd417108417357%_))
                                (let ((_%$%e417110417362%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd417108417357%_))))
                                  (let ((_%$%tl417112417367%_
                                         (##cdr _%$%e417110417362%_))
                                        (_%$%hd417111417365%_
                                         (##car _%$%e417110417362%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd417111417365%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#letrec-values
                                               _%$%hd417111417365%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417112417367%_))
                                                (let ((_%$%e417113417370%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417112417367%_))))
                                                  (let ((_%$%tl417115417375%_
                                                         (##cdr _%$%e417113417370%_))
                                                        (_%$%hd417114417373%_
                                                         (##car _%$%e417113417370%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd417114417373%_))
                                                        (let ((_%$%e417116417378%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd417114417373%_))))
                  (let ((_%$%tl417118417383%_ (##cdr _%$%e417116417378%_))
                        (_%$%hd417117417381%_ (##car _%$%e417116417378%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd417117417381%_))
                        (let ((_%$%e417119417386%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd417117417381%_))))
                          (let ((_%$%tl417121417391%_
                                 (##cdr _%$%e417119417386%_))
                                (_%$%hd417120417389%_
                                 (##car _%$%e417119417386%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd417120417389%_))
                                (let ((_%$%e417122417394%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd417120417389%_))))
                                  (let ((_%$%tl417124417399%_
                                         (##cdr _%$%e417122417394%_))
                                        (_%$%hd417123417397%_
                                         (##car _%$%e417122417394%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl417124417399%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl417121417391%_))
                                            (let ((_%$%e417125417402%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl417121417391%_))))
                                              (let ((_%$%tl417127417407%_
                                                     (##cdr _%$%e417125417402%_))
                                                    (_%$%hd417126417405%_
                                                     (##car _%$%e417125417402%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd417126417405%_))
                                                    (let ((_%$%e417128417410%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd417126417405%_))))
                                                      (let ((_%$%tl417130417415%_
                                                             (##cdr _%$%e417128417410%_))
                                                            (_%$%hd417129417413%_
                                                             (##car _%$%e417128417410%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd417129417413%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#lambda
                           _%$%hd417129417413%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl417130417415%_))
                            (let ((_%$%e417131417418%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl417130417415%_))))
                              (let ((_%$%tl417133417423%_
                                     (##cdr _%$%e417131417418%_))
                                    (_%$%hd417132417421%_
                                     (##car _%$%e417131417418%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd417132417421%_))
                                    (let ((_%__splice424561424562%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd417132417421%_
                                              '0))))
                                      (let ((_%$%tl417136417428%_
                                             (##vector-ref
                                              _%__splice424561424562%_
                                              '1))
                                            (_%$%target417134417426%_
                                             (##vector-ref
                                              _%__splice424561424562%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl417136417428%_))
                                            (_%__match424648424649%_
                                             _%$%e417104417346%_
                                             _%$%hd417105417349%_
                                             _%$%tl417106417351%_
                                             _%$%e417107417354%_
                                             _%$%hd417108417357%_
                                             _%$%tl417109417359%_
                                             _%$%e417110417362%_
                                             _%$%hd417111417365%_
                                             _%$%tl417112417367%_
                                             _%$%e417113417370%_
                                             _%$%hd417114417373%_
                                             _%$%tl417115417375%_
                                             _%$%e417116417378%_
                                             _%$%hd417117417381%_
                                             _%$%tl417118417383%_
                                             _%$%e417119417386%_
                                             _%$%hd417120417389%_
                                             _%$%tl417121417391%_
                                             _%$%e417122417394%_
                                             _%$%hd417123417397%_
                                             _%$%tl417124417399%_
                                             _%$%e417125417402%_
                                             _%$%hd417126417405%_
                                             _%$%tl417127417407%_
                                             _%$%e417128417410%_
                                             _%$%hd417129417413%_
                                             _%$%tl417130417415%_
                                             _%$%e417131417418%_
                                             _%$%hd417132417421%_
                                             _%$%tl417133417423%_
                                             _%__splice424561424562%_
                                             _%$%target417134417426%_
                                             _%$%tl417136417428%_)
                                            (_%__kont424569424570%_))))
                                    (_%__kont424569424570%_))))
                            (_%__kont424569424570%_))
                        (_%__kont424569424570%_))
                    (_%__kont424569424570%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont424569424570%_))))
                                            (_%__kont424569424570%_))
                                        (_%__kont424569424570%_))))
                                (_%__kont424569424570%_))))
                        (_%__kont424569424570%_))))
                (_%__kont424569424570%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont424569424570%_))
                                            (_%__match424668424669%_
                                             _%$%e417104417346%_
                                             _%$%hd417105417349%_
                                             _%$%tl417106417351%_
                                             _%$%e417107417354%_
                                             _%$%hd417108417357%_
                                             _%$%tl417109417359%_
                                             _%$%e417110417362%_
                                             _%$%hd417111417365%_
                                             _%$%tl417112417367%_))
                                        (_%__kont424569424570%_))))
                                (_%__kont424569424570%_))))
                        (_%__kont424569424570%_))))
                (_%__kont424569424570%_))))))))
