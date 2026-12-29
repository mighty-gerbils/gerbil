(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#__DEBUG-COMPILE
    (if (string? __DEBUG) (##string-contains __DEBUG '"compilation") '#f))
  (define gxc#current-compile-symbol-table (make-parameter '#f))
  (define gxc#current-compile-runtime-sections (make-parameter '#f))
  (define gxc#current-compile-keyword-entries (make-parameter '#f))
  (define gxc#current-compile-runtime-names (make-parameter '#f))
  (define gxc#current-compile-output-dir (make-parameter '#f))
  (define gxc#current-compile-invoke-gsc (make-parameter '#f))
  (define gxc#current-compile-gsc-options (make-parameter '#f))
  (define gxc#current-compile-keep-scm (make-parameter '#f))
  (define gxc#current-compile-verbose
    (make-parameter
     (let ((_%$%verbosity261647261649%_
            (##getenv '"GERBIL_BUILD_VERBOSE" '#f)))
       (if _%$%verbosity261647261649%_
           (let* ((_%verbosity261651%_ _%$%verbosity261647261649%_)
                  (_%$e261653%_ (string->number _%verbosity261651%_)))
             (if _%$e261653%_ _%$e261653%_ _%verbosity261651%_))
           '#f))))
  (define gxc#current-compile-optimize (make-parameter '#f))
  (define gxc#current-compile-fast-call
    (make-parameter
     (not (equal? (##getenv '"GERBIL_BUILD_NO_FAST_CALL" '#f) '"1"))))
  (define gxc#native-fixnum-bounds (cons (##least-fixnum) (##greatest-fixnum)))
  (define gxc#portable-fixnum-bounds
    (let ((_%max261646%_ (macro-max-fixnum32)))
      (cons (fxnot _%max261646%_) _%max261646%_)))
  (define gxc#current-compile-fixnum-bounds
    (make-parameter gxc#native-fixnum-bounds))
  (define gxc#compile-target-fixnum?
    (lambda (_%n261642%_)
      (let ((_%bounds261644%_
             (let ()
               (declare (not safe))
               (gxc#current-compile-fixnum-bounds))))
        (if (exact-integer? _%n261642%_)
            (<= (car _%bounds261644%_) _%n261642%_ (cdr _%bounds261644%_))
            '#f))))
  (define gxc#current-compile-debug (make-parameter '#f))
  (define gxc#current-compile-static (make-parameter '#f))
  (define gxc#current-compile-timestamp (make-parameter '#f))
  (define gxc#current-compile-decls (make-parameter '#f))
  (define gxc#current-compile-context (make-parameter '#f))
  (define gxc#current-compile-parallel (make-parameter '#f))
  (define gxc#current-compile-lift (make-parameter '#f))
  (define gxc#current-compile-marks (make-parameter '#f))
  (define gxc#current-compile-identifiers (make-parameter '#f))
  (define gxc#current-compile-mutable-globals (make-parameter '#f))
  (define gxc#current-compile-boolean-context (make-parameter '#f))
  (define gxc#make-bound-identifier-table
    (lambda ()
      (letrec ((_%hash-e261638%_
                (lambda (_%id261640%_)
                  (symbol-hash (let () (##fast-call gx#stx-e _%id261640%_))))))
        (let ()
          (##fast-call
           make-hash-table__%
           '#f
           absent-value
           absent-value
           gx#bound-identifier=?
           _%hash-e261638%_
           absent-value
           absent-value
           absent-value)))))
  (define gxc#current-compile-local-env (make-parameter '()))
  (define gxc#symbol-table::t
    (let ((__tmp261783 (list)) (__tmp261782 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#symbol-table::t
       'symbol-table
       __tmp261783
       '(gensyms bindings resolutions phase-resolutions)
       __tmp261782
       ':init!)))
  (define gxc#symbol-table?
    (let () (##fast-call __make-class-predicate gxc#symbol-table::t)))
  (define gxc#make-symbol-table
    (lambda _%$args261634%_
      (##apply make-instance gxc#symbol-table::t _%$args261634%_)))
  (define gxc#symbol-table-gensyms
    (let ()
      (##fast-call __make-class-slot-accessor gxc#symbol-table::t 'gensyms)))
  (define gxc#symbol-table-bindings
    (let ()
      (##fast-call __make-class-slot-accessor gxc#symbol-table::t 'bindings)))
  (define gxc#symbol-table-resolutions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#symbol-table-phase-resolutions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#symbol-table-unchecked-gensyms-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#symbol-table::t 'gensyms)))
  (define gxc#symbol-table-unchecked-bindings-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#symbol-table::t 'bindings)))
  (define gxc#symbol-table-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#symbol-table-unchecked-phase-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#&symbol-table-gensyms
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'gensyms)))
  (define gxc#&symbol-table-bindings
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'bindings)))
  (define gxc#&symbol-table-resolutions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#&symbol-table-phase-resolutions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#&symbol-table-unchecked-gensyms-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'gensyms)))
  (define gxc#&symbol-table-unchecked-bindings-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'bindings)))
  (define gxc#&symbol-table-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#&symbol-table-unchecked-phase-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#__symbol-table-gensyms-set!
    (lambda (_%$obj261609%_ _%gensyms261610%_)
      (let* ((_%$obj261619%_ _%$obj261609%_)
             (_%gensyms261624%_ _%gensyms261610%_))
        (##unchecked-structure-set!
         _%$obj261619%_
         _%gensyms261624%_
         '1
         '#f
         '#f))))
  (define gxc#symbol-table-gensyms-set!
    (lambda (_%$obj261580%_ _%gensyms261581%_)
      (let* ((_%$obj261594%_
              (let ((_%val261591%_ _%$obj261580%_))
                (if (##structure-instance-of?
                     _%val261591%_
                     'gxc#symbol-table::t)
                    _%val261591%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(symbol-table? val)
                         _%val261591%_))
                      '#!void))))
             (_%gensyms261599%_
              (let ((_g261767_ _%gensyms261581%_))
                (if (##structure-direct-instance-of? _g261767_ 'HashTable::t)
                    _g261767_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g261767_))))))
        (gxc#__symbol-table-gensyms-set! _%$obj261594%_ _%gensyms261599%_))))
  (define gxc#__symbol-table-bindings-set!
    (lambda (_%$obj261555%_ _%bindings261556%_)
      (let* ((_%$obj261565%_ _%$obj261555%_)
             (_%bindings261570%_ _%bindings261556%_))
        (##unchecked-structure-set!
         _%$obj261565%_
         _%bindings261570%_
         '2
         '#f
         '#f))))
  (define gxc#symbol-table-bindings-set!
    (lambda (_%$obj261526%_ _%bindings261527%_)
      (let* ((_%$obj261540%_
              (let ((_%val261537%_ _%$obj261526%_))
                (if (##structure-instance-of?
                     _%val261537%_
                     'gxc#symbol-table::t)
                    _%val261537%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(symbol-table? val)
                         _%val261537%_))
                      '#!void))))
             (_%bindings261545%_
              (let ((_g261768_ _%bindings261527%_))
                (if (##structure-direct-instance-of? _g261768_ 'HashTable::t)
                    _g261768_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g261768_))))))
        (gxc#__symbol-table-bindings-set! _%$obj261540%_ _%bindings261545%_))))
  (define gxc#__symbol-table-phase-resolutions-set!
    (lambda (_%$obj261501%_ _%phase-resolutions261502%_)
      (let* ((_%$obj261511%_ _%$obj261501%_)
             (_%phase-resolutions261516%_ _%phase-resolutions261502%_))
        (##unchecked-structure-set!
         _%$obj261511%_
         _%phase-resolutions261516%_
         '4
         '#f
         '#f))))
  (define gxc#symbol-table-phase-resolutions-set!
    (lambda (_%$obj261471%_ _%phase-resolutions261473%_)
      (let* ((_%$obj261486%_
              (let ((_%val261483%_ _%$obj261471%_))
                (if (##structure-instance-of?
                     _%val261483%_
                     'gxc#symbol-table::t)
                    _%val261483%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(symbol-table? val)
                         _%val261483%_))
                      '#!void))))
             (_%phase-resolutions261491%_
              (let ((_g261769_ _%phase-resolutions261473%_))
                (if (##structure-direct-instance-of? _g261769_ 'HashTable::t)
                    _g261769_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g261769_))))))
        (gxc#__symbol-table-phase-resolutions-set!
         _%$obj261486%_
         _%phase-resolutions261491%_))))
  (define gxc#symbol-table:::init!
    (lambda (_%self261386%_)
      (let ((_%self261396%_ _%self261386%_))
        (let* ((_%$obj261409%_ _%self261396%_)
               (_%gensyms261412%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj261419%_
                (let ((_%val261416%_ _%$obj261409%_)) _%val261416%_))
               (_%gensyms261427%_ _%gensyms261412%_))
          (##unchecked-structure-set!
           _%$obj261419%_
           _%gensyms261427%_
           '1
           '#f
           '#f))
        (let* ((_%$obj261431%_ _%self261396%_)
               (_%bindings261434%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj261441%_
                (let ((_%val261438%_ _%$obj261431%_)) _%val261438%_))
               (_%bindings261447%_ _%bindings261434%_))
          (##unchecked-structure-set!
           _%$obj261441%_
           _%bindings261447%_
           '2
           '#f
           '#f))
        (##unchecked-structure-set!
         _%self261396%_
         (gxc#compile-make-resolution-table)
         '3
         '#f
         '#f)
        (let* ((_%$obj261451%_ _%self261396%_)
               (_%phase-resolutions261454%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj261461%_
                (let ((_%val261458%_ _%$obj261451%_)) _%val261458%_))
               (_%phase-resolutions261467%_ _%phase-resolutions261454%_))
          (##unchecked-structure-set!
           _%$obj261461%_
           _%phase-resolutions261467%_
           '4
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#symbol-table::t
     ':init!
     gxc#symbol-table:::init!
     '#f))
  (define gxc#raise-compile-error
    (lambda (_%message261255%_ _%stx261256%_ . _%details261257%_)
      (let ((_%ctx261262%_
             (let ((_%$e261259%_
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-context))))
               (if _%$e261259%_ _%$e261259%_ '(compile)))))
        (##apply gx#raise-syntax-error
                 _%ctx261262%_
                 _%message261255%_
                 _%stx261256%_
                 _%details261257%_))))
  (define gxc#current-compile-warnings-as-errors (make-parameter '#f))
  (define gxc#compiler-warning-groups
    '((specializer . #t)
      (traversal . #t)
      (constructor . #t)
      (fixpoint . #t)
      (inference . #t)))
  (define gxc#current-compile-warning-groups
    (make-parameter gxc#compiler-warning-groups))
  (define gxc#compiler-warning-option
    (lambda (_%flag261246%_)
      (let* ((_%disable?261248%_ (string-prefix? '"-Wno-" _%flag261246%_))
             (_%start261250%_ (if _%disable?261248%_ '5 '2))
             (_%group261252%_
              (##string->symbol
               (substring
                _%flag261246%_
                _%start261250%_
                (string-length _%flag261246%_)))))
        (if (assq _%group261252%_ gxc#compiler-warning-groups)
            '#!void
            (let ()
              (declare (not safe))
              (error '"Unknown compiler warning group" _%flag261246%_)))
        (cons _%group261252%_ (not _%disable?261248%_)))))
  (define gxc#current-module-pragmas (make-parameter '#f))
  (define gxc#current-body-pragmas (make-parameter '()))
  (define gxc#warning-setting
    (lambda (_%group261190%_)
      (let ((_%$e261192%_
             (assq _%group261190%_
                   (let () (declare (not safe)) (gxc#current-body-pragmas)))))
        (if _%$e261192%_
            (##cdr _%$e261192%_)
            (let ((_%$e261241%_
                   (let ((_%$%modules261194261196%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-module-pragmas))))
                     (if _%$%modules261194261196%_
                         (let* ((_%modules261198%_ _%$%modules261194261196%_)
                                (_%$%settings261199261236%_
                                 (let* ((_%h261210%_ _%modules261198%_)
                                        (_%key261213%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#current-expander-context))))
                                   (if (##structure-instance-of?
                                        _%h261210%_
                                        'Table::template::t)
                                       (let ((_%key261234%_
                                              (let ((_%owner261226%_
                                                     _%h261210%_)
                                                    (_%candidate261228%_
                                                     _%key261213%_))
                                                ((let* ((_%obj261231%_
                                                         _%owner261226%_)
                                                        (__method261770
                                                         (let ()
                                                           (##fast-call
                                                            method-ref
                                                            _%obj261231%_
                                                            '|[:0:]#Table::check-argument-0|))))
                                                   (if __method261770
                                                       (let ()
                                                         (declare (not safe))
                                                         (__method261770
                                                          _%obj261231%_))
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%obj261231%_
                          '|[:0:]#Table::check-argument-0|))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%candidate261228%_))))
                                         (##fast-call
                                          __hash-get
                                          _%h261210%_
                                          _%key261234%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (__raise-contract-violation
                                            'gerbil/compiler/base
                                            '(Table::template? h)
                                            _%h261210%_))
                                         '#!void)))))
                           (if _%$%settings261199261236%_
                               (let ((_%settings261238%_
                                      _%$%settings261199261236%_))
                                 (assq _%group261190%_ _%settings261238%_))
                               '#f))
                         '#f))))
              (if _%$e261241%_
                  (##cdr _%$e261241%_)
                  (if (eq? _%group261190%_ 'error)
                      (let ()
                        (declare (not safe))
                        (gxc#current-compile-warnings-as-errors))
                      (let ((__tmp261784
                             (let ()
                               (declare (not safe))
                               (gxc#current-compile-warning-groups))))
                        (##fast-call
                         agetq__0
                         _%group261190%_
                         __tmp261784)))))))))
  (define gxc#pragma-options
    (lambda (_%stx261061%_ _%declarations261062%_ _%options261063%_)
      (letrec ((_%parse261065%_
                (lambda (_%option261181%_)
                  (let* ((_%sym261183%_
                          (let () (##fast-call gx#stx-e _%option261181%_)))
                         (_%$e261185%_ _%sym261183%_))
                    (if (eq? '-Werror _%$e261185%_)
                        '(error . #t)
                        (if (eq? '-Wno-error _%$e261185%_)
                            '(error . #f)
                            (let ((_%flag261188%_
                                   (if (symbol? _%sym261183%_)
                                       (##symbol->string _%sym261183%_)
                                       '#f)))
                              (if (and _%flag261188%_
                                       (##string-prefix? '"-W" _%flag261188%_))
                                  '#!void
                                  (gxc#raise-compile-error
                                   '"Unknown compiler pragma"
                                   _%stx261061%_
                                   _%sym261183%_))
                              (gxc#compiler-warning-option
                               _%flag261188%_))))))))
        (let ((__tmp261785
               (lambda (_%declaration261067%_ _%options261068%_)
                 (let* ((_%__stx261705261706%_ _%declaration261067%_)
                        (_%$%g261072261094%_
                         (lambda ()
                           (let ()
                             (declare (not safe))
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%__stx261705261706%_)))))
                   (let ((_%__kont261707261708%_
                          (lambda ()
                            (gxc#raise-compile-error
                             '"Missing compiler pragma option"
                             _%stx261061%_)))
                         (_%__kont261709261710%_
                          (lambda (_%$%g261077261136%_)
                            (let ((__tmp261788
                                   (lambda (_%option261153%_ _%rest261154%_)
                                     (cons (let ()
                                             (declare (not safe))
                                             (_%parse261065%_
                                              _%option261153%_))
                                           _%rest261154%_)))
                                  (__tmp261786
                                   (let ((__tmp261787
                                          (lambda (_%$%g261155261158%_
                                                   _%$%g261156261160%_)
                                            (cons _%$%g261155261158%_
                                                  _%$%g261156261160%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp261787
                                      '()
                                      _%$%g261077261136%_))))
                              (##fast-call
                               foldl__0
                               __tmp261788
                               _%options261068%_
                               __tmp261786))))
                         (_%__kont261713261714%_
                          (lambda () _%options261068%_)))
                     (let* ((_%__match261744261745%_
                             (lambda (_%$%e261078261106%_
                                      _%$%hd261079261109%_
                                      _%$%tl261080261111%_
                                      _%__splice261711261712%_
                                      _%$%target261081261114%_
                                      _%$%tl261083261116%_)
                               (letrec ((_%$%loop261084261119%_
                                         (lambda (_%$%hd261082261122%_
                                                  _%$%option261088261124%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd261082261122%_))
                                               (let ((_%$%e261085261126%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd261082261122%_))))
                                                 (let ((_%$%lp-tl261087261131%_
                                                        (##cdr _%$%e261085261126%_))
                                                       (_%$%lp-hd261086261129%_
                                                        (##car _%$%e261085261126%_)))
                                                   (let ((__tmp261789
                                                          (cons _%$%lp-hd261086261129%_
                                                                _%$%option261088261124%_)))
                                                     (declare (not safe))
                                                     (_%$%loop261084261119%_
                                                      _%$%lp-tl261087261131%_
                                                      __tmp261789))))
                                               (let ((_%$%option261089261134%_
                                                      (reverse _%$%option261088261124%_)))
                                                 (_%__kont261709261710%_
                                                  _%$%option261089261134%_))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop261084261119%_
                                    _%$%target261081261114%_
                                    '())))))
                            (_%__match261736261737%_
                             (lambda (_%$%e261078261106%_
                                      _%$%hd261079261109%_
                                      _%$%tl261080261111%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair/null?
                                      _%$%tl261080261111%_))
                                   (let ((_%__splice261711261712%_
                                          (let ()
                                            (##fast-call
                                             gx#syntax-split-splice->vector
                                             _%$%tl261080261111%_
                                             '0))))
                                     (let ((_%$%tl261083261116%_
                                            (##vector-ref
                                             _%__splice261711261712%_
                                             '1))
                                           (_%$%target261081261114%_
                                            (##vector-ref
                                             _%__splice261711261712%_
                                             '0)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl261083261116%_))
                                           (_%__match261744261745%_
                                            _%$%e261078261106%_
                                            _%$%hd261079261109%_
                                            _%$%tl261080261111%_
                                            _%__splice261711261712%_
                                            _%$%target261081261114%_
                                            _%$%tl261083261116%_)
                                           (_%__kont261713261714%_))))
                                   (_%__kont261713261714%_)))))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx261705261706%_))
                           (let ((_%$%e261074261168%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx261705261706%_))))
                             (let ((_%$%tl261076261173%_
                                    (##cdr _%$%e261074261168%_))
                                   (_%$%hd261075261171%_
                                    (##car _%$%e261074261168%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#identifier?
                                      _%$%hd261075261171%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-eq?
                                          'pragma
                                          _%$%hd261075261171%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl261076261173%_))
                                           (_%__kont261707261708%_)
                                           (_%__match261736261737%_
                                            _%$%e261074261168%_
                                            _%$%hd261075261171%_
                                            _%$%tl261076261173%_))
                                       (_%__kont261713261714%_))
                                   (_%__kont261713261714%_))))
                           (_%__kont261713261714%_))))))))
          (##fast-call
           foldl__0
           __tmp261785
           _%options261063%_
           _%declarations261062%_)))))
  (define gxc#collect-module-pragmas%
    (lambda (_%self260960%_ _%stx260961%_)
      (let ((_%$%modules260962260964%_
             (let () (declare (not safe)) (gxc#current-module-pragmas))))
        (if _%$%modules260962260964%_
            (let* ((_%modules260966%_ _%$%modules260962260964%_)
                   (_%ctx260968%_
                    (let ()
                      (declare (not safe))
                      (gx#current-expander-context)))
                   (_%old261008%_
                    (let ((_%$e261005%_
                           (let* ((_%h260979%_ _%modules260966%_)
                                  (_%key260982%_ _%ctx260968%_))
                             (if (##structure-instance-of?
                                  _%h260979%_
                                  'Table::template::t)
                                 (let ((_%key261003%_
                                        (let ((_%owner260995%_ _%h260979%_)
                                              (_%candidate260997%_
                                               _%key260982%_))
                                          ((let* ((_%obj261000%_
                                                   _%owner260995%_)
                                                  (__method261771
                                                   (let ()
                                                     (##fast-call
                                                      method-ref
                                                      _%obj261000%_
                                                      '|[:0:]#Table::check-argument-0|))))
                                             (if __method261771
                                                 (let ()
                                                   (declare (not safe))
                                                   (__method261771
                                                    _%obj261000%_))
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (error '"Missing method"
                                                            _%obj261000%_
                                                            '|[:0:]#Table::check-argument-0|))
                                                   '#!void)))
                                           _%candidate260997%_))))
                                   (##fast-call
                                    __hash-get
                                    _%h260979%_
                                    _%key261003%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/compiler/base
                                      '(Table::template? h)
                                      _%h260979%_))
                                   '#!void)))))
                      (if _%$e261005%_ _%$e261005%_ '())))
                   (_%new261010%_
                    (gxc#pragma-options
                     _%stx260961%_
                     (let () (##fast-call gx#stx-cdr _%stx260961%_))
                     _%old261008%_)))
              (if (eq? _%old261008%_ _%new261010%_)
                  '#!void
                  (let* ((_%h261021%_ _%modules260966%_)
                         (_%key261024%_ _%ctx260968%_)
                         (_%value261027%_ _%new261010%_))
                    (if (##structure-instance-of?
                         _%h261021%_
                         'Table::template::t)
                        (let* ((_%key261049%_
                                (let ((_%owner261041%_ _%h261021%_)
                                      (_%candidate261043%_ _%key261024%_))
                                  ((let* ((_%obj261046%_ _%owner261041%_)
                                          (__method261772
                                           (let ()
                                             (##fast-call
                                              method-ref
                                              _%obj261046%_
                                              '|[:0:]#Table::check-argument-0|))))
                                     (if __method261772
                                         (let ()
                                           (declare (not safe))
                                           (__method261772 _%obj261046%_))
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (error '"Missing method"
                                                    _%obj261046%_
                                                    '|[:0:]#Table::check-argument-0|))
                                           '#!void)))
                                   _%candidate261043%_)))
                               (_%value261059%_
                                (let ((_%owner261051%_ _%h261021%_)
                                      (_%candidate261053%_ _%value261027%_))
                                  ((let* ((_%obj261056%_ _%owner261051%_)
                                          (__method261773
                                           (let ()
                                             (##fast-call
                                              method-ref
                                              _%obj261056%_
                                              '|[:0:]#Table::check-argument-1|))))
                                     (if __method261773
                                         (let ()
                                           (declare (not safe))
                                           (__method261773 _%obj261056%_))
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (error '"Missing method"
                                                    _%obj261056%_
                                                    '|[:0:]#Table::check-argument-1|))
                                           '#!void)))
                                   _%candidate261053%_))))
                          (##fast-call
                           __hash-put!
                           _%h261021%_
                           _%key261049%_
                           _%value261059%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/compiler/base
                             '(Table::template? h)
                             _%h261021%_))
                          '#!void)))))
            '#f))))
  (define gxc#with-body-pragmas
    (lambda (_%stx260955%_ _%decls260956%_ _%thunk260957%_)
      (let ((__tmp261791 (lambda () (_%thunk260957%_)))
            (__tmp261790
             (gxc#pragma-options
              _%stx260955%_
              _%decls260956%_
              (let () (declare (not safe)) (gxc#current-body-pragmas)))))
        (##fast-call
         call-with-parameters__1
         __tmp261791
         gxc#current-body-pragmas
         __tmp261790))))
  (define gxc#compile-warning
    (lambda (_%group260950%_
             _%message260951%_
             _%stx260952%_
             .
             _%details260953%_)
      (if (gxc#warning-setting _%group260950%_)
          (##apply gxc#report-compile-warning
                   _%group260950%_
                   _%message260951%_
                   _%stx260952%_
                   _%details260953%_)
          '#!void)))
  (define gxc#report-compile-warning
    (lambda (_%group260930%_
             _%message260931%_
             _%stx260932%_
             .
             _%details260933%_)
      (if (gxc#warning-setting 'error)
          (let ((_g261774_ gxc#raise-compile-error)
                (_g261775_
                 (string-append
                  _%message260931%_
                  '" [-W"
                  (symbol->string _%group260930%_)
                  '"]"))
                (_g261776_ _%stx260932%_)
                (_g261777_ _%details260933%_))
            (if (list? _g261777_)
                (##apply _g261774_ _g261775_ _g261776_ _g261777_)
                (apply _g261774_ _g261775_ _g261776_ _g261777_)))
          (let ((_%line260948%_
                 (call-with-output-string
                  '""
                  (lambda (_%out260935%_)
                    (let ((_%$e260937%_
                           (let () (##fast-call AST-locat _%stx260932%_))))
                      (if _%$e260937%_
                          (let ((_%loc260940%_ _%$e260937%_))
                            (##display-locat _%loc260940%_ '#t _%out260935%_))
                          (display (let ((_%$e260943%_
                                          (let ()
                                            (declare (not safe))
                                            (gxc#current-compile-context))))
                                     (if _%$e260943%_ _%$e260943%_ 'gxc))
                                   _%out260935%_)))
                    (display '" warning: " _%out260935%_)
                    (display _%message260931%_ _%out260935%_)
                    (for-each
                     (lambda (_%detail260946%_)
                       (display '" " _%out260935%_)
                       (write _%detail260946%_ _%out260935%_))
                     _%details260933%_)
                    (display '" [-W" _%out260935%_)
                    (display _%group260930%_ _%out260935%_)
                    (display '"]" _%out260935%_)
                    (newline _%out260935%_)))))
            (display _%line260948%_ (current-error-port))))))
  (define gxc#compile-budgets::t
    (let ((__tmp261793 (list))
          (__tmp261792
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#compile-budgets::t
       'compile-budgets
       __tmp261793
       '(fixpoint inference reported)
       __tmp261792
       '#f)))
  (define gxc#compile-budgets?
    (let () (##fast-call __make-class-predicate gxc#compile-budgets::t)))
  (define gxc#compile-budgets-fixpoint
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#compile-budgets-inference
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'inference)))
  (define gxc#compile-budgets-reported
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'reported)))
  (define gxc#compile-budgets-unchecked-fixpoint-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#compile-budgets-unchecked-inference-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'inference)))
  (define gxc#compile-budgets-reported-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'reported)))
  (define gxc#&compile-budgets-fixpoint
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#&compile-budgets-inference
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'inference)))
  (define gxc#&compile-budgets-reported
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'reported)))
  (define gxc#&compile-budgets-unchecked-fixpoint-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#&compile-budgets-unchecked-inference-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'inference)))
  (define gxc#&compile-budgets-reported-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'reported)))
  (define gxc#__make-compile-budgets__%
    (lambda (_%@@keywords260878%_
             _%$%fixpoint260873260879%_
             _%$%inference260874260881%_
             _%$%reported260875260883%_)
      (let* ((_%fixpoint260886%_
              (if (eq? _%$%fixpoint260873260879%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint260873260879%_))
             (_%inference260888%_
              (if (eq? _%$%inference260874260881%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference260874260881%_))
             (_%reported260890%_
              (if (eq? _%$%reported260875260883%_ absent-value)
                  '()
                  _%$%reported260875260883%_))
             (_%fixpoint260902%_ _%fixpoint260886%_)
             (_%inference260907%_ _%inference260888%_))
        (##structure
         gxc#compile-budgets::t
         _%fixpoint260902%_
         _%inference260907%_
         _%reported260890%_))))
  (define gxc#__make-compile-budgets__@
    (letrec ((_g261797_
              (lambda (_g261798_
                       #!optional
                       (_g261800_ '#!missing-argument)
                       #!rest
                       _g261799_)
                (if (##vector? _g261798_)
                    (let _g261801_ ((_g261803_ _g261800_) (_g261804_ #f))
                      (cond ((##not (##pair? _g261803_))
                             (##apply gxc#__make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g261800_))
                            ((##keyword? (##car _g261803_))
                             (let _g261802_ ((_g261803_ _g261803_)
                                             (_g261794_ absent-value)
                                             (_g261795_ absent-value)
                                             (_g261796_ absent-value))
                               (if (##pair? _g261803_)
                                   (let ((_g261805_ (##car _g261803_))
                                         (_g261806_ (##cdr _g261803_)))
                                     (cond ((##not (##pair? _g261806_))
                                            (##apply keyword-dispatch
                                                     _g261798_
                                                     _g261797_
                                                     _g261800_))
                                           ((and (##eq? _g261805_ 'fixpoint:)
                                                 (##eq? _g261794_
                                                        absent-value))
                                            (_g261802_
                                             (##cdr _g261806_)
                                             (##car _g261806_)
                                             _g261795_
                                             _g261796_))
                                           ((and (##eq? _g261805_ 'inference:)
                                                 (##eq? _g261795_
                                                        absent-value))
                                            (_g261802_
                                             (##cdr _g261806_)
                                             _g261794_
                                             (##car _g261806_)
                                             _g261796_))
                                           ((and (##eq? _g261805_ 'reported:)
                                                 (##eq? _g261796_
                                                        absent-value))
                                            (_g261802_
                                             (##cdr _g261806_)
                                             _g261794_
                                             _g261795_
                                             (##car _g261806_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261798_
                                                     _g261797_
                                                     _g261800_))))
                                   (if _g261804_
                                       (begin
                                         (##set-cdr! _g261804_ '())
                                         (##apply gxc#__make-compile-budgets__%
                                                  #f
                                                  _g261794_
                                                  _g261795_
                                                  _g261796_
                                                  _g261800_))
                                       (gxc#__make-compile-budgets__%
                                        #f
                                        _g261794_
                                        _g261795_
                                        _g261796_)))))
                            ((or (##eq? (##car _g261803_) '#!key)
                                 (##eq? (##car _g261803_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261798_
                                      _g261797_
                                      _g261800_))
                            (else (_g261801_ (##cdr _g261803_) _g261803_))))
                    (##apply gxc#__make-compile-budgets__%
                             _g261798_
                             (symbolic-table-ref
                              _g261798_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g261798_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g261798_
                              'reported:
                              absent-value)
                             (if (##eq? _g261800_ '#!missing-argument)
                                 _g261799_
                                 (##cons _g261800_ _g261799_)))))))
      _g261797_))
  (define gxc#__make-compile-budgets
    (lambda _%$%args260876260927%_
      (gxc#__make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args260876260927%_)))
  (define gxc#make-compile-budgets__%
    (lambda (_%@@keywords260813%_
             _%$%fixpoint260808260814%_
             _%$%inference260809260816%_
             _%$%reported260810260818%_)
      (let* ((_%fixpoint260821%_
              (if (eq? _%$%fixpoint260808260814%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint260808260814%_))
             (_%inference260823%_
              (if (eq? _%$%inference260809260816%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference260809260816%_))
             (_%reported260825%_
              (if (eq? _%$%reported260810260818%_ absent-value)
                  '()
                  _%$%reported260810260818%_))
             (_%fixpoint260841%_
              (let ((_%val260838%_ _%fixpoint260821%_))
                (if (fixnum? _%val260838%_)
                    _%val260838%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(fixnum? val)
                         _%val260838%_))
                      '#!void))))
             (_%inference260849%_
              (let ((_%val260846%_ _%inference260823%_))
                (if (fixnum? _%val260846%_)
                    _%val260846%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(fixnum? val)
                         _%val260846%_))
                      '#!void)))))
        (gxc#__make-compile-budgets__%
         '#f
         _%fixpoint260841%_
         _%inference260849%_
         _%reported260825%_))))
  (define gxc#make-compile-budgets__@
    (letrec ((_g261810_
              (lambda (_g261811_
                       #!optional
                       (_g261813_ '#!missing-argument)
                       #!rest
                       _g261812_)
                (if (##vector? _g261811_)
                    (let _g261814_ ((_g261816_ _g261813_) (_g261817_ #f))
                      (cond ((##not (##pair? _g261816_))
                             (##apply gxc#make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g261813_))
                            ((##keyword? (##car _g261816_))
                             (let _g261815_ ((_g261816_ _g261816_)
                                             (_g261807_ absent-value)
                                             (_g261808_ absent-value)
                                             (_g261809_ absent-value))
                               (if (##pair? _g261816_)
                                   (let ((_g261818_ (##car _g261816_))
                                         (_g261819_ (##cdr _g261816_)))
                                     (cond ((##not (##pair? _g261819_))
                                            (##apply keyword-dispatch
                                                     _g261811_
                                                     _g261810_
                                                     _g261813_))
                                           ((and (##eq? _g261818_ 'fixpoint:)
                                                 (##eq? _g261807_
                                                        absent-value))
                                            (_g261815_
                                             (##cdr _g261819_)
                                             (##car _g261819_)
                                             _g261808_
                                             _g261809_))
                                           ((and (##eq? _g261818_ 'inference:)
                                                 (##eq? _g261808_
                                                        absent-value))
                                            (_g261815_
                                             (##cdr _g261819_)
                                             _g261807_
                                             (##car _g261819_)
                                             _g261809_))
                                           ((and (##eq? _g261818_ 'reported:)
                                                 (##eq? _g261809_
                                                        absent-value))
                                            (_g261815_
                                             (##cdr _g261819_)
                                             _g261807_
                                             _g261808_
                                             (##car _g261819_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261811_
                                                     _g261810_
                                                     _g261813_))))
                                   (if _g261817_
                                       (begin
                                         (##set-cdr! _g261817_ '())
                                         (##apply gxc#make-compile-budgets__%
                                                  #f
                                                  _g261807_
                                                  _g261808_
                                                  _g261809_
                                                  _g261813_))
                                       (gxc#make-compile-budgets__%
                                        #f
                                        _g261807_
                                        _g261808_
                                        _g261809_)))))
                            ((or (##eq? (##car _g261816_) '#!key)
                                 (##eq? (##car _g261816_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261811_
                                      _g261810_
                                      _g261813_))
                            (else (_g261814_ (##cdr _g261816_) _g261816_))))
                    (##apply gxc#make-compile-budgets__%
                             _g261811_
                             (symbolic-table-ref
                              _g261811_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g261811_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g261811_
                              'reported:
                              absent-value)
                             (if (##eq? _g261813_ '#!missing-argument)
                                 _g261812_
                                 (##cons _g261813_ _g261812_)))))))
      _g261810_))
  (define gxc#make-compile-budgets
    (lambda _%$%args260811260869%_
      (gxc#make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args260811260869%_)))
  (define gxc#__compile-budgets-fixpoint-set!
    (lambda (_%$obj260782%_ _%fixpoint260783%_)
      (let* ((_%$obj260792%_ _%$obj260782%_)
             (_%fixpoint260797%_ _%fixpoint260783%_))
        (##unchecked-structure-set!
         _%$obj260792%_
         _%fixpoint260797%_
         '1
         '#f
         '#f))))
  (define gxc#compile-budgets-fixpoint-set!
    (lambda (_%$obj260750%_ _%fixpoint260751%_)
      (let* ((_%$obj260764%_
              (let ((_%val260761%_ _%$obj260750%_))
                (if (##structure-direct-instance-of?
                     _%val260761%_
                     'gxc#compile-budgets::t)
                    _%val260761%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(compile-budgets? val)
                         _%val260761%_))
                      '#!void))))
             (_%fixpoint260772%_
              (let ((_%val260769%_ _%fixpoint260751%_))
                (if (fixnum? _%val260769%_)
                    _%val260769%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(fixnum? val)
                         _%val260769%_))
                      '#!void)))))
        (gxc#__compile-budgets-fixpoint-set!
         _%$obj260764%_
         _%fixpoint260772%_))))
  (define gxc#__compile-budgets-inference-set!
    (lambda (_%$obj260725%_ _%inference260726%_)
      (let* ((_%$obj260735%_ _%$obj260725%_)
             (_%inference260740%_ _%inference260726%_))
        (##unchecked-structure-set!
         _%$obj260735%_
         _%inference260740%_
         '2
         '#f
         '#f))))
  (define gxc#compile-budgets-inference-set!
    (lambda (_%$obj260692%_ _%inference260694%_)
      (let* ((_%$obj260707%_
              (let ((_%val260704%_ _%$obj260692%_))
                (if (##structure-direct-instance-of?
                     _%val260704%_
                     'gxc#compile-budgets::t)
                    _%val260704%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(compile-budgets? val)
                         _%val260704%_))
                      '#!void))))
             (_%inference260715%_
              (let ((_%val260712%_ _%inference260694%_))
                (if (fixnum? _%val260712%_)
                    _%val260712%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/base
                         '(fixnum? val)
                         _%val260712%_))
                      '#!void)))))
        (gxc#__compile-budgets-inference-set!
         _%$obj260707%_
         _%inference260715%_))))
  (define gxc#compiler-budgets
    (lambda (_%opts260654%_)
      (letrec ((_%limit260656%_
                (lambda (_%key260687%_ _%default260688%_)
                  (let ((_%n260690%_
                         (let ()
                           (##fast-call
                            pgetq__case1
                            _%key260687%_
                            _%opts260654%_
                            _%default260688%_))))
                    (if (and (fixnum? _%n260690%_) (##fxpositive? _%n260690%_))
                        '#!void
                        (let ()
                          (declare (not safe))
                          (error '"Expected a positive compiler budget"
                                 _%key260687%_
                                 _%n260690%_)))
                    _%n260690%_))))
        (let* ((_%fixpoint260658%_
                (let ()
                  (declare (not safe))
                  (_%limit260656%_ 'fixpoint-budget: '32)))
               (_%inference260661%_
                (let ()
                  (declare (not safe))
                  (_%limit260656%_ 'inference-budget: '16384)))
               (_%reported260664%_ '())
               (_%fixpoint260671%_
                (let ((_%val260668%_ _%fixpoint260658%_)) _%val260668%_))
               (_%inference260683%_
                (let ((_%val260680%_ _%inference260661%_)) _%val260680%_)))
          (gxc#__make-compile-budgets__%
           '#f
           _%fixpoint260671%_
           _%inference260683%_
           _%reported260664%_)))))
  (define gxc#current-compile-budgets
    (make-parameter (gxc#compiler-budgets '())))
  (define gxc#warn-budget-exhausted
    (lambda (_%group260597%_
             _%limit260598%_
             _%stx260599%_
             _%message260600%_
             .
             _%details260601%_)
      (let ((_%budgets260603%_
             (let () (declare (not safe)) (gxc#current-compile-budgets))))
        (if (and (let () (declare (not safe)) (gxc#current-compile-context))
                 (gxc#warning-setting _%group260597%_)
                 (not (memq _%group260597%_
                            (##unchecked-structure-ref
                             _%budgets260603%_
                             '3
                             '#f
                             '#f))))
            (begin
              (##unchecked-structure-set!
               _%budgets260603%_
               (cons _%group260597%_
                     (##unchecked-structure-ref _%budgets260603%_ '3 '#f '#f))
               '3
               '#f
               '#f)
              (let ((_%site260652%_
                     (let ((_%$e260607%_ _%stx260599%_))
                       (if _%$e260607%_
                           _%$e260607%_
                           (let* ((_%$%g260609260621%_
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-context)))
                                  (_%$%else260611260629%_ (lambda () '#f))
                                  (_%$%K260613260634%_
                                   (lambda (_%source260632%_)
                                     (let ()
                                       (##fast-call
                                        gx#stx-wrap-source
                                        _%group260597%_
                                        _%source260632%_)))))
                             (if (pair? _%$%g260609260621%_)
                                 (let ((_%$%hd260614260637%_
                                        (##car _%$%g260609260621%_)))
                                   (if (pair? _%$%hd260614260637%_)
                                       (let ((_%$%hd260616260640%_
                                              (##car _%$%hd260614260637%_))
                                             (_%$%tl260617260642%_
                                              (##cdr _%$%hd260614260637%_)))
                                         (if (##eq? _%$%hd260616260640%_ '@)
                                             (if (pair? _%$%tl260617260642%_)
                                                 (let ((_%$%hd260618260645%_
                                                        (##car _%$%tl260617260642%_))
                                                       (_%$%tl260619260647%_
                                                        (##cdr _%$%tl260617260642%_)))
                                                   (let ((_%source260650%_
                                                          _%$%hd260618260645%_))
                                                     (if (null? _%$%tl260619260647%_)
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%K260613260634%_
                                                            _%source260650%_))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else260611260629%_)))))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else260611260629%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else260611260629%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else260611260629%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else260611260629%_))))))))
                (##apply gxc#report-compile-warning
                         _%group260597%_
                         (string-append
                          '"-"
                          (symbol->string _%group260597%_)
                          '"-budget "
                          (number->string _%limit260598%_)
                          '" exhausted, "
                          _%message260600%_)
                         _%site260652%_
                         _%details260601%_)))
            '#!void))))
  (define gxc#CompilerBug::t
    (let ((__tmp261820 (list Error::t)))
      (##fast-call
       make-class-type
       'gxc#CompilerBug::t
       'CompilerBug
       __tmp261820
       '()
       '((transparent: . #t))
       ':init!)))
  (define gxc#CompilerBug?
    (let () (##fast-call __make-class-predicate gxc#CompilerBug::t)))
  (define gxc#make-CompilerBug
    (lambda _%$args260594%_
      (##apply make-instance gxc#CompilerBug::t _%$args260594%_)))
  (define gxc#CompilerBug-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#CompilerBug-message
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'message)))
  (define gxc#CompilerBug-irritants
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'irritants)))
  (define gxc#CompilerBug-where
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'where)))
  (define gxc#CompilerBug-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#CompilerBug-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'message)))
  (define gxc#CompilerBug-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'irritants)))
  (define gxc#CompilerBug-where-set!
    (let () (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'where)))
  (define gxc#&CompilerBug-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#&CompilerBug-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'message)))
  (define gxc#&CompilerBug-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'irritants)))
  (define gxc#&CompilerBug-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'where)))
  (define gxc#&CompilerBug-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#&CompilerBug-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'message)))
  (define gxc#&CompilerBug-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'irritants)))
  (define gxc#&CompilerBug-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'where)))
  (define gxc#CompilerBug:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#CompilerBug::t
     ':init!
     gxc#CompilerBug:::init!
     '#f))
  (define gxc#__raise-compiler-bug
    (lambda (_%where260445%_
             _%origin260446%_
             _%message260447%_
             _%irritants260448%_)
      (let* ((_%message260457%_ _%message260447%_)
             (_%irritants260462%_ _%irritants260448%_)
             (__tmp261821
              (let ((__obj261780
                     (##structure gxc#CompilerBug::t '#f '#f '#f '#f)))
                (let ((__tmp261823
                       (##string-append '"BUG: " _%message260457%_))
                      (__tmp261822
                       (cons _%origin260446%_
                             (cons 'compilation-context:
                                   (cons (let ()
                                           (declare (not safe))
                                           (gxc#current-compile-context))
                                         _%irritants260462%_)))))
                  (declare (not safe))
                  (gxc#CompilerBug:::init!
                   __obj261780
                   __tmp261823
                   'where:
                   _%where260445%_
                   'irritants:
                   __tmp261822))
                __obj261780)))
        (##fast-call raise __tmp261821))))
  (define gxc#raise-compiler-bug
    (lambda (_%where260410%_
             _%origin260411%_
             _%message260412%_
             _%irritants260413%_)
      (let* ((_%message260425%_
              (let ((_%val260422%_ _%message260412%_))
                (if (string? _%val260422%_)
                    _%val260422%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/base.ss\"@261.40-261.47"
                         '(string? val)
                         _%val260422%_))
                      '#!void))))
             (_%irritants260435%_
              (let ((_%val260430%_ _%irritants260413%_))
                (if (let () (##fast-call list-of?__1 true _%val260430%_))
                    _%val260430%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/base.ss\"@261.60-261.69"
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val260430%_))
                      '#!void)))))
        (gxc#__raise-compiler-bug
         _%where260410%_
         _%origin260411%_
         _%message260425%_
         _%irritants260435%_))))
  (define gxc#verbose
    (lambda _%args260407%_
      (if (let () (declare (not safe)) (gxc#current-compile-verbose))
          (let ((__tmp261824 (lambda () (##apply displayln _%args260407%_))))
            (##fast-call with-lock gxc#__verbose-mutex __tmp261824))
          '#!void)))
  (define gxc#__verbose-mutex (make-mutex 'compiler/driver))
  (define gxc#module-path-reserved-chars '":#<>&!?*;()[]{}|'`\"\\")
  (define gxc#module-id->path-string
    (lambda (_%id260389%_)
      (let* ((_%str260391%_
              (if (symbol? _%id260389%_)
                  (##symbol->string _%id260389%_)
                  _%id260389%_))
             (_%len260393%_ (string-length _%str260391%_))
             (_%res260395%_ (##make-string _%len260393%_)))
        (let _%lp260398%_ ((_%i260400%_ '0))
          (if (##fx< _%i260400%_ _%len260393%_)
              (let* ((_%char260402%_ (string-ref _%str260391%_ _%i260400%_))
                     (_%xchar260404%_
                      (if (let ()
                            (##fast-call
                             string-index__0
                             gxc#module-path-reserved-chars
                             _%char260402%_))
                          '#\_
                          _%char260402%_)))
                (if (and (string? _%res260395%_)
                         (##mutable? _%res260395%_)
                         (##fx< _%i260400%_ (##string-length _%res260395%_)))
                    (begin
                      (##string-set! _%res260395%_ _%i260400%_ _%xchar260404%_)
                      '#!void)
                    (string-set! _%res260395%_ _%i260400%_ _%xchar260404%_))
                (let ((__tmp261825 (fx+ _%i260400%_ '1)))
                  (declare (not safe))
                  (_%lp260398%_ __tmp261825)))
              _%res260395%_)))))
  (define gxc#compile-module-output-base
    (lambda (_%ctx260375%_)
      (let* ((_%name260377%_
              (gxc#module-id->path-string
               (##structure-ref _%ctx260375%_ '1 gx#expander-context::t '#f)))
             (_%$e260379%_
              (let () (declare (not safe)) (gxc#current-compile-output-dir))))
        (if _%$e260379%_
            (path-expand _%name260377%_ _%$e260379%_)
            (let ((_%source260387%_
                   (##structure-ref
                    _%ctx260375%_
                    '7
                    gx#module-context::t
                    '#f)))
              (path-expand
               (path-strip-directory _%name260377%_)
               (path-directory
                (if (string? _%source260387%_)
                    _%source260387%_
                    (last _%source260387%_)))))))))
  (define gxc#map*
    (lambda (_%proc260317%_ _%maybe-improper-list260318%_)
      (let _%recur260320%_ ((_%rest260322%_ _%maybe-improper-list260318%_))
        (let* ((_%$%rest260323260334%_ _%rest260322%_)
               (_%$%E260327260338%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%rest260323260334%_
                           '([hd . rest])
                           '([])
                           '(tail)))
                  '#!void)))
          (let ((_%$%K260330260363%_
                 (lambda (_%rest260360%_ _%hd260361%_)
                   (cons (_%proc260317%_ _%hd260361%_)
                         (let ()
                           (declare (not safe))
                           (_%recur260320%_ _%rest260360%_)))))
                (_%$%K260329260354%_ (lambda () '()))
                (_%$%K260328260344%_
                 (lambda (_%tail260342%_) (_%proc260317%_ _%tail260342%_))))
            (let ((_%$%try-match260325260357%_
                   (lambda ()
                     (if (null? _%$%rest260323260334%_)
                         (let () (declare (not safe)) (_%$%K260329260354%_))
                         (let ((_%tail260347%_ _%$%rest260323260334%_))
                           (declare (not safe))
                           (_%proc260317%_ _%tail260347%_))))))
              (if (pair? _%$%rest260323260334%_)
                  (let ((_%$%tl260332260368%_ (##cdr _%$%rest260323260334%_))
                        (_%$%hd260331260366%_ (##car _%$%rest260323260334%_)))
                    (let ((_%hd260371%_ _%$%hd260331260366%_)
                          (_%rest260373%_ _%$%tl260332260368%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K260330260363%_ _%rest260373%_ _%hd260371%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match260325260357%_)))))))))
  (define gxc#symbol-in-local-scope?
    (lambda (_%sym260312%_)
      (let ((_%$e260314%_ (not (gxc#gensym-reference? _%sym260312%_))))
        (if _%$e260314%_
            _%$e260314%_
            (memq _%sym260312%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-local-env)))))))
  (define gxc#gensym-reference?
    (lambda (_%sym260308%_)
      (let ((_%str260310%_ (symbol->string _%sym260308%_)))
        (if (##string-prefix? '"_%" _%str260310%_)
            (##string-suffix? '"%_" _%str260310%_)
            '#f))))
  (define gxc#compile-make-resolution-table
    (lambda ()
      (letrec ((_%hash-id260290%_
                (lambda (_%id260306%_)
                  (##fxxor (symbol-hash
                            (##unchecked-structure-ref
                             _%id260306%_
                             '1
                             '#f
                             '#f))
                           (eq?-hash
                            (##unchecked-structure-ref
                             (##unchecked-structure-ref
                              _%id260306%_
                              '3
                              '#f
                              '#f)
                             '1
                             '#f
                             '#f)))))
               (_%same-marks?260291%_
                (lambda (_%x260300%_ _%y260301%_)
                  (let ((_%$e260303%_ (eq? _%x260300%_ _%y260301%_)))
                    (if _%$e260303%_
                        _%$e260303%_
                        (if (pair? _%x260300%_)
                            (if (pair? _%y260301%_)
                                (if (eq? (##car _%x260300%_)
                                         (##car _%y260301%_))
                                    (let ((__tmp261827 (##cdr _%x260300%_))
                                          (__tmp261826 (##cdr _%y260301%_)))
                                      (declare (not safe))
                                      (_%same-marks?260291%_
                                       __tmp261827
                                       __tmp261826))
                                    '#f)
                                '#f)
                            '#f)))))
               (_%same-id?260292%_
                (lambda (_%x260294%_ _%y260295%_)
                  (let ((_%$e260297%_ (eq? _%x260294%_ _%y260295%_)))
                    (if _%$e260297%_
                        _%$e260297%_
                        (if (eq? (##unchecked-structure-ref
                                  _%x260294%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%y260295%_
                                  '1
                                  '#f
                                  '#f))
                            (if (eq? (##unchecked-structure-ref
                                      _%x260294%_
                                      '3
                                      '#f
                                      '#f)
                                     (##unchecked-structure-ref
                                      _%y260295%_
                                      '3
                                      '#f
                                      '#f))
                                (let ((__tmp261829
                                       (##unchecked-structure-ref
                                        _%x260294%_
                                        '4
                                        '#f
                                        '#f))
                                      (__tmp261828
                                       (##unchecked-structure-ref
                                        _%y260295%_
                                        '4
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%same-marks?260291%_
                                   __tmp261829
                                   __tmp261828))
                                '#f)
                            '#f))))))
        (let ()
          (##fast-call
           make-raw-table__0
           '#f
           _%hash-id260290%_
           _%same-id?260292%_)))))
  (define gxc#compile-resolution-table
    (lambda (_%symbols260199%_ _%phi260200%_)
      (if (fxzero? _%phi260200%_)
          (##unchecked-structure-ref _%symbols260199%_ '3 '#f '#f)
          (let* ((_%phases260202%_
                  (##unchecked-structure-ref _%symbols260199%_ '4 '#f '#f))
                 (_%$e260237%_
                  (let* ((_%h260211%_ _%phases260202%_)
                         (_%key260214%_ _%phi260200%_)
                         (_%key260235%_
                          (let ((_%owner260227%_ _%h260211%_)
                                (_%candidate260229%_ _%key260214%_))
                            _%candidate260229%_)))
                    (##fast-call __hash-get _%h260211%_ _%key260235%_))))
            (if _%$e260237%_
                _%$e260237%_
                (let ((_%bindings260240%_ (gxc#compile-make-resolution-table)))
                  (let* ((_%h260249%_ _%phases260202%_)
                         (_%key260252%_ _%phi260200%_)
                         (_%value260255%_ _%bindings260240%_)
                         (_%key260277%_
                          (let ((_%owner260269%_ _%h260249%_)
                                (_%candidate260271%_ _%key260252%_))
                            _%candidate260271%_))
                         (_%value260287%_
                          (let ((_%owner260279%_ _%h260249%_)
                                (_%candidate260281%_ _%value260255%_))
                            _%candidate260281%_)))
                    (##fast-call
                     __hash-put!
                     _%h260249%_
                     _%key260277%_
                     _%value260287%_))
                  _%bindings260240%_))))))
  (define gxc#compile-resolve-identifier
    (lambda (_%id260175%_)
      (let ((_%$e260178%_
             (if (##structure-direct-instance-of?
                  _%id260175%_
                  'gx#syntax-quote::t)
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-symbol-table))
                 '#f)))
        (if _%$e260178%_
            (let* ((_%symbols260181%_ _%$e260178%_)
                   (_%phi260183%_
                    (let () (declare (not safe)) (gx#current-expander-phi)))
                   (_%$e260185%_
                    (let ()
                      (##fast-call
                       gx#core-terminal-binding
                       _%id260175%_
                       _%phi260183%_))))
              (if _%$e260185%_
                  _%$e260185%_
                  (let* ((_%table260188%_
                          (gxc#compile-resolution-table
                           _%symbols260181%_
                           _%phi260183%_))
                         (_%$e260190%_
                          (let ()
                            (##fast-call
                             raw-table-ref
                             _%table260188%_
                             _%id260175%_
                             '#f))))
                    (if _%$e260190%_
                        _%$e260190%_
                        (let ((_%$%binding260192260194%_
                               (let ()
                                 (##fast-call
                                  gx#resolve-identifier__1
                                  _%id260175%_
                                  _%phi260183%_))))
                          (if _%$%binding260192260194%_
                              (let ((_%binding260196%_
                                     _%$%binding260192260194%_))
                                (let ()
                                  (##fast-call
                                   raw-table-set!
                                   _%table260188%_
                                   _%id260175%_
                                   _%binding260196%_))
                                _%binding260196%_)
                              '#f))))))
            (let () (##fast-call gx#resolve-identifier__0 _%id260175%_))))))
  (define gxc#compile-free-identifier=?
    (lambda (_%x260172%_ _%y260173%_)
      (let ((__tmp261831 (gxc#compile-resolve-identifier _%x260172%_))
            (__tmp261830 (gxc#compile-resolve-identifier _%y260173%_)))
        (##fast-call
         gx#compile-resolved-identifier=?
         _%x260172%_
         _%y260173%_
         __tmp261831
         __tmp261830))))
  (define gxc#compile-syntax-local-e__%
    (lambda (_%stx260159%_ _%E260160%_)
      (let ((__tmp261832 (gxc#compile-resolve-identifier _%stx260159%_)))
        (##fast-call
         gx#compile-resolved-syntax-e
         _%stx260159%_
         _%E260160%_
         __tmp261832))))
  (define gxc#compile-syntax-local-e__0
    (lambda (_%stx260165%_)
      (let ((_%E260167%_ gx#raise-syntax-ref-error))
        (gxc#compile-syntax-local-e__% _%stx260165%_ _%E260167%_))))
  (define gxc#compile-syntax-local-e
    (lambda (_g261833_ #!optional (_g261834_ '#!missing-argument))
      (cond ((##eq? _g261834_ '#!missing-argument)
             (gxc#compile-syntax-local-e__0 _g261833_))
            (else (gxc#compile-syntax-local-e__% _g261833_ _g261834_)))))
  (define gxc#compile-syntax-local-value
    (lambda (_%stx260155%_ _%E260156%_)
      (let ((__tmp261835
             (gxc#compile-syntax-local-e__% _%stx260155%_ _%E260156%_)))
        (##fast-call gx#compile-unwrap-expander-value __tmp261835))))
  (define gxc#compile-bind-runtime!
    (lambda (_%id260112%_)
      (let ((_%$%prior260113260115%_
             (gxc#compile-resolve-identifier _%id260112%_)))
        (if _%$%prior260113260115%_
            (let* ((_%prior260119%_ _%$%prior260113260115%_)
                   (_%where260122%_ 'compile-bind-runtime!)
                   (_%origin260125%_ _%id260112%_)
                   (_%message260128%_
                    '"Generated identifier already has a binding")
                   (_%irritants260131%_
                    (cons (let () (##fast-call gx#stx-e _%id260112%_))
                          (cons (##unchecked-structure-ref
                                 _%prior260119%_
                                 '1
                                 '#f
                                 '#f)
                                '())))
                   (_%message260138%_
                    (let ((_%val260135%_ _%message260128%_)) _%val260135%_))
                   (_%irritants260151%_
                    (let ((_%val260146%_ _%irritants260131%_))
                      (if (let () (##fast-call list-of?__1 true _%val260146%_))
                          _%val260146%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/compiler/base
                               '((lambda (val)
                                   (and (true val) (list-of? true val)))
                                 val)
                               _%val260146%_))
                            '#!void)))))
              (gxc#__raise-compiler-bug
               _%where260122%_
               _%origin260125%_
               _%message260138%_
               _%irritants260151%_))
            '#f))
      (let () (##fast-call gx#core-bind-runtime!__0 _%id260112%_))))
  (define gxc#generate-runtime-binding-id
    (lambda (_%id259959%_)
      (let ((_%$e259961%_
             (if (##structure-direct-instance-of?
                  _%id259959%_
                  'gx#syntax-quote::t)
                 (gxc#compile-resolve-identifier _%id259959%_)
                 '#f)))
        (if _%$e259961%_
            (let ((_%bind259964%_ _%$e259961%_))
              (let ((_%eid259966%_
                     (##unchecked-structure-ref _%bind259964%_ '1 '#f '#f))
                    (_%ht259967%_
                     (##structure-ref
                      (let ()
                        (declare (not safe))
                        (gxc#current-compile-symbol-table))
                      '2
                      gxc#symbol-table::t
                      '#f)))
                (if (let () (##fast-call interned-symbol? _%eid259966%_))
                    _%eid259966%_
                    (let ((_%$e260005%_
                           (let* ((_%h259979%_ _%ht259967%_)
                                  (_%key259982%_ _%eid259966%_)
                                  (_%key260003%_
                                   (let ((_%owner259995%_ _%h259979%_)
                                         (_%candidate259997%_ _%key259982%_))
                                     _%candidate259997%_)))
                             (##fast-call
                              __hash-get
                              _%h259979%_
                              _%key260003%_))))
                      (if _%$e260005%_
                          _%$e260005%_
                          (if (##structure-instance-of?
                               _%bind259964%_
                               'gx#local-binding::t)
                              (let ((_%gid260009%_
                                     (gxc#generate-runtime-gensym-reference__0
                                      _%eid259966%_)))
                                (let* ((_%h260019%_ _%ht259967%_)
                                       (_%key260022%_ _%eid259966%_)
                                       (_%value260025%_ _%gid260009%_)
                                       (_%key260047%_
                                        (let ((_%owner260039%_ _%h260019%_)
                                              (_%candidate260041%_
                                               _%key260022%_))
                                          _%candidate260041%_))
                                       (_%value260057%_
                                        (let ((_%owner260049%_ _%h260019%_)
                                              (_%candidate260051%_
                                               _%value260025%_))
                                          _%candidate260051%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h260019%_
                                   _%key260047%_
                                   _%value260057%_))
                                _%gid260009%_)
                              (if (##structure-instance-of?
                                   _%bind259964%_
                                   'gx#module-binding::t)
                                  (let ((_%gid260060%_
                                         (gxc#hidden-module-binding-id
                                          _%eid259966%_
                                          '#f
                                          (##unchecked-structure-ref
                                           _%bind259964%_
                                           '3
                                           '#f
                                           '#f)
                                          (##unchecked-structure-ref
                                           _%bind259964%_
                                           '8
                                           '#f
                                           '#f))))
                                    (let* ((_%h260069%_ _%ht259967%_)
                                           (_%key260072%_ _%eid259966%_)
                                           (_%value260075%_ _%gid260060%_)
                                           (_%key260097%_
                                            (let ((_%owner260089%_ _%h260069%_)
                                                  (_%candidate260091%_
                                                   _%key260072%_))
                                              _%candidate260091%_))
                                           (_%value260107%_
                                            (let ((_%owner260099%_ _%h260069%_)
                                                  (_%candidate260101%_
                                                   _%value260075%_))
                                              _%candidate260101%_)))
                                      (##fast-call
                                       __hash-put!
                                       _%h260069%_
                                       _%key260097%_
                                       _%value260107%_))
                                    _%gid260060%_)
                                  (gxc#raise-compile-error
                                   '"Cannot compile reference to uninterned binding"
                                   _%id259959%_
                                   _%eid259966%_
                                   _%bind259964%_))))))))
            (if (let ((__tmp261836
                       (let () (##fast-call gx#stx-e _%id259959%_))))
                  (##fast-call interned-symbol? __tmp261836))
                (let () (##fast-call gx#stx-e _%id259959%_))
                (gxc#raise-compile-error
                 '"Cannot compile reference to uninterned identifier"
                 _%id259959%_))))))
  (define gxc#hidden-module-binding-id
    (lambda (_%eid259947%_ _%syntax?259948%_ _%phi259949%_ _%ctx259950%_)
      (let* ((_%ctx259952%_
              (let () (##fast-call gx#core-context-top__1 _%ctx259950%_)))
             (_%ns259954%_
              (##structure-ref _%ctx259952%_ '6 gx#module-context::t '#f))
             (_%id259956%_
              (##structure-ref _%ctx259952%_ '1 gx#expander-context::t '#f))
             (__tmp261837
              (if (and _%ns259954%_
                       (eq? (let () (##fast-call make-symbol__0 _%ns259954%_))
                            _%id259956%_))
                  (let ()
                    (declare (not safe))
                    (make-symbol__1 '"_%" _%eid259947%_ '"%_"))
                  (let ()
                    (declare (not safe))
                    (make-symbol__1
                     '"_%"
                     _%id259956%_
                     '":"
                     _%eid259947%_
                     '"%_")))))
        (##fast-call
         gx#make-binding-id__%
         __tmp261837
         _%syntax?259948%_
         _%phi259949%_
         _%ctx259952%_))))
  (define gxc#generate-runtime-binding-id*
    (lambda (_%id259945%_)
      (if (let () (##fast-call gx#identifier? _%id259945%_))
          (gxc#generate-runtime-binding-id _%id259945%_)
          (gxc#generate-runtime-temporary__0))))
  (define gxc#generate-runtime-temporary__%
    (lambda (_%top259932%_)
      (if _%top259932%_
          (let ((_%ns259934%_
                 (##structure-ref
                  (let ((__tmp261838
                         (let ()
                           (declare (not safe))
                           (gx#current-expander-context))))
                    (##fast-call gx#core-context-top__1 __tmp261838))
                  '6
                  gx#module-context::t
                  '#f))
                (_%phi259935%_
                 (let () (declare (not safe)) (gx#current-expander-phi))))
            (if _%ns259934%_
                (if (fxpositive? _%phi259935%_)
                    (let ((__tmp261840 (number->string _%phi259935%_))
                          (__tmp261839 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       _%ns259934%_
                       '"["
                       __tmp261840
                       '"]#_"
                       __tmp261839
                       '"_"))
                    (let ((__tmp261841 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 _%ns259934%_ '"#_" __tmp261841 '"_")))
                (if (fxpositive? _%phi259935%_)
                    (let ((__tmp261843 (number->string _%phi259935%_))
                          (__tmp261842 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       '"["
                       __tmp261843
                       '"]#_"
                       __tmp261842
                       '"_"))
                    (let ((__tmp261844 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 '"_" __tmp261844 '"_")))))
          (let ((__tmp261845 (##gensym)))
            (declare (not safe))
            (make-symbol__1 '"_" __tmp261845 '"_")))))
  (define gxc#generate-runtime-temporary__0
    (lambda ()
      (let ((_%top259941%_ '#f))
        (gxc#generate-runtime-temporary__% _%top259941%_))))
  (define gxc#generate-runtime-temporary
    (lambda (#!optional (_g261846_ '#!missing-argument))
      (cond ((##eq? _g261846_ '#!missing-argument)
             (gxc#generate-runtime-temporary__0))
            (else (gxc#generate-runtime-temporary__% _g261846_)))))
  (define gxc#generate-runtime-gensym-reference__%
    (lambda (_%sym259747%_ _%quote?259748%_)
      (let* ((_%ht259750%_
              (##structure-ref
               (let () (declare (not safe)) (gxc#current-compile-symbol-table))
               '1
               gxc#symbol-table::t
               '#f))
             (_%$e259785%_
              (let* ((_%h259759%_ _%ht259750%_)
                     (_%key259762%_ _%sym259747%_)
                     (_%key259783%_
                      (let ((_%owner259775%_ _%h259759%_)
                            (_%candidate259777%_ _%key259762%_))
                        _%candidate259777%_)))
                (##fast-call __hash-get _%h259759%_ _%key259783%_))))
        (if _%$e259785%_
            _%$e259785%_
            (let _%loop259789%_ ((_%name259791%_ _%sym259747%_))
              (let ((_%g259793%_
                     (if _%quote?259748%_
                         (let ((__tmp261847
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-timestamp))))
                           (declare (not safe))
                           (make-symbol__1
                            '"__"
                            _%name259791%_
                            '"__"
                            __tmp261847))
                         (let ()
                           (declare (not safe))
                           (make-symbol__1 '"_%" _%name259791%_ '"%_")))))
                (if (let* ((_%h259805%_ _%ht259750%_)
                           (_%key259808%_ _%g259793%_)
                           (_%key259829%_
                            (let ((_%owner259821%_ _%h259805%_)
                                  (_%candidate259823%_ _%key259808%_))
                              _%candidate259823%_)))
                      (##fast-call __hash-get _%h259805%_ _%key259829%_))
                    (let ((__tmp261848
                           (let ()
                             (declare (not safe))
                             (make-symbol__1 _%name259791%_ '"_"))))
                      (declare (not safe))
                      (_%loop259789%_ __tmp261848))
                    (begin
                      (let* ((_%h259836%_ _%ht259750%_)
                             (_%key259839%_ _%g259793%_)
                             (_%value259842%_ _%sym259747%_)
                             (_%key259864%_
                              (let ((_%owner259856%_ _%h259836%_)
                                    (_%candidate259858%_ _%key259839%_))
                                _%candidate259858%_))
                             (_%value259874%_
                              (let ((_%owner259866%_ _%h259836%_)
                                    (_%candidate259868%_ _%value259842%_))
                                _%candidate259868%_)))
                        (##fast-call
                         __hash-put!
                         _%h259836%_
                         _%key259864%_
                         _%value259874%_))
                      (let* ((_%h259881%_ _%ht259750%_)
                             (_%key259884%_ _%sym259747%_)
                             (_%value259887%_ _%g259793%_)
                             (_%key259909%_
                              (let ((_%owner259901%_ _%h259881%_)
                                    (_%candidate259903%_ _%key259884%_))
                                _%candidate259903%_))
                             (_%value259919%_
                              (let ((_%owner259911%_ _%h259881%_)
                                    (_%candidate259913%_ _%value259887%_))
                                _%candidate259913%_)))
                        (##fast-call
                         __hash-put!
                         _%h259881%_
                         _%key259909%_
                         _%value259919%_))
                      _%g259793%_))))))))
  (define gxc#generate-runtime-gensym-reference__0
    (lambda (_%sym259924%_)
      (let ((_%quote?259926%_ '#f))
        (gxc#generate-runtime-gensym-reference__%
         _%sym259924%_
         _%quote?259926%_))))
  (define gxc#generate-runtime-gensym-reference
    (lambda (_g261849_ #!optional (_g261850_ '#!missing-argument))
      (cond ((##eq? _g261850_ '#!missing-argument)
             (gxc#generate-runtime-gensym-reference__0 _g261849_))
            (else
             (gxc#generate-runtime-gensym-reference__% _g261849_ _g261850_)))))
  (define gxc#generate-runtime-identifier
    (lambda (_%id259744%_)
      (gxc#generate-runtime-identifier-key
       (let () (##fast-call gx#core-identifier-key _%id259744%_)))))
  (define gxc#generate-runtime-identifier-key
    (lambda (_%key259661%_)
      (if (let () (##fast-call interned-symbol? _%key259661%_))
          _%key259661%_
          (if (uninterned-symbol? _%key259661%_)
              (gxc#generate-runtime-gensym-reference__0 _%key259661%_)
              (let* ((_%$%key259665259672%_ _%key259661%_)
                     (_%$%E259667259676%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (error '"No clause matching"
                                 _%$%key259665259672%_
                                 '([eid . mark])))
                        '#!void))
                     (_%$%K259668259732%_
                      (lambda (_%mark259679%_ _%eid259680%_)
                        (let ((_%$e259682%_
                               (##structure-ref
                                _%mark259679%_
                                '1
                                gx#expander-mark::t
                                '#f)))
                          (if _%$e259682%_
                              (let* ((_%ht259685%_ _%$e259682%_)
                                     (_%$e259725%_
                                      (let* ((_%h259699%_ _%ht259685%_)
                                             (_%key259702%_ _%eid259680%_))
                                        (if (##structure-instance-of?
                                             _%h259699%_
                                             'Table::template::t)
                                            (let ((_%key259723%_
                                                   (let ((_%owner259715%_
                                                          _%h259699%_)
                                                         (_%candidate259717%_
                                                          _%key259702%_))
                                                     ((let* ((_%obj259720%_
                                                              _%owner259715%_)
                                                             (__method261781
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj259720%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method261781
                    (let ()
                      (declare (not safe))
                      (__method261781 _%obj259720%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj259720%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate259717%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h259699%_
                                               _%key259723%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (__raise-contract-violation
                                                 'gerbil/compiler/base
                                                 '(Table::template? h)
                                                 _%h259699%_))
                                              '#!void)))))
                                (if _%$e259725%_
                                    (let ((_%id259728%_ _%$e259725%_))
                                      (if (let ()
                                            (##fast-call
                                             interned-symbol?
                                             _%id259728%_))
                                          _%id259728%_
                                          (gxc#generate-runtime-gensym-reference__0
                                           _%id259728%_)))
                                    (gxc#generate-runtime-identifier-key
                                     _%eid259680%_)))
                              (gxc#generate-runtime-identifier-key
                               _%eid259680%_))))))
                (if (pair? _%$%key259665259672%_)
                    (let ((_%$%hd259669259735%_ (##car _%$%key259665259672%_))
                          (_%$%tl259670259737%_ (##cdr _%$%key259665259672%_)))
                      (let* ((_%eid259740%_ _%$%hd259669259735%_)
                             (_%mark259742%_ _%$%tl259670259737%_))
                        (declare (not safe))
                        (_%$%K259668259732%_ _%mark259742%_ _%eid259740%_)))
                    (let () (declare (not safe)) (_%$%E259667259676%_))))))))
  (define gxc#runtime-identifier=?
    (lambda (_%id1259654%_ _%id2259655%_)
      (letrec ((_%symbol-e259657%_
                (lambda (_%id259659%_)
                  (if (symbol? _%id259659%_)
                      _%id259659%_
                      (gxc#generate-runtime-binding-id _%id259659%_)))))
        (eq? (let () (declare (not safe)) (_%symbol-e259657%_ _%id1259654%_))
             (let ()
               (declare (not safe))
               (_%symbol-e259657%_ _%id2259655%_))))))
  (define gxc#mutable-binding?
    (lambda (_%id259648%_)
      (let ((_%bind259650%_ (gxc#compile-resolve-identifier _%id259648%_)))
        (if (##structure-instance-of? _%bind259650%_ 'gx#runtime-binding::t)
            (##unchecked-structure-ref _%bind259650%_ '7 '#f '#f)
            (if _%bind259650%_
                '#f
                (##structure-direct-instance-of?
                 _%id259648%_
                 'gx#syntax-quote::t))))))
  (define gxc#identifier-symbol
    (lambda (_%stx259646%_)
      (if (##structure-direct-instance-of? _%stx259646%_ 'gx#syntax-quote::t)
          (gxc#generate-runtime-binding-id _%stx259646%_)
          (let () (##fast-call gx#stx-e _%stx259646%_)))))
  (define gxc#runtime-identifier-properties__%
    (lambda (_%id259516%_ _%encode-type259517%_ _%lift-type259518%_)
      (let* ((_%bind259520%_ (gxc#compile-resolve-identifier _%id259516%_))
             (_%runtime-props259556%_
              (if (##structure-instance-of?
                   _%bind259520%_
                   'gx#runtime-binding::t)
                  (let* ((_%props259531%_
                          (let ((_%$e259525%_
                                 (##unchecked-structure-ref
                                  _%bind259520%_
                                  '6
                                  '#f
                                  '#f)))
                            (if _%$e259525%_
                                (let ((_%macro-id259528%_ _%$e259525%_))
                                  (cons 'macro:
                                        (cons (gxc#generate-runtime-identifier
                                               _%macro-id259528%_)
                                              '())))
                                '())))
                         (_%props259552%_
                          (let ((_%$e259533%_
                                 (##unchecked-structure-ref
                                  _%bind259520%_
                                  '5
                                  '#f
                                  '#f)))
                            (if _%$e259533%_
                                (let* ((_%type259536%_ _%$e259533%_)
                                       (_%$e259538%_
                                        (if _%lift-type259518%_
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%type259536%_
                                               ':type-initializer))
                                            '#f)))
                                  (if _%$e259538%_
                                      (let ((_%initializer259541%_
                                             _%$e259538%_))
                                        (cons 'type:
                                              (cons (_%lift-type259518%_
                                                     _%id259516%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%initializer259541%_
                                                        _%type259536%_)))
                                                    _%props259531%_)))
                                      (let ((_%$e259543%_
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%type259536%_
                                                ':repr))))
                                        (if _%$e259543%_
                                            (let* ((_%method259546%_
                                                    _%$e259543%_)
                                                   (_%repr259548%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%method259546%_
                                                       _%type259536%_))))
                                              (cons 'type:
                                                    (cons (_%encode-type259517%_
                                                           _%repr259548%_)
                                                          _%props259531%_)))
                                            (gxc#raise-compile-error
                                             '"unrepresentable type"
                                             _%id259516%_
                                             _%type259536%_)))))
                                _%props259531%_))))
                    (if (and (##structure-instance-of?
                              _%bind259520%_
                              'gx#module-binding::t)
                             (##unchecked-structure-ref
                              _%bind259520%_
                              '7
                              '#f
                              '#f))
                        (cons 'mutable: (cons '#t _%props259552%_))
                        _%props259552%_))
                  '()))
             (_%$e259559%_
              (##structure-ref _%bind259520%_ '4 gx#binding::t '#f)))
        (if _%$e259559%_
            (let ((_%props259562%_ _%$e259559%_))
              (let _%loop259564%_ ((_%tail259566%_ _%props259562%_)
                                   (_%result259567%_ _%runtime-props259556%_))
                (let* ((_%$%tail259568259579%_ _%tail259566%_)
                       (_%$%E259571259583%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (error '"No clause matching"
                                   _%$%tail259568259579%_
                                   '([key value . rest])
                                   '([])))
                          '#!void)))
                  (let ((_%$%K259573259608%_
                         (lambda (_%rest259594%_ _%value259595%_ _%key259596%_)
                           (if (eq? _%key259596%_ 'unchecked-entry:)
                               (let ()
                                 (declare (not safe))
                                 (_%loop259564%_
                                  _%rest259594%_
                                  _%result259567%_))
                               (if (memq _%key259596%_
                                         '(checked-entry: instance-selector:))
                                   (let* ((_%id259600%_
                                           (gxc#generate-runtime-identifier-key
                                            (##structure-ref
                                             (gxc#compile-resolve-identifier
                                              _%value259595%_)
                                             '2
                                             gx#binding::t
                                             '#f)))
                                          (__tmp261851
                                           (cons _%key259596%_
                                                 (cons (cons '%#quote-syntax
                                                             (cons _%id259600%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               _%result259567%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%loop259564%_
                                      _%rest259594%_
                                      __tmp261851))
                                   (let ((_%$e259602%_
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%value259595%_
                                             ':repr))))
                                     (if _%$e259602%_
                                         (let* ((_%repr259605%_ _%$e259602%_)
                                                (__tmp261852
                                                 (cons _%key259596%_
                                                       (cons (_%encode-type259517%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%repr259605%_ _%value259595%_)))
                     _%result259567%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop259564%_
                                            _%rest259594%_
                                            __tmp261852))
                                         (let ((__tmp261853
                                                (cons _%key259596%_
                                                      (cons (cons 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%value259595%_ '()))
                    _%result259567%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop259564%_
                                            _%rest259594%_
                                            __tmp261853))))))))
                        (_%$%K259572259588%_ (lambda () _%result259567%_)))
                    (let ((_%$%try-match259570259591%_
                           (lambda ()
                             (if (null? _%$%tail259568259579%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K259572259588%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E259571259583%_))))))
                      (if (pair? _%$%tail259568259579%_)
                          (let ((_%$%tl259575259613%_
                                 (##cdr _%$%tail259568259579%_))
                                (_%$%hd259574259611%_
                                 (##car _%$%tail259568259579%_)))
                            (if (pair? _%$%tl259575259613%_)
                                (let ((_%$%tl259577259620%_
                                       (##cdr _%$%tl259575259613%_))
                                      (_%$%hd259576259618%_
                                       (##car _%$%tl259575259613%_)))
                                  (let ((_%key259616%_ _%$%hd259574259611%_)
                                        (_%value259623%_ _%$%hd259576259618%_)
                                        (_%rest259625%_ _%$%tl259577259620%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K259573259608%_
                                       _%rest259625%_
                                       _%value259623%_
                                       _%key259616%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E259571259583%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match259570259591%_))))))))
            _%runtime-props259556%_))))
  (define gxc#runtime-identifier-properties__0
    (lambda (_%id259631%_)
      (let* ((_%encode-type259633%_ identity) (_%lift-type259635%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id259631%_
         _%encode-type259633%_
         _%lift-type259635%_))))
  (define gxc#runtime-identifier-properties__1
    (lambda (_%id259637%_ _%encode-type259638%_)
      (let ((_%lift-type259640%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id259637%_
         _%encode-type259638%_
         _%lift-type259640%_))))
  (define gxc#runtime-identifier-properties
    (lambda (_g261854_
             #!optional
             (_g261855_ '#!missing-argument)
             (_g261856_ '#!missing-argument))
      (cond ((##eq? _g261855_ '#!missing-argument)
             (gxc#runtime-identifier-properties__0 _g261854_))
            ((##eq? _g261856_ '#!missing-argument)
             (gxc#runtime-identifier-properties__1 _g261854_ _g261855_))
            (else
             (gxc#runtime-identifier-properties__%
              _g261854_
              _g261855_
              _g261856_)))))
  (define gxc#__compile-jobs '())
  (define gxc#__available-cores
    (string->number (##getenv '"GERBIL_BUILD_CORES" '"1")))
  (define gxc#__jobs-mx (make-mutex))
  (define gxc#__jobs-cv (make-condition-variable))
  (define gxc#add-compile-job!__%
    (lambda (_%thunk259502%_ _%name259503%_)
      (gxc#queue-compile-job! _%thunk259502%_ _%name259503%_ '0)))
  (define gxc#add-compile-job!__0
    (lambda (_%thunk259508%_)
      (let ((_%name259510%_
             (let () (declare (not safe)) (gxc#current-compile-context))))
        (gxc#add-compile-job!__% _%thunk259508%_ _%name259510%_))))
  (define gxc#add-compile-job!
    (lambda (_g261857_ #!optional (_g261858_ '#!missing-argument))
      (cond ((##eq? _g261858_ '#!missing-argument)
             (gxc#add-compile-job!__0 _g261857_))
            (else (gxc#add-compile-job!__% _g261857_ _g261858_)))))
  (define gxc#queue-compile-job!
    (lambda (_%thunk259495%_ _%name259496%_ _%input-size259497%_)
      (let ((_%job259499%_
             (cons _%input-size259497%_
                   (gxc#make-compile-job _%thunk259495%_ _%name259496%_))))
        (mutex-lock! gxc#__jobs-mx)
        (set! gxc#__compile-jobs (cons _%job259499%_ gxc#__compile-jobs))
        (mutex-unlock! gxc#__jobs-mx))))
  (define gxc#pending-compile-jobs
    (lambda ()
      (mutex-lock! gxc#__jobs-mx)
      (let ((_%result259490%_ (reverse! gxc#__compile-jobs)))
        (set! gxc#__compile-jobs '())
        (mutex-unlock! gxc#__jobs-mx)
        (map cdr
             (list-sort!
              (lambda (_%a259492%_ _%b259493%_)
                (> (car _%a259492%_) (car _%b259493%_)))
              _%result259490%_)))))
  (define gxc#execute-pending-compile-jobs!__%
    (lambda (_%cores259458%_)
      (if (and _%cores259458%_
               (not (and (fixnum? _%cores259458%_)
                         (##fx> _%cores259458%_ '0))))
          (let ()
            (declare (not safe))
            (error '"invalid native compilation concurrency" _%cores259458%_))
          '#!void)
      (let ((_%saved-cores259460%_ gxc#__available-cores))
        (if _%cores259458%_
            (set! gxc#__available-cores _%cores259458%_)
            '#!void)
        (let ((__tmp261860
               (lambda ()
                 (let _%drain259463%_ ()
                   (let ((_%pending259466%_ (gxc#pending-compile-jobs))
                         (_%failure259467%_ '#f))
                     (if (null? _%pending259466%_)
                         '#!void
                         (begin
                           (for-each thread-start! _%pending259466%_)
                           (for-each
                            (lambda (_%job259475%_)
                              (let ((__tmp261862
                                     (lambda (_%exn259477%_)
                                       (if _%failure259467%_
                                           '#!void
                                           (set! _%failure259467%_
                                                 (list _%exn259477%_)))))
                                    (__tmp261861
                                     (lambda () (gxc#join! _%job259475%_))))
                                (##fast-call
                                 with-catch
                                 __tmp261862
                                 __tmp261861)))
                            _%pending259466%_)
                           (if _%failure259467%_
                               (let ((__tmp261863 (car _%failure259467%_)))
                                 (##fast-call raise __tmp261863))
                               (let ()
                                 (declare (not safe))
                                 (_%drain259463%_)))))))))
              (__tmp261859
               (lambda () (set! gxc#__available-cores _%saved-cores259460%_))))
          (##fast-call with-unwind-protect __tmp261860 __tmp261859)))))
  (define gxc#execute-pending-compile-jobs!__0
    (lambda ()
      (let ((_%cores259485%_ '#f))
        (gxc#execute-pending-compile-jobs!__% _%cores259485%_))))
  (define gxc#execute-pending-compile-jobs!
    (lambda (#!optional (_g261864_ '#!missing-argument))
      (cond ((##eq? _g261864_ '#!missing-argument)
             (gxc#execute-pending-compile-jobs!__0))
            (else (gxc#execute-pending-compile-jobs!__% _g261864_)))))
  (define gxc#make-compile-job
    (lambda (_%thunk259446%_ _%name259447%_)
      (make-thread
       (lambda ()
         (let _%loop259450%_ ()
           (mutex-lock! gxc#__jobs-mx)
           (if (> gxc#__available-cores '0)
               (begin
                 (set! gxc#__available-cores (- gxc#__available-cores '1))
                 (mutex-unlock! gxc#__jobs-mx)
                 (let ((__tmp261865
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (displayln
                             '"... execute compile job "
                             _%name259447%_)))))
                   (##fast-call with-lock gxc#__verbose-mutex __tmp261865))
                 (let ((__tmp261866
                        (lambda ()
                          (let ((__tmp261868 (lambda () (_%thunk259446%_)))
                                (__tmp261867
                                 (lambda ()
                                   (mutex-lock! gxc#__jobs-mx)
                                   (set! gxc#__available-cores
                                         (fx+ gxc#__available-cores '1))
                                   (condition-variable-signal! gxc#__jobs-cv)
                                   (mutex-unlock! gxc#__jobs-mx))))
                            (##fast-call
                             with-unwind-protect
                             __tmp261868
                             __tmp261867)))))
                   (##fast-call with-catch raise __tmp261866)))
               (begin
                 (mutex-unlock! gxc#__jobs-mx gxc#__jobs-cv)
                 (let () (declare (not safe)) (_%loop259450%_))))))
       _%name259447%_)))
  (define gxc#join!
    (lambda (_%thread259441%_)
      (let ((__tmp261870
             (lambda (_%exn259443%_)
               (if (let () (##fast-call uncaught-exception? _%exn259443%_))
                   (let ((__tmp261871
                          (let ()
                            (##fast-call
                             uncaught-exception-reason
                             _%exn259443%_))))
                     (##fast-call raise __tmp261871))
                   (let () (##fast-call raise _%exn259443%_)))))
            (__tmp261869 (lambda () (thread-join! _%thread259441%_))))
        (##fast-call with-catch __tmp261870 __tmp261869)))))
