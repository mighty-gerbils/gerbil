(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163017_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163028_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163035_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163037_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-signature|
      (lambda (_%stx123513%_)
        (let* ((_%__stx157531157533%_ _%stx123513%_)
               (_%$%g123518123603%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx157531157533%_))))
          (let ((_%__kont157534157535%_
                 (lambda (_%$%g123520123980%_
                          _%$%g123521123982%_
                          _%$%g123522123983%_)
                   (let* ((_%arm124009%_
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                              _%$%g123522123983%_
                              '#f)))
                          (_%premises124089%_
                           (filter-map
                            (lambda (_%formal124012%_)
                              (let* ((_%__stx157503157505%_
                                      (##structure-ref
                                       _%formal124012%_
                                       '4
                                       gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                       '#f))
                                     (_%$%g124016124030%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx157503157505%_))))
                                (let ((_%__kont157506157507%_
                                       (lambda (_%$%g124018124068%_)
                                         (cons (gx#core-quote-syntax
                                                (##structure-ref
                                                 _%formal124012%_
                                                 '1
                                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                 '#f))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                        _%stx123513%_
                                                        _%$%g124018124068%_))
                                                     '()))))
                                      (_%__kont157508157509%_ (lambda () '#f)))
                                  (if (gx#stx-pair? _%__stx157503157505%_)
                                      (let ((_%$%e124019124048%_
                                             (gx#syntax-e
                                              _%__stx157503157505%_)))
                                        (let ((_%$%tl124021124055%_
                                               (##cdr _%$%e124019124048%_))
                                              (_%$%hd124020124052%_
                                               (##car _%$%e124019124048%_)))
                                          (if (gx#identifier?
                                               _%$%hd124020124052%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163017_|
                                                   _%$%hd124020124052%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl124021124055%_)
                                                      (let ((_%$%e124022124058%_
                                                             (gx#syntax-e
                                                              _%$%tl124021124055%_)))
                                                        (let ((_%$%tl124024124065%_
                                                               (##cdr _%$%e124022124058%_))
                                                              (_%$%hd124023124062%_
                                                               (##car _%$%e124022124058%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl124024124065%_)
                                                              (_%__kont157506157507%_
                                                               _%$%hd124023124062%_)
                                                              (_%__kont157508157509%_))))
                                                      (_%__kont157508157509%_))
                                                  (_%__kont157508157509%_))
                                              (_%__kont157508157509%_))))
                                      (_%__kont157508157509%_)))))
                            (##structure-ref
                             _%arm124009%_
                             '1
                             gerbil/core/contract~TypeInfo#procedure-arm-info::t
                             '#f)))
                          (_%$%g124094124127%_
                           (lambda (_%$%g124095124123%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g124095124123%_)))
                          (_%$%g124093124248%_
                           (lambda (_%$%g124095124131%_)
                             (if (gx#stx-pair? _%$%g124095124131%_)
                                 (let ((_%$%e124099124134%_
                                        (gx#syntax-e _%$%g124095124131%_)))
                                   (let ((_%$%hd124100124138%_
                                          (##car _%$%e124099124134%_))
                                         (_%$%tl124101124141%_
                                          (##cdr _%$%e124099124134%_)))
                                     (if (gx#stx-pair/null?
                                          _%$%hd124100124138%_)
                                         (let ((_g163018_
                                                (gx#syntax-split-splice
                                                 _%$%hd124100124138%_
                                                 '0)))
                                           (begin
                                             (let ((_g163019_
                                                    (if (##values? _g163018_)
                                                        (##values-length
                                                         _g163018_)
                                                        1)))
                                               (if (not (##fx= _g163019_ 2))
                                                   (error "Context expects 2 values"
                                                          _g163019_)))
                                             (let ((_%$%target124102124144%_
                                                    (##values-ref _g163018_ 0))
                                                   (_%$%tl124104124147%_
                                                    (##values-ref
                                                     _g163018_
                                                     1)))
                                               (if (gx#stx-null?
                                                    _%$%tl124104124147%_)
                                                   (letrec ((_%$%loop124105124150%_
                                                             (lambda (_%$%hd124103124154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%type124109124157%_
                              _%$%arg124110124158%_)
                       (if (gx#stx-pair? _%$%hd124103124154%_)
                           (let ((_%$%e124106124160%_
                                  (gx#syntax-e _%$%hd124103124154%_)))
                             (let ((_%$%lp-hd124107124164%_
                                    (##car _%$%e124106124160%_))
                                   (_%$%lp-tl124108124167%_
                                    (##cdr _%$%e124106124160%_)))
                               (if (gx#stx-pair? _%$%lp-hd124107124164%_)
                                   (let ((_%$%e124113124170%_
                                          (gx#syntax-e
                                           _%$%lp-hd124107124164%_)))
                                     (let ((_%$%hd124114124174%_
                                            (##car _%$%e124113124170%_))
                                           (_%$%tl124115124177%_
                                            (##cdr _%$%e124113124170%_)))
                                       (if (gx#stx-pair? _%$%tl124115124177%_)
                                           (let ((_%$%e124116124180%_
                                                  (gx#syntax-e
                                                   _%$%tl124115124177%_)))
                                             (let ((_%$%hd124117124184%_
                                                    (##car _%$%e124116124180%_))
                                                   (_%$%tl124118124187%_
                                                    (##cdr _%$%e124116124180%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl124118124187%_)
                                                   (let ((__tmp163021
                                                          (cons _%$%hd124117124184%_
                                                                _%$%type124109124157%_))
                                                         (__tmp163020
                                                          (cons _%$%hd124114124174%_
                                                                _%$%arg124110124158%_)))
                                                     (declare (not safe))
                                                     (_%$%loop124105124150%_
                                                      _%$%lp-tl124108124167%_
                                                      __tmp163021
                                                      __tmp163020))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g124094124127%_
                                                      _%$%g124095124131%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g124094124127%_
                                              _%$%g124095124131%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g124094124127%_
                                      _%$%g124095124131%_)))))
                           (let ((_%$%type124111124190%_
                                  (reverse _%$%type124109124157%_))
                                 (_%$%arg124112124192%_
                                  (reverse _%$%arg124110124158%_)))
                             (if (gx#stx-pair? _%$%tl124101124141%_)
                                 (let ((_%$%e124119124194%_
                                        (gx#syntax-e _%$%tl124101124141%_)))
                                   (let ((_%$%hd124120124198%_
                                          (##car _%$%e124119124194%_))
                                         (_%$%tl124121124201%_
                                          (##cdr _%$%e124119124194%_)))
                                     (if (gx#stx-null? _%$%tl124121124201%_)
                                         (cons (gx#datum->syntax
                                                '#f
                                                'with-formal-bindings)
                                               (cons _%$%g123522123983%_
                                                     (cons '#t
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'begin-annotation)
                               (cons (cons (gx#datum->syntax '#f '@soft-return)
                                           (cons _%$%hd124120124198%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%type124111124190%_
                                                    _%$%arg124112124192%_)
                                                   (foldr (lambda (_%$%g124228124234%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g124229124237%_
                           _%$%g124230124239%_)
                    (cons (cons _%$%g124229124237%_
                                (cons _%$%g124228124234%_ '()))
                          _%$%g124230124239%_))
                  '()
                  _%$%type124111124190%_
                  _%$%arg124112124192%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g124231124242%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g124232124245%_)
                        (cons _%$%g124231124242%_ _%$%g124232124245%_))
                      '()
                      _%$%g123520123980%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g124094124127%_
                                            _%$%g124095124131%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g124094124127%_
                                    _%$%g124095124131%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%loop124105124150%_
                                                        _%$%target124102124144%_
                                                        '()
                                                        '())))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g124094124127%_
                                                      _%$%g124095124131%_))))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g124094124127%_
                                            _%$%g124095124131%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g124094124127%_
                                    _%$%g124095124131%_)))))
                          (__tmp163022
                           (list _%premises124089%_
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                    _%stx123513%_
                                    _%$%g123521123982%_)))))
                     (declare (not safe))
                     (_%$%g124093124248%_ __tmp163022))))
                (_%__kont157538157539%_
                 (lambda (_%$%g123550123822%_ _%$%g123551123824%_)
                   (let* ((_%$%g123846123854%_
                           (lambda (_%$%g123847123850%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123847123850%_)))
                          (_%$%g123845123881%_
                           (lambda (_%$%g123847123858%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g123847123858%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'return-contract)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'let)
                         (cons '()
                               (foldr (lambda (_%$%g123872123875%_
                                               _%$%g123873123878%_)
                                        (cons _%$%g123872123875%_
                                              _%$%g123873123878%_))
                                      '()
                                      _%$%g123550123822%_)))
                   (cons _%$%g123551123824%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp163023
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx123513%_
                              _%$%g123551123824%_))))
                     (declare (not safe))
                     (_%$%g123845123881%_ __tmp163023))))
                (_%__kont157542157543%_
                 (lambda (_%$%g123574123678%_
                          _%$%g123575123680%_
                          _%$%g123576123681%_)
                   (let* ((_%$%g123704123712%_
                           (lambda (_%$%g123705123708%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123705123708%_)))
                          (_%$%g123703123739%_
                           (lambda (_%$%g123705123716%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g123705123716%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g123576123681%_
                                                           (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons (gx#datum->syntax '#f 'return-contract)
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g123730123733%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g123731123736%_)
                        (cons _%$%g123730123733%_ _%$%g123731123736%_))
                      '()
                      _%$%g123574123678%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g123575123680%_ '())))
                               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp163024
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx123513%_
                              _%$%g123575123680%_))))
                     (declare (not safe))
                     (_%$%g123703123739%_ __tmp163024)))))
            (let* ((_%__match157672157673%_
                    (lambda (_%$%e123577123610%_
                             _%$%hd123578123614%_
                             _%$%tl123579123617%_
                             _%$%e123580123620%_
                             _%$%hd123581123624%_
                             _%$%tl123582123627%_
                             _%$%e123583123630%_
                             _%$%hd123584123634%_
                             _%$%tl123585123637%_
                             _%$%e123586123640%_
                             _%$%hd123587123644%_
                             _%$%tl123588123647%_
                             _%__splice157544157545%_
                             _%$%target123589123650%_
                             _%$%tl123591123653%_)
                      (letrec ((_%$%loop123592123656%_
                                (lambda (_%$%hd123590123660%_
                                         _%$%body123596123663%_)
                                  (if (gx#stx-pair? _%$%hd123590123660%_)
                                      (let ((_%$%e123593123665%_
                                             (gx#syntax-e
                                              _%$%hd123590123660%_)))
                                        (let ((_%$%lp-tl123595123672%_
                                               (##cdr _%$%e123593123665%_))
                                              (_%$%lp-hd123594123669%_
                                               (##car _%$%e123593123665%_)))
                                          (let ((__tmp163025
                                                 (cons _%$%lp-hd123594123669%_
                                                       _%$%body123596123663%_)))
                                            (declare (not safe))
                                            (_%$%loop123592123656%_
                                             _%$%lp-tl123595123672%_
                                             __tmp163025))))
                                      (let ((_%$%body123597123675%_
                                             (reverse _%$%body123596123663%_)))
                                        (_%__kont157542157543%_
                                         _%$%body123597123675%_
                                         _%$%hd123587123644%_
                                         _%$%hd123584123634%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123592123656%_
                           _%$%target123589123650%_
                           '())))))
                   (_%__match157656157657%_
                    (lambda (_%$%e123577123610%_
                             _%$%hd123578123614%_
                             _%$%tl123579123617%_
                             _%$%e123580123620%_
                             _%$%hd123581123624%_
                             _%$%tl123582123627%_
                             _%$%e123583123630%_
                             _%$%hd123584123634%_
                             _%$%tl123585123637%_)
                      (if (gx#stx-pair? _%$%tl123585123637%_)
                          (let ((_%$%e123586123640%_
                                 (gx#syntax-e _%$%tl123585123637%_)))
                            (let ((_%$%tl123588123647%_
                                   (##cdr _%$%e123586123640%_))
                                  (_%$%hd123587123644%_
                                   (##car _%$%e123586123640%_)))
                              (if (gx#stx-null? _%$%tl123588123647%_)
                                  (if (gx#stx-pair/null? _%$%tl123582123627%_)
                                      (let ((_%__splice157544157545%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl123582123627%_
                                              '0)))
                                        (let ((_%$%tl123591123653%_
                                               (##vector-ref
                                                _%__splice157544157545%_
                                                '1))
                                              (_%$%target123589123650%_
                                               (##vector-ref
                                                _%__splice157544157545%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl123591123653%_)
                                              (_%__match157672157673%_
                                               _%$%e123577123610%_
                                               _%$%hd123578123614%_
                                               _%$%tl123579123617%_
                                               _%$%e123580123620%_
                                               _%$%hd123581123624%_
                                               _%$%tl123582123627%_
                                               _%$%e123583123630%_
                                               _%$%hd123584123634%_
                                               _%$%tl123585123637%_
                                               _%$%e123586123640%_
                                               _%$%hd123587123644%_
                                               _%$%tl123588123647%_
                                               _%__splice157544157545%_
                                               _%$%target123589123650%_
                                               _%$%tl123591123653%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g123518123603%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g123518123603%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g123518123603%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123518123603%_)))))
                   (_%__match157638157639%_
                    (lambda (_%$%e123552123750%_
                             _%$%hd123553123754%_
                             _%$%tl123554123757%_
                             _%$%e123555123760%_
                             _%$%hd123556123764%_
                             _%$%tl123557123767%_
                             _%$%e123558123770%_
                             _%$%hd123559123774%_
                             _%$%tl123560123777%_
                             _%$%e123561123780%_
                             _%$%e123562123784%_
                             _%$%hd123563123788%_
                             _%$%tl123564123791%_
                             _%__splice157540157541%_
                             _%$%target123565123794%_
                             _%$%tl123567123797%_)
                      (letrec ((_%$%loop123568123800%_
                                (lambda (_%$%hd123566123804%_
                                         _%$%body123572123807%_)
                                  (if (gx#stx-pair? _%$%hd123566123804%_)
                                      (let ((_%$%e123569123809%_
                                             (gx#syntax-e
                                              _%$%hd123566123804%_)))
                                        (let ((_%$%lp-tl123571123816%_
                                               (##cdr _%$%e123569123809%_))
                                              (_%$%lp-hd123570123813%_
                                               (##car _%$%e123569123809%_)))
                                          (let ((__tmp163026
                                                 (cons _%$%lp-hd123570123813%_
                                                       _%$%body123572123807%_)))
                                            (declare (not safe))
                                            (_%$%loop123568123800%_
                                             _%$%lp-tl123571123816%_
                                             __tmp163026))))
                                      (let ((_%$%body123573123819%_
                                             (reverse _%$%body123572123807%_)))
                                        (_%__kont157538157539%_
                                         _%$%body123573123819%_
                                         _%$%hd123563123788%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123568123800%_
                           _%$%target123565123794%_
                           '())))))
                   (_%__match157616157617%_
                    (lambda (_%$%e123552123750%_
                             _%$%hd123553123754%_
                             _%$%tl123554123757%_
                             _%$%e123555123760%_
                             _%$%hd123556123764%_
                             _%$%tl123557123767%_
                             _%$%e123558123770%_
                             _%$%hd123559123774%_
                             _%$%tl123560123777%_)
                      (if (gx#stx-datum? _%$%hd123559123774%_)
                          (let ((_%$%e123561123780%_
                                 (gx#stx-e _%$%hd123559123774%_)))
                            (if (equal? _%$%e123561123780%_ '#f)
                                (if (gx#stx-pair? _%$%tl123560123777%_)
                                    (let ((_%$%e123562123784%_
                                           (gx#syntax-e _%$%tl123560123777%_)))
                                      (let ((_%$%tl123564123791%_
                                             (##cdr _%$%e123562123784%_))
                                            (_%$%hd123563123788%_
                                             (##car _%$%e123562123784%_)))
                                        (if (gx#stx-null? _%$%tl123564123791%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%tl123557123767%_)
                                                (let ((_%__splice157540157541%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl123557123767%_
                                                        '0)))
                                                  (let ((_%$%tl123567123797%_
                                                         (##vector-ref
                                                          _%__splice157540157541%_
                                                          '1))
                                                        (_%$%target123565123794%_
                                                         (##vector-ref
                                                          _%__splice157540157541%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl123567123797%_)
                                                        (_%__match157638157639%_
                                                         _%$%e123552123750%_
                                                         _%$%hd123553123754%_
                                                         _%$%tl123554123757%_
                                                         _%$%e123555123760%_
                                                         _%$%hd123556123764%_
                                                         _%$%tl123557123767%_
                                                         _%$%e123558123770%_
                                                         _%$%hd123559123774%_
                                                         _%$%tl123560123777%_
                                                         _%$%e123561123780%_
                                                         _%$%e123562123784%_
                                                         _%$%hd123563123788%_
                                                         _%$%tl123564123791%_
                                                         _%__splice157540157541%_
                                                         _%$%target123565123794%_
                                                         _%$%tl123567123797%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g123518123603%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g123518123603%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g123518123603%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g123518123603%_)))
                                (_%__match157656157657%_
                                 _%$%e123552123750%_
                                 _%$%hd123553123754%_
                                 _%$%tl123554123757%_
                                 _%$%e123555123760%_
                                 _%$%hd123556123764%_
                                 _%$%tl123557123767%_
                                 _%$%e123558123770%_
                                 _%$%hd123559123774%_
                                 _%$%tl123560123777%_)))
                          (_%__match157656157657%_
                           _%$%e123552123750%_
                           _%$%hd123553123754%_
                           _%$%tl123554123757%_
                           _%$%e123555123760%_
                           _%$%hd123556123764%_
                           _%$%tl123557123767%_
                           _%$%e123558123770%_
                           _%$%hd123559123774%_
                           _%$%tl123560123777%_))))
                   (_%__match157598157599%_
                    (lambda (_%$%e123523123892%_
                             _%$%hd123524123896%_
                             _%$%tl123525123899%_
                             _%$%e123526123902%_
                             _%$%hd123527123906%_
                             _%$%tl123528123909%_
                             _%$%e123529123912%_
                             _%$%hd123530123916%_
                             _%$%tl123531123919%_
                             _%$%e123532123922%_
                             _%$%hd123533123926%_
                             _%$%tl123534123929%_
                             _%$%e123535123932%_
                             _%$%hd123536123936%_
                             _%$%tl123537123939%_
                             _%$%e123538123942%_
                             _%$%hd123539123946%_
                             _%$%tl123540123949%_
                             _%__splice157536157537%_
                             _%$%target123541123952%_
                             _%$%tl123543123955%_)
                      (letrec ((_%$%loop123544123958%_
                                (lambda (_%$%hd123542123962%_
                                         _%$%body123548123965%_)
                                  (if (gx#stx-pair? _%$%hd123542123962%_)
                                      (let ((_%$%e123545123967%_
                                             (gx#syntax-e
                                              _%$%hd123542123962%_)))
                                        (let ((_%$%lp-tl123547123974%_
                                               (##cdr _%$%e123545123967%_))
                                              (_%$%lp-hd123546123971%_
                                               (##car _%$%e123545123967%_)))
                                          (let ((__tmp163027
                                                 (cons _%$%lp-hd123546123971%_
                                                       _%$%body123548123965%_)))
                                            (declare (not safe))
                                            (_%$%loop123544123958%_
                                             _%$%lp-tl123547123974%_
                                             __tmp163027))))
                                      (let ((_%$%body123549123977%_
                                             (reverse _%$%body123548123965%_)))
                                        (_%__kont157534157535%_
                                         _%$%body123549123977%_
                                         _%$%hd123539123946%_
                                         _%$%hd123530123916%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123544123958%_
                           _%$%target123541123952%_
                           '()))))))
              (if (gx#stx-pair? _%__stx157531157533%_)
                  (let ((_%$%e123523123892%_
                         (gx#syntax-e _%__stx157531157533%_)))
                    (let ((_%$%tl123525123899%_ (##cdr _%$%e123523123892%_))
                          (_%$%hd123524123896%_ (##car _%$%e123523123892%_)))
                      (if (gx#stx-pair? _%$%tl123525123899%_)
                          (let ((_%$%e123526123902%_
                                 (gx#syntax-e _%$%tl123525123899%_)))
                            (let ((_%$%tl123528123909%_
                                   (##cdr _%$%e123526123902%_))
                                  (_%$%hd123527123906%_
                                   (##car _%$%e123526123902%_)))
                              (if (gx#stx-pair? _%$%hd123527123906%_)
                                  (let ((_%$%e123529123912%_
                                         (gx#syntax-e _%$%hd123527123906%_)))
                                    (let ((_%$%tl123531123919%_
                                           (##cdr _%$%e123529123912%_))
                                          (_%$%hd123530123916%_
                                           (##car _%$%e123529123912%_)))
                                      (if (gx#stx-pair? _%$%tl123531123919%_)
                                          (let ((_%$%e123532123922%_
                                                 (gx#syntax-e
                                                  _%$%tl123531123919%_)))
                                            (let ((_%$%tl123534123929%_
                                                   (##cdr _%$%e123532123922%_))
                                                  (_%$%hd123533123926%_
                                                   (##car _%$%e123532123922%_)))
                                              (if (gx#stx-pair?
                                                   _%$%hd123533123926%_)
                                                  (let ((_%$%e123535123932%_
                                                         (gx#syntax-e
                                                          _%$%hd123533123926%_)))
                                                    (let ((_%$%tl123537123939%_
                                                           (##cdr _%$%e123535123932%_))
                                                          (_%$%hd123536123936%_
                                                           (##car _%$%e123535123932%_)))
                                                      (if (gx#identifier?
                                                           _%$%hd123536123936%_)
                                                          (if (gx#free-identifier=?
                                                               |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163028_|
                                                               _%$%hd123536123936%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%tl123537123939%_)
                          (let ((_%$%e123538123942%_
                                 (gx#syntax-e _%$%tl123537123939%_)))
                            (let ((_%$%tl123540123949%_
                                   (##cdr _%$%e123538123942%_))
                                  (_%$%hd123539123946%_
                                   (##car _%$%e123538123942%_)))
                              (if (gx#stx-null? _%$%tl123540123949%_)
                                  (if (gx#stx-null? _%$%tl123534123929%_)
                                      (if (gx#stx-pair/null?
                                           _%$%tl123528123909%_)
                                          (let ((_%__splice157536157537%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%tl123528123909%_
                                                  '0)))
                                            (let ((_%$%tl123543123955%_
                                                   (##vector-ref
                                                    _%__splice157536157537%_
                                                    '1))
                                                  (_%$%target123541123952%_
                                                   (##vector-ref
                                                    _%__splice157536157537%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl123543123955%_)
                                                  (_%__match157598157599%_
                                                   _%$%e123523123892%_
                                                   _%$%hd123524123896%_
                                                   _%$%tl123525123899%_
                                                   _%$%e123526123902%_
                                                   _%$%hd123527123906%_
                                                   _%$%tl123528123909%_
                                                   _%$%e123529123912%_
                                                   _%$%hd123530123916%_
                                                   _%$%tl123531123919%_
                                                   _%$%e123532123922%_
                                                   _%$%hd123533123926%_
                                                   _%$%tl123534123929%_
                                                   _%$%e123535123932%_
                                                   _%$%hd123536123936%_
                                                   _%$%tl123537123939%_
                                                   _%$%e123538123942%_
                                                   _%$%hd123539123946%_
                                                   _%$%tl123540123949%_
                                                   _%__splice157536157537%_
                                                   _%$%target123541123952%_
                                                   _%$%tl123543123955%_)
                                                  (_%__match157616157617%_
                                                   _%$%e123523123892%_
                                                   _%$%hd123524123896%_
                                                   _%$%tl123525123899%_
                                                   _%$%e123526123902%_
                                                   _%$%hd123527123906%_
                                                   _%$%tl123528123909%_
                                                   _%$%e123529123912%_
                                                   _%$%hd123530123916%_
                                                   _%$%tl123531123919%_))))
                                          (_%__match157616157617%_
                                           _%$%e123523123892%_
                                           _%$%hd123524123896%_
                                           _%$%tl123525123899%_
                                           _%$%e123526123902%_
                                           _%$%hd123527123906%_
                                           _%$%tl123528123909%_
                                           _%$%e123529123912%_
                                           _%$%hd123530123916%_
                                           _%$%tl123531123919%_))
                                      (_%__match157616157617%_
                                       _%$%e123523123892%_
                                       _%$%hd123524123896%_
                                       _%$%tl123525123899%_
                                       _%$%e123526123902%_
                                       _%$%hd123527123906%_
                                       _%$%tl123528123909%_
                                       _%$%e123529123912%_
                                       _%$%hd123530123916%_
                                       _%$%tl123531123919%_))
                                  (_%__match157616157617%_
                                   _%$%e123523123892%_
                                   _%$%hd123524123896%_
                                   _%$%tl123525123899%_
                                   _%$%e123526123902%_
                                   _%$%hd123527123906%_
                                   _%$%tl123528123909%_
                                   _%$%e123529123912%_
                                   _%$%hd123530123916%_
                                   _%$%tl123531123919%_))))
                          (_%__match157616157617%_
                           _%$%e123523123892%_
                           _%$%hd123524123896%_
                           _%$%tl123525123899%_
                           _%$%e123526123902%_
                           _%$%hd123527123906%_
                           _%$%tl123528123909%_
                           _%$%e123529123912%_
                           _%$%hd123530123916%_
                           _%$%tl123531123919%_))
                      (_%__match157616157617%_
                       _%$%e123523123892%_
                       _%$%hd123524123896%_
                       _%$%tl123525123899%_
                       _%$%e123526123902%_
                       _%$%hd123527123906%_
                       _%$%tl123528123909%_
                       _%$%e123529123912%_
                       _%$%hd123530123916%_
                       _%$%tl123531123919%_))
                  (_%__match157616157617%_
                   _%$%e123523123892%_
                   _%$%hd123524123896%_
                   _%$%tl123525123899%_
                   _%$%e123526123902%_
                   _%$%hd123527123906%_
                   _%$%tl123528123909%_
                   _%$%e123529123912%_
                   _%$%hd123530123916%_
                   _%$%tl123531123919%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match157616157617%_
                                                   _%$%e123523123892%_
                                                   _%$%hd123524123896%_
                                                   _%$%tl123525123899%_
                                                   _%$%e123526123902%_
                                                   _%$%hd123527123906%_
                                                   _%$%tl123528123909%_
                                                   _%$%e123529123912%_
                                                   _%$%hd123530123916%_
                                                   _%$%tl123531123919%_))))
                                          (_%__match157616157617%_
                                           _%$%e123523123892%_
                                           _%$%hd123524123896%_
                                           _%$%tl123525123899%_
                                           _%$%e123526123902%_
                                           _%$%hd123527123906%_
                                           _%$%tl123528123909%_
                                           _%$%e123529123912%_
                                           _%$%hd123530123916%_
                                           _%$%tl123531123919%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g123518123603%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123518123603%_)))))
                  (let () (declare (not safe)) (_%$%g123518123603%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-quantified-call-contract|
      (lambda (_%stx123369%_)
        (let* ((_%$%g123372123390%_
                (lambda (_%$%g123373123386%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g123373123386%_)))
               (_%$%g123371123509%_
                (lambda (_%$%g123373123394%_)
                  (if (gx#stx-pair? _%$%g123373123394%_)
                      (let ((_%$%e123376123397%_
                             (gx#syntax-e _%$%g123373123394%_)))
                        (let ((_%$%hd123377123401%_
                               (##car _%$%e123376123397%_))
                              (_%$%tl123378123404%_
                               (##cdr _%$%e123376123397%_)))
                          (if (gx#stx-pair? _%$%tl123378123404%_)
                              (let ((_%$%e123379123407%_
                                     (gx#syntax-e _%$%tl123378123404%_)))
                                (let ((_%$%hd123380123411%_
                                       (##car _%$%e123379123407%_))
                                      (_%$%tl123381123414%_
                                       (##cdr _%$%e123379123407%_)))
                                  (if (gx#stx-pair? _%$%tl123381123414%_)
                                      (let ((_%$%e123382123417%_
                                             (gx#syntax-e
                                              _%$%tl123381123414%_)))
                                        (let ((_%$%hd123383123421%_
                                               (##car _%$%e123382123417%_))
                                              (_%$%tl123384123424%_
                                               (##cdr _%$%e123382123417%_)))
                                          (if (gx#stx-null?
                                               _%$%tl123384123424%_)
                                              (let* ((_%$%g123445123460%_
                                                      (lambda (_%$%g123446123456%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g123446123456%_)))
                                                     (_%$%g123444123505%_
                                                      (lambda (_%$%g123446123464%_)
                                                        (if (gx#stx-pair?
                                                             _%$%g123446123464%_)
                                                            (let ((_%$%e123449123467%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%g123446123464%_)))
                      (let ((_%$%hd123450123471%_ (##car _%$%e123449123467%_))
                            (_%$%tl123451123474%_ (##cdr _%$%e123449123467%_)))
                        (if (gx#stx-pair? _%$%tl123451123474%_)
                            (let ((_%$%e123452123477%_
                                   (gx#syntax-e _%$%tl123451123474%_)))
                              (let ((_%$%hd123453123481%_
                                     (##car _%$%e123452123477%_))
                                    (_%$%tl123454123484%_
                                     (##cdr _%$%e123452123477%_)))
                                (if (gx#stx-null? _%$%tl123454123484%_)
                                    (cons (gx#datum->syntax '#f 'using)
                                          (cons _%$%hd123450123471%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'with-template-inputs)
                                                            (cons _%$%hd123453123481%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd123383123421%_ '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g123445123460%_
                                       _%$%g123446123464%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g123445123460%_ _%$%g123446123464%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g123445123460%_ _%$%g123446123464%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp163029
                                                      (list (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                                               _%stx123369%_
                                                               _%$%hd123380123411%_
                                                               '#t
                                                               'dispatch))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#template-input-relations|
                                                               _%$%hd123380123411%_)))))
                                                (declare (not safe))
                                                (_%$%g123444123505%_
                                                 __tmp163029))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g123372123390%_
                                                 _%$%g123373123394%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g123372123390%_
                                         _%$%g123373123394%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g123372123390%_ _%$%g123373123394%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g123372123390%_ _%$%g123373123394%_))))))
          (declare (not safe))
          (_%$%g123371123509%_ _%stx123369%_))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-contract|
      (lambda (_%stx122866%_)
        (let* ((_%__stx157675157677%_ _%stx122866%_)
               (_%$%g122871122935%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx157675157677%_))))
          (let ((_%__kont157678157679%_
                 (lambda (_%$%g122873123272%_ _%$%g122874123274%_)
                   (let* ((_%$%g123293123308%_
                           (lambda (_%$%g123294123304%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123294123304%_)))
                          (_%$%g123292123361%_
                           (lambda (_%$%g123294123312%_)
                             (if (gx#stx-pair? _%$%g123294123312%_)
                                 (let ((_%$%e123297123315%_
                                        (gx#syntax-e _%$%g123294123312%_)))
                                   (let ((_%$%hd123298123319%_
                                          (##car _%$%e123297123315%_))
                                         (_%$%tl123299123322%_
                                          (##cdr _%$%e123297123315%_)))
                                     (if (gx#stx-pair? _%$%tl123299123322%_)
                                         (let ((_%$%e123300123325%_
                                                (gx#syntax-e
                                                 _%$%tl123299123322%_)))
                                           (let ((_%$%hd123301123329%_
                                                  (##car _%$%e123300123325%_))
                                                 (_%$%tl123302123332%_
                                                  (##cdr _%$%e123300123325%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl123302123332%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd123298123319%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-formal-bindings)
                                 (cons _%$%g122874123274%_
                                       (cons 'quantified:
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          'assume-template-inputs)
                                                         (cons _%$%hd123301123329%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'let)
                                   (cons '()
                                         (foldr (lambda (_%$%g123352123355%_
                                                         _%$%g123353123358%_)
                                                  (cons _%$%g123352123355%_
                                                        _%$%g123353123358%_))
                                                '()
                                                _%$%g122873123272%_)))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()))))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g123293123308%_
                                                    _%$%g123294123312%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g123293123308%_
                                            _%$%g123294123312%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g123293123308%_
                                    _%$%g123294123312%_)))))
                          (__tmp163030
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx122866%_
                                    _%$%g122874123274%_
                                    '#f
                                    'unchecked))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g122874123274%_)))))
                     (declare (not safe))
                     (_%$%g123292123361%_ __tmp163030))))
                (_%__kont157682157683%_
                 (lambda (_%$%g122893123114%_ _%$%g122894123116%_)
                   (let* ((_%$%g123135123150%_
                           (lambda (_%$%g123136123146%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123136123146%_)))
                          (_%$%g123134123203%_
                           (lambda (_%$%g123136123154%_)
                             (if (gx#stx-pair? _%$%g123136123154%_)
                                 (let ((_%$%e123139123157%_
                                        (gx#syntax-e _%$%g123136123154%_)))
                                   (let ((_%$%hd123140123161%_
                                          (##car _%$%e123139123157%_))
                                         (_%$%tl123141123164%_
                                          (##cdr _%$%e123139123157%_)))
                                     (if (gx#stx-pair? _%$%tl123141123164%_)
                                         (let ((_%$%e123142123167%_
                                                (gx#syntax-e
                                                 _%$%tl123141123164%_)))
                                           (let ((_%$%hd123143123171%_
                                                  (##car _%$%e123142123167%_))
                                                 (_%$%tl123144123174%_
                                                  (##cdr _%$%e123142123167%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl123144123174%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd123140123161%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-template-inputs)
                                 (cons _%$%hd123143123171%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'with-formal-bindings)
                                                   (cons _%$%g122894123116%_
                                                         (cons 'quantified:
                                                               (foldr (lambda (_%$%g123194123197%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%$%g123195123200%_)
                                (cons _%$%g123194123197%_ _%$%g123195123200%_))
                              '()
                              _%$%g122893123114%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g123135123150%_
                                                    _%$%g123136123154%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g123135123150%_
                                            _%$%g123136123154%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g123135123150%_
                                    _%$%g123136123154%_)))))
                          (__tmp163031
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx122866%_
                                    _%$%g122894123116%_
                                    '#t
                                    '#t))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g122894123116%_)))))
                     (declare (not safe))
                     (_%$%g123134123203%_ __tmp163031))))
                (_%__kont157686157687%_
                 (lambda (_%$%g122913122990%_ _%$%g122914122992%_)
                   (let* ((_%$%g123010123018%_
                           (lambda (_%$%g123011123014%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123011123014%_)))
                          (_%$%g123009123045%_
                           (lambda (_%$%g123011123022%_)
                             (cons (gx#datum->syntax '#f 'using)
                                   (cons _%$%g123011123022%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g122914122992%_
                                                           (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g123036123039%_
                                         _%$%g123037123042%_)
                                  (cons _%$%g123036123039%_
                                        _%$%g123037123042%_))
                                '()
                                _%$%g122913122990%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp163032
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                              _%stx122866%_
                              _%$%g122914122992%_
                              '#t))))
                     (declare (not safe))
                     (_%$%g123009123045%_ __tmp163032)))))
            (let* ((_%__match157770157771%_
                    (lambda (_%$%e122915122942%_
                             _%$%hd122916122946%_
                             _%$%tl122917122949%_
                             _%$%e122918122952%_
                             _%$%hd122919122956%_
                             _%$%tl122920122959%_
                             _%__splice157688157689%_
                             _%$%target122921122962%_
                             _%$%tl122923122965%_)
                      (letrec ((_%$%loop122924122968%_
                                (lambda (_%$%hd122922122972%_
                                         _%$%body122928122975%_)
                                  (if (gx#stx-pair? _%$%hd122922122972%_)
                                      (let ((_%$%e122925122977%_
                                             (gx#syntax-e
                                              _%$%hd122922122972%_)))
                                        (let ((_%$%lp-tl122927122984%_
                                               (##cdr _%$%e122925122977%_))
                                              (_%$%lp-hd122926122981%_
                                               (##car _%$%e122925122977%_)))
                                          (let ((__tmp163033
                                                 (cons _%$%lp-hd122926122981%_
                                                       _%$%body122928122975%_)))
                                            (declare (not safe))
                                            (_%$%loop122924122968%_
                                             _%$%lp-tl122927122984%_
                                             __tmp163033))))
                                      (let ((_%$%body122929122987%_
                                             (reverse _%$%body122928122975%_)))
                                        (_%__kont157686157687%_
                                         _%$%body122929122987%_
                                         _%$%hd122919122956%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop122924122968%_
                           _%$%target122921122962%_
                           '())))))
                   (_%__match157762157763%_
                    (lambda (_%$%e122915122942%_
                             _%$%hd122916122946%_
                             _%$%tl122917122949%_
                             _%$%e122918122952%_
                             _%$%hd122919122956%_
                             _%$%tl122920122959%_)
                      (if (gx#stx-pair/null? _%$%tl122920122959%_)
                          (let ((_%__splice157688157689%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl122920122959%_
                                  '0)))
                            (let ((_%$%tl122923122965%_
                                   (##vector-ref _%__splice157688157689%_ '1))
                                  (_%$%target122921122962%_
                                   (##vector-ref _%__splice157688157689%_ '0)))
                              (if (gx#stx-null? _%$%tl122923122965%_)
                                  (_%__match157770157771%_
                                   _%$%e122915122942%_
                                   _%$%hd122916122946%_
                                   _%$%tl122917122949%_
                                   _%$%e122918122952%_
                                   _%$%hd122919122956%_
                                   _%$%tl122920122959%_
                                   _%__splice157688157689%_
                                   _%$%target122921122962%_
                                   _%$%tl122923122965%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g122871122935%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g122871122935%_)))))
                   (_%__match157750157751%_
                    (lambda (_%$%e122895123056%_
                             _%$%hd122896123060%_
                             _%$%tl122897123063%_
                             _%$%e122898123066%_
                             _%$%hd122899123070%_
                             _%$%tl122900123073%_
                             _%$%e122901123076%_
                             _%$%hd122902123080%_
                             _%$%tl122903123083%_
                             _%__splice157684157685%_
                             _%$%target122904123086%_
                             _%$%tl122906123089%_)
                      (letrec ((_%$%loop122907123092%_
                                (lambda (_%$%hd122905123096%_
                                         _%$%body122911123099%_)
                                  (if (gx#stx-pair? _%$%hd122905123096%_)
                                      (let ((_%$%e122908123101%_
                                             (gx#syntax-e
                                              _%$%hd122905123096%_)))
                                        (let ((_%$%lp-tl122910123108%_
                                               (##cdr _%$%e122908123101%_))
                                              (_%$%lp-hd122909123105%_
                                               (##car _%$%e122908123101%_)))
                                          (let ((__tmp163034
                                                 (cons _%$%lp-hd122909123105%_
                                                       _%$%body122911123099%_)))
                                            (declare (not safe))
                                            (_%$%loop122907123092%_
                                             _%$%lp-tl122910123108%_
                                             __tmp163034))))
                                      (let ((_%$%body122912123111%_
                                             (reverse _%$%body122911123099%_)))
                                        (_%__kont157682157683%_
                                         _%$%body122912123111%_
                                         _%$%hd122902123080%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop122907123092%_
                           _%$%target122904123086%_
                           '())))))
                   (_%__match157734157735%_
                    (lambda (_%$%e122895123056%_
                             _%$%hd122896123060%_
                             _%$%tl122897123063%_
                             _%$%e122898123066%_
                             _%$%hd122899123070%_
                             _%$%tl122900123073%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163035_|
                           _%$%hd122899123070%_)
                          (if (gx#stx-pair? _%$%tl122900123073%_)
                              (let ((_%$%e122901123076%_
                                     (gx#syntax-e _%$%tl122900123073%_)))
                                (let ((_%$%tl122903123083%_
                                       (##cdr _%$%e122901123076%_))
                                      (_%$%hd122902123080%_
                                       (##car _%$%e122901123076%_)))
                                  (if (gx#stx-pair/null? _%$%tl122903123083%_)
                                      (let ((_%__splice157684157685%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl122903123083%_
                                              '0)))
                                        (let ((_%$%tl122906123089%_
                                               (##vector-ref
                                                _%__splice157684157685%_
                                                '1))
                                              (_%$%target122904123086%_
                                               (##vector-ref
                                                _%__splice157684157685%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl122906123089%_)
                                              (_%__match157750157751%_
                                               _%$%e122895123056%_
                                               _%$%hd122896123060%_
                                               _%$%tl122897123063%_
                                               _%$%e122898123066%_
                                               _%$%hd122899123070%_
                                               _%$%tl122900123073%_
                                               _%$%e122901123076%_
                                               _%$%hd122902123080%_
                                               _%$%tl122903123083%_
                                               _%__splice157684157685%_
                                               _%$%target122904123086%_
                                               _%$%tl122906123089%_)
                                              (_%__match157762157763%_
                                               _%$%e122895123056%_
                                               _%$%hd122896123060%_
                                               _%$%tl122897123063%_
                                               _%$%e122898123066%_
                                               _%$%hd122899123070%_
                                               _%$%tl122900123073%_))))
                                      (_%__match157762157763%_
                                       _%$%e122895123056%_
                                       _%$%hd122896123060%_
                                       _%$%tl122897123063%_
                                       _%$%e122898123066%_
                                       _%$%hd122899123070%_
                                       _%$%tl122900123073%_))))
                              (_%__match157762157763%_
                               _%$%e122895123056%_
                               _%$%hd122896123060%_
                               _%$%tl122897123063%_
                               _%$%e122898123066%_
                               _%$%hd122899123070%_
                               _%$%tl122900123073%_))
                          (_%__match157762157763%_
                           _%$%e122895123056%_
                           _%$%hd122896123060%_
                           _%$%tl122897123063%_
                           _%$%e122898123066%_
                           _%$%hd122899123070%_
                           _%$%tl122900123073%_))))
                   (_%__match157720157721%_
                    (lambda (_%$%e122875123214%_
                             _%$%hd122876123218%_
                             _%$%tl122877123221%_
                             _%$%e122878123224%_
                             _%$%hd122879123228%_
                             _%$%tl122880123231%_
                             _%$%e122881123234%_
                             _%$%hd122882123238%_
                             _%$%tl122883123241%_
                             _%__splice157680157681%_
                             _%$%target122884123244%_
                             _%$%tl122886123247%_)
                      (letrec ((_%$%loop122887123250%_
                                (lambda (_%$%hd122885123254%_
                                         _%$%body122891123257%_)
                                  (if (gx#stx-pair? _%$%hd122885123254%_)
                                      (let ((_%$%e122888123259%_
                                             (gx#syntax-e
                                              _%$%hd122885123254%_)))
                                        (let ((_%$%lp-tl122890123266%_
                                               (##cdr _%$%e122888123259%_))
                                              (_%$%lp-hd122889123263%_
                                               (##car _%$%e122888123259%_)))
                                          (let ((__tmp163036
                                                 (cons _%$%lp-hd122889123263%_
                                                       _%$%body122891123257%_)))
                                            (declare (not safe))
                                            (_%$%loop122887123250%_
                                             _%$%lp-tl122890123266%_
                                             __tmp163036))))
                                      (let ((_%$%body122892123269%_
                                             (reverse _%$%body122891123257%_)))
                                        (_%__kont157678157679%_
                                         _%$%body122892123269%_
                                         _%$%hd122882123238%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop122887123250%_
                           _%$%target122884123244%_
                           '()))))))
              (if (gx#stx-pair? _%__stx157675157677%_)
                  (let ((_%$%e122875123214%_
                         (gx#syntax-e _%__stx157675157677%_)))
                    (let ((_%$%tl122877123221%_ (##cdr _%$%e122875123214%_))
                          (_%$%hd122876123218%_ (##car _%$%e122875123214%_)))
                      (if (gx#stx-pair? _%$%tl122877123221%_)
                          (let ((_%$%e122878123224%_
                                 (gx#syntax-e _%$%tl122877123221%_)))
                            (let ((_%$%tl122880123231%_
                                   (##cdr _%$%e122878123224%_))
                                  (_%$%hd122879123228%_
                                   (##car _%$%e122878123224%_)))
                              (if (gx#identifier? _%$%hd122879123228%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g163037_|
                                       _%$%hd122879123228%_)
                                      (if (gx#stx-pair? _%$%tl122880123231%_)
                                          (let ((_%$%e122881123234%_
                                                 (gx#syntax-e
                                                  _%$%tl122880123231%_)))
                                            (let ((_%$%tl122883123241%_
                                                   (##cdr _%$%e122881123234%_))
                                                  (_%$%hd122882123238%_
                                                   (##car _%$%e122881123234%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl122883123241%_)
                                                  (let ((_%__splice157680157681%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl122883123241%_
                                                          '0)))
                                                    (let ((_%$%tl122886123247%_
                                                           (##vector-ref
                                                            _%__splice157680157681%_
                                                            '1))
                                                          (_%$%target122884123244%_
                                                           (##vector-ref
                                                            _%__splice157680157681%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl122886123247%_)
                                                          (_%__match157720157721%_
                                                           _%$%e122875123214%_
                                                           _%$%hd122876123218%_
                                                           _%$%tl122877123221%_
                                                           _%$%e122878123224%_
                                                           _%$%hd122879123228%_
                                                           _%$%tl122880123231%_
                                                           _%$%e122881123234%_
                                                           _%$%hd122882123238%_
                                                           _%$%tl122883123241%_
                                                           _%__splice157680157681%_
                                                           _%$%target122884123244%_
                                                           _%$%tl122886123247%_)
                                                          (_%__match157762157763%_
                                                           _%$%e122875123214%_
                                                           _%$%hd122876123218%_
                                                           _%$%tl122877123221%_
                                                           _%$%e122878123224%_
                                                           _%$%hd122879123228%_
                                                           _%$%tl122880123231%_))))
                                                  (_%__match157762157763%_
                                                   _%$%e122875123214%_
                                                   _%$%hd122876123218%_
                                                   _%$%tl122877123221%_
                                                   _%$%e122878123224%_
                                                   _%$%hd122879123228%_
                                                   _%$%tl122880123231%_))))
                                          (_%__match157762157763%_
                                           _%$%e122875123214%_
                                           _%$%hd122876123218%_
                                           _%$%tl122877123221%_
                                           _%$%e122878123224%_
                                           _%$%hd122879123228%_
                                           _%$%tl122880123231%_))
                                      (_%__match157734157735%_
                                       _%$%e122875123214%_
                                       _%$%hd122876123218%_
                                       _%$%tl122877123221%_
                                       _%$%e122878123224%_
                                       _%$%hd122879123228%_
                                       _%$%tl122880123231%_))
                                  (_%__match157762157763%_
                                   _%$%e122875123214%_
                                   _%$%hd122876123218%_
                                   _%$%tl122877123221%_
                                   _%$%e122878123224%_
                                   _%$%hd122879123228%_
                                   _%$%tl122880123231%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g122871122935%_)))))
                  (let () (declare (not safe)) (_%$%g122871122935%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-unchecked-contract|
      (lambda (_%stx122720%_)
        (let* ((_%$%g122723122747%_
                (lambda (_%$%g122724122743%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g122724122743%_)))
               (_%$%g122722122862%_
                (lambda (_%$%g122724122751%_)
                  (if (gx#stx-pair? _%$%g122724122751%_)
                      (let ((_%$%e122727122754%_
                             (gx#syntax-e _%$%g122724122751%_)))
                        (let ((_%$%hd122728122758%_
                               (##car _%$%e122727122754%_))
                              (_%$%tl122729122761%_
                               (##cdr _%$%e122727122754%_)))
                          (if (gx#stx-pair? _%$%tl122729122761%_)
                              (let ((_%$%e122730122764%_
                                     (gx#syntax-e _%$%tl122729122761%_)))
                                (let ((_%$%hd122731122768%_
                                       (##car _%$%e122730122764%_))
                                      (_%$%tl122732122771%_
                                       (##cdr _%$%e122730122764%_)))
                                  (if (gx#stx-pair/null? _%$%tl122732122771%_)
                                      (let ((_g163038_
                                             (gx#syntax-split-splice
                                              _%$%tl122732122771%_
                                              '0)))
                                        (begin
                                          (let ((_g163039_
                                                 (if (##values? _g163038_)
                                                     (##values-length
                                                      _g163038_)
                                                     1)))
                                            (if (not (##fx= _g163039_ 2))
                                                (error "Context expects 2 values"
                                                       _g163039_)))
                                          (let ((_%$%target122733122774%_
                                                 (##values-ref _g163038_ 0))
                                                (_%$%tl122735122777%_
                                                 (##values-ref _g163038_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl122735122777%_)
                                                (letrec ((_%$%loop122736122780%_
                                                          (lambda (_%$%hd122734122784%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body122740122787%_)
                    (if (gx#stx-pair? _%$%hd122734122784%_)
                        (let ((_%$%e122737122789%_
                               (gx#syntax-e _%$%hd122734122784%_)))
                          (let ((_%$%lp-hd122738122793%_
                                 (##car _%$%e122737122789%_))
                                (_%$%lp-tl122739122796%_
                                 (##cdr _%$%e122737122789%_)))
                            (let ((__tmp163040
                                   (cons _%$%lp-hd122738122793%_
                                         _%$%body122740122787%_)))
                              (declare (not safe))
                              (_%$%loop122736122780%_
                               _%$%lp-tl122739122796%_
                               __tmp163040))))
                        (let* ((_%$%body122741122799%_
                                (reverse _%$%body122740122787%_))
                               (_%$%g122823122831%_
                                (lambda (_%$%g122824122827%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g122824122827%_)))
                               (_%$%g122822122858%_
                                (lambda (_%$%g122824122835%_)
                                  (cons (gx#datum->syntax '#f 'using)
                                        (cons _%$%g122824122835%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'with-formal-bindings)
                                                          (cons _%$%hd122731122768%_
                                                                (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g122849122852%_
                                              _%$%g122850122855%_)
                                       (cons _%$%g122849122852%_
                                             _%$%g122850122855%_))
                                     '()
                                     _%$%body122741122799%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                               (__tmp163041
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                                   _%stx122720%_
                                   _%$%hd122731122768%_
                                   '#f))))
                          (declare (not safe))
                          (_%$%g122822122858%_ __tmp163041))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop122736122780%_
                                                     _%$%target122733122774%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g122723122747%_
                                                   _%$%g122724122751%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g122723122747%_
                                         _%$%g122724122751%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g122723122747%_ _%$%g122724122751%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g122723122747%_ _%$%g122724122751%_))))))
          (declare (not safe))
          (_%$%g122722122862%_ _%stx122720%_))))))
