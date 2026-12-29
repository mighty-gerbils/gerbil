(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g203020_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g203021_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (##list |[1]#_g203020_|)
     #f))
  (define |[1]#_g203022_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (##list |[1]#_g203020_|)
     #f))
  (define |[1]#_g203159_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g203160_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (##list |[1]#_g203159_|)
     #f))
  (define |[1]#_g203161_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (##list |[1]#_g203159_|)
     #f))
  (begin
    (define |[:0:]#@class-type|
      (let ((__tmp203003 (gx#datum->syntax '#f 'class-type))
            (__tmp203002 (gx#datum->syntax '#f '__class-type))
            (__tmp203001
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203003
         __tmp203002
         __tmp203001)))
    (define |[:0:]#@class-type=?|
      (let ((__tmp203006 (gx#datum->syntax '#f 'class-type=?))
            (__tmp203005 (gx#datum->syntax '#f '__class-type=?))
            (__tmp203004
             (cons (cons (gx#datum->syntax '#f 'x)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'y)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203006
         __tmp203005
         __tmp203004)))
    (define |[:0:]#fxflag-set?|
      (lambda (_%$stx191659%_)
        (let* ((_%__stx202601202603%_ _%$stx191659%_)
               (_%$%g191664191693%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202601202603%_))))
          (let ((_%__kont202604202605%_
                 (lambda (_%$%g191666191786%_ _%$%g191667191788%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g191667191788%_
                                           (cons _%$%g191666191786%_ '())))
                               (cons _%$%g191666191786%_ '())))))
                (_%__kont202606202607%_
                 (lambda (_%$%g191677191730%_ _%$%g191678191732%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g191677191730%_
                                     (cons _%$%g191677191730%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g191678191732%_
                                                             (cons _%$%g191677191730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%g191677191730%_
                                                       '())))
                                     '()))))))
            (let ((_%__match202628202629%_
                   (lambda (_%$%e191668191756%_
                            _%$%hd191669191760%_
                            _%$%tl191670191763%_
                            _%$%e191671191766%_
                            _%$%hd191672191770%_
                            _%$%tl191673191773%_
                            _%$%e191674191776%_
                            _%$%hd191675191780%_
                            _%$%tl191676191783%_)
                     (let ((_%$%g191666191786%_ _%$%hd191675191780%_)
                           (_%$%g191667191788%_ _%$%hd191672191770%_))
                       (if (or (gx#identifier? _%$%g191666191786%_)
                               (gx#stx-fixnum? _%$%g191666191786%_))
                           (_%__kont202604202605%_
                            _%$%g191666191786%_
                            _%$%g191667191788%_)
                           (_%__kont202606202607%_
                            _%$%hd191675191780%_
                            _%$%hd191672191770%_))))))
              (if (gx#stx-pair? _%__stx202601202603%_)
                  (let ((_%$%e191668191756%_
                         (gx#syntax-e _%__stx202601202603%_)))
                    (let ((_%$%tl191670191763%_ (##cdr _%$%e191668191756%_))
                          (_%$%hd191669191760%_ (##car _%$%e191668191756%_)))
                      (if (gx#stx-pair? _%$%tl191670191763%_)
                          (let ((_%$%e191671191766%_
                                 (gx#syntax-e _%$%tl191670191763%_)))
                            (let ((_%$%tl191673191773%_
                                   (##cdr _%$%e191671191766%_))
                                  (_%$%hd191672191770%_
                                   (##car _%$%e191671191766%_)))
                              (if (gx#stx-pair? _%$%tl191673191773%_)
                                  (let ((_%$%e191674191776%_
                                         (gx#syntax-e _%$%tl191673191773%_)))
                                    (let ((_%$%tl191676191783%_
                                           (##cdr _%$%e191674191776%_))
                                          (_%$%hd191675191780%_
                                           (##car _%$%e191674191776%_)))
                                      (if (gx#stx-null? _%$%tl191676191783%_)
                                          (_%__match202628202629%_
                                           _%$%e191668191756%_
                                           _%$%hd191669191760%_
                                           _%$%tl191670191763%_
                                           _%$%e191671191766%_
                                           _%$%hd191672191770%_
                                           _%$%tl191673191773%_
                                           _%$%e191674191776%_
                                           _%$%hd191675191780%_
                                           _%$%tl191676191783%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g191664191693%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g191664191693%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g191664191693%_)))))
                  (let () (declare (not safe)) (_%$%g191664191693%_))))))))
    (define |[:0:]#fxflag-unset?|
      (lambda (_%$stx191811%_)
        (let* ((_%__stx202651202653%_ _%$stx191811%_)
               (_%$%g191816191845%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202651202653%_))))
          (let ((_%__kont202654202655%_
                 (lambda (_%$%g191818191937%_ _%$%g191819191939%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g191819191939%_
                                           (cons _%$%g191818191937%_ '())))
                               (cons '0 '())))))
                (_%__kont202656202657%_
                 (lambda (_%$%g191829191882%_ _%$%g191830191884%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g191829191882%_
                                     (cons _%$%g191829191882%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g191830191884%_
                                                             (cons _%$%g191829191882%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons '0 '())))
                                     '()))))))
            (let ((_%__match202678202679%_
                   (lambda (_%$%e191820191907%_
                            _%$%hd191821191911%_
                            _%$%tl191822191914%_
                            _%$%e191823191917%_
                            _%$%hd191824191921%_
                            _%$%tl191825191924%_
                            _%$%e191826191927%_
                            _%$%hd191827191931%_
                            _%$%tl191828191934%_)
                     (let ((_%$%g191818191937%_ _%$%hd191827191931%_)
                           (_%$%g191819191939%_ _%$%hd191824191921%_))
                       (if (or (gx#identifier? _%$%g191818191937%_)
                               (gx#stx-fixnum? _%$%g191818191937%_))
                           (_%__kont202654202655%_
                            _%$%g191818191937%_
                            _%$%g191819191939%_)
                           (_%__kont202656202657%_
                            _%$%hd191827191931%_
                            _%$%hd191824191921%_))))))
              (if (gx#stx-pair? _%__stx202651202653%_)
                  (let ((_%$%e191820191907%_
                         (gx#syntax-e _%__stx202651202653%_)))
                    (let ((_%$%tl191822191914%_ (##cdr _%$%e191820191907%_))
                          (_%$%hd191821191911%_ (##car _%$%e191820191907%_)))
                      (if (gx#stx-pair? _%$%tl191822191914%_)
                          (let ((_%$%e191823191917%_
                                 (gx#syntax-e _%$%tl191822191914%_)))
                            (let ((_%$%tl191825191924%_
                                   (##cdr _%$%e191823191917%_))
                                  (_%$%hd191824191921%_
                                   (##car _%$%e191823191917%_)))
                              (if (gx#stx-pair? _%$%tl191825191924%_)
                                  (let ((_%$%e191826191927%_
                                         (gx#syntax-e _%$%tl191825191924%_)))
                                    (let ((_%$%tl191828191934%_
                                           (##cdr _%$%e191826191927%_))
                                          (_%$%hd191827191931%_
                                           (##car _%$%e191826191927%_)))
                                      (if (gx#stx-null? _%$%tl191828191934%_)
                                          (_%__match202678202679%_
                                           _%$%e191820191907%_
                                           _%$%hd191821191911%_
                                           _%$%tl191822191914%_
                                           _%$%e191823191917%_
                                           _%$%hd191824191921%_
                                           _%$%tl191825191924%_
                                           _%$%e191826191927%_
                                           _%$%hd191827191931%_
                                           _%$%tl191828191934%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g191816191845%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g191816191845%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g191816191845%_)))))
                  (let () (declare (not safe)) (_%$%g191816191845%_))))))))
    (define |[:0:]#@type-opaque?|
      (let ((__tmp203009 (gx#datum->syntax '#f 'type-opaque?))
            (__tmp203008 (gx#datum->syntax '#f '__type-opaque?))
            (__tmp203007
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203009
         __tmp203008
         __tmp203007)))
    (define |[:0:]#@class-type-opaque?|
      (let ((__tmp203012 (gx#datum->syntax '#f 'class-type-opaque?))
            (__tmp203011 (gx#datum->syntax '#f '__class-type-opaque?))
            (__tmp203010
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203012
         __tmp203011
         __tmp203010)))
    (define |[:0:]#@type-extensible?|
      (let ((__tmp203015 (gx#datum->syntax '#f 'type-extensible?))
            (__tmp203014 (gx#datum->syntax '#f '__type-extensible?))
            (__tmp203013
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203015
         __tmp203014
         __tmp203013)))
    (define |[:0:]#@class-type-final?|
      (let ((__tmp203018 (gx#datum->syntax '#f 'class-type-final?))
            (__tmp203017 (gx#datum->syntax '#f '__class-type-final?))
            (__tmp203016
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203018
         __tmp203017
         __tmp203016)))
    (define |[:0:]#@class-type-abstract?|
      (let ((__tmp203024 (gx#datum->syntax '#f 'class-type-abstract?))
            (__tmp203023 (cons (gx#datum->syntax '#f 'klass) '()))
            (__tmp203019
             (cons (cons (gx#datum->syntax
                          |[1]#_g203021_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g203022_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'klass)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':class)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'fxflag-unset?)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##type-flags)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (gx#datum->syntax '#f 'type-flag-concrete) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (gx#datum->syntax '#f ':boolean)
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp203024
         __tmp203023
         __tmp203019)))
    (define |[:0:]#@class-type-struct?|
      (let ((__tmp203027 (gx#datum->syntax '#f 'class-type-struct?))
            (__tmp203026 (gx#datum->syntax '#f '__class-type-struct?))
            (__tmp203025
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203027
         __tmp203026
         __tmp203025)))
    (define |[:0:]#@class-type-sealed?|
      (let ((__tmp203030 (gx#datum->syntax '#f 'class-type-sealed?))
            (__tmp203029 (gx#datum->syntax '#f '__class-type-sealed?))
            (__tmp203028
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203030
         __tmp203029
         __tmp203028)))
    (define |[:0:]#@class-type-metaclass?|
      (let ((__tmp203033 (gx#datum->syntax '#f 'class-type-metaclass?))
            (__tmp203032 (gx#datum->syntax '#f '__class-type-metaclass?))
            (__tmp203031
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203033
         __tmp203032
         __tmp203031)))
    (define |[:0:]#@class-type-system?|
      (let ((__tmp203036 (gx#datum->syntax '#f 'class-type-system?))
            (__tmp203035 (gx#datum->syntax '#f '__class-type-system?))
            (__tmp203034
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203036
         __tmp203035
         __tmp203034)))
    (define |[:0:]#@class-type-acyclic?|
      (let ((__tmp203039 (gx#datum->syntax '#f 'class-type-acyclic?))
            (__tmp203038 (gx#datum->syntax '#f '__class-type-acyclic?))
            (__tmp203037
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203039
         __tmp203038
         __tmp203037)))
    (define |[:0:]#defrefset|
      (lambda (_%stx191962%_)
        (let* ((_%$%g191965191986%_
                (lambda (_%$%g191966191982%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g191966191982%_)))
               (_%$%g191964192214%_
                (lambda (_%$%g191966191990%_)
                  (if (gx#stx-pair? _%$%g191966191990%_)
                      (let ((_%$%e191969191993%_
                             (gx#syntax-e _%$%g191966191990%_)))
                        (let ((_%$%hd191970191997%_
                               (##car _%$%e191969191993%_))
                              (_%$%tl191971192000%_
                               (##cdr _%$%e191969191993%_)))
                          (if (gx#stx-pair? _%$%tl191971192000%_)
                              (let ((_%$%e191972192003%_
                                     (gx#syntax-e _%$%tl191971192000%_)))
                                (let ((_%$%hd191973192007%_
                                       (##car _%$%e191972192003%_))
                                      (_%$%tl191974192010%_
                                       (##cdr _%$%e191972192003%_)))
                                  (if (gx#stx-pair? _%$%hd191973192007%_)
                                      (let ((_%$%e191975192013%_
                                             (gx#syntax-e
                                              _%$%hd191973192007%_)))
                                        (let ((_%$%hd191976192017%_
                                               (##car _%$%e191975192013%_))
                                              (_%$%tl191977192020%_
                                               (##cdr _%$%e191975192013%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl191977192020%_)
                                              (let ((_%$%e191978192023%_
                                                     (gx#syntax-e
                                                      _%$%tl191977192020%_)))
                                                (let ((_%$%hd191979192027%_
                                                       (##car _%$%e191978192023%_))
                                                      (_%$%tl191980192030%_
                                                       (##cdr _%$%e191978192023%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl191980192030%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl191974192010%_)
                                                          (let* ((_%$%g192053192061%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g192054192057%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g192054192057%_)))
                         (_%$%g192052192210%_
                          (lambda (_%$%g192054192065%_)
                            (let* ((_%$%g192080192088%_
                                    (lambda (_%$%g192081192084%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g192081192084%_)))
                                   (_%$%g192079192206%_
                                    (lambda (_%$%g192081192092%_)
                                      (let* ((_%$%g192108192116%_
                                              (lambda (_%$%g192109192112%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g192109192112%_)))
                                             (_%$%g192107192202%_
                                              (lambda (_%$%g192109192120%_)
                                                (let* ((_%$%g192136192144%_
                                                        (lambda (_%$%g192137192140%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g192137192140%_)))
                                                       (_%$%g192135192198%_
                                                        (lambda (_%$%g192137192148%_)
                                                          (let* ((_%$%g192164192172%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g192165192168%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g192165192168%_)))
                         (_%$%g192163192194%_
                          (lambda (_%$%g192165192176%_)
                            (cons (gx#datum->syntax '#f 'begin)
                                  (cons (cons (gx#datum->syntax '#f 'def)
                                              (cons _%$%g192081192092%_
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'begin-annotation)
                        (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                    (cons _%$%g192054192065%_
                                          (cons _%$%hd191976192017%_
                                                (cons '#t '()))))
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##structure-ref)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons _%$%hd191979192027%_
                                (cons (gx#datum->syntax '#f 'class::t)
                                      (cons (cons (gx#datum->syntax '#f 'quote)
                                                  (cons _%$%hd191976192017%_
                                                        '()))
                                            '())))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax '#f 'def)
                                                    (cons _%$%g192109192120%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'begin-annotation)
                              (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                          (cons _%$%g192054192065%_
                                                (cons _%$%hd191976192017%_
                                                      (cons '#f '()))))
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'klass)
                                                            '())
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '##unchecked-structure-ref)
                          (cons (gx#datum->syntax '#f 'klass)
                                (cons _%$%hd191979192027%_
                                      (cons (gx#datum->syntax '#f 'class::t)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd191976192017%_
                                                              '()))
                                                  '())))))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'def)
                                                          (cons _%$%g192137192148%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'begin-annotation)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '@mop.mutator)
                                                (cons _%$%g192054192065%_
                                                      (cons _%$%hd191976192017%_
                                                            (cons '#t '()))))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons (gx#datum->syntax '#f 'val) '()))
                    (cons (cons (gx#datum->syntax '#f '##structure-set!)
                                (cons (gx#datum->syntax '#f 'klass)
                                      (cons (gx#datum->syntax '#f 'val)
                                            (cons _%$%hd191979192027%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'class::t)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%hd191976192017%_ '()))
                      '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'def)
                        (cons _%$%g192165192176%_
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'begin-annotation)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@mop.mutator)
                                                      (cons _%$%g192054192065%_
                                                            (cons _%$%hd191976192017%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#f '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'lambda)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'klass)
                                (cons (gx#datum->syntax '#f 'val) '()))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       '##unchecked-structure-set!)
                                      (cons (gx#datum->syntax '#f 'klass)
                                            (cons (gx#datum->syntax '#f 'val)
                                                  (cons _%$%hd191979192027%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'class::t)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd191976192017%_ '()))
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (__tmp203040
                          (gx#stx-identifier
                           _%$%hd191976192017%_
                           '"&"
                           _%$%g192137192148%_)))
                    (declare (not safe))
                    (_%$%g192163192194%_ __tmp203040))))
               (__tmp203041
                (gx#stx-identifier
                 _%$%hd191976192017%_
                 _%$%g192081192092%_
                 '"-set!")))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g192135192198%_
                                                   __tmp203041))))
                                             (__tmp203042
                                              (gx#stx-identifier
                                               _%$%hd191976192017%_
                                               '"&"
                                               _%$%g192081192092%_)))
                                        (declare (not safe))
                                        (_%$%g192107192202%_ __tmp203042))))
                                   (__tmp203043
                                    (gx#stx-identifier
                                     _%$%hd191976192017%_
                                     '"class-type-"
                                     _%$%hd191976192017%_)))
                              (declare (not safe))
                              (_%$%g192079192206%_ __tmp203043))))
                         (__tmp203044 (gx#core-quote-syntax 'class::t)))
                    (declare (not safe))
                    (_%$%g192052192210%_ __tmp203044))
                  (let ()
                    (declare (not safe))
                    (_%$%g191965191986%_ _%$%g191966191990%_)))
              (let ()
                (declare (not safe))
                (_%$%g191965191986%_ _%$%g191966191990%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g191965191986%_
                                                 _%$%g191966191990%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g191965191986%_
                                         _%$%g191966191990%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g191965191986%_ _%$%g191966191990%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g191965191986%_ _%$%g191966191990%_))))))
          (declare (not safe))
          (_%$%g191964192214%_ _%stx191962%_))))
    (define |[:0:]#defrefset*|
      (lambda (_%$stx192218%_)
        (let* ((_%$%g192222192251%_
                (lambda (_%$%g192223192247%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192223192247%_)))
               (_%$%g192221192347%_
                (lambda (_%$%g192223192255%_)
                  (if (gx#stx-pair? _%$%g192223192255%_)
                      (let ((_%$%e192226192258%_
                             (gx#syntax-e _%$%g192223192255%_)))
                        (let ((_%$%hd192227192262%_
                               (##car _%$%e192226192258%_))
                              (_%$%tl192228192265%_
                               (##cdr _%$%e192226192258%_)))
                          (if (gx#stx-pair/null? _%$%tl192228192265%_)
                              (let ((_g203045_
                                     (gx#syntax-split-splice
                                      _%$%tl192228192265%_
                                      '0)))
                                (begin
                                  (let ((_g203046_
                                         (if (##values? _g203045_)
                                             (##values-length _g203045_)
                                             1)))
                                    (if (not (##fx= _g203046_ 2))
                                        (error "Context expects 2 values"
                                               _g203046_)))
                                  (let ((_%$%target192229192268%_
                                         (##values-ref _g203045_ 0))
                                        (_%$%tl192231192271%_
                                         (##values-ref _g203045_ 1)))
                                    (if (gx#stx-null? _%$%tl192231192271%_)
                                        (letrec ((_%$%loop192232192274%_
                                                  (lambda (_%$%hd192230192278%_
                                                           _%$%field192236192281%_
                                                           _%$%slot192237192282%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd192230192278%_)
                                                        (let ((_%$%e192233192284%_
                                                               (gx#syntax-e
                                                                _%$%hd192230192278%_)))
                                                          (let ((_%$%lp-hd192234192288%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e192233192284%_))
                        (_%$%lp-tl192235192291%_ (##cdr _%$%e192233192284%_)))
                    (if (gx#stx-pair? _%$%lp-hd192234192288%_)
                        (let ((_%$%e192240192294%_
                               (gx#syntax-e _%$%lp-hd192234192288%_)))
                          (let ((_%$%hd192241192298%_
                                 (##car _%$%e192240192294%_))
                                (_%$%tl192242192301%_
                                 (##cdr _%$%e192240192294%_)))
                            (if (gx#stx-pair? _%$%tl192242192301%_)
                                (let ((_%$%e192243192304%_
                                       (gx#syntax-e _%$%tl192242192301%_)))
                                  (let ((_%$%hd192244192308%_
                                         (##car _%$%e192243192304%_))
                                        (_%$%tl192245192311%_
                                         (##cdr _%$%e192243192304%_)))
                                    (if (gx#stx-null? _%$%tl192245192311%_)
                                        (let ((__tmp203048
                                               (cons _%$%hd192244192308%_
                                                     _%$%field192236192281%_))
                                              (__tmp203047
                                               (cons _%$%hd192241192298%_
                                                     _%$%slot192237192282%_)))
                                          (declare (not safe))
                                          (_%$%loop192232192274%_
                                           _%$%lp-tl192235192291%_
                                           __tmp203048
                                           __tmp203047))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g192222192251%_
                                           _%$%g192223192255%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g192222192251%_ _%$%g192223192255%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g192222192251%_ _%$%g192223192255%_)))))
                (let ((_%$%field192238192314%_
                       (reverse _%$%field192236192281%_))
                      (_%$%slot192239192316%_
                       (reverse _%$%slot192237192282%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%field192238192314%_
                           _%$%slot192239192316%_)
                          (let ((__tmp203049
                                 (lambda (_%$%g192335192339%_
                                          _%$%g192336192342%_
                                          _%$%g192337192344%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'defrefset)
                                               (cons (cons _%$%g192336192342%_
                                                           (cons _%$%g192335192339%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))
                                         _%$%g192337192344%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp203049
                             '()
                             _%$%field192238192314%_
                             _%$%slot192239192316%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop192232192274%_
                                             _%$%target192229192268%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g192222192251%_
                                           _%$%g192223192255%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192222192251%_ _%$%g192223192255%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192222192251%_ _%$%g192223192255%_))))))
          (declare (not safe))
          (_%$%g192221192347%_ _%$stx192218%_))))
    (define |[:0:]#@class-type-field-list|
      (let ((__tmp203052 (gx#datum->syntax '#f 'class-type-field-list))
            (__tmp203051 (gx#datum->syntax '#f '__class-type-field-list))
            (__tmp203050
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203052
         __tmp203051
         __tmp203050)))
    (define |[:0:]#@class-type-slot-list|
      (let ((__tmp203055 (gx#datum->syntax '#f 'class-type-slot-list))
            (__tmp203054 (gx#datum->syntax '#f '__class-type-slot-list))
            (__tmp203053
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203055
         __tmp203054
         __tmp203053)))
    (define |[:0:]#@class-type-field-count|
      (let ((__tmp203058 (gx#datum->syntax '#f 'class-type-field-count))
            (__tmp203057 (gx#datum->syntax '#f '__class-type-field-count))
            (__tmp203056
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203058
         __tmp203057
         __tmp203056)))
    (define |[:0:]#@class-type-seal!|
      (let ((__tmp203061 (gx#datum->syntax '#f 'class-type-seal!))
            (__tmp203060 (gx#datum->syntax '#f '__class-type-seal!))
            (__tmp203059
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203061
         __tmp203060
         __tmp203059)))
    (define |[:0:]#@class-type-properties-put!|
      (let ((__tmp203064 (gx#datum->syntax '#f 'class-type-properties-put!))
            (__tmp203063 (gx#datum->syntax '#f '__class-type-properties-put!))
            (__tmp203062
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'key)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':keyword)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val) '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203064
         __tmp203063
         __tmp203062)))
    (define |[:0:]#@class-type-printable-slots|
      (let ((__tmp203067 (gx#datum->syntax '#f 'class-type-printable-slots))
            (__tmp203066 (gx#datum->syntax '#f '__class-type-printable-slots))
            (__tmp203065
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203067
         __tmp203066
         __tmp203065)))
    (define |[:0:]#@substruct?|
      (let ((__tmp203070 (gx#datum->syntax '#f 'substruct?))
            (__tmp203069 (gx#datum->syntax '#f '__substruct?))
            (__tmp203068
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-struct)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203070
         __tmp203069
         __tmp203068)))
    (define |[:0:]#@make-class-type|
      (let ((__tmp203073 (gx#datum->syntax '#f 'make-class-type))
            (__tmp203072 (gx#datum->syntax '#f '__make-class-type))
            (__tmp203071
             (cons (cons (gx#datum->syntax '#f 'id)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':symbol) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'direct-supers)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'List)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':class)
                                                             '()))
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'direct-slots)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'List)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':symbol)
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'properties)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'AList)
                           (cons (gx#datum->syntax '#f ':t)
                                 (cons (gx#datum->syntax '#f ':t) '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'constructor)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':~)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '?)
                                 (cons (cons (gx#datum->syntax '#f 'or)
                                             (cons (gx#datum->syntax '#f 'not)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'symbol?)
                                                         '())))
                                       '()))
                           (cons (gx#datum->syntax '#f ':-)
                                 (cons (gx#datum->syntax '#f ':symbol) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203073
         __tmp203072
         __tmp203071)))
    (define |[:0:]#@class-precedence-list|
      (let ((__tmp203076 (gx#datum->syntax '#f 'class-precedence-list))
            (__tmp203075 (gx#datum->syntax '#f '__class-precedence-list))
            (__tmp203074
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203076
         __tmp203075
         __tmp203074)))
    (define |[:0:]#@make-class-predicate|
      (let ((__tmp203079 (gx#datum->syntax '#f 'make-class-predicate))
            (__tmp203078 (gx#datum->syntax '#f '__make-class-predicate))
            (__tmp203077
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203079
         __tmp203078
         __tmp203077)))
    (define |[:0:]#if-class-slot-field|
      (lambda (_%$stx192352%_)
        (let* ((_%$%g192356192390%_
                (lambda (_%$%g192357192386%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192357192386%_)))
               (_%$%g192355192501%_
                (lambda (_%$%g192357192394%_)
                  (if (gx#stx-pair? _%$%g192357192394%_)
                      (let ((_%$%e192364192397%_
                             (gx#syntax-e _%$%g192357192394%_)))
                        (let ((_%$%hd192365192401%_
                               (##car _%$%e192364192397%_))
                              (_%$%tl192366192404%_
                               (##cdr _%$%e192364192397%_)))
                          (if (gx#stx-pair? _%$%tl192366192404%_)
                              (let ((_%$%e192367192407%_
                                     (gx#syntax-e _%$%tl192366192404%_)))
                                (let ((_%$%hd192368192411%_
                                       (##car _%$%e192367192407%_))
                                      (_%$%tl192369192414%_
                                       (##cdr _%$%e192367192407%_)))
                                  (if (gx#stx-pair? _%$%tl192369192414%_)
                                      (let ((_%$%e192370192417%_
                                             (gx#syntax-e
                                              _%$%tl192369192414%_)))
                                        (let ((_%$%hd192371192421%_
                                               (##car _%$%e192370192417%_))
                                              (_%$%tl192372192424%_
                                               (##cdr _%$%e192370192417%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192372192424%_)
                                              (let ((_%$%e192373192427%_
                                                     (gx#syntax-e
                                                      _%$%tl192372192424%_)))
                                                (let ((_%$%hd192374192431%_
                                                       (##car _%$%e192373192427%_))
                                                      (_%$%tl192375192434%_
                                                       (##cdr _%$%e192373192427%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl192375192434%_)
                                                      (let ((_%$%e192376192437%_
                                                             (gx#syntax-e
                                                              _%$%tl192375192434%_)))
                                                        (let ((_%$%hd192377192441%_
                                                               (##car _%$%e192376192437%_))
                                                              (_%$%tl192378192444%_
                                                               (##cdr _%$%e192376192437%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl192378192444%_)
                                                              (let ((_%$%e192379192447%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl192378192444%_)))
                        (let ((_%$%hd192380192451%_
                               (##car _%$%e192379192447%_))
                              (_%$%tl192381192454%_
                               (##cdr _%$%e192379192447%_)))
                          (if (gx#stx-pair? _%$%tl192381192454%_)
                              (let ((_%$%e192382192457%_
                                     (gx#syntax-e _%$%tl192381192454%_)))
                                (let ((_%$%hd192383192461%_
                                       (##car _%$%e192382192457%_))
                                      (_%$%tl192384192464%_
                                       (##cdr _%$%e192382192457%_)))
                                  (if (gx#stx-null? _%$%tl192384192464%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'field)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'symbolic-table-ref)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         '&class-type-slot-table)
                                        (cons _%$%hd192368192411%_ '()))
                                  (cons _%$%hd192371192421%_ (cons '#f '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'not)
                                        (cons (gx#datum->syntax '#f 'field)
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'abort!)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'error)
                                                          (cons '"unknown slot"
                                                                (cons 'class:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd192368192411%_
                                    (cons 'slot:
                                          (cons _%$%hd192371192421%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '()))
                            (cons (cons (cons (gx#datum->syntax
                                               '#f
                                               'class-type-final?)
                                              (cons _%$%hd192368192411%_ '()))
                                        (cons (cons _%$%hd192374192431%_
                                                    (cons _%$%hd192368192411%_
                                                          (cons _%$%hd192371192421%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'field)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-type-struct?)
                                                    (cons _%$%hd192368192411%_
                                                          '()))
                                              (cons (cons _%$%hd192377192441%_
                                                          (cons _%$%hd192368192411%_
                                                                (cons _%$%hd192371192421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'field) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'strukt)
                              (cons (cons (gx#datum->syntax '#f 'base-struct/1)
                                          (cons _%$%hd192368192411%_ '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'and)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'class-type?)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'strukt)
                                                      '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##fx<)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'field)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '##vector-length)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&class-type-slot-vector)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'strukt)
                                                  '()))
                                      '()))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd192380192451%_
                                                                (cons _%$%hd192368192411%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd192371192421%_
                                    (cons (gx#datum->syntax '#f 'field) '()))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons _%$%hd192383192461%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd192368192411%_
                                    (cons _%$%hd192371192421%_
                                          (cons (gx#datum->syntax '#f 'field)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192356192390%_
                                         _%$%g192357192394%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192356192390%_ _%$%g192357192394%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192356192390%_ _%$%g192357192394%_)))))
              (let ()
                (declare (not safe))
                (_%$%g192356192390%_ _%$%g192357192394%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192356192390%_
                                                 _%$%g192357192394%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192356192390%_
                                         _%$%g192357192394%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192356192390%_ _%$%g192357192394%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192356192390%_ _%$%g192357192394%_))))))
          (declare (not safe))
          (_%$%g192355192501%_ _%$stx192352%_))))
    (define |[:0:]#@make-class-slot-accessor|
      (let ((__tmp203082 (gx#datum->syntax '#f 'make-class-slot-accessor))
            (__tmp203081 (gx#datum->syntax '#f '__make-class-slot-accessor))
            (__tmp203080
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203082
         __tmp203081
         __tmp203080)))
    (define |[:0:]#@make-class-slot-mutator|
      (let ((__tmp203085 (gx#datum->syntax '#f 'make-class-slot-mutator))
            (__tmp203084 (gx#datum->syntax '#f '__make-class-slot-mutator))
            (__tmp203083
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203085
         __tmp203084
         __tmp203083)))
    (define |[:0:]#@make-class-slot-unchecked-accessor|
      (let ((__tmp203088
             (gx#datum->syntax '#f 'make-class-slot-unchecked-accessor))
            (__tmp203087
             (gx#datum->syntax '#f '__make-class-slot-unchecked-accessor))
            (__tmp203086
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203088
         __tmp203087
         __tmp203086)))
    (define |[:0:]#@make-class-slot-unchecked-mutator|
      (let ((__tmp203091
             (gx#datum->syntax '#f 'make-class-slot-unchecked-mutator))
            (__tmp203090
             (gx#datum->syntax '#f '__make-class-slot-unchecked-mutator))
            (__tmp203089
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203091
         __tmp203090
         __tmp203089)))
    (define |[:0:]#@class-slot-offset|
      (let ((__tmp203094 (gx#datum->syntax '#f 'class-slot-offset))
            (__tmp203093 (gx#datum->syntax '#f '__class-slot-offset))
            (__tmp203092
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbolic)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203094
         __tmp203093
         __tmp203092)))
    (define |[:0:]#__checked-class-slot-offset|
      (lambda (_%$stx192505%_)
        (let* ((_%$%g192509192531%_
                (lambda (_%$%g192510192527%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192510192527%_)))
               (_%$%g192508192600%_
                (lambda (_%$%g192510192535%_)
                  (if (gx#stx-pair? _%$%g192510192535%_)
                      (let ((_%$%e192514192538%_
                             (gx#syntax-e _%$%g192510192535%_)))
                        (let ((_%$%hd192515192542%_
                               (##car _%$%e192514192538%_))
                              (_%$%tl192516192545%_
                               (##cdr _%$%e192514192538%_)))
                          (if (gx#stx-pair? _%$%tl192516192545%_)
                              (let ((_%$%e192517192548%_
                                     (gx#syntax-e _%$%tl192516192545%_)))
                                (let ((_%$%hd192518192552%_
                                       (##car _%$%e192517192548%_))
                                      (_%$%tl192519192555%_
                                       (##cdr _%$%e192517192548%_)))
                                  (if (gx#stx-pair? _%$%tl192519192555%_)
                                      (let ((_%$%e192520192558%_
                                             (gx#syntax-e
                                              _%$%tl192519192555%_)))
                                        (let ((_%$%hd192521192562%_
                                               (##car _%$%e192520192558%_))
                                              (_%$%tl192522192565%_
                                               (##cdr _%$%e192520192558%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192522192565%_)
                                              (let ((_%$%e192523192568%_
                                                     (gx#syntax-e
                                                      _%$%tl192522192565%_)))
                                                (let ((_%$%hd192524192572%_
                                                       (##car _%$%e192523192568%_))
                                                      (_%$%tl192525192575%_
                                                       (##cdr _%$%e192523192568%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl192525192575%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'actual)
                                (cons (cons (gx#datum->syntax '#f 'and)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##structure?)
                                                        (cons _%$%hd192521192562%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##structure-type)
                                                              (cons _%$%hd192521192562%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'and)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'class-type?)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'actual)
                            '()))
                (cons (cons (gx#datum->syntax '#f 'subclass?)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd192518192552%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'or)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'class-slot-offset)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd192524192572%_ '())))
                      (cons (cons (gx#datum->syntax '#f '__slot-error)
                                  (cons _%$%hd192521192562%_
                                        (cons _%$%hd192524192572%_ '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'not-an-instance)
                                                              (cons _%$%hd192521192562%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd192518192552%_ '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g192509192531%_ _%$%g192510192535%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192509192531%_
                                                 _%$%g192510192535%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192509192531%_
                                         _%$%g192510192535%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192509192531%_ _%$%g192510192535%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192509192531%_ _%$%g192510192535%_))))))
          (declare (not safe))
          (_%$%g192508192600%_ _%$stx192505%_))))
    (define |[:0:]#@class-slot-ref|
      (let ((__tmp203097 (gx#datum->syntax '#f 'class-slot-ref))
            (__tmp203096 (gx#datum->syntax '#f '__class-slot-ref))
            (__tmp203095
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203097
         __tmp203096
         __tmp203095)))
    (define |[:0:]#@class-slot-set!|
      (let ((__tmp203100 (gx#datum->syntax '#f 'class-slot-set!))
            (__tmp203099 (gx#datum->syntax '#f '__class-slot-set!))
            (__tmp203098
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               (cons (gx#datum->syntax '#f 'val) '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203100
         __tmp203099
         __tmp203098)))
    (define |[:0:]#__slot-e|
      (lambda (_%$stx192604%_)
        (let* ((_%$%g192608192634%_
                (lambda (_%$%g192609192630%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192609192630%_)))
               (_%$%g192607192717%_
                (lambda (_%$%g192609192638%_)
                  (if (gx#stx-pair? _%$%g192609192638%_)
                      (let ((_%$%e192614192641%_
                             (gx#syntax-e _%$%g192609192638%_)))
                        (let ((_%$%hd192615192645%_
                               (##car _%$%e192614192641%_))
                              (_%$%tl192616192648%_
                               (##cdr _%$%e192614192641%_)))
                          (if (gx#stx-pair? _%$%tl192616192648%_)
                              (let ((_%$%e192617192651%_
                                     (gx#syntax-e _%$%tl192616192648%_)))
                                (let ((_%$%hd192618192655%_
                                       (##car _%$%e192617192651%_))
                                      (_%$%tl192619192658%_
                                       (##cdr _%$%e192617192651%_)))
                                  (if (gx#stx-pair? _%$%tl192619192658%_)
                                      (let ((_%$%e192620192661%_
                                             (gx#syntax-e
                                              _%$%tl192619192658%_)))
                                        (let ((_%$%hd192621192665%_
                                               (##car _%$%e192620192661%_))
                                              (_%$%tl192622192668%_
                                               (##cdr _%$%e192620192661%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192622192668%_)
                                              (let ((_%$%e192623192671%_
                                                     (gx#syntax-e
                                                      _%$%tl192622192668%_)))
                                                (let ((_%$%hd192624192675%_
                                                       (##car _%$%e192623192671%_))
                                                      (_%$%tl192625192678%_
                                                       (##cdr _%$%e192623192671%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl192625192678%_)
                                                      (let ((_%$%e192626192681%_
                                                             (gx#syntax-e
                                                              _%$%tl192625192678%_)))
                                                        (let ((_%$%hd192627192685%_
                                                               (##car _%$%e192626192681%_))
                                                              (_%$%tl192628192688%_
                                                               (##cdr _%$%e192626192681%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl192628192688%_)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-of)
                                                    (cons _%$%hd192618192655%_
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'cond)
                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'class-slot-offset)
                        (cons (gx#datum->syntax '#f 'klass)
                              (cons _%$%hd192621192665%_ '())))
                  (cons (gx#datum->syntax '#f '=>)
                        (cons _%$%hd192624192675%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'else)
                        (cons (cons _%$%hd192627192685%_
                                    (cons _%$%hd192618192655%_
                                          (cons _%$%hd192621192665%_ '())))
                              '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g192608192634%_ _%$%g192609192638%_)))))
              (let ()
                (declare (not safe))
                (_%$%g192608192634%_ _%$%g192609192638%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192608192634%_
                                                 _%$%g192609192638%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192608192634%_
                                         _%$%g192609192638%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192608192634%_ _%$%g192609192638%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192608192634%_ _%$%g192609192638%_))))))
          (declare (not safe))
          (_%$%g192607192717%_ _%$stx192604%_))))
    (define |[:0:]#@slot-ref|
      (let ((__tmp203103 (gx#datum->syntax '#f 'slot-ref))
            (__tmp203102 (gx#datum->syntax '#f '__slot-ref))
            (__tmp203101
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'E)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':=)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              '__slot-error)
                                                             '())))))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203103
         __tmp203102
         __tmp203101)))
    (define |[:0:]#@slot-set!|
      (let ((__tmp203106 (gx#datum->syntax '#f 'slot-set!))
            (__tmp203105 (gx#datum->syntax '#f '__slot-set!))
            (__tmp203104
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val)
                               (cons (cons (gx#datum->syntax '#f 'E)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':procedure)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':=)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '__slot-error)
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203106
         __tmp203105
         __tmp203104)))
    (define |[:0:]#@subclass?|
      (let ((__tmp203109 (gx#datum->syntax '#f 'subclass?))
            (__tmp203108 (gx#datum->syntax '#f '__subclass?))
            (__tmp203107
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-class)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-class)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203109
         __tmp203108
         __tmp203107)))
    (define |[:0:]#@direct-instance?|
      (let ((__tmp203112 (gx#datum->syntax '#f 'direct-instance?))
            (__tmp203111 (gx#datum->syntax '#f '__direct-instance?))
            (__tmp203110
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203112
         __tmp203111
         __tmp203110)))
    (define |[:0:]#@struct-instance?|
      (let ((__tmp203115 (gx#datum->syntax '#f 'struct-instance?))
            (__tmp203114 (gx#datum->syntax '#f '__struct-instance?))
            (__tmp203113
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203115
         __tmp203114
         __tmp203113)))
    (define |[:0:]#@class-instance?|
      (let ((__tmp203118 (gx#datum->syntax '#f 'class-instance?))
            (__tmp203117 (gx#datum->syntax '#f '__class-instance?))
            (__tmp203116
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203118
         __tmp203117
         __tmp203116)))
    (define |[:0:]#@object-class|
      (let ((__tmp203121 (gx#datum->syntax '#f 'object-class))
            (__tmp203120 (gx#datum->syntax '#f '__object-class))
            (__tmp203119
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203121
         __tmp203120
         __tmp203119)))
    (define |[:0:]#@object-fill!|
      (let ((__tmp203124 (gx#datum->syntax '#f 'object-fill!))
            (__tmp203123 (gx#datum->syntax '#f '__object-fill!))
            (__tmp203122
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (cons (gx#datum->syntax '#f 'fill) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203124
         __tmp203123
         __tmp203122)))
    (define |[:0:]#check-concrete-class!|
      (lambda (_%$stx192721%_)
        (let* ((_%$%g192725192739%_
                (lambda (_%$%g192726192735%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192726192735%_)))
               (_%$%g192724192780%_
                (lambda (_%$%g192726192743%_)
                  (if (gx#stx-pair? _%$%g192726192743%_)
                      (let ((_%$%e192728192746%_
                             (gx#syntax-e _%$%g192726192743%_)))
                        (let ((_%$%hd192729192750%_
                               (##car _%$%e192728192746%_))
                              (_%$%tl192730192753%_
                               (##cdr _%$%e192728192746%_)))
                          (if (gx#stx-pair? _%$%tl192730192753%_)
                              (let ((_%$%e192731192756%_
                                     (gx#syntax-e _%$%tl192730192753%_)))
                                (let ((_%$%hd192732192760%_
                                       (##car _%$%e192731192756%_))
                                      (_%$%tl192733192763%_
                                       (##cdr _%$%e192731192756%_)))
                                  (if (gx#stx-null? _%$%tl192733192763%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'type)
                                                        (cons _%$%hd192732192760%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'when)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'class-type-abstract?)
                                  (cons (gx#datum->syntax '#f 'type) '()))
                            (cons (cons (gx#datum->syntax '#f 'error)
                                        (cons '"cannot instantiate abstract class"
                                              (cons 'class:
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'type)
                                                          '()))))
                                  '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192725192739%_
                                         _%$%g192726192743%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192725192739%_ _%$%g192726192743%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192725192739%_ _%$%g192726192743%_))))))
          (declare (not safe))
          (_%$%g192724192780%_ _%$stx192721%_))))
    (define |[:0:]#@struct-instance-init!|
      (let ((__tmp203127 (gx#datum->syntax '#f 'struct-instance-init!))
            (__tmp203126 (gx#datum->syntax '#f '__struct-instance-init!))
            (__tmp203125
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203127
         __tmp203126
         __tmp203125)))
    (define |[:0:]#@class-instance-init!|
      (let ((__tmp203130 (gx#datum->syntax '#f 'class-instance-init!))
            (__tmp203129 (gx#datum->syntax '#f '__class-instance-init!))
            (__tmp203128
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203130
         __tmp203129
         __tmp203128)))
    (define |[:0:]#@constructor-init!|
      (let ((__tmp203133 (gx#datum->syntax '#f 'constructor-init!))
            (__tmp203132 (gx#datum->syntax '#f '__constructor-init!))
            (__tmp203131
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'kons-id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'obj)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':object)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203133
         __tmp203132
         __tmp203131)))
    (define |[:0:]#@struct-copy|
      (let ((__tmp203136 (gx#datum->syntax '#f 'struct-copy))
            (__tmp203135 (gx#datum->syntax '#f '__struct-copy))
            (__tmp203134
             (cons (cons (gx#datum->syntax '#f 'struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203136
         __tmp203135
         __tmp203134)))
    (define |[:0:]#@struct->list|
      (let ((__tmp203139 (gx#datum->syntax '#f 'struct->list))
            (__tmp203138 (gx#datum->syntax '#f '__struct->list))
            (__tmp203137
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203139
         __tmp203138
         __tmp203137)))
    (define |[:0:]#@class->list|
      (let ((__tmp203142 (gx#datum->syntax '#f 'class->list))
            (__tmp203141 (gx#datum->syntax '#f '__class->list))
            (__tmp203140
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203142
         __tmp203141
         __tmp203140)))
    (define |[:0:]#@call-method|
      (let ((__tmp203145 (gx#datum->syntax '#f 'call-method))
            (__tmp203144 (gx#datum->syntax '#f '__call-method))
            (__tmp203143
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203145
         __tmp203144
         __tmp203143)))
    (define |[:0:]#@method-ref|
      (let ((__tmp203148 (gx#datum->syntax '#f 'method-ref))
            (__tmp203147 (gx#datum->syntax '#f '__method-ref))
            (__tmp203146
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203148
         __tmp203147
         __tmp203146)))
    (define |[:0:]#@bound-method-ref|
      (let ((__tmp203151 (gx#datum->syntax '#f 'bound-method-ref))
            (__tmp203150 (gx#datum->syntax '#f '__bound-method-ref))
            (__tmp203149
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203151
         __tmp203150
         __tmp203149)))
    (define |[:0:]#@checked-bound-method-ref|
      (let ((__tmp203154 (gx#datum->syntax '#f 'checked-bound-method-ref))
            (__tmp203153 (gx#datum->syntax '#f '__checked-bound-method-ref))
            (__tmp203152
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203154
         __tmp203153
         __tmp203152)))
    (define |[:0:]#@find-method|
      (let ((__tmp203157 (gx#datum->syntax '#f 'find-method))
            (__tmp203156 (gx#datum->syntax '#f '__find-method))
            (__tmp203155
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203157
         __tmp203156
         __tmp203155)))
    (define |[:0:]#@__class-initializer|
      (let ((__tmp203163 (gx#datum->syntax '#f '__class-initializer))
            (__tmp203162
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (gx#datum->syntax '#f 'obj) '())))
            (__tmp203158
             (cons (cons (gx#datum->syntax
                          |[1]#_g203160_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g203161_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons '()
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'or)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '&class-type-initializer)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (cons (gx#datum->syntax
                                  '#f
                                  '__resolve-class-initializer)
                                 (cons (gx#datum->syntax '#f 'klass)
                                       (cons (gx#datum->syntax '#f 'obj) '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f ':-)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'Maybe)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':procedure)
                                                             '()))
                                                 '()))
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp203163
         __tmp203162
         __tmp203158)))
    (define |[:0:]#@mixin-find-method|
      (let ((__tmp203166 (gx#datum->syntax '#f 'mixin-find-method))
            (__tmp203165 (gx#datum->syntax '#f '__mixin-find-method))
            (__tmp203164
             (cons (gx#datum->syntax '#f 'mixins)
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203166
         __tmp203165
         __tmp203164)))
    (define |[:0:]#@direct-method-ref|
      (let ((__tmp203169 (gx#datum->syntax '#f 'direct-method-ref))
            (__tmp203168 (gx#datum->syntax '#f '__direct-method-ref))
            (__tmp203167
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203169
         __tmp203168
         __tmp203167)))
    (define |[:0:]#@mixin-method-ref|
      (let ((__tmp203172 (gx#datum->syntax '#f 'mixin-method-ref))
            (__tmp203171 (gx#datum->syntax '#f '__mixin-method-ref))
            (__tmp203170
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203172
         __tmp203171
         __tmp203170)))
    (define |[:0:]#@bind-method!|
      (let ((__tmp203175 (gx#datum->syntax '#f 'bind-method!))
            (__tmp203174 (gx#datum->syntax '#f '__bind-method!))
            (__tmp203173
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'proc)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'rebind?)
                                           (cons '#f '()))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203175
         __tmp203174
         __tmp203173)))
    (define |[:0:]#@specialize-class|
      (let ((__tmp203178 (gx#datum->syntax '#f 'specialize-class))
            (__tmp203177 (gx#datum->syntax '#f '__specialize-class))
            (__tmp203176
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203178
         __tmp203177
         __tmp203176)))
    (define |[:0:]#@seal-class!|
      (let ((__tmp203181 (gx#datum->syntax '#f 'seal-class!))
            (__tmp203180 (gx#datum->syntax '#f '__seal-class!))
            (__tmp203179
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203181
         __tmp203180
         __tmp203179)))
    (define |[:0:]#@next-method|
      (let ((__tmp203184 (gx#datum->syntax '#f 'next-method))
            (__tmp203183 (gx#datum->syntax '#f '__next-method))
            (__tmp203182
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203184
         __tmp203183
         __tmp203182)))
    (define |[:0:]#@call-next-method|
      (let ((__tmp203187 (gx#datum->syntax '#f 'call-next-method))
            (__tmp203186 (gx#datum->syntax '#f '__call-next-method))
            (__tmp203185
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp203187
         __tmp203186
         __tmp203185)))
    (define |[:0:]#@primclass|
      (lambda (_%$stx192784%_)
        (let* ((_%$%g192788192806%_
                (lambda (_%$%g192789192802%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192789192802%_)))
               (_%$%g192787192861%_
                (lambda (_%$%g192789192810%_)
                  (if (gx#stx-pair? _%$%g192789192810%_)
                      (let ((_%$%e192792192813%_
                             (gx#syntax-e _%$%g192789192810%_)))
                        (let ((_%$%hd192793192817%_
                               (##car _%$%e192792192813%_))
                              (_%$%tl192794192820%_
                               (##cdr _%$%e192792192813%_)))
                          (if (gx#stx-pair? _%$%tl192794192820%_)
                              (let ((_%$%e192795192823%_
                                     (gx#syntax-e _%$%tl192794192820%_)))
                                (let ((_%$%hd192796192827%_
                                       (##car _%$%e192795192823%_))
                                      (_%$%tl192797192830%_
                                       (##cdr _%$%e192795192823%_)))
                                  (if (gx#stx-pair? _%$%tl192797192830%_)
                                      (let ((_%$%e192798192833%_
                                             (gx#syntax-e
                                              _%$%tl192797192830%_)))
                                        (let ((_%$%hd192799192837%_
                                               (##car _%$%e192798192833%_))
                                              (_%$%tl192800192840%_
                                               (##cdr _%$%e192798192833%_)))
                                          (if (gx#stx-null?
                                               _%$%tl192800192840%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__primitive-class)
                                    (cons _%$%hd192796192827%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd192799192837%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__primitive-class)
                          (cons _%$%hd192796192827%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192788192806%_
                                                 _%$%g192789192810%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192788192806%_
                                         _%$%g192789192810%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192788192806%_ _%$%g192789192810%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192788192806%_ _%$%g192789192810%_))))))
          (declare (not safe))
          (_%$%g192787192861%_ _%$stx192784%_))))
    (define |[:0:]#@boxvalues|
      (lambda (_%$stx192865%_)
        (let* ((_%$%g192869192891%_
                (lambda (_%$%g192870192887%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192870192887%_)))
               (_%$%g192868192960%_
                (lambda (_%$%g192870192895%_)
                  (if (gx#stx-pair? _%$%g192870192895%_)
                      (let ((_%$%e192874192898%_
                             (gx#syntax-e _%$%g192870192895%_)))
                        (let ((_%$%hd192875192902%_
                               (##car _%$%e192874192898%_))
                              (_%$%tl192876192905%_
                               (##cdr _%$%e192874192898%_)))
                          (if (gx#stx-pair? _%$%tl192876192905%_)
                              (let ((_%$%e192877192908%_
                                     (gx#syntax-e _%$%tl192876192905%_)))
                                (let ((_%$%hd192878192912%_
                                       (##car _%$%e192877192908%_))
                                      (_%$%tl192879192915%_
                                       (##cdr _%$%e192877192908%_)))
                                  (if (gx#stx-pair? _%$%tl192879192915%_)
                                      (let ((_%$%e192880192918%_
                                             (gx#syntax-e
                                              _%$%tl192879192915%_)))
                                        (let ((_%$%hd192881192922%_
                                               (##car _%$%e192880192918%_))
                                              (_%$%tl192882192925%_
                                               (##cdr _%$%e192880192918%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192882192925%_)
                                              (let ((_%$%e192883192928%_
                                                     (gx#syntax-e
                                                      _%$%tl192882192925%_)))
                                                (let ((_%$%hd192884192932%_
                                                       (##car _%$%e192883192928%_))
                                                      (_%$%tl192885192935%_
                                                       (##cdr _%$%e192883192928%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl192885192935%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fx=)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '##values-length)
                                            (cons _%$%hd192878192912%_ '()))
                                      (cons '1 '())))
                          (cons (cons (gx#datum->syntax '#f 'cond)
                                      (cons (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##vector-ref)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '__boxvalues-class)
                                                              (cons '0 '())))
                                                  '())
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'else)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons _%$%hd192881192922%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##vector-set!)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '__boxvalues-class)
                                                    (cons '0
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'klass)
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (gx#datum->syntax '#f 'klass)
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'cond)
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##vector-ref)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__boxvalues-class)
                            (cons '1 '())))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'else)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'let)
                                  (cons (cons (gx#datum->syntax '#f 'klass)
                                              (cons _%$%hd192884192932%_ '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-set!)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           '__boxvalues-class)
                                                          (cons '1
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'klass)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'klass)
                                                    '()))))
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              (let ()
                (declare (not safe))
                (_%$%g192869192891%_ _%$%g192870192895%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192869192891%_
                                                 _%$%g192870192895%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192869192891%_
                                         _%$%g192870192895%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192869192891%_ _%$%g192870192895%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192869192891%_ _%$%g192870192895%_))))))
          (declare (not safe))
          (_%$%g192868192960%_ _%$stx192865%_))))
    (define |[:0:]#@subclass|
      (lambda (_%$stx192964%_)
        (let* ((_%$%g192968192986%_
                (lambda (_%$%g192969192982%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192969192982%_)))
               (_%$%g192967193041%_
                (lambda (_%$%g192969192990%_)
                  (if (gx#stx-pair? _%$%g192969192990%_)
                      (let ((_%$%e192972192993%_
                             (gx#syntax-e _%$%g192969192990%_)))
                        (let ((_%$%hd192973192997%_
                               (##car _%$%e192972192993%_))
                              (_%$%tl192974193000%_
                               (##cdr _%$%e192972192993%_)))
                          (if (gx#stx-pair? _%$%tl192974193000%_)
                              (let ((_%$%e192975193003%_
                                     (gx#syntax-e _%$%tl192974193000%_)))
                                (let ((_%$%hd192976193007%_
                                       (##car _%$%e192975193003%_))
                                      (_%$%tl192977193010%_
                                       (##cdr _%$%e192975193003%_)))
                                  (if (gx#stx-pair? _%$%tl192977193010%_)
                                      (let ((_%$%e192978193013%_
                                             (gx#syntax-e
                                              _%$%tl192977193010%_)))
                                        (let ((_%$%hd192979193017%_
                                               (##car _%$%e192978193013%_))
                                              (_%$%tl192980193020%_
                                               (##cdr _%$%e192978193013%_)))
                                          (if (gx#stx-null?
                                               _%$%tl192980193020%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__subtype-class)
                                    (cons _%$%hd192976193007%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd192979193017%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__subtype-class)
                          (cons _%$%hd192976193007%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192968192986%_
                                                 _%$%g192969192990%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192968192986%_
                                         _%$%g192969192990%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192968192986%_ _%$%g192969192990%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192968192986%_ _%$%g192969192990%_))))))
          (declare (not safe))
          (_%$%g192967193041%_ _%$stx192964%_))))
    (define |[:0:]#@special|
      (lambda (_%$stx193045%_)
        (let* ((_%$%g193049193071%_
                (lambda (_%$%g193050193067%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g193050193067%_)))
               (_%$%g193048193140%_
                (lambda (_%$%g193050193075%_)
                  (if (gx#stx-pair? _%$%g193050193075%_)
                      (let ((_%$%e193054193078%_
                             (gx#syntax-e _%$%g193050193075%_)))
                        (let ((_%$%hd193055193082%_
                               (##car _%$%e193054193078%_))
                              (_%$%tl193056193085%_
                               (##cdr _%$%e193054193078%_)))
                          (if (gx#stx-pair? _%$%tl193056193085%_)
                              (let ((_%$%e193057193088%_
                                     (gx#syntax-e _%$%tl193056193085%_)))
                                (let ((_%$%hd193058193092%_
                                       (##car _%$%e193057193088%_))
                                      (_%$%tl193059193095%_
                                       (##cdr _%$%e193057193088%_)))
                                  (if (gx#stx-pair? _%$%tl193059193095%_)
                                      (let ((_%$%e193060193098%_
                                             (gx#syntax-e
                                              _%$%tl193059193095%_)))
                                        (let ((_%$%hd193061193102%_
                                               (##car _%$%e193060193098%_))
                                              (_%$%tl193062193105%_
                                               (##cdr _%$%e193060193098%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl193062193105%_)
                                              (let ((_%$%e193063193108%_
                                                     (gx#syntax-e
                                                      _%$%tl193062193105%_)))
                                                (let ((_%$%hd193064193112%_
                                                       (##car _%$%e193063193108%_))
                                                      (_%$%tl193065193115%_
                                                       (##cdr _%$%e193063193108%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl193065193115%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'x)
                                (cons (cons (gx#datum->syntax '#f '##type-cast)
                                            (cons _%$%hd193058193092%_
                                                  (cons '0 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'fx>)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'x)
                                                        (cons '0 '())))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'cond)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__char-class)
                            '())
                      (cons (cons (gx#datum->syntax '#f 'else)
                                  (cons (cons (gx#datum->syntax '#f 'let)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'klass)
                                                          (cons _%$%hd193061193102%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'set!)
                        (cons (gx#datum->syntax '#f '__char-class)
                              (cons (gx#datum->syntax '#f 'klass) '())))
                  (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '()))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   't)
                                  (cons (cons (gx#datum->syntax '#f 'fx-)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'cond)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##vector-ref)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '__special-class)
                        (cons (gx#datum->syntax '#f 't) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'let)
                              (cons (cons (gx#datum->syntax '#f 'klass)
                                          (cons _%$%hd193064193112%_ '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '##vector-set!)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '__special-class)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             't)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (gx#datum->syntax '#f 'klass)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g193049193071%_ _%$%g193050193075%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g193049193071%_
                                                 _%$%g193050193075%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g193049193071%_
                                         _%$%g193050193075%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g193049193071%_ _%$%g193050193075%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g193049193071%_ _%$%g193050193075%_))))))
          (declare (not safe))
          (_%$%g193048193140%_ _%$stx193045%_))))
    (define |[:0:]#defsubtype|
      (lambda (_%$stx193144%_)
        (let* ((_%$%g193148193177%_
                (lambda (_%$%g193149193173%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g193149193173%_)))
               (_%$%g193147193273%_
                (lambda (_%$%g193149193181%_)
                  (if (gx#stx-pair? _%$%g193149193181%_)
                      (let ((_%$%e193152193184%_
                             (gx#syntax-e _%$%g193149193181%_)))
                        (let ((_%$%hd193153193188%_
                               (##car _%$%e193152193184%_))
                              (_%$%tl193154193191%_
                               (##cdr _%$%e193152193184%_)))
                          (if (gx#stx-pair/null? _%$%tl193154193191%_)
                              (let ((_g203188_
                                     (gx#syntax-split-splice
                                      _%$%tl193154193191%_
                                      '0)))
                                (begin
                                  (let ((_g203189_
                                         (if (##values? _g203188_)
                                             (##values-length _g203188_)
                                             1)))
                                    (if (not (##fx= _g203189_ 2))
                                        (error "Context expects 2 values"
                                               _g203189_)))
                                  (let ((_%$%target193155193194%_
                                         (##values-ref _g203188_ 0))
                                        (_%$%tl193157193197%_
                                         (##values-ref _g203188_ 1)))
                                    (if (gx#stx-null? _%$%tl193157193197%_)
                                        (letrec ((_%$%loop193158193200%_
                                                  (lambda (_%$%hd193156193204%_
                                                           _%$%name193162193207%_
                                                           _%$%t193163193208%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd193156193204%_)
                                                        (let ((_%$%e193159193210%_
                                                               (gx#syntax-e
                                                                _%$%hd193156193204%_)))
                                                          (let ((_%$%lp-hd193160193214%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e193159193210%_))
                        (_%$%lp-tl193161193217%_ (##cdr _%$%e193159193210%_)))
                    (if (gx#stx-pair? _%$%lp-hd193160193214%_)
                        (let ((_%$%e193166193220%_
                               (gx#syntax-e _%$%lp-hd193160193214%_)))
                          (let ((_%$%hd193167193224%_
                                 (##car _%$%e193166193220%_))
                                (_%$%tl193168193227%_
                                 (##cdr _%$%e193166193220%_)))
                            (if (gx#stx-pair? _%$%tl193168193227%_)
                                (let ((_%$%e193169193230%_
                                       (gx#syntax-e _%$%tl193168193227%_)))
                                  (let ((_%$%hd193170193234%_
                                         (##car _%$%e193169193230%_))
                                        (_%$%tl193171193237%_
                                         (##cdr _%$%e193169193230%_)))
                                    (if (gx#stx-null? _%$%tl193171193237%_)
                                        (let ((__tmp203191
                                               (cons _%$%hd193170193234%_
                                                     _%$%name193162193207%_))
                                              (__tmp203190
                                               (cons _%$%hd193167193224%_
                                                     _%$%t193163193208%_)))
                                          (declare (not safe))
                                          (_%$%loop193158193200%_
                                           _%$%lp-tl193161193217%_
                                           __tmp203191
                                           __tmp203190))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g193148193177%_
                                           _%$%g193149193181%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g193148193177%_ _%$%g193149193181%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g193148193177%_ _%$%g193149193181%_)))))
                (let ((_%$%name193164193240%_ (reverse _%$%name193162193207%_))
                      (_%$%t193165193242%_ (reverse _%$%t193163193208%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%name193164193240%_
                           _%$%t193165193242%_)
                          (let ((__tmp203192
                                 (lambda (_%$%g193261193265%_
                                          _%$%g193262193268%_
                                          _%$%g193263193270%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'vector-set!)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      '__subtype-id)
                                                     (cons _%$%g193262193268%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%g193261193265%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g193263193270%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp203192
                             '()
                             _%$%name193164193240%_
                             _%$%t193165193242%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop193158193200%_
                                             _%$%target193155193194%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g193148193177%_
                                           _%$%g193149193181%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g193148193177%_ _%$%g193149193181%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g193148193177%_ _%$%g193149193181%_))))))
          (declare (not safe))
          (_%$%g193147193273%_ _%$stx193144%_))))
    (define |[:0:]#defsystem-class|
      (lambda (_%$stx193278%_)
        (let* ((_%__stx202726202728%_ _%$stx193278%_)
               (_%$%g193283193342%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202726202728%_))))
          (let ((_%__kont202729202730%_
                 (lambda (_%$%g193285193536%_
                          _%$%g193286193538%_
                          _%$%g193287193539%_
                          _%$%g193288193540%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g193288193540%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g193287193539%_
                                                             (cons (let ((__tmp203193
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g193564193569%_
                                           _%$%g193565193572%_)
                                    (cons _%$%g193564193569%_
                                          _%$%g193565193572%_))))
                             (declare (not safe))
                             (foldr__0 __tmp203193 '() _%$%g193286193538%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__make-system-class)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'quote)
                                 (cons _%$%g193287193539%_ '()))
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (let ((__tmp203194
                                              (lambda (_%$%g193566193575%_
                                                       _%$%g193567193578%_)
                                                (cons _%$%g193566193575%_
                                                      _%$%g193567193578%_))))
                                         (declare (not safe))
                                         (foldr__0
                                          __tmp203194
                                          '()
                                          _%$%g193286193538%_)))
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g193285193536%_ '()))
                                       '()))))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont202733202734%_
                 (lambda (_%$%g193313193417%_
                          _%$%g193314193419%_
                          _%$%g193315193420%_)
                   (cons (gx#datum->syntax '#f 'defsystem-class)
                         (cons _%$%g193315193420%_
                               (cons _%$%g193314193419%_
                                     (cons (let ((__tmp203195
                                                  (lambda (_%$%g193442193445%_
                                                           _%$%g193443193448%_)
                                                    (cons _%$%g193442193445%_
                                                          _%$%g193443193448%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp203195
                                              '()
                                              _%$%g193313193417%_))
                                           (cons '() '()))))))))
            (let* ((_%__match202801202802%_
                    (lambda (_%$%e193316193349%_
                             _%$%hd193317193353%_
                             _%$%tl193318193356%_
                             _%$%e193319193359%_
                             _%$%hd193320193363%_
                             _%$%tl193321193366%_
                             _%$%e193322193369%_
                             _%$%hd193323193373%_
                             _%$%tl193324193376%_
                             _%$%e193325193379%_
                             _%$%hd193326193383%_
                             _%$%tl193327193386%_
                             _%__splice202735202736%_
                             _%$%target193328193389%_
                             _%$%tl193330193392%_)
                      (letrec ((_%$%loop193331193395%_
                                (lambda (_%$%hd193329193399%_
                                         _%$%super193335193402%_)
                                  (if (gx#stx-pair? _%$%hd193329193399%_)
                                      (let ((_%$%e193332193404%_
                                             (gx#syntax-e
                                              _%$%hd193329193399%_)))
                                        (let ((_%$%lp-tl193334193411%_
                                               (##cdr _%$%e193332193404%_))
                                              (_%$%lp-hd193333193408%_
                                               (##car _%$%e193332193404%_)))
                                          (let ((__tmp203196
                                                 (cons _%$%lp-hd193333193408%_
                                                       _%$%super193335193402%_)))
                                            (declare (not safe))
                                            (_%$%loop193331193395%_
                                             _%$%lp-tl193334193411%_
                                             __tmp203196))))
                                      (let ((_%$%super193336193414%_
                                             (reverse _%$%super193335193402%_)))
                                        (if (gx#stx-null? _%$%tl193327193386%_)
                                            (_%__kont202733202734%_
                                             _%$%super193336193414%_
                                             _%$%hd193323193373%_
                                             _%$%hd193320193363%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g193283193342%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193331193395%_
                           _%$%target193328193389%_
                           '())))))
                   (_%__match202769202770%_
                    (lambda (_%$%e193289193458%_
                             _%$%hd193290193462%_
                             _%$%tl193291193465%_
                             _%$%e193292193468%_
                             _%$%hd193293193472%_
                             _%$%tl193294193475%_
                             _%$%e193295193478%_
                             _%$%hd193296193482%_
                             _%$%tl193297193485%_
                             _%$%e193298193488%_
                             _%$%hd193299193492%_
                             _%$%tl193300193495%_
                             _%__splice202731202732%_
                             _%$%target193301193498%_
                             _%$%tl193303193501%_)
                      (letrec ((_%$%loop193304193504%_
                                (lambda (_%$%hd193302193508%_
                                         _%$%super193308193511%_)
                                  (if (gx#stx-pair? _%$%hd193302193508%_)
                                      (let ((_%$%e193305193513%_
                                             (gx#syntax-e
                                              _%$%hd193302193508%_)))
                                        (let ((_%$%lp-tl193307193520%_
                                               (##cdr _%$%e193305193513%_))
                                              (_%$%lp-hd193306193517%_
                                               (##car _%$%e193305193513%_)))
                                          (let ((__tmp203197
                                                 (cons _%$%lp-hd193306193517%_
                                                       _%$%super193308193511%_)))
                                            (declare (not safe))
                                            (_%$%loop193304193504%_
                                             _%$%lp-tl193307193520%_
                                             __tmp203197))))
                                      (let ((_%$%super193309193523%_
                                             (reverse _%$%super193308193511%_)))
                                        (if (gx#stx-pair? _%$%tl193300193495%_)
                                            (let ((_%$%e193310193526%_
                                                   (gx#syntax-e
                                                    _%$%tl193300193495%_)))
                                              (let ((_%$%tl193312193533%_
                                                     (##cdr _%$%e193310193526%_))
                                                    (_%$%hd193311193530%_
                                                     (##car _%$%e193310193526%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl193312193533%_)
                                                    (_%__kont202729202730%_
                                                     _%$%hd193311193530%_
                                                     _%$%super193309193523%_
                                                     _%$%hd193296193482%_
                                                     _%$%hd193293193472%_)
                                                    (_%__match202801202802%_
                                                     _%$%e193289193458%_
                                                     _%$%hd193290193462%_
                                                     _%$%tl193291193465%_
                                                     _%$%e193292193468%_
                                                     _%$%hd193293193472%_
                                                     _%$%tl193294193475%_
                                                     _%$%e193295193478%_
                                                     _%$%hd193296193482%_
                                                     _%$%tl193297193485%_
                                                     _%$%e193298193488%_
                                                     _%$%hd193299193492%_
                                                     _%$%tl193300193495%_
                                                     _%__splice202731202732%_
                                                     _%$%target193301193498%_
                                                     _%$%tl193303193501%_))))
                                            (_%__match202801202802%_
                                             _%$%e193289193458%_
                                             _%$%hd193290193462%_
                                             _%$%tl193291193465%_
                                             _%$%e193292193468%_
                                             _%$%hd193293193472%_
                                             _%$%tl193294193475%_
                                             _%$%e193295193478%_
                                             _%$%hd193296193482%_
                                             _%$%tl193297193485%_
                                             _%$%e193298193488%_
                                             _%$%hd193299193492%_
                                             _%$%tl193300193495%_
                                             _%__splice202731202732%_
                                             _%$%target193301193498%_
                                             _%$%tl193303193501%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193304193504%_
                           _%$%target193301193498%_
                           '()))))))
              (if (gx#stx-pair? _%__stx202726202728%_)
                  (let ((_%$%e193289193458%_
                         (gx#syntax-e _%__stx202726202728%_)))
                    (let ((_%$%tl193291193465%_ (##cdr _%$%e193289193458%_))
                          (_%$%hd193290193462%_ (##car _%$%e193289193458%_)))
                      (if (gx#stx-pair? _%$%tl193291193465%_)
                          (let ((_%$%e193292193468%_
                                 (gx#syntax-e _%$%tl193291193465%_)))
                            (let ((_%$%tl193294193475%_
                                   (##cdr _%$%e193292193468%_))
                                  (_%$%hd193293193472%_
                                   (##car _%$%e193292193468%_)))
                              (if (gx#stx-pair? _%$%tl193294193475%_)
                                  (let ((_%$%e193295193478%_
                                         (gx#syntax-e _%$%tl193294193475%_)))
                                    (let ((_%$%tl193297193485%_
                                           (##cdr _%$%e193295193478%_))
                                          (_%$%hd193296193482%_
                                           (##car _%$%e193295193478%_)))
                                      (if (gx#stx-pair? _%$%tl193297193485%_)
                                          (let ((_%$%e193298193488%_
                                                 (gx#syntax-e
                                                  _%$%tl193297193485%_)))
                                            (let ((_%$%tl193300193495%_
                                                   (##cdr _%$%e193298193488%_))
                                                  (_%$%hd193299193492%_
                                                   (##car _%$%e193298193488%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd193299193492%_)
                                                  (let ((_%__splice202731202732%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd193299193492%_
                                                          '0)))
                                                    (let ((_%$%tl193303193501%_
                                                           (##vector-ref
                                                            _%__splice202731202732%_
                                                            '1))
                                                          (_%$%target193301193498%_
                                                           (##vector-ref
                                                            _%__splice202731202732%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl193303193501%_)
                                                          (_%__match202769202770%_
                                                           _%$%e193289193458%_
                                                           _%$%hd193290193462%_
                                                           _%$%tl193291193465%_
                                                           _%$%e193292193468%_
                                                           _%$%hd193293193472%_
                                                           _%$%tl193294193475%_
                                                           _%$%e193295193478%_
                                                           _%$%hd193296193482%_
                                                           _%$%tl193297193485%_
                                                           _%$%e193298193488%_
                                                           _%$%hd193299193492%_
                                                           _%$%tl193300193495%_
                                                           _%__splice202731202732%_
                                                           _%$%target193301193498%_
                                                           _%$%tl193303193501%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g193283193342%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g193283193342%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g193283193342%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g193283193342%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g193283193342%_)))))
                  (let () (declare (not safe)) (_%$%g193283193342%_))))))))
    (define |[:0:]#defshadow-class|
      (lambda (_%$stx193587%_)
        (let* ((_%__stx202804202806%_ _%$stx193587%_)
               (_%$%g193592193651%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202804202806%_))))
          (let ((_%__kont202807202808%_
                 (lambda (_%$%g193594193845%_
                          _%$%g193595193847%_
                          _%$%g193596193848%_
                          _%$%g193597193849%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g193597193849%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g193597193849%_
                                                             (cons (let ((__tmp203198
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g193873193876%_
                                           _%$%g193874193879%_)
                                    (cons _%$%g193873193876%_
                                          _%$%g193874193879%_))))
                             (declare (not safe))
                             (foldr__0 __tmp203198 '() _%$%g193596193848%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__shadow-class)
                                                             (cons _%$%g193595193847%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g193594193845%_ '()))
                                 '())))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont202811202812%_
                 (lambda (_%$%g193622193726%_
                          _%$%g193623193728%_
                          _%$%g193624193729%_)
                   (cons (gx#datum->syntax '#f 'defshadow-class)
                         (cons _%$%g193624193729%_
                               (cons (let ((__tmp203199
                                            (lambda (_%$%g193751193754%_
                                                     _%$%g193752193757%_)
                                              (cons _%$%g193751193754%_
                                                    _%$%g193752193757%_))))
                                       (declare (not safe))
                                       (foldr__0
                                        __tmp203199
                                        '()
                                        _%$%g193623193728%_))
                                     (cons _%$%g193622193726%_
                                           (cons '() '()))))))))
            (let* ((_%__match202867202868%_
                    (lambda (_%$%e193625193658%_
                             _%$%hd193626193662%_
                             _%$%tl193627193665%_
                             _%$%e193628193668%_
                             _%$%hd193629193672%_
                             _%$%tl193630193675%_
                             _%$%e193631193678%_
                             _%$%hd193632193682%_
                             _%$%tl193633193685%_
                             _%__splice202813202814%_
                             _%$%target193634193688%_
                             _%$%tl193636193691%_)
                      (letrec ((_%$%loop193637193694%_
                                (lambda (_%$%hd193635193698%_
                                         _%$%super193641193701%_)
                                  (if (gx#stx-pair? _%$%hd193635193698%_)
                                      (let ((_%$%e193638193703%_
                                             (gx#syntax-e
                                              _%$%hd193635193698%_)))
                                        (let ((_%$%lp-tl193640193710%_
                                               (##cdr _%$%e193638193703%_))
                                              (_%$%lp-hd193639193707%_
                                               (##car _%$%e193638193703%_)))
                                          (let ((__tmp203200
                                                 (cons _%$%lp-hd193639193707%_
                                                       _%$%super193641193701%_)))
                                            (declare (not safe))
                                            (_%$%loop193637193694%_
                                             _%$%lp-tl193640193710%_
                                             __tmp203200))))
                                      (let ((_%$%super193642193713%_
                                             (reverse _%$%super193641193701%_)))
                                        (if (gx#stx-pair? _%$%tl193633193685%_)
                                            (let ((_%$%e193643193716%_
                                                   (gx#syntax-e
                                                    _%$%tl193633193685%_)))
                                              (let ((_%$%tl193645193723%_
                                                     (##cdr _%$%e193643193716%_))
                                                    (_%$%hd193644193720%_
                                                     (##car _%$%e193643193716%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl193645193723%_)
                                                    (_%__kont202811202812%_
                                                     _%$%hd193644193720%_
                                                     _%$%super193642193713%_
                                                     _%$%hd193629193672%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g193592193651%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g193592193651%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193637193694%_
                           _%$%target193634193688%_
                           '())))))
                   (_%__match202841202842%_
                    (lambda (_%$%e193598193767%_
                             _%$%hd193599193771%_
                             _%$%tl193600193774%_
                             _%$%e193601193777%_
                             _%$%hd193602193781%_
                             _%$%tl193603193784%_
                             _%$%e193604193787%_
                             _%$%hd193605193791%_
                             _%$%tl193606193794%_
                             _%__splice202809202810%_
                             _%$%target193607193797%_
                             _%$%tl193609193800%_)
                      (letrec ((_%$%loop193610193803%_
                                (lambda (_%$%hd193608193807%_
                                         _%$%super193614193810%_)
                                  (if (gx#stx-pair? _%$%hd193608193807%_)
                                      (let ((_%$%e193611193812%_
                                             (gx#syntax-e
                                              _%$%hd193608193807%_)))
                                        (let ((_%$%lp-tl193613193819%_
                                               (##cdr _%$%e193611193812%_))
                                              (_%$%lp-hd193612193816%_
                                               (##car _%$%e193611193812%_)))
                                          (let ((__tmp203201
                                                 (cons _%$%lp-hd193612193816%_
                                                       _%$%super193614193810%_)))
                                            (declare (not safe))
                                            (_%$%loop193610193803%_
                                             _%$%lp-tl193613193819%_
                                             __tmp203201))))
                                      (let ((_%$%super193615193822%_
                                             (reverse _%$%super193614193810%_)))
                                        (if (gx#stx-pair? _%$%tl193606193794%_)
                                            (let ((_%$%e193616193825%_
                                                   (gx#syntax-e
                                                    _%$%tl193606193794%_)))
                                              (let ((_%$%tl193618193832%_
                                                     (##cdr _%$%e193616193825%_))
                                                    (_%$%hd193617193829%_
                                                     (##car _%$%e193616193825%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl193618193832%_)
                                                    (let ((_%$%e193619193835%_
                                                           (gx#syntax-e
                                                            _%$%tl193618193832%_)))
                                                      (let ((_%$%tl193621193842%_
                                                             (##cdr _%$%e193619193835%_))
                                                            (_%$%hd193620193839%_
                                                             (##car _%$%e193619193835%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl193621193842%_)
                                                            (_%__kont202807202808%_
                                                             _%$%hd193620193839%_
                                                             _%$%hd193617193829%_
                                                             _%$%super193615193822%_
                                                             _%$%hd193602193781%_)
                                                            (_%__match202867202868%_
                                                             _%$%e193598193767%_
                                                             _%$%hd193599193771%_
                                                             _%$%tl193600193774%_
                                                             _%$%e193601193777%_
                                                             _%$%hd193602193781%_
                                                             _%$%tl193603193784%_
                                                             _%$%e193604193787%_
                                                             _%$%hd193605193791%_
                                                             _%$%tl193606193794%_
                                                             _%__splice202809202810%_
                                                             _%$%target193607193797%_
                                                             _%$%tl193609193800%_))))
                                                    (_%__match202867202868%_
                                                     _%$%e193598193767%_
                                                     _%$%hd193599193771%_
                                                     _%$%tl193600193774%_
                                                     _%$%e193601193777%_
                                                     _%$%hd193602193781%_
                                                     _%$%tl193603193784%_
                                                     _%$%e193604193787%_
                                                     _%$%hd193605193791%_
                                                     _%$%tl193606193794%_
                                                     _%__splice202809202810%_
                                                     _%$%target193607193797%_
                                                     _%$%tl193609193800%_))))
                                            (_%__match202867202868%_
                                             _%$%e193598193767%_
                                             _%$%hd193599193771%_
                                             _%$%tl193600193774%_
                                             _%$%e193601193777%_
                                             _%$%hd193602193781%_
                                             _%$%tl193603193784%_
                                             _%$%e193604193787%_
                                             _%$%hd193605193791%_
                                             _%$%tl193606193794%_
                                             _%__splice202809202810%_
                                             _%$%target193607193797%_
                                             _%$%tl193609193800%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193610193803%_
                           _%$%target193607193797%_
                           '()))))))
              (if (gx#stx-pair? _%__stx202804202806%_)
                  (let ((_%$%e193598193767%_
                         (gx#syntax-e _%__stx202804202806%_)))
                    (let ((_%$%tl193600193774%_ (##cdr _%$%e193598193767%_))
                          (_%$%hd193599193771%_ (##car _%$%e193598193767%_)))
                      (if (gx#stx-pair? _%$%tl193600193774%_)
                          (let ((_%$%e193601193777%_
                                 (gx#syntax-e _%$%tl193600193774%_)))
                            (let ((_%$%tl193603193784%_
                                   (##cdr _%$%e193601193777%_))
                                  (_%$%hd193602193781%_
                                   (##car _%$%e193601193777%_)))
                              (if (gx#stx-pair? _%$%tl193603193784%_)
                                  (let ((_%$%e193604193787%_
                                         (gx#syntax-e _%$%tl193603193784%_)))
                                    (let ((_%$%tl193606193794%_
                                           (##cdr _%$%e193604193787%_))
                                          (_%$%hd193605193791%_
                                           (##car _%$%e193604193787%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd193605193791%_)
                                          (let ((_%__splice202809202810%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd193605193791%_
                                                  '0)))
                                            (let ((_%$%tl193609193800%_
                                                   (##vector-ref
                                                    _%__splice202809202810%_
                                                    '1))
                                                  (_%$%target193607193797%_
                                                   (##vector-ref
                                                    _%__splice202809202810%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl193609193800%_)
                                                  (_%__match202841202842%_
                                                   _%$%e193598193767%_
                                                   _%$%hd193599193771%_
                                                   _%$%tl193600193774%_
                                                   _%$%e193601193777%_
                                                   _%$%hd193602193781%_
                                                   _%$%tl193603193784%_
                                                   _%$%e193604193787%_
                                                   _%$%hd193605193791%_
                                                   _%$%tl193606193794%_
                                                   _%__splice202809202810%_
                                                   _%$%target193607193797%_
                                                   _%$%tl193609193800%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g193592193651%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g193592193651%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g193592193651%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g193592193651%_)))))
                  (let () (declare (not safe)) (_%$%g193592193651%_))))))))))
